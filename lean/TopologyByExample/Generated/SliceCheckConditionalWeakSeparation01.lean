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
public import TopologyByExample.Cardinals.StandardNovakDouble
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
public import TopologyByExample.Spaces.CompactHausdorffFedorchuk
public import TopologyByExample.Spaces.FedorchukSpine
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.PuncturedFedorchuk
public import TopologyByExample.Spaces.SmallFedorchuk
public import TopologyByExample.Spaces.TightNovak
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
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.MediumCluster9MainClosures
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
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
public import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
public import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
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
public import TopologyByExample.Theorems.WeakSphere
public import TopologyByExample.Theorems.WithTopology
public import TopologyByExample.Theorems.ZeroSetCompactness
public import TopologyByExample.Theorems.ZeroSets

/-!
# Conditional witness shard 01 for `weak-separation`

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

namespace TopologyByExample.Generated.SliceCheckConditionalWeakSeparation01
open TopologyByExample.Generated.SliceCheckConditionalWeakSeparationCore

namespace conditionalProof8
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h4 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h3 : T2Space TopologyByExample.LongRay := propLogic0 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) (fact0 branchAxiom1) h4
    exact h3
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space TopologyByExample.LongRay :=
  propLogic1 _ _ (fact1 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.DoubleFedorchuk.Space branchAxiom1) := TopologyByExample.DoubleFedorchuk.t1Space branchAxiom1
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic3 _ _ _ (fact2 branchAxiom1) (fact3 branchAxiom1) («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.KCSpace TopologyByExample.LongRay :=
  propLogic1 _ _ (fact1 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.LongRay)))
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.LongRay :=
  propLogic0 _ _ (fact5 branchAxiom1) (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.LongRay)))
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1) := TopologyByExample.DoubleFedorchuk.sequentiallyDiscreteSpace branchAxiom1
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1) :=
  propLogic0 _ _ (fact7 branchAxiom1) (fun _ ↦ «conditional_rule.sequentially-discrete-implies-unique-sequential-limits» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic3 _ _ _ (fact6 branchAxiom1) (fact8 branchAxiom1) («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CoherentSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) := TopologyByExample.DoubleFedorchuk.not_coherentSpace branchAxiom1
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.KCSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic5 _ _ (fact10 branchAxiom1) (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic4 _ _ _ (fact11 branchAxiom1) («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.KCSquare (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic5 _ _ (fact11 branchAxiom1) (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.KCSquare ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic4 _ _ _ (fact13 branchAxiom1) («conditional_rule.sum-kc-square» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic5 _ _ (fact11 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic4 _ _ _ (fact15 branchAxiom1) («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic7 _ _ _ (fact17 branchAxiom1) («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instSeqCompactSpace
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace TopologyByExample.LongRay :=
  propLogic1 _ _ (fact19 branchAxiom1) (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongRay)))
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1) := TopologyByExample.DoubleFedorchuk.compactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1) :=
  propLogic0 _ _ (fact21 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic3 _ _ _ (fact20 branchAxiom1) (fact22 branchAxiom1) («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.AnticompactSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic9 _ _ (fact10 branchAxiom1) (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.AnticompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic4 _ _ _ (fact24 branchAxiom1) («conditional_rule.sum-anticompact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.LocalModels.Charts TopologyByExample.LongRay (Set.Ici (0 : ℝ)) := TopologyByExample.LocalModels.long_ray
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyCompactSpace TopologyByExample.LongRay :=
  propLogic1 _ _ (fact26 branchAxiom1) (fun h1 ↦ «conditional_rule.locally-half-line-implies-locally-compact» (X := (TopologyByExample.LongRay)) (h1 := h1))
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyCompactSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1) := TopologyByExample.DoubleFedorchuk.locallyCompactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic3 _ _ _ (fact27 branchAxiom1) (fact28 branchAxiom1) («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic4 _ _ _ (fact10 branchAxiom1) («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) := TopologyByExample.DispersionFedorchukMainClosures.DoubleFedorchukClosures.not_extremallyDisconnected branchAxiom1
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic9 _ _ (fact31 branchAxiom1) (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic12 _ _ _ (fact7 branchAxiom1) (fact32 branchAxiom1) (fun _ _ ↦ «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic4 _ _ _ (fact33 branchAxiom1) («conditional_rule.sum-sequential» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic8 _ _ _ (fact7 branchAxiom1) (fact32 branchAxiom1) (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic4 _ _ _ (fact35 branchAxiom1) («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic15 _ _ (fact7 branchAxiom1) (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic16 _ _ _ (fact37 branchAxiom1) (fact24 branchAxiom1) (fun _ h2 ↦ «conditional_rule.first-countable-not-has-nontrivial-convergent-sequence-implies-anticompact» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) (h2 := h2))
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic4 _ _ _ (fact38 branchAxiom1) («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.LongRay) := TopologyByExample.LocalHomotopy.longRay_weak
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongRay.not_countableChainCondition
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LongRay) :=
  propLogic12 _ _ _ (fact40 branchAxiom1) (fact41 branchAxiom1) (fun _ h2 ↦ «conditional_rule.sequentially-discrete-weakly-contractible-implies-countable-chain-condition» (X := (TopologyByExample.LongRay)) (h2 := h2))
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic7 _ _ _ (fact42 branchAxiom1) («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FirstCountableTopology TopologyByExample.LongRay := TopologyByExample.LongRay.instFirstCountableTopology
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FrechetUrysohnSpace TopologyByExample.LongRay :=
  propLogic0 _ _ (fact44 branchAxiom1) (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.LongRay)))
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SequentialSpace TopologyByExample.LongRay :=
  propLogic0 _ _ (fact45 branchAxiom1) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.LongRay)))
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace TopologyByExample.LongRay :=
  propLogic1 _ _ (fact46 branchAxiom1) (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.LongRay)))
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1) := TopologyByExample.DoubleFedorchuk.countablyTightSpace branchAxiom1
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic3 _ _ _ (fact47 branchAxiom1) (fact48 branchAxiom1) («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
end conditionalProof8
open conditionalProof8 in
theorem conditionalWitness8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (CountablyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(SequentialSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  ⟨(fact4 branchAxiom1), (fact9 branchAxiom1), (fact12 branchAxiom1), (fact14 branchAxiom1), (fact16 branchAxiom1), (fact18 branchAxiom1), (fact23 branchAxiom1), (fact25 branchAxiom1), (fact29 branchAxiom1), (fact30 branchAxiom1), (fact34 branchAxiom1), (fact36 branchAxiom1), (fact39 branchAxiom1), (fact43 branchAxiom1), (fact49 branchAxiom1)⟩

namespace conditionalProof12
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallyDisconnectedSpace (TopologyByExample.FedorchukSpine.Space branchAxiom1) := TopologyByExample.Theorems.MediumCluster9MainClosures.fedorchukSpine_totallyDisconnectedSpace branchAxiom1
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.FedorchukSpine.Space branchAxiom1) :=
  propLogic1 _ _ (fact0 branchAxiom1) (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.FedorchukSpine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.DoubleFedorchuk.Space branchAxiom1) := TopologyByExample.DoubleFedorchuk.t1Space branchAxiom1
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space ((TopologyByExample.FedorchukSpine.Space branchAxiom1) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic3 _ _ _ (fact1 branchAxiom1) (fact2 branchAxiom1) («conditional_rule.sum-t1» (X := (TopologyByExample.FedorchukSpine.Space branchAxiom1)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.KCSpace (TopologyByExample.FedorchukSpine.Space branchAxiom1) := TopologyByExample.FedorchukSpine.kcSpace branchAxiom1
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.FedorchukSpine.Space branchAxiom1) :=
  propLogic0 _ _ (fact4 branchAxiom1) (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.FedorchukSpine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1) := TopologyByExample.DoubleFedorchuk.sequentiallyDiscreteSpace branchAxiom1
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1) :=
  propLogic0 _ _ (fact6 branchAxiom1) (fun _ ↦ «conditional_rule.sequentially-discrete-implies-unique-sequential-limits» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.FedorchukSpine.Space branchAxiom1) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic3 _ _ _ (fact5 branchAxiom1) (fact7 branchAxiom1) («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.FedorchukSpine.Space branchAxiom1)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CoherentSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) := TopologyByExample.DoubleFedorchuk.not_coherentSpace branchAxiom1
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.KCSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic5 _ _ (fact9 branchAxiom1) (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.KCSpace ((TopologyByExample.FedorchukSpine.Space branchAxiom1) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic4 _ _ _ (fact10 branchAxiom1) («conditional_rule.sum-kc-space» (X := (TopologyByExample.FedorchukSpine.Space branchAxiom1)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.KCSquare (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic5 _ _ (fact10 branchAxiom1) (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.KCSquare ((TopologyByExample.FedorchukSpine.Space branchAxiom1) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic4 _ _ _ (fact12 branchAxiom1) («conditional_rule.sum-kc-square» (X := (TopologyByExample.FedorchukSpine.Space branchAxiom1)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic5 _ _ (fact10 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space ((TopologyByExample.FedorchukSpine.Space branchAxiom1) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic4 _ _ _ (fact14 branchAxiom1) («conditional_rule.sum-t2» (X := (TopologyByExample.FedorchukSpine.Space branchAxiom1)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.FedorchukSpine.Space branchAxiom1) := TopologyByExample.FedorchukSpine.compactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1) := TopologyByExample.DoubleFedorchuk.compactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace ((TopologyByExample.FedorchukSpine.Space branchAxiom1) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic3 _ _ _ (fact16 branchAxiom1) (fact17 branchAxiom1) («conditional_rule.sum-compact» (X := (TopologyByExample.FedorchukSpine.Space branchAxiom1)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace (TopologyByExample.FedorchukSpine.Space branchAxiom1) :=
  propLogic0 _ _ (fact16 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.FedorchukSpine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1) :=
  propLogic0 _ _ (fact17 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace ((TopologyByExample.FedorchukSpine.Space branchAxiom1) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic3 _ _ _ (fact19 branchAxiom1) (fact20 branchAxiom1) («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FedorchukSpine.Space branchAxiom1)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.AnticompactSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic9 _ _ (fact9 branchAxiom1) (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.AnticompactSpace ((TopologyByExample.FedorchukSpine.Space branchAxiom1) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic4 _ _ _ (fact22 branchAxiom1) («conditional_rule.sum-anticompact» (X := (TopologyByExample.FedorchukSpine.Space branchAxiom1)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WellFilteredSpace (TopologyByExample.FedorchukSpine.Space branchAxiom1) :=
  propLogic0 _ _ (fact4 branchAxiom1) (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.FedorchukSpine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CoherentSpace (TopologyByExample.FedorchukSpine.Space branchAxiom1) :=
  propLogic1 _ _ (fact4 branchAxiom1) (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.FedorchukSpine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space (TopologyByExample.FedorchukSpine.Space branchAxiom1)) := TopologyByExample.FedorchukSpine.not_t2Space branchAxiom1
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyCompactSpace (TopologyByExample.FedorchukSpine.Space branchAxiom1)) :=
  propLogic17 _ _ _ _ _ (fact1 branchAxiom1) (fact24 branchAxiom1) (fact25 branchAxiom1) (fact26 branchAxiom1) (fun _ _ _ _ ↦ «conditional_rule.t1-well-filtered-coherent-locally-compact-implies-t2» (X := (TopologyByExample.FedorchukSpine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyCompactSpace ((TopologyByExample.FedorchukSpine.Space branchAxiom1) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic7 _ _ _ (fact27 branchAxiom1) («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FedorchukSpine.Space branchAxiom1)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.FedorchukSpine.Space branchAxiom1) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic4 _ _ _ (fact9 branchAxiom1) («conditional_rule.sum-coherent» (X := (TopologyByExample.FedorchukSpine.Space branchAxiom1)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) := TopologyByExample.DispersionFedorchukMainClosures.DoubleFedorchukClosures.not_extremallyDisconnected branchAxiom1
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic9 _ _ (fact30 branchAxiom1) (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic12 _ _ _ (fact6 branchAxiom1) (fact31 branchAxiom1) (fun _ _ ↦ «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace ((TopologyByExample.FedorchukSpine.Space branchAxiom1) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic4 _ _ _ (fact32 branchAxiom1) («conditional_rule.sum-sequential» (X := (TopologyByExample.FedorchukSpine.Space branchAxiom1)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic8 _ _ _ (fact6 branchAxiom1) (fact31 branchAxiom1) (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace ((TopologyByExample.FedorchukSpine.Space branchAxiom1) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic4 _ _ _ (fact34 branchAxiom1) («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FedorchukSpine.Space branchAxiom1)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic15 _ _ (fact6 branchAxiom1) (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic16 _ _ _ (fact36 branchAxiom1) (fact22 branchAxiom1) (fun _ h2 ↦ «conditional_rule.first-countable-not-has-nontrivial-convergent-sequence-implies-anticompact» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) (h2 := h2))
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology ((TopologyByExample.FedorchukSpine.Space branchAxiom1) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic4 _ _ _ (fact37 branchAxiom1) («conditional_rule.sum-first-countable» (X := (TopologyByExample.FedorchukSpine.Space branchAxiom1)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.FedorchukSpine.Space branchAxiom1) := TopologyByExample.FedorchukSpine.sequentiallyDiscreteSpace branchAxiom1
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.FedorchukSpine.Space branchAxiom1) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic3 _ _ _ (fact39 branchAxiom1) (fact6 branchAxiom1) («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.FedorchukSpine.Space branchAxiom1)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.FedorchukSpine.Space branchAxiom1) := TopologyByExample.FedorchukSpine.countablyTightSpace branchAxiom1
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1) := TopologyByExample.DoubleFedorchuk.countablyTightSpace branchAxiom1
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace ((TopologyByExample.FedorchukSpine.Space branchAxiom1) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic3 _ _ _ (fact41 branchAxiom1) (fact42 branchAxiom1) («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FedorchukSpine.Space branchAxiom1)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
end conditionalProof12
open conditionalProof12 in
theorem conditionalWitness12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (T1Space ((TopologyByExample.FedorchukSpine.Space branchAxiom1) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.FedorchukSpine.Space branchAxiom1) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FedorchukSpine.Space branchAxiom1) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.FedorchukSpine.Space branchAxiom1) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(T2Space ((TopologyByExample.FedorchukSpine.Space branchAxiom1) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (CompactSpace ((TopologyByExample.FedorchukSpine.Space branchAxiom1) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) ∧ (CountablyCompactSpace ((TopologyByExample.FedorchukSpine.Space branchAxiom1) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.FedorchukSpine.Space branchAxiom1) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.FedorchukSpine.Space branchAxiom1) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.FedorchukSpine.Space branchAxiom1) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(SequentialSpace ((TopologyByExample.FedorchukSpine.Space branchAxiom1) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FedorchukSpine.Space branchAxiom1) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FedorchukSpine.Space branchAxiom1) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.FedorchukSpine.Space branchAxiom1) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FedorchukSpine.Space branchAxiom1) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  ⟨(fact3 branchAxiom1), (fact8 branchAxiom1), (fact11 branchAxiom1), (fact13 branchAxiom1), (fact15 branchAxiom1), (fact18 branchAxiom1), (fact21 branchAxiom1), (fact23 branchAxiom1), (fact28 branchAxiom1), (fact29 branchAxiom1), (fact33 branchAxiom1), (fact35 branchAxiom1), (fact38 branchAxiom1), (fact40 branchAxiom1), (fact43 branchAxiom1)⟩

namespace conditionalProof22
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.Fedorchuk.Space branchAxiom1) := TopologyByExample.Fedorchuk.t2Space
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.Fedorchuk.Space branchAxiom1) :=
  propLogic1 _ _ (fact0 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space TopologyByExample.DoubleTightNovak.Space := TopologyByExample.DoubleTightNovak.t1Space
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.DoubleTightNovak.Space)) :=
  propLogic3 _ _ _ (fact1 branchAxiom1) (fact2 branchAxiom1) («conditional_rule.sum-t1» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.DoubleTightNovak.Space)))
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.KCSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) :=
  propLogic1 _ _ (fact0 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) :=
  propLogic0 _ _ (fact4 branchAxiom1) (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.AnticompactSpace TopologyByExample.DoubleTightNovak.Space := TopologyByExample.DoubleTightNovak.anticompactSpace
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.KCSpace TopologyByExample.DoubleTightNovak.Space :=
  propLogic18 _ _ _ (fact6 branchAxiom1) (fact2 branchAxiom1) (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-space» (X := (TopologyByExample.DoubleTightNovak.Space)))
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.DoubleTightNovak.Space :=
  propLogic0 _ _ (fact7 branchAxiom1) (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.DoubleTightNovak.Space)))
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.DoubleTightNovak.Space)) :=
  propLogic3 _ _ _ (fact5 branchAxiom1) (fact8 branchAxiom1) («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.DoubleTightNovak.Space)))
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.KCSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.DoubleTightNovak.Space)) :=
  propLogic3 _ _ _ (fact4 branchAxiom1) (fact7 branchAxiom1) («conditional_rule.sum-kc-space» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.DoubleTightNovak.Space)))
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.KCSquare (TopologyByExample.Fedorchuk.Space branchAxiom1) :=
  propLogic1 _ _ (fact0 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.KCSquare TopologyByExample.DoubleTightNovak.Space :=
  propLogic19 _ _ _ (fact2 branchAxiom1) (fact6 branchAxiom1) (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-square» (X := (TopologyByExample.DoubleTightNovak.Space)))
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.KCSquare ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.DoubleTightNovak.Space)) :=
  propLogic3 _ _ _ (fact11 branchAxiom1) (fact12 branchAxiom1) («conditional_rule.sum-kc-square» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.DoubleTightNovak.Space)))
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space TopologyByExample.DoubleTightNovak.Space) := TopologyByExample.DoubleTightNovak.not_t2Space
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.DoubleTightNovak.Space))) :=
  propLogic4 _ _ _ (fact14 branchAxiom1) («conditional_rule.sum-t2» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.DoubleTightNovak.Space)))
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite TopologyByExample.DoubleTightNovak.Space) := TopologyByExample.DoubleTightNovak.not_finite
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompactSpace TopologyByExample.DoubleTightNovak.Space) :=
  propLogic20 _ _ _ (fact6 branchAxiom1) (fact16 branchAxiom1) (fun _ _ ↦ «conditional_rule.anticompact-compact-implies-finite» (X := (TopologyByExample.DoubleTightNovak.Space)))
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.DoubleTightNovak.Space))) :=
  propLogic4 _ _ _ (fact17 branchAxiom1) («conditional_rule.sum-compact» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.DoubleTightNovak.Space)))
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) := TopologyByExample.Fedorchuk.compactSpace
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) :=
  propLogic0 _ _ (fact19 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace TopologyByExample.DoubleTightNovak.Space := TopologyByExample.DoubleTightNovak.countablyCompactSpace
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.DoubleTightNovak.Space)) :=
  propLogic3 _ _ _ (fact20 branchAxiom1) (fact21 branchAxiom1) («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.DoubleTightNovak.Space)))
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SigmaCompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) :=
  propLogic0 _ _ (fact19 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.Fedorchuk.Space branchAxiom1) ≤ Cardinal.continuum) := TopologyByExample.Fedorchuk.not_cardinalityAtMostContinuum
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.Fedorchuk.Space branchAxiom1) < Cardinal.continuum) :=
  propLogic5 _ _ (fact24 branchAxiom1) (fun h1 ↦ «conditional_rule.cardinality-less-than-c-implies-cardinality-at-most-c» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (h1 := h1))
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Countable (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic5 _ _ (fact25 branchAxiom1) (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.AnticompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic11 _ _ _ (fact23 branchAxiom1) (fact26 branchAxiom1) (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.AnticompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.DoubleTightNovak.Space))) :=
  propLogic7 _ _ _ (fact27 branchAxiom1) («conditional_rule.sum-anticompact» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.DoubleTightNovak.Space)))
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WellFilteredSpace TopologyByExample.DoubleTightNovak.Space :=
  propLogic0 _ _ (fact6 branchAxiom1) (fun _ ↦ «conditional_rule.anticompact-implies-well-filtered» (X := (TopologyByExample.DoubleTightNovak.Space)))
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CoherentSpace TopologyByExample.DoubleTightNovak.Space :=
  propLogic0 _ _ (fact6 branchAxiom1) (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.DoubleTightNovak.Space)))
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyCompactSpace TopologyByExample.DoubleTightNovak.Space) :=
  propLogic17 _ _ _ _ _ (fact2 branchAxiom1) (fact29 branchAxiom1) (fact30 branchAxiom1) (fact14 branchAxiom1) (fun _ _ _ _ ↦ «conditional_rule.t1-well-filtered-coherent-locally-compact-implies-t2» (X := (TopologyByExample.DoubleTightNovak.Space)))
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyCompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.DoubleTightNovak.Space))) :=
  propLogic4 _ _ _ (fact31 branchAxiom1) («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.DoubleTightNovak.Space)))
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) := TopologyByExample.Fedorchuk.completelyNormalSpace
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CoherentSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) :=
  propLogic1 _ _ (fact33 branchAxiom1) (fun _ ↦ «conditional_rule.completely-normal-implies-coherent» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CoherentSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.DoubleTightNovak.Space)) :=
  propLogic3 _ _ _ (fact34 branchAxiom1) (fact30 branchAxiom1) («conditional_rule.sum-coherent» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.DoubleTightNovak.Space)))
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SeqCompactSpace TopologyByExample.DoubleTightNovak.Space) :=
  propLogic21 _ _ _ (fact6 branchAxiom1) (fact16 branchAxiom1) (fun _ _ ↦ «conditional_rule.anticompact-sequentially-compact-implies-finite» (X := (TopologyByExample.DoubleTightNovak.Space)))
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace TopologyByExample.DoubleTightNovak.Space) :=
  propLogic22 _ _ _ (fact21 branchAxiom1) (fact36 branchAxiom1) (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.DoubleTightNovak.Space)))
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.DoubleTightNovak.Space))) :=
  propLogic4 _ _ _ (fact37 branchAxiom1) («conditional_rule.sum-sequential» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.DoubleTightNovak.Space)))
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace TopologyByExample.DoubleTightNovak.Space) :=
  propLogic9 _ _ (fact37 branchAxiom1) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.DoubleTightNovak.Space)))
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.DoubleTightNovak.Space))) :=
  propLogic4 _ _ _ (fact39 branchAxiom1) («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.DoubleTightNovak.Space)))
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology TopologyByExample.DoubleTightNovak.Space) := mt TopologyByExample.Cardinals.character_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.doubleTightNovak_character))
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.DoubleTightNovak.Space))) :=
  propLogic4 _ _ _ (fact41 branchAxiom1) («conditional_rule.sum-first-countable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.DoubleTightNovak.Space)))
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.Fedorchuk.Space branchAxiom1)) := TopologyByExample.Fedorchuk.not_hasNontrivialConvergentSequence
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) :=
  propLogic23 _ _ _ (fact1 branchAxiom1) (fact43 branchAxiom1) (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (h2 := h2))
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DoubleTightNovak.Space :=
  propLogic18 _ _ _ (fact6 branchAxiom1) (fact2 branchAxiom1) (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.DoubleTightNovak.Space)))
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.DoubleTightNovak.Space)) :=
  propLogic3 _ _ _ (fact44 branchAxiom1) (fact45 branchAxiom1) («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.DoubleTightNovak.Space)))
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilySeparableSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) := TopologyByExample.Fedorchuk.hereditarilySeparableSpace
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) :=
  propLogic1 _ _ (fact47 branchAxiom1) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace TopologyByExample.DoubleTightNovak.Space := TopologyByExample.DoubleTightNovak.countablyTightSpace
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.DoubleTightNovak.Space)) :=
  propLogic3 _ _ _ (fact48 branchAxiom1) (fact49 branchAxiom1) («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.DoubleTightNovak.Space)))
end conditionalProof22
open conditionalProof22 in
theorem conditionalWitness22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (T1Space ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.DoubleTightNovak.Space))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.DoubleTightNovak.Space))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.DoubleTightNovak.Space))) ∧ (TopologyByExample.KCSquare ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.DoubleTightNovak.Space))) ∧ (¬(T2Space ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.DoubleTightNovak.Space)))) ∧ (¬(CompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.DoubleTightNovak.Space)))) ∧ (CountablyCompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.DoubleTightNovak.Space))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.DoubleTightNovak.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.DoubleTightNovak.Space)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.DoubleTightNovak.Space))) ∧ (¬(SequentialSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.DoubleTightNovak.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.DoubleTightNovak.Space)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.DoubleTightNovak.Space)))) ∧ (TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.DoubleTightNovak.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.DoubleTightNovak.Space))) :=
  ⟨(fact3 branchAxiom1), (fact9 branchAxiom1), (fact10 branchAxiom1), (fact13 branchAxiom1), (fact15 branchAxiom1), (fact18 branchAxiom1), (fact22 branchAxiom1), (fact28 branchAxiom1), (fact32 branchAxiom1), (fact35 branchAxiom1), (fact38 branchAxiom1), (fact40 branchAxiom1), (fact42 branchAxiom1), (fact46 branchAxiom1), (fact50 branchAxiom1)⟩

end TopologyByExample.Generated.SliceCheckConditionalWeakSeparation01
