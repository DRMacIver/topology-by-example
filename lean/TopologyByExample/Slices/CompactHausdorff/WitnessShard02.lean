/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.CompactHausdorff.WitnessCore
import TopologyByExample.Slices.CompactHausdorff.WitnessShared00
import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.Cardinals.Basic
import TopologyByExample.Cardinals.StandardLong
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
public import TopologyByExample.Spaces.AntipodalSequences
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CompactHausdorffBatch6CorEb
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.FixedPointPseudocircle
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
import TopologyByExample.Spaces.LongSpaceCardinalities
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.Presentation.Cells
public import TopologyByExample.Spaces.Presentation.ConeHomology
public import TopologyByExample.Spaces.RationalSequence
public import TopologyByExample.Spaces.RationalSequenceCompactification
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcPathTools
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BlockPermutations
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactAbelian.ProductChars
import TopologyByExample.Theorems.CompactHausdorffBatch3Harvest
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.CompletelyNormalCoherent
import TopologyByExample.Theorems.ConeIntegers
import TopologyByExample.Theorems.Connectedness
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
import TopologyByExample.Theorems.CoordinateCardinalities
import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.CountableEndomorphisms
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DispersionSetOnlyMainClosures
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
import TopologyByExample.Theorems.Effros
import TopologyByExample.Theorems.EuclideanCharts
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.ExtremallyDisconnectedOrder
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.KappaDowker.Basic
import TopologyByExample.Theorems.KappaDowker.Cardinals
import TopologyByExample.Theorems.KappaDowker.Normal
import TopologyByExample.Theorems.Lawrence.PressingDown
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LocalHomotopy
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
import TopologyByExample.Theorems.OrderExtra
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.RearrangementNumber.Riemann
import TopologyByExample.Theorems.RegularOpenAlgebra
import TopologyByExample.Theorems.Separation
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
import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.StationaryGraphTail
import TopologyByExample.Theorems.StationaryGraphTopology
import TopologyByExample.Theorems.StationaryOrdinal
import TopologyByExample.Theorems.StoneCechConstruction
import TopologyByExample.Theorems.StoneCechZeroSetConstruction
import TopologyByExample.Theorems.StoneFiniteCode
import TopologyByExample.Theorems.Submetrizable
import TopologyByExample.Theorems.SuslinCarrier
import TopologyByExample.Theorems.TwinPoints
import TopologyByExample.Theorems.UltraconnectedMetacompact
public import TopologyByExample.Theorems.UniformCone
import TopologyByExample.Theorems.WeakSphere
import TopologyByExample.Theorems.WeaklyLindelof
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated witness proof shard 02 for explicit study spaces.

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
namespace TopologyByExample.Slices.CompactHausdorff.Witnesses
open TopologyByExample.Slices.CompactHausdorff.Witnesses.Core
private noncomputable abbrev spSKKIF36WFXLK := (TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)
private noncomputable abbrev spA2JRJPX7Y6MJ := TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)
private noncomputable abbrev spJI22Z6KEANIL := TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)
private noncomputable abbrev spJAKXAX2J23XG := (Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)
private noncomputable abbrev sp5UOLPHCOG7Z7 := (Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)
private noncomputable abbrev spNCRHI4PJYXPB := (ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)
private noncomputable abbrev spTA4ZUMNLPGQB := (ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)
private noncomputable abbrev spNJPOTBUXLC4U := (ℕ → Bool) × (OnePoint TopologyByExample.LongRay)
private noncomputable abbrev spN3FCT5KPRBRF := (ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)
private noncomputable abbrev spNITLV2IETCJK := (Circle) × (OnePoint TopologyByExample.LongRay)
private noncomputable abbrev spNFWOTUGC4N6R := (Circle) ⊕ (OnePoint TopologyByExample.LongRay)
private noncomputable abbrev spJ4KYPUCYA7SJ := OnePoint TopologyByExample.RationalSequence
private noncomputable abbrev spNL3QBAYVV5WQ := OnePoint TopologyByExample.LongRay
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2KHXQHFEUXUJ : Nonempty (ℕ → Bool) := by
  have h2 : Nonempty (ℕ → Bool) := inferInstance
  exact h2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionZOPIUTNM3S56 : Nonempty (spNL3QBAYVV5WQ) := by
  have h4 : Nonempty (spNL3QBAYVV5WQ) := inferInstance
  exact h4
private theorem fact6HXQBOCAJTTL : ¬(Finite (spNJPOTBUXLC4U)) :=
  have _h3 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h5 : Nonempty (spNL3QBAYVV5WQ) := conditionZOPIUTNM3S56
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factZIAOTL3BEJVR («conditional_rule.product-finite» (X := (ℕ → Bool)) (Y := (spNL3QBAYVV5WQ)))
private theorem factIPY7QXSLNKHW : ¬(Countable (spNJPOTBUXLC4U)) :=
  have _h8 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h9 : Nonempty (spNL3QBAYVV5WQ) := conditionZOPIUTNM3S56
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factI4CIH7HY653J («conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (spNL3QBAYVV5WQ)))
private theorem factFJRQOBPGJLD4 : Cardinal.mk TopologyByExample.LongRay = Cardinal.continuum := TopologyByExample.LongSpaceCardinalities.longRay
private theorem factZIQNDD226XCF : Cardinal.mk TopologyByExample.LongRay ≤ Cardinal.continuum :=
  propLogicOVQ5B3QYRHE2 _ _ factFJRQOBPGJLD4 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.LongRay)) (h1 := h1))
private theorem factBKBYA63MSWKG : Cardinal.mk (spNL3QBAYVV5WQ) ≤ Cardinal.continuum :=
  propLogicKYWSBY647C7G _ _ factZIQNDD226XCF («conditional_rule.one-point-compactification-cardinality-at-most-c» (X := (TopologyByExample.LongRay)))
private theorem factCDA3ZY7BS2ZG : Cardinal.mk (spNJPOTBUXLC4U) ≤ Cardinal.continuum :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factZAWA42PZE7XQ factBKBYA63MSWKG (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (ℕ → Bool)) (Y := (spNL3QBAYVV5WQ)) (h1 := h1) (h2 := h2))
private theorem fact44QPJBJF2OCE : TopologyByExample.WeightAtMostContinuum (spNL3QBAYVV5WQ) := TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.weight_closedLongRay.trans Cardinal.aleph_one_le_continuum)
private theorem factCFGSEG67VG6F : TopologyByExample.WeightAtMostContinuum (spNJPOTBUXLC4U) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.fact4QQPIY6UIRTA fact44QPJBJF2OCE (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (ℕ → Bool)) (Y := (spNL3QBAYVV5WQ)))
private theorem factAOC4K7QARYJW : ¬(PerfectlyNormalSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_perfectlyNormalSpace
private theorem factKICJK23ZT6GI : ¬(PerfectlyNormalSpace (spNL3QBAYVV5WQ)) :=
  propLogicFMFBO3QBI4TO _ _ factAOC4K7QARYJW («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.LongRay)))
private theorem factU5FMA6S4SLWL : ¬(TopologicalSpace.MetrizableSpace (spNL3QBAYVV5WQ)) :=
  propLogicHSOW4744KAQM _ _ factKICJK23ZT6GI (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (spNL3QBAYVV5WQ)))
private theorem factZEVHIUX75TUB : ¬(TopologicalSpace.MetrizableSpace (spNJPOTBUXLC4U)) :=
  have _h24 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h25 : Nonempty (spNL3QBAYVV5WQ) := conditionZOPIUTNM3S56
  propLogicEORSNBC7IGRK _ _ _ factU5FMA6S4SLWL («conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (spNL3QBAYVV5WQ)))
private theorem factAKOY7CP2MEPQ : ¬(∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongRay.not_countableChainCondition
private theorem factFTPPCV4USTNE : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongRay) :=
  propLogicBTI3WTX5LYSO _ _ factAKOY7CP2MEPQ (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongRay)))
private theorem factD2BIZNJ6MR2L : ¬(TopologicalSpace.SeparableSpace (spNL3QBAYVV5WQ)) :=
  propLogic65OWCPMFE6TS _ _ factFTPPCV4USTNE («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.LongRay)))
private theorem factO4RMBRMFNAD5 : ¬(TopologicalSpace.SeparableSpace (spNJPOTBUXLC4U)) :=
  have _h32 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicFMFBO3QBI4TO _ _ factD2BIZNJ6MR2L («conditional_rule.product-separable-second-factor» (X := (ℕ → Bool)) (Y := (spNL3QBAYVV5WQ)))
private theorem factX3VK56CNMPEQ : ¬(∀ S : Set (Set (spNL3QBAYVV5WQ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic65OWCPMFE6TS _ _ factAKOY7CP2MEPQ («conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.LongRay)))
private theorem fact25I6SSVAZMHM : ¬(∀ S : Set (Set (spNJPOTBUXLC4U)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h37 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicFMFBO3QBI4TO _ _ factX3VK56CNMPEQ («conditional_rule.product-countable-chain-condition-second-factor» (X := (ℕ → Bool)) (Y := (spNL3QBAYVV5WQ)))
private theorem factDVFQL6HYMVEY : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factJ2FL5GYVFVZF : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h43 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h42 : T2Space TopologyByExample.LongRay := propLogic2ONNXVYZFURY (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) factDVFQL6HYMVEY h43
    exact h42
private theorem factU54EA26I3X4O : T1Space TopologyByExample.LongRay :=
  propLogicOVQ5B3QYRHE2 _ _ factJ2FL5GYVFVZF (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
private theorem factO745ZXOQYUYZ : ¬(TopologyByExample.WeaklyLindelofSpace TopologyByExample.LongRay) := TopologyByExample.WeaklyLindelofSpace.not_of_bounded TopologyByExample.LongRay.bddAbove_of_countable
private theorem factMK7XYA5PJ7D2 : ¬(LindelofSpace TopologyByExample.LongRay) :=
  propLogicHSOW4744KAQM _ _ factO745ZXOQYUYZ (fun _ ↦ «conditional_rule.lindelof-implies-weakly-lindelof» (X := (TopologyByExample.LongRay)))
private theorem factPPS7SH5E7QP6 : ¬(FirstCountableTopology (spNL3QBAYVV5WQ)) :=
  propLogicTEVUGE4BC52B _ _ _ factU54EA26I3X4O factMK7XYA5PJ7D2 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.LongRay)))
private theorem factHFUIEKHFYVGB : ¬(FirstCountableTopology (spNJPOTBUXLC4U)) :=
  have _h48 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicFMFBO3QBI4TO _ _ factPPS7SH5E7QP6 («conditional_rule.product-first-countable-second-factor» (X := (ℕ → Bool)) (Y := (spNL3QBAYVV5WQ)))
private theorem factRQ6XBGKZAX2F : ¬(SequentialSpace (spNL3QBAYVV5WQ)) := TopologyByExample.ClosedLongRay.not_sequentialSpace
private theorem factMAP7ZIOSTO73 : ¬(SequentialSpace (spNJPOTBUXLC4U)) :=
  have _h52 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h53 : Nonempty (spNL3QBAYVV5WQ) := conditionZOPIUTNM3S56
  propLogicYVBQRYXDBRBZ _ _ _ factRQ6XBGKZAX2F («conditional_rule.product-sequential-factors» (X := (ℕ → Bool)) (Y := (spNL3QBAYVV5WQ)))
private theorem factS3Q2VB4NFSC2 : ¬(FrechetUrysohnSpace (spNJPOTBUXLC4U)) :=
  propLogicHSOW4744KAQM _ _ factMAP7ZIOSTO73 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (spNJPOTBUXLC4U)))
private theorem factF3WLFJANZYSB : ∃ o : LinearOrder (spNL3QBAYVV5WQ), @OrderTopology (spNL3QBAYVV5WQ) _ o.toPreorder := TopologyByExample.ClosedLongRay.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factF5KHWBMEVG24 : TopologyByExample.GeneralizedOrderedSpace (spNL3QBAYVV5WQ) := by
  first
  | infer_instance
  |
    have h59 : (∃ o : LinearOrder (spNL3QBAYVV5WQ), @OrderTopology (spNL3QBAYVV5WQ) _ o.toPreorder) → (TopologyByExample.GeneralizedOrderedSpace (spNL3QBAYVV5WQ)) := by
      clear * -
      let X : Type _ := spNL3QBAYVV5WQ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-go-space» (X := X) (h1 := h1) : TopologyByExample.GeneralizedOrderedSpace (spNL3QBAYVV5WQ))
      | exact («conditional_rule.linearly-orderable-implies-go-space» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.GeneralizedOrderedSpace (spNL3QBAYVV5WQ))
    have h58 : TopologyByExample.GeneralizedOrderedSpace (spNL3QBAYVV5WQ) := propLogicOVQ5B3QYRHE2 (TopologyByExample.GeneralizedOrderedSpace (spNL3QBAYVV5WQ)) (∃ o : LinearOrder (spNL3QBAYVV5WQ), @OrderTopology (spNL3QBAYVV5WQ) _ o.toPreorder) factF3WLFJANZYSB h59
    exact h58
private theorem factMHZCYKVPLHJZ : ¬(TopologyByExample.CountablyTightSpace (spNL3QBAYVV5WQ)) :=
  propLogicNDFIW4KYMVYV _ _ _ factF5KHWBMEVG24 factPPS7SH5E7QP6 (fun _ _ ↦ «conditional_rule.go-space-countable-tightness-implies-first-countable» (X := (spNL3QBAYVV5WQ)))
private theorem factHZGJ3QSP77EE : ¬(TopologyByExample.CountablyTightSpace (spNJPOTBUXLC4U)) :=
  have _h61 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h62 : Nonempty (spNL3QBAYVV5WQ) := conditionZOPIUTNM3S56
  propLogicYVBQRYXDBRBZ _ _ _ factMHZCYKVPLHJZ («conditional_rule.product-countable-tightness-factors» (X := (ℕ → Bool)) (Y := (spNL3QBAYVV5WQ)))
private theorem fact4OZD6PKYUUZ3 : ¬(TopologyByExample.RadialSpace (spNJPOTBUXLC4U)) :=
  propLogicPJMUZAZIDRS5 _ _ _ _ _ _ _ Shared00.fact5GLI347YJ3VN factMHZCYKVPLHJZ Shared00.factGPIYWK2LOKOY («conditional_rule.product-not-radial-non-countably-tight-convergent-sequence» (X := (ℕ → Bool)) (Y := (spNL3QBAYVV5WQ)))
private theorem fact2ML4HJ65INST : FirstCountableTopology TopologyByExample.LongRay := TopologyByExample.LongRay.instFirstCountableTopology
private theorem factXU3SNOZNGWYC : SeqCompactSpace (spNL3QBAYVV5WQ) :=
  propLogicDA662PRTXB2T _ _ fact2ML4HJ65INST («conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (TopologyByExample.LongRay)))
private theorem factVWUY4LX72SFT : SeqCompactSpace (spNJPOTBUXLC4U) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factFMHGCWFU3HG5 factXU3SNOZNGWYC (fun _ _ ↦ «conditional_rule.product-sequentially-compact.forward» (X := (ℕ → Bool)) (Y := (spNL3QBAYVV5WQ)))
private theorem factINDEYD47QPSY : TopologyByExample.HasNontrivialConvergentSequence (spNJPOTBUXLC4U) :=
  have _h71 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h72 : Nonempty (spNL3QBAYVV5WQ) := conditionZOPIUTNM3S56
  propLogic6MSAPPXFRMD7 _ _ _ Shared00.factGPIYWK2LOKOY («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (spNL3QBAYVV5WQ)))
private theorem factSNY7H6RGHRKR : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
private theorem factTIF52HH2IJH4 : T2Space (spNL3QBAYVV5WQ) :=
  propLogicEKXBWKHCEO2D _ _ _ factJ2FL5GYVFVZF factSNY7H6RGHRKR («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.LongRay)))
private theorem factY24D7JQZ2KQN : T2Space (spNJPOTBUXLC4U) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factE6LKLEVN3DST factTIF52HH2IJH4 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (spNL3QBAYVV5WQ)))
private theorem factUCUJB6HOYCJ7 : ¬(TopologyByExample.ContainsBetaNat (spNJPOTBUXLC4U)) :=
  propLogicZGL55DEJL2HQ _ _ _ factY24D7JQZ2KQN factVWUY4LX72SFT (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (spNJPOTBUXLC4U)))
private theorem factOWHXZ3ZTGL5T : ¬(PerfectlyNormalSpace (spNJPOTBUXLC4U)) :=
  have _h81 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicFMFBO3QBI4TO _ _ factKICJK23ZT6GI («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (spNL3QBAYVV5WQ)))
private theorem fact3SJ6XSWWM6IA : SeqCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instSeqCompactSpace
private theorem factV57I7D3BVCGR : CountablyCompactSpace TopologyByExample.LongRay :=
  propLogicOVQ5B3QYRHE2 _ _ fact3SJ6XSWWM6IA (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongRay)))
private theorem factJQVBATZEF2AA : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
private theorem factLJU4CT7PJUY4 : ¬(ParacompactSpace TopologyByExample.LongRay) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factV57I7D3BVCGR factJQVBATZEF2AA (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.LongRay)))
private theorem factU5DFB7NCQAB6 : ¬(TopologyByExample.HereditarilyParacompactSpace (spNL3QBAYVV5WQ)) :=
  propLogicFMFBO3QBI4TO _ _ factLJU4CT7PJUY4 («conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.LongRay)))
private theorem fact43USUCADGPF2 : ¬(TopologyByExample.HereditarilyParacompactSpace (spNJPOTBUXLC4U)) :=
  have _h90 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h91 : Nonempty (spNL3QBAYVV5WQ) := conditionZOPIUTNM3S56
  propLogicYVBQRYXDBRBZ _ _ _ factU5DFB7NCQAB6 («conditional_rule.product-hereditarily-paracompact-factors» (X := (ℕ → Bool)) (Y := (spNL3QBAYVV5WQ)))
private theorem factVBTCZTVSQCRI : ¬(CompletelyNormalSpace (spNJPOTBUXLC4U)) :=
  propLogicQVZ43UGTFQBG _ _ _ _ _ _ _ _ _ factKICJK23ZT6GI Shared00.fact5GLI347YJ3VN Shared00.factRNSTAMWE3J3H Shared00.factM6MNJHGZ2VKI («conditional_rule.product-first-countable-not-completely-normal» (X := (ℕ → Bool)) (Y := (spNL3QBAYVV5WQ)))
private theorem factYEN5QMCTLPQC : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.LongRay) :=
  propLogicHSOW4744KAQM _ _ factFTPPCV4USTNE (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.LongRay)))
private theorem factMMGTMLHELXEZ : ¬(TopologyByExample.HereditarilySeparableSpace (spNL3QBAYVV5WQ)) :=
  propLogic65OWCPMFE6TS _ _ factYEN5QMCTLPQC («conditional_rule.one-point-compactification-hereditarily-separable» (X := (TopologyByExample.LongRay)))
private theorem fact4WZ2KPYB4WAK : ¬(TopologyByExample.HereditarilySeparableSpace (spNJPOTBUXLC4U)) :=
  have _h100 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h101 : Nonempty (spNL3QBAYVV5WQ) := conditionZOPIUTNM3S56
  propLogicYVBQRYXDBRBZ _ _ _ factMMGTMLHELXEZ («conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (spNL3QBAYVV5WQ)))
private theorem factGVTDE7RQMNK4 : ¬(TopologyByExample.ScatteredSpace (spNJPOTBUXLC4U)) :=
  have _h104 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h105 : Nonempty (spNL3QBAYVV5WQ) := conditionZOPIUTNM3S56
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factNNXT7O6VL4F6 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (spNL3QBAYVV5WQ)))
private theorem factHLX46WFH4U3T : TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.LongRay) := TopologyByExample.LocalHomotopy.longRay_weak
private theorem factICXPHLPBA4PF : ¬(ZeroDimensionalSpace TopologyByExample.LongRay) :=
  propLogic35ABAMOZBBM3 _ _ _ factHLX46WFH4U3T factO745ZXOQYUYZ (fun h1 _ ↦ «conditional_rule.weakly-contractible-zero-dimensional-implies-weakly-lindelof» (X := (TopologyByExample.LongRay)) (h1 := h1))
private theorem factTJ7QUCND6UEA : ¬(ZeroDimensionalSpace (spNL3QBAYVV5WQ)) :=
  propLogicFMFBO3QBI4TO _ _ factICXPHLPBA4PF («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.LongRay)))
private theorem factV5KUXIAKV2AC : ¬(ZeroDimensionalSpace (spNJPOTBUXLC4U)) :=
  have _h112 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h113 : Nonempty (spNL3QBAYVV5WQ) := conditionZOPIUTNM3S56
  propLogicEORSNBC7IGRK _ _ _ factTJ7QUCND6UEA («conditional_rule.product-zero-dimensional» (X := (ℕ → Bool)) (Y := (spNL3QBAYVV5WQ)))
private theorem factOPWGALVQFNKD : ¬(ExtremallyDisconnected (spNJPOTBUXLC4U)) :=
  have _h116 : Nonempty (spNL3QBAYVV5WQ) := conditionZOPIUTNM3S56
  propLogicFMFBO3QBI4TO _ _ Shared00.factYROHH5PF4ZNI («conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (spNL3QBAYVV5WQ)))
private theorem factB7X5GAJZPYAA : ¬(TopologyByExample.FSpace (spNJPOTBUXLC4U)) :=
  have _h119 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h120 : Nonempty (spNL3QBAYVV5WQ) := conditionZOPIUTNM3S56
  propLogicAQEP42RROULG _ _ _ Shared00.fact6JGW7JXF7SEC («conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (spNL3QBAYVV5WQ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factJPB3C6BW7TRL : ¬(∃ o : LinearOrder (spNJPOTBUXLC4U), @OrderTopology (spNJPOTBUXLC4U) _ o.toPreorder) := by
  have h123 : (∃ o : LinearOrder (spNJPOTBUXLC4U), @OrderTopology (spNJPOTBUXLC4U) _ o.toPreorder) → (CompletelyNormalSpace (spNJPOTBUXLC4U)) := by
    clear * -
    let X : Type _ := spNJPOTBUXLC4U
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (spNJPOTBUXLC4U))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (spNJPOTBUXLC4U))
  have h122 : ¬(∃ o : LinearOrder (spNJPOTBUXLC4U), @OrderTopology (spNJPOTBUXLC4U) _ o.toPreorder) := propLogicBTI3WTX5LYSO (CompletelyNormalSpace (spNJPOTBUXLC4U)) (∃ o : LinearOrder (spNJPOTBUXLC4U), @OrderTopology (spNJPOTBUXLC4U) _ o.toPreorder) factVBTCZTVSQCRI h123
  exact h122
private theorem factIFJB6KZQ2AYE : ¬(TopologyByExample.DyadicSpace (spNL3QBAYVV5WQ)) :=
  propLogicBTI3WTX5LYSO _ _ factX3VK56CNMPEQ (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (spNL3QBAYVV5WQ)))
private theorem fact4G2X2HKACQBG : ¬(TopologyByExample.DyadicSpace (spNJPOTBUXLC4U)) :=
  have _h127 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h128 : Nonempty (spNL3QBAYVV5WQ) := conditionZOPIUTNM3S56
  propLogicEORSNBC7IGRK _ _ _ factIFJB6KZQ2AYE («conditional_rule.product-dyadic» (X := (ℕ → Bool)) (Y := (spNL3QBAYVV5WQ)))
private theorem factAZFFHJTEB74O : ¬(FrechetUrysohnSpace (spNL3QBAYVV5WQ)) :=
  propLogicHSOW4744KAQM _ _ factRQ6XBGKZAX2F (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (spNL3QBAYVV5WQ)))
private theorem fact7NWLE6FUARSN : ¬(TopologyByExample.CorsonCompactSpace (spNL3QBAYVV5WQ)) :=
  propLogicHSOW4744KAQM _ _ factAZFFHJTEB74O (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (spNL3QBAYVV5WQ)))
private theorem factK2XO3YKULGUS : ¬(TopologyByExample.EberleinCompactSpace (spNL3QBAYVV5WQ)) :=
  propLogicBTI3WTX5LYSO _ _ fact7NWLE6FUARSN (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (spNL3QBAYVV5WQ)))
private theorem factV6UN7Q4IKP4E : ¬(TopologyByExample.EberleinCompactSpace (spNJPOTBUXLC4U)) :=
  have _h137 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h138 : Nonempty (spNL3QBAYVV5WQ) := conditionZOPIUTNM3S56
  propLogicEORSNBC7IGRK _ _ _ factK2XO3YKULGUS («conditional_rule.product-eberlein-compact» (X := (ℕ → Bool)) (Y := (spNL3QBAYVV5WQ)))
private theorem fact5ZBTUE63332Z : ¬(TopologyByExample.CorsonCompactSpace (spNJPOTBUXLC4U)) :=
  have _h141 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h142 : Nonempty (spNL3QBAYVV5WQ) := conditionZOPIUTNM3S56
  propLogicEORSNBC7IGRK _ _ _ fact7NWLE6FUARSN («conditional_rule.product-corson-compact» (X := (ℕ → Bool)) (Y := (spNL3QBAYVV5WQ)))
private theorem factCEHTER4KAEGJ : ¬(PreconnectedSpace (spNJPOTBUXLC4U)) :=
  have _h145 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h146 : Nonempty (spNL3QBAYVV5WQ) := conditionZOPIUTNM3S56
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factR65YE3TFKFCS («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (spNL3QBAYVV5WQ)))
private theorem factVW7XIE3LPWRE : CompactSpace (spNL3QBAYVV5WQ) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.LongRay)))
private theorem factYPW3JQAINTIK : CompactSpace (spNJPOTBUXLC4U) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factD66FVHDWD7OV factVW7XIE3LPWRE (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (spNL3QBAYVV5WQ)))
private theorem factOC5ISA23K7RL : ¬(Finite (spNFWOTUGC4N6R)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factJETZUMMSPDJB («conditional_rule.sum-finite» (X := (Circle)) (Y := (spNL3QBAYVV5WQ)))
private theorem fact2RTLPIPFKYMZ : ¬(Countable (spNFWOTUGC4N6R)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact2PKR7OFCGQRC («conditional_rule.sum-countable» (X := (Circle)) (Y := (spNL3QBAYVV5WQ)))
private theorem factRJSR65AVNDG4 : Cardinal.mk (spNFWOTUGC4N6R) ≤ Cardinal.continuum :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact4OMJWGQB52JK factBKBYA63MSWKG («conditional_rule.sum-cardinality-at-most-c» (X := (Circle)) (Y := (spNL3QBAYVV5WQ)))
private theorem factXQCW3ZKZ5VKE : TopologyByExample.WeightAtMostContinuum (spNFWOTUGC4N6R) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factUKNK7ELM27IC fact44QPJBJF2OCE («conditional_rule.sum-weight-at-most-c» (X := (Circle)) (Y := (spNL3QBAYVV5WQ)))
private theorem fact4UPJE2IZHCJP : ¬(TopologicalSpace.MetrizableSpace (spNFWOTUGC4N6R)) :=
  propLogicFV2LFWBCLOWO _ _ _ factU5FMA6S4SLWL («conditional_rule.sum-metrizable» (X := (Circle)) (Y := (spNL3QBAYVV5WQ)))
private theorem factABCBFXFDGYJS : ¬(TopologicalSpace.SeparableSpace (spNFWOTUGC4N6R)) :=
  propLogicFV2LFWBCLOWO _ _ _ factD2BIZNJ6MR2L («conditional_rule.sum-separable» (X := (Circle)) (Y := (spNL3QBAYVV5WQ)))
private theorem factM5ZNWSTCA6RM : ¬(∀ S : Set (Set (spNFWOTUGC4N6R)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogicFV2LFWBCLOWO _ _ _ factX3VK56CNMPEQ («conditional_rule.sum-countable-chain-condition» (X := (Circle)) (Y := (spNL3QBAYVV5WQ)))
private theorem factKY45S6FFNVWG : ¬(FirstCountableTopology (spNFWOTUGC4N6R)) :=
  propLogicFV2LFWBCLOWO _ _ _ factPPS7SH5E7QP6 («conditional_rule.sum-first-countable» (X := (Circle)) (Y := (spNL3QBAYVV5WQ)))
private theorem fact6FBCKLXAFRFR : ¬(FrechetUrysohnSpace (spNFWOTUGC4N6R)) :=
  propLogicFV2LFWBCLOWO _ _ _ factAZFFHJTEB74O («conditional_rule.sum-frechet-urysohn» (X := (Circle)) (Y := (spNL3QBAYVV5WQ)))
private theorem factYCOIMT6EY4P5 : ¬(SequentialSpace (spNFWOTUGC4N6R)) :=
  propLogicFV2LFWBCLOWO _ _ _ factRQ6XBGKZAX2F («conditional_rule.sum-sequential» (X := (Circle)) (Y := (spNL3QBAYVV5WQ)))
private theorem factGOMSN7BR54JI : ¬(TopologyByExample.CountablyTightSpace (spNFWOTUGC4N6R)) :=
  propLogicFV2LFWBCLOWO _ _ _ factMHZCYKVPLHJZ («conditional_rule.sum-countable-tightness» (X := (Circle)) (Y := (spNL3QBAYVV5WQ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factNPZ4T6MYK2TT : TopologyByExample.RadialSpace (spNL3QBAYVV5WQ) := by
  first
  | infer_instance
  |
    have h176 : (∃ o : LinearOrder (spNL3QBAYVV5WQ), @OrderTopology (spNL3QBAYVV5WQ) _ o.toPreorder) → (TopologyByExample.RadialSpace (spNL3QBAYVV5WQ)) := by
      clear * -
      let X : Type _ := spNL3QBAYVV5WQ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace (spNL3QBAYVV5WQ))
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace (spNL3QBAYVV5WQ))
    have h175 : TopologyByExample.RadialSpace (spNL3QBAYVV5WQ) := propLogic2ONNXVYZFURY (∃ o : LinearOrder (spNL3QBAYVV5WQ), @OrderTopology (spNL3QBAYVV5WQ) _ o.toPreorder) (TopologyByExample.RadialSpace (spNL3QBAYVV5WQ)) factF3WLFJANZYSB h176
    exact h175
private theorem factRWBKTE3W4XQ4 : TopologyByExample.RadialSpace (spNFWOTUGC4N6R) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factICC7UWVIMQXP factNPZ4T6MYK2TT («conditional_rule.sum-radial» (X := (Circle)) (Y := (spNL3QBAYVV5WQ)))
private theorem factRGKEARLNRJ6W : SeqCompactSpace (spNFWOTUGC4N6R) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factYQ4BY4LAWPVG factXU3SNOZNGWYC («conditional_rule.sum-sequentially-compact» (X := (Circle)) (Y := (spNL3QBAYVV5WQ)))
private theorem factQKJ4TALZKR5H : TopologyByExample.HasNontrivialConvergentSequence (spNFWOTUGC4N6R) :=
  propLogicVQRFM6QVM4GF _ _ _ Shared00.factP4RYFTBNYFES («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (Circle)) (Y := (spNL3QBAYVV5WQ)))
private theorem fact4AIOL22SDVZ7 : TopologyByExample.HereditarilyParacompactSpace Circle :=
  propLogicOVQ5B3QYRHE2 _ _ Shared00.factIY3QLZ5QH3WA (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (Circle)))
private theorem factMDYOI4WLEVRY : ¬(TopologyByExample.ContainsBetaNat Circle) :=
  propLogic2LID34P6SCUI _ _ fact4AIOL22SDVZ7 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-hereditarily-paracompact» (X := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factT3ADRE6ICM3C : CompletelyNormalSpace TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h190 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongRay)
    have h189 : CompletelyNormalSpace TopologyByExample.LongRay := propLogicOVQ5B3QYRHE2 (CompletelyNormalSpace TopologyByExample.LongRay) (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) factDVFQL6HYMVEY h190
    exact h189
private theorem factY4JBEJXJ45V3 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.LongRay) :=
  propLogicMWKKQGY7A2YT _ _ factT3ADRE6ICM3C (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.LongRay)))
private theorem factWLK2R5BRI4BD : ¬(TopologyByExample.ContainsBetaNat (spNL3QBAYVV5WQ)) :=
  propLogicFMFBO3QBI4TO _ _ factY4JBEJXJ45V3 («conditional_rule.one-point-compactification-contains-beta-nat-reflects» (X := (TopologyByExample.LongRay)))
private theorem fact3JDI7YYA5BWS : ¬(TopologyByExample.ContainsBetaNat (spNFWOTUGC4N6R)) :=
  propLogicJZ4QQWTL2QRT _ _ _ factMDYOI4WLEVRY factWLK2R5BRI4BD («conditional_rule.sum-contains-beta-nat» (X := (Circle)) (Y := (spNL3QBAYVV5WQ)))
private theorem fact6LEW4SQSSFT3 : ¬(PerfectlyNormalSpace (spNFWOTUGC4N6R)) :=
  propLogicFV2LFWBCLOWO _ _ _ factKICJK23ZT6GI («conditional_rule.sum-perfectly-normal» (X := (Circle)) (Y := (spNL3QBAYVV5WQ)))
private theorem factEEUDVJBHUHLZ : ¬(TopologyByExample.HereditarilyParacompactSpace (spNFWOTUGC4N6R)) :=
  propLogicFV2LFWBCLOWO _ _ _ factU5DFB7NCQAB6 («conditional_rule.sum-hereditarily-paracompact» (X := (Circle)) (Y := (spNL3QBAYVV5WQ)))
private theorem factSBD3ZWPS66YB : CompletelyNormalSpace Circle :=
  propLogicOVQ5B3QYRHE2 _ _ Shared00.fact3PQXF2TLSPZ4 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Circle)))
private theorem factOD362PPKWRPU : CompletelyNormalSpace (spNL3QBAYVV5WQ) :=
  propLogicZ5XGN2NQFVB3 _ _ _ _ factT3ADRE6ICM3C factJ2FL5GYVFVZF factSNY7H6RGHRKR («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.LongRay)))
private theorem factODD3HHKX7IRO : CompletelyNormalSpace (spNFWOTUGC4N6R) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factSBD3ZWPS66YB factOD362PPKWRPU («conditional_rule.sum-completely-normal» (X := (Circle)) (Y := (spNL3QBAYVV5WQ)))
private theorem factLF47WMCM52U5 : ¬(TopologyByExample.HereditarilySeparableSpace (spNFWOTUGC4N6R)) :=
  propLogicFV2LFWBCLOWO _ _ _ factMMGTMLHELXEZ («conditional_rule.sum-hereditarily-separable» (X := (Circle)) (Y := (spNL3QBAYVV5WQ)))
private theorem factB7EIQTF6PBCH : ¬(TopologyByExample.ScatteredSpace (spNFWOTUGC4N6R)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factS7TSYJ6LNJIU («conditional_rule.sum-scattered» (X := (Circle)) (Y := (spNL3QBAYVV5WQ)))
private theorem factOFFP7OYOEULF : ¬(ZeroDimensionalSpace (spNFWOTUGC4N6R)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factQXCBVKXH47MD («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (spNL3QBAYVV5WQ)))
private theorem factDIOEHTA2JQBK : ¬(ExtremallyDisconnected (spNFWOTUGC4N6R)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factPOWGB4AUKFSZ («conditional_rule.sum-extremally-disconnected» (X := (Circle)) (Y := (spNL3QBAYVV5WQ)))
private theorem factJ6E2WMKADCXP : ¬(TopologyByExample.FSpace (spNFWOTUGC4N6R)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factBJWUOZIXA3HI («conditional_rule.sum-f-space» (X := (Circle)) (Y := (spNL3QBAYVV5WQ)))
private theorem factXKRVQNQSRNZL : ¬(∃ o : LinearOrder (spNFWOTUGC4N6R), @OrderTopology (spNFWOTUGC4N6R) _ o.toPreorder) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ Shared00.factZDGZINGKFVX6 factVW7XIE3LPWRE Shared00.factHX7DJF3KQS3K («conditional_rule.sum-linearly-orderable-compact» (X := (Circle)) (Y := (spNL3QBAYVV5WQ)))
private theorem factVBSUCFS2ZICP : ¬(TopologyByExample.DyadicSpace (spNFWOTUGC4N6R)) :=
  propLogicFV2LFWBCLOWO _ _ _ factIFJB6KZQ2AYE («conditional_rule.sum-dyadic» (X := (Circle)) (Y := (spNL3QBAYVV5WQ)))
private theorem factDIYE5AHUULWZ : ¬(TopologyByExample.EberleinCompactSpace (spNFWOTUGC4N6R)) :=
  propLogicFV2LFWBCLOWO _ _ _ factK2XO3YKULGUS («conditional_rule.sum-eberlein-compact» (X := (Circle)) (Y := (spNL3QBAYVV5WQ)))
private theorem factRUSAAZNDOERP : ¬(TopologyByExample.CorsonCompactSpace (spNFWOTUGC4N6R)) :=
  propLogicFV2LFWBCLOWO _ _ _ fact7NWLE6FUARSN («conditional_rule.sum-corson-compact» (X := (Circle)) (Y := (spNL3QBAYVV5WQ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionTDZT5IY3ECRS : Nonempty Circle := by
  have h223 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h223
private theorem fact6USDRVOFGTXX : ¬(PreconnectedSpace (spNFWOTUGC4N6R)) :=
  have _h224 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h225 : Nonempty (spNL3QBAYVV5WQ) := conditionZOPIUTNM3S56
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (spNL3QBAYVV5WQ)))
private theorem factEUGDIK2N7ZTE : CompactSpace (spNFWOTUGC4N6R) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factZDGZINGKFVX6 factVW7XIE3LPWRE («conditional_rule.sum-compact» (X := (Circle)) (Y := (spNL3QBAYVV5WQ)))
private theorem factE3HFIV2DYCW3 : T2Space (spNFWOTUGC4N6R) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factWAWTMTDH57HF factTIF52HH2IJH4 («conditional_rule.sum-t2» (X := (Circle)) (Y := (spNL3QBAYVV5WQ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionYD467XQHQ3N7 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := by
  have h233 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  exact h233
private theorem factUBJXDYCSHSL2 : ¬(Finite (spNCRHI4PJYXPB)) :=
  have _h232 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h234 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := conditionYD467XQHQ3N7
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factZIAOTL3BEJVR («conditional_rule.product-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factUNDP5SYGYTZC : ¬(Countable (spNCRHI4PJYXPB)) :=
  have _h237 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h238 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := conditionYD467XQHQ3N7
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factI4CIH7HY653J («conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factKJZCQNMI6YWV : ¬(Cardinal.mk (spNCRHI4PJYXPB) ≤ Cardinal.continuum) :=
  have _h241 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h242 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := conditionYD467XQHQ3N7
  propLogicEORSNBC7IGRK _ _ _ Shared00.factWC3BLUILH223 («conditional_rule.product-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factNN2F6EBI7TAD : ¬(TopologyByExample.WeightAtMostContinuum (spNCRHI4PJYXPB)) :=
  have _h245 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h246 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := conditionYD467XQHQ3N7
  propLogicEORSNBC7IGRK _ _ _ Shared00.factUCP4KUT76PMN («conditional_rule.product-weight-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factWCDIA3BX2UOE : ¬(TopologicalSpace.MetrizableSpace (spNCRHI4PJYXPB)) :=
  have _h249 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h250 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := conditionYD467XQHQ3N7
  propLogicEORSNBC7IGRK _ _ _ Shared00.factGW3PWAKDWMXW («conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factZYBJRF7C5RTG : ¬(TopologicalSpace.SeparableSpace (spNCRHI4PJYXPB)) :=
  have _h253 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicFMFBO3QBI4TO _ _ Shared00.factQCXVDIWNNY3G («conditional_rule.product-separable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factI2KGNESIL4YM : ¬(∀ S : Set (Set (spNCRHI4PJYXPB)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h256 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicFMFBO3QBI4TO _ _ Shared00.fact5CRK32YYBDWA («conditional_rule.product-countable-chain-condition-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact6MUBFPLOUO4Z : ¬(FirstCountableTopology (spNCRHI4PJYXPB)) :=
  have _h259 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicFMFBO3QBI4TO _ _ Shared00.fact7DDDC6CMZVUL («conditional_rule.product-first-countable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact2GLPXGM7JCJO : ¬(SequentialSpace (spNCRHI4PJYXPB)) :=
  have _h263 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h264 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := conditionYD467XQHQ3N7
  propLogicYVBQRYXDBRBZ _ _ _ Shared00.factRFCCHNRIFVT5 («conditional_rule.product-sequential-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factS2NBL2ME7XSH : ¬(FrechetUrysohnSpace (spNCRHI4PJYXPB)) :=
  propLogicHSOW4744KAQM _ _ fact2GLPXGM7JCJO (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (spNCRHI4PJYXPB)))
private theorem factO2X3EUBQSBXI : ¬(TopologyByExample.CountablyTightSpace (spNCRHI4PJYXPB)) :=
  have _h268 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h269 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := conditionYD467XQHQ3N7
  propLogicYVBQRYXDBRBZ _ _ _ Shared00.factPEEJ4AJ35MHI («conditional_rule.product-countable-tightness-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factB2UXBWC5VXIP : ¬(TopologyByExample.RadialSpace (spNCRHI4PJYXPB)) :=
  propLogicPJMUZAZIDRS5 _ _ _ _ _ _ _ Shared00.fact5GLI347YJ3VN Shared00.factPEEJ4AJ35MHI Shared00.factGPIYWK2LOKOY («conditional_rule.product-not-radial-non-countably-tight-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factTVGYLTERGMVC : SeqCompactSpace (spNCRHI4PJYXPB) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factFMHGCWFU3HG5 Shared00.fact2PASNVZOFM5D (fun _ _ ↦ «conditional_rule.product-sequentially-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factY53P6XXNTWZA : TopologyByExample.HasNontrivialConvergentSequence (spNCRHI4PJYXPB) :=
  have _h276 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h277 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := conditionYD467XQHQ3N7
  propLogic6MSAPPXFRMD7 _ _ _ Shared00.factGPIYWK2LOKOY («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact27YQKHAKJ7L6 : T2Space (spNCRHI4PJYXPB) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factE6LKLEVN3DST Shared00.factCFKXWTVWWK5X (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factOY7SE4RXG7QR : ¬(TopologyByExample.ContainsBetaNat (spNCRHI4PJYXPB)) :=
  propLogicZGL55DEJL2HQ _ _ _ fact27YQKHAKJ7L6 factTVGYLTERGMVC (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (spNCRHI4PJYXPB)))
private theorem fact7HN5UAXSXLN2 : ¬(PerfectlyNormalSpace (spNCRHI4PJYXPB)) :=
  have _h284 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicFMFBO3QBI4TO _ _ Shared00.factGGAFOKVAVQ36 («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factZ3ZJZHNFTJYJ : ¬(TopologyByExample.HereditarilyParacompactSpace (spNCRHI4PJYXPB)) :=
  have _h287 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h288 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := conditionYD467XQHQ3N7
  propLogicYVBQRYXDBRBZ _ _ _ Shared00.factT4RNSPEEPU7F («conditional_rule.product-hereditarily-paracompact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact6BQICMRUBS6M : ¬(CompletelyNormalSpace (spNCRHI4PJYXPB)) :=
  propLogicQVZ43UGTFQBG _ _ _ _ _ _ _ _ _ Shared00.factGGAFOKVAVQ36 Shared00.fact5GLI347YJ3VN Shared00.factRNSTAMWE3J3H Shared00.factM6MNJHGZ2VKI («conditional_rule.product-first-countable-not-completely-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factOX644XFQ3TKO : ¬(TopologyByExample.HereditarilySeparableSpace (spNCRHI4PJYXPB)) :=
  have _h293 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h294 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := conditionYD467XQHQ3N7
  propLogicYVBQRYXDBRBZ _ _ _ Shared00.factJU4JHWOSARPQ («conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factLSATLEEK32UP : ¬(TopologyByExample.ScatteredSpace (spNCRHI4PJYXPB)) :=
  have _h297 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h298 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := conditionYD467XQHQ3N7
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factNNXT7O6VL4F6 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factAXNIAEKPEU6S : ZeroDimensionalSpace (spNCRHI4PJYXPB) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factGEQMZFXENIYF Shared00.factX5YXNEM6WMTG (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact5DLEQLJXROF6 : ¬(ExtremallyDisconnected (spNCRHI4PJYXPB)) :=
  have _h303 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := conditionYD467XQHQ3N7
  propLogicFMFBO3QBI4TO _ _ Shared00.factYROHH5PF4ZNI («conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factCIDXYPBUMGZE : ¬(TopologyByExample.FSpace (spNCRHI4PJYXPB)) :=
  have _h306 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h307 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := conditionYD467XQHQ3N7
  propLogicAQEP42RROULG _ _ _ Shared00.fact6JGW7JXF7SEC («conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact6VIKY25EA3FP : ¬(∃ o : LinearOrder (spNCRHI4PJYXPB), @OrderTopology (spNCRHI4PJYXPB) _ o.toPreorder) := by
  have h310 : (∃ o : LinearOrder (spNCRHI4PJYXPB), @OrderTopology (spNCRHI4PJYXPB) _ o.toPreorder) → (CompletelyNormalSpace (spNCRHI4PJYXPB)) := by
    clear * -
    let X : Type _ := spNCRHI4PJYXPB
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (spNCRHI4PJYXPB))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (spNCRHI4PJYXPB))
  have h309 : ¬(∃ o : LinearOrder (spNCRHI4PJYXPB), @OrderTopology (spNCRHI4PJYXPB) _ o.toPreorder) := propLogicBTI3WTX5LYSO (CompletelyNormalSpace (spNCRHI4PJYXPB)) (∃ o : LinearOrder (spNCRHI4PJYXPB), @OrderTopology (spNCRHI4PJYXPB) _ o.toPreorder) fact6BQICMRUBS6M h310
  exact h309
private theorem fact2BNK6BZQO7IE : ¬(TopologyByExample.DyadicSpace (spNCRHI4PJYXPB)) :=
  have _h312 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h313 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := conditionYD467XQHQ3N7
  propLogicEORSNBC7IGRK _ _ _ Shared00.factB5E6FHQN75WR («conditional_rule.product-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factPO5DPV6Y4GTO : ¬(TopologyByExample.EberleinCompactSpace (spNCRHI4PJYXPB)) :=
  have _h316 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h317 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := conditionYD467XQHQ3N7
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact4O4WRQWK5ECZ («conditional_rule.product-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factRBJLMPDPUYXY : ¬(TopologyByExample.CorsonCompactSpace (spNCRHI4PJYXPB)) :=
  have _h320 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h321 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := conditionYD467XQHQ3N7
  propLogicEORSNBC7IGRK _ _ _ Shared00.factF7FJU3ZAUPIR («conditional_rule.product-corson-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factPSRFJ6LYYISM : ¬(PreconnectedSpace (spNCRHI4PJYXPB)) :=
  have _h324 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h325 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := conditionYD467XQHQ3N7
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factR65YE3TFKFCS («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factDGPZBSRU4B32 : CompactSpace (spNCRHI4PJYXPB) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factD66FVHDWD7OV Shared00.factNDQ53TSBUXHU (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factFNVE7Y53TPLW : ¬(Finite (spSKKIF36WFXLK)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factPO3CHGZ4KQ2Y («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (spJ4KYPUCYA7SJ)))
private theorem factIVY7DNW4VG74 : ¬(Countable (spSKKIF36WFXLK)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact24UXJHF6T2GU («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (spJ4KYPUCYA7SJ)))
private theorem fact2XIGGRZE3EQO : ¬(Cardinal.mk (spSKKIF36WFXLK) ≤ Cardinal.continuum) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factWC3BLUILH223 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (spJ4KYPUCYA7SJ)))
private theorem factQVE75EJYKAFV : ¬(TopologyByExample.WeightAtMostContinuum (spSKKIF36WFXLK)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factUCP4KUT76PMN («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (spJ4KYPUCYA7SJ)))
private theorem fact2PUFYRQMRGU4 : ¬(TopologicalSpace.MetrizableSpace (spSKKIF36WFXLK)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factGW3PWAKDWMXW («conditional_rule.sum-metrizable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (spJ4KYPUCYA7SJ)))
private theorem factPQCYPFB2LDXJ : ¬(TopologicalSpace.SeparableSpace (spSKKIF36WFXLK)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factQCXVDIWNNY3G («conditional_rule.sum-separable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (spJ4KYPUCYA7SJ)))
private theorem fact4GJKDPQASYFZ : ¬(∀ S : Set (Set (spSKKIF36WFXLK)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact5CRK32YYBDWA («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (spJ4KYPUCYA7SJ)))
private theorem factUO6T3U2RBYWJ : ¬(FirstCountableTopology (spSKKIF36WFXLK)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact7DDDC6CMZVUL («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (spJ4KYPUCYA7SJ)))
private theorem factJQIHMPANVPKZ : ¬(FrechetUrysohnSpace (spSKKIF36WFXLK)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factZ4U6367FUL5I («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (spJ4KYPUCYA7SJ)))
private theorem factLMONJTWHIM3A : ¬(SequentialSpace (spSKKIF36WFXLK)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factRFCCHNRIFVT5 («conditional_rule.sum-sequential» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (spJ4KYPUCYA7SJ)))
private theorem factSKOTL55CPIPB : ¬(TopologyByExample.CountablyTightSpace (spSKKIF36WFXLK)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factPEEJ4AJ35MHI («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (spJ4KYPUCYA7SJ)))
private theorem factXZIP5LACEELL : FrechetUrysohnSpace (spJ4KYPUCYA7SJ) := TopologyByExample.rationalSequenceCompactification_frechetUrysohn
private theorem factOLRQNDBD7INU : TopologyByExample.RadialSpace (spJ4KYPUCYA7SJ) :=
  propLogic2ONNXVYZFURY _ _ factXZIP5LACEELL (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (spJ4KYPUCYA7SJ)))
private theorem fact6NS3HVGICRVQ : TopologyByExample.RadialSpace (spSKKIF36WFXLK) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factUV3DJFL5DEQC factOLRQNDBD7INU («conditional_rule.sum-radial» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (spJ4KYPUCYA7SJ)))
private theorem factGSQCQCQ2XSOH : SeqCompactSpace (spJ4KYPUCYA7SJ) := TopologyByExample.RationalSequence.instSeqCompactSpaceOnePoint
private theorem factPRV3Q4JU6RD3 : SeqCompactSpace (spSKKIF36WFXLK) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact2PASNVZOFM5D factGSQCQCQ2XSOH («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (spJ4KYPUCYA7SJ)))
private theorem factUGLQCJOQ5Z3K : TopologyByExample.HasNontrivialConvergentSequence (spSKKIF36WFXLK) :=
  propLogic6MSAPPXFRMD7 _ _ _ Shared00.fact2F3ZPCOCDNUF («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (spJ4KYPUCYA7SJ)))
private theorem factJJDSSCSNEVS7 : TopologyByExample.ScatteredSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.scatteredSpace
private theorem factEMAMKIZKL5A6 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.RationalSequence) :=
  propLogic2LID34P6SCUI _ _ factJJDSSCSNEVS7 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-scattered» (X := (TopologyByExample.RationalSequence)))
private theorem factQONBBEDA3U7E : ¬(TopologyByExample.ContainsBetaNat (spJ4KYPUCYA7SJ)) :=
  propLogicFMFBO3QBI4TO _ _ factEMAMKIZKL5A6 («conditional_rule.one-point-compactification-contains-beta-nat-reflects» (X := (TopologyByExample.RationalSequence)))
private theorem factPCEL2WPGLHSE : ¬(TopologyByExample.ContainsBetaNat (spSKKIF36WFXLK)) :=
  propLogicSDYYPOFVIXUN _ _ _ Shared00.factMGROI6TS6VYG factQONBBEDA3U7E («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (spJ4KYPUCYA7SJ)))
private theorem factRKBJRMG3S2GY : ¬(PerfectlyNormalSpace (spSKKIF36WFXLK)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factGGAFOKVAVQ36 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (spJ4KYPUCYA7SJ)))
private theorem factQMRVZUKQZG4M : ¬(TopologyByExample.HereditarilyParacompactSpace (spSKKIF36WFXLK)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factT4RNSPEEPU7F («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (spJ4KYPUCYA7SJ)))
private theorem factX24HUS7AQ3EM : TopologicalSpace.SeparableSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instSeparableSpace
private theorem factVLDLTORKW6FX : ∃ s : Set TopologyByExample.RationalSequence, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RationalSequence.exists_closed_discrete_continuum_le
private theorem factUODPFGXCVTAR : ¬(NormalSpace TopologyByExample.RationalSequence) :=
  propLogicMCO6OSH4VP54 _ _ _ factX24HUS7AQ3EM factVLDLTORKW6FX (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.RationalSequence)) (h2 := h2))
private theorem factREVVUPPF2BUM : ¬(CompletelyNormalSpace (spJ4KYPUCYA7SJ)) :=
  propLogicFMFBO3QBI4TO _ _ factUODPFGXCVTAR («conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.RationalSequence)))
private theorem factAOBC3X42TET3 : ¬(CompletelyNormalSpace (spSKKIF36WFXLK)) :=
  propLogicEORSNBC7IGRK _ _ _ factREVVUPPF2BUM («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (spJ4KYPUCYA7SJ)))
private theorem factUKHFNKVS4UN6 : ¬(TopologyByExample.HereditarilySeparableSpace (spSKKIF36WFXLK)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factJU4JHWOSARPQ («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (spJ4KYPUCYA7SJ)))
private theorem factFL7ND5NHGCOP : TopologyByExample.ScatteredSpace (spJ4KYPUCYA7SJ) :=
  propLogicKYWSBY647C7G _ _ factJJDSSCSNEVS7 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.RationalSequence)))
private theorem factE5I2VHK2FJ2O : TopologyByExample.ScatteredSpace (spSKKIF36WFXLK) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factFI3U2AZJSOAV factFL7ND5NHGCOP («conditional_rule.sum-scattered» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (spJ4KYPUCYA7SJ)))
private theorem factK4I5IZFJDXWA : T2Space TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instT2Space
private theorem factJX6WL6GL3M26 : TotallySeparatedSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instTotallySeparatedSpace
private theorem factQHJTCVCPLELB : TotallyDisconnectedSpace TopologyByExample.RationalSequence :=
  propLogicOVQ5B3QYRHE2 _ _ factJX6WL6GL3M26 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RationalSequence)))
private theorem factJP3CNSI7QPDH : WeaklyLocallyCompactSpace TopologyByExample.RationalSequence := inferInstance
private theorem factESEJOVPUKAFP : ZeroDimensionalSpace TopologyByExample.RationalSequence :=
  propLogicQKUOGBVUO4YN _ _ _ _ factK4I5IZFJDXWA factQHJTCVCPLELB factJP3CNSI7QPDH (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.RationalSequence)))
private theorem fact24P3CFB27KDY : ZeroDimensionalSpace (spJ4KYPUCYA7SJ) :=
  propLogicVSDGXN4GWEPC _ _ _ factESEJOVPUKAFP factJP3CNSI7QPDH («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.RationalSequence)))
private theorem factUHQM6IXTVYTY : ZeroDimensionalSpace (spSKKIF36WFXLK) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factX5YXNEM6WMTG fact24P3CFB27KDY («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (spJ4KYPUCYA7SJ)))
private theorem factBY6X7JIQ5OKW : ¬(ExtremallyDisconnected (spSKKIF36WFXLK)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact3QPC7TSPPBCH («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (spJ4KYPUCYA7SJ)))
private theorem factIJZUXTXI6ZR3 : ¬(TopologyByExample.FSpace (spSKKIF36WFXLK)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factXQ2PFDZYLPOO («conditional_rule.sum-f-space» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (spJ4KYPUCYA7SJ)))
private theorem factSSERX6OJ3MDK : CompactSpace (spJ4KYPUCYA7SJ) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.RationalSequence)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factBO27ON2A4VRX : ¬(∃ o : LinearOrder (spJ4KYPUCYA7SJ), @OrderTopology (spJ4KYPUCYA7SJ) _ o.toPreorder) := by
  have h397 : (∃ o : LinearOrder (spJ4KYPUCYA7SJ), @OrderTopology (spJ4KYPUCYA7SJ) _ o.toPreorder) → (CompletelyNormalSpace (spJ4KYPUCYA7SJ)) := by
    clear * -
    let X : Type _ := spJ4KYPUCYA7SJ
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (spJ4KYPUCYA7SJ))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (spJ4KYPUCYA7SJ))
  have h396 : ¬(∃ o : LinearOrder (spJ4KYPUCYA7SJ), @OrderTopology (spJ4KYPUCYA7SJ) _ o.toPreorder) := propLogicBTI3WTX5LYSO (CompletelyNormalSpace (spJ4KYPUCYA7SJ)) (∃ o : LinearOrder (spJ4KYPUCYA7SJ), @OrderTopology (spJ4KYPUCYA7SJ) _ o.toPreorder) factREVVUPPF2BUM h397
  exact h396
private theorem factSLQFHJZ65EUH : ¬(∃ o : LinearOrder (spSKKIF36WFXLK), @OrderTopology (spSKKIF36WFXLK) _ o.toPreorder) :=
  propLogicWLSQJ2RNPE6Z _ _ _ _ _ Shared00.factNDQ53TSBUXHU factSSERX6OJ3MDK factBO27ON2A4VRX («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (spJ4KYPUCYA7SJ)))
private theorem factLRWEPVJ6OJNT : ¬(TopologyByExample.DyadicSpace (spSKKIF36WFXLK)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factB5E6FHQN75WR («conditional_rule.sum-dyadic» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (spJ4KYPUCYA7SJ)))
private theorem factE3MLEOTKO6JR : ¬(TopologyByExample.EberleinCompactSpace (spSKKIF36WFXLK)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact4O4WRQWK5ECZ («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (spJ4KYPUCYA7SJ)))
private theorem factEY6RN3ZDKZWH : ¬(TopologyByExample.CorsonCompactSpace (spSKKIF36WFXLK)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factF7FJU3ZAUPIR («conditional_rule.sum-corson-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (spJ4KYPUCYA7SJ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionMHQDCFJ3W3J4 : Nonempty (spJ4KYPUCYA7SJ) := by
  have h407 : Nonempty (spJ4KYPUCYA7SJ) := inferInstance
  exact h407
private theorem factYMJWMVWSGGCT : ¬(PreconnectedSpace (spSKKIF36WFXLK)) :=
  have _h406 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := conditionYD467XQHQ3N7
  have _h408 : Nonempty (spJ4KYPUCYA7SJ) := conditionMHQDCFJ3W3J4
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (spJ4KYPUCYA7SJ)))
private theorem fact2XVJ2XMAAFD2 : CompactSpace (spSKKIF36WFXLK) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factNDQ53TSBUXHU factSSERX6OJ3MDK («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (spJ4KYPUCYA7SJ)))
private theorem factJFY2NLAP5A33 : T2Space (spJ4KYPUCYA7SJ) :=
  propLogicEKXBWKHCEO2D _ _ _ factK4I5IZFJDXWA factJP3CNSI7QPDH («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.RationalSequence)))
private theorem factQFUFGDIUW6F6 : T2Space (spSKKIF36WFXLK) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factCFKXWTVWWK5X factJFY2NLAP5A33 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (spJ4KYPUCYA7SJ)))
private theorem fact4UK5TDOREFSD : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.RationalSequence) := TopologyByExample.RationalSequence.not_pseudocompactSpace
private theorem factRA2LHXFSGCDC : ¬(TopologyByExample.CountableEndomorphisms TopologyByExample.RationalSequence) :=
  propLogicHSOW4744KAQM _ _ fact4UK5TDOREFSD (fun _ ↦ «conditional_rule.countable-endomorphisms-implies-pseudocompact» (X := (TopologyByExample.RationalSequence)))
private theorem factOCYNBQ5UHLMZ : ¬(Finite TopologyByExample.RationalSequence) :=
  propLogicBTI3WTX5LYSO _ _ factRA2LHXFSGCDC (fun _ ↦ «conditional_rule.finite-implies-countable-endomorphisms» (X := (TopologyByExample.RationalSequence)))
private theorem factWMI7C356I6RP : ¬(Finite (spJ4KYPUCYA7SJ)) :=
  propLogic65OWCPMFE6TS _ _ factOCYNBQ5UHLMZ («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.RationalSequence)))
private theorem fact7GJCQ3HSD7BM : Cardinal.mk TopologyByExample.RationalSequence = Cardinal.continuum := TopologyByExample.CoordinateCardinalities.rationalSequence
private theorem factWDCZ733LANAF : ¬(Cardinal.mk TopologyByExample.RationalSequence < Cardinal.continuum) :=
  propLogic5WFBFOOQH3TN _ _ fact7GJCQ3HSD7BM (fun h1 ↦ «conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := (TopologyByExample.RationalSequence)) (h1 := h1))
private theorem factMQYNUZ3FBYFK : ¬(Countable TopologyByExample.RationalSequence) :=
  propLogicBTI3WTX5LYSO _ _ factWDCZ733LANAF (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.RationalSequence)))
private theorem factOWI63LXWWKID : ¬(Countable (spJ4KYPUCYA7SJ)) :=
  propLogic65OWCPMFE6TS _ _ factMQYNUZ3FBYFK («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.RationalSequence)))
private theorem factD22W3FXBYPSS : Cardinal.mk TopologyByExample.RationalSequence ≤ Cardinal.continuum :=
  propLogicOVQ5B3QYRHE2 _ _ fact7GJCQ3HSD7BM (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.RationalSequence)) (h1 := h1))
private theorem factGTJAR3KXT3VN : Cardinal.mk (spJ4KYPUCYA7SJ) ≤ Cardinal.continuum :=
  propLogicKYWSBY647C7G _ _ factD22W3FXBYPSS («conditional_rule.one-point-compactification-cardinality-at-most-c» (X := (TopologyByExample.RationalSequence)))
private theorem factVXOP4IWAGQ5R : RegularSpace TopologyByExample.RationalSequence :=
  propLogicNA4FZDH3CX7X _ _ _ factK4I5IZFJDXWA factJP3CNSI7QPDH (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.RationalSequence)))
private theorem factUBIARJWVSQ4Z : TopologyByExample.WeightAtMostContinuum TopologyByExample.RationalSequence :=
  propLogicIRMZMUXRMMDI _ _ _ factX24HUS7AQ3EM factVXOP4IWAGQ5R (fun _ _ ↦ «conditional_rule.separable-regular-implies-weight-at-most-c» (X := (TopologyByExample.RationalSequence)))
private theorem fact4XXBESVIXLEP : TopologyByExample.WeightAtMostContinuum (spJ4KYPUCYA7SJ) :=
  propLogicS44743EOISYS _ _ _ _ factJP3CNSI7QPDH factK4I5IZFJDXWA factUBIARJWVSQ4Z («conditional_rule.one-point-compactification-weight-at-most-c» (X := (TopologyByExample.RationalSequence)))
private theorem factJ5KKRQYMBUVX : ¬(FirstCountableTopology (spJ4KYPUCYA7SJ)) := TopologyByExample.RationalSequence.not_firstCountableTopology_onePoint
private theorem factDRUX7CJ6QQKO : ¬(TopologicalSpace.MetrizableSpace (spJ4KYPUCYA7SJ)) :=
  propLogicBTI3WTX5LYSO _ _ factJ5KKRQYMBUVX (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (spJ4KYPUCYA7SJ)))
private theorem factYAUB26GA7XYU : TopologicalSpace.SeparableSpace (spJ4KYPUCYA7SJ) :=
  propLogicKYWSBY647C7G _ _ factX24HUS7AQ3EM («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.RationalSequence)))
private theorem factLKAHVYDMVQZ7 : ∀ S : Set (Set TopologyByExample.RationalSequence), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogicOVQ5B3QYRHE2 _ _ factX24HUS7AQ3EM (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.RationalSequence)))
private theorem fact3DVDV2XQHVI2 : ∀ S : Set (Set (spJ4KYPUCYA7SJ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogicKYWSBY647C7G _ _ factLKAHVYDMVQZ7 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.RationalSequence)))
private theorem fact47BWTCDC3JVG : SequentialSpace (spJ4KYPUCYA7SJ) :=
  propLogic2ONNXVYZFURY _ _ factXZIP5LACEELL (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (spJ4KYPUCYA7SJ)))
private theorem factBSOQ5PSKCMYZ : TopologyByExample.CountablyTightSpace (spJ4KYPUCYA7SJ) :=
  propLogicOVQ5B3QYRHE2 _ _ fact47BWTCDC3JVG (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (spJ4KYPUCYA7SJ)))
private theorem factEXEWGJURYJF6 : FirstCountableTopology TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instFirstCountableTopology
private theorem factKT3EIQ74O6CV : TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.RationalSequence :=
  propLogicNA4FZDH3CX7X _ _ _ factVXOP4IWAGQ5R factJP3CNSI7QPDH (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-relatively-compact» (X := (TopologyByExample.RationalSequence)))
private theorem factE7RGF7NR27WT : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RationalSequence) :=
  propLogicMCO6OSH4VP54 _ _ _ factX24HUS7AQ3EM factVLDLTORKW6FX (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-countably-paracompact» (X := (TopologyByExample.RationalSequence)) (h2 := h2))
private theorem factTAJWM56BNCRR : ¬(AlexandrovDiscrete TopologyByExample.RationalSequence) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factKT3EIQ74O6CV factE7RGF7NR27WT (fun _ _ ↦ «conditional_rule.alexandrov-locally-relatively-compact-implies-countably-paracompact» (X := (TopologyByExample.RationalSequence)))
private theorem fact3R4P5FCLX3TK : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.RationalSequence :=
  propLogicOW3YLCBCYJKC _ _ _ factEXEWGJURYJF6 factTAJWM56BNCRR (fun _ h2 ↦ «conditional_rule.first-countable-not-has-nontrivial-convergent-sequence-implies-alexandrov» (X := (TopologyByExample.RationalSequence)) (h2 := h2))
private theorem factHTIROTIGWGVK : TopologyByExample.HasNontrivialConvergentSequence (spJ4KYPUCYA7SJ) :=
  propLogicOVQ5B3QYRHE2 _ _ fact3R4P5FCLX3TK (fun _ ↦ «conditional_rule.one-point-compactification-has-nontrivial-convergent-sequence» (X := (TopologyByExample.RationalSequence)))
private theorem factVCMH3QCLFNMM : ¬(PerfectlyNormalSpace TopologyByExample.RationalSequence) :=
  propLogicBTI3WTX5LYSO _ _ factE7RGF7NR27WT (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.RationalSequence)))
private theorem factMAHYXANRX2RM : ¬(PerfectlyNormalSpace (spJ4KYPUCYA7SJ)) :=
  propLogicFMFBO3QBI4TO _ _ factVCMH3QCLFNMM («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.RationalSequence)))
private theorem factWIXP7OG43WDY : ¬(ParacompactSpace TopologyByExample.RationalSequence) :=
  propLogicBTI3WTX5LYSO _ _ factE7RGF7NR27WT (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.RationalSequence)))
private theorem factDPQTADKK3JXN : ¬(TopologyByExample.HereditarilyParacompactSpace (spJ4KYPUCYA7SJ)) :=
  propLogicFMFBO3QBI4TO _ _ factWIXP7OG43WDY («conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.RationalSequence)))
private theorem factTIFHNWQ6S33I : ¬(TopologyByExample.HereditarilySeparableSpace (spJ4KYPUCYA7SJ)) := TopologyByExample.rationalSequenceCompactification_not_hereditarilySeparable
private theorem factGBKG32SDY7PJ : FrechetUrysohnSpace TopologyByExample.RationalSequence :=
  propLogic2ONNXVYZFURY _ _ factEXEWGJURYJF6 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.RationalSequence)))
private theorem factGV4B27RR47LF : ¬(TopologyByExample.FullyT4Space TopologyByExample.RationalSequence) :=
  propLogicHSOW4744KAQM _ _ factUODPFGXCVTAR (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (TopologyByExample.RationalSequence)))
private theorem fact5NQNKJ74ACBK : ¬(DiscreteTopology TopologyByExample.RationalSequence) :=
  propLogicHSOW4744KAQM _ _ factGV4B27RR47LF (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.RationalSequence)))
private theorem fact7Y5VKJCONZKJ : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.RationalSequence) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factGBKG32SDY7PJ fact5NQNKJ74ACBK (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.RationalSequence)))
private theorem factD5OIU7Y4DIVX : ¬(ExtremallyDisconnected TopologyByExample.RationalSequence) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factK4I5IZFJDXWA fact7Y5VKJCONZKJ (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.RationalSequence)))
private theorem factAHYGEIOYRM6E : ¬(ExtremallyDisconnected (spJ4KYPUCYA7SJ)) :=
  propLogicFMFBO3QBI4TO _ _ factD5OIU7Y4DIVX («conditional_rule.one-point-compactification-extremally-disconnected» (X := (TopologyByExample.RationalSequence)))
private theorem factXROLTHJU5AE2 : CompletelyRegularSpace (spJ4KYPUCYA7SJ) :=
  propLogicXNMFIWURJSDA _ _ _ _ factK4I5IZFJDXWA factJP3CNSI7QPDH («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.RationalSequence)))
private theorem factGNBHUTDXXL6H : ¬(TopologyByExample.FSpace (spJ4KYPUCYA7SJ)) :=
  propLogicHCJW77YT22FH _ _ _ _ factXROLTHJU5AE2 fact3DVDV2XQHVI2 factAHYGEIOYRM6E (fun _ _ h3 ↦ «conditional_rule.completely-regular-f-space-ccc-implies-extremally-disconnected» (X := (spJ4KYPUCYA7SJ)) (h3 := h3))
private theorem factPTT5UTJDJJKM : ¬(TopologyByExample.DyadicSpace (spJ4KYPUCYA7SJ)) :=
  propLogic4UB2S7LKD7V7 _ _ _ factFL7ND5NHGCOP factOWI63LXWWKID (fun _ _ ↦ «conditional_rule.dyadic-scattered-implies-countable» (X := (spJ4KYPUCYA7SJ)))
private theorem factVTY3UFGESGTH : ¬(TopologyByExample.EberleinCompactSpace (spJ4KYPUCYA7SJ)) :=
  propLogicYBXLQPAK6EFF _ _ _ fact3DVDV2XQHVI2 factDRUX7CJ6QQKO (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (spJ4KYPUCYA7SJ)) (h2 := h2))
private theorem factU4NFOSJJWL64 : ¬(TopologyByExample.CorsonCompactSpace (spJ4KYPUCYA7SJ)) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factYAUB26GA7XYU factDRUX7CJ6QQKO (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (spJ4KYPUCYA7SJ)))
private theorem factBXEGVK2JJDIV : T1Space TopologyByExample.RationalSequence :=
  propLogicOVQ5B3QYRHE2 _ _ factK4I5IZFJDXWA (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RationalSequence)))
private theorem factC7KR77TKUIPC : T1Space (spJ4KYPUCYA7SJ) :=
  propLogicKYWSBY647C7G _ _ factBXEGVK2JJDIV («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.RationalSequence)))
private theorem factZMTOQAJMJDZP : TotallyDisconnectedSpace (spJ4KYPUCYA7SJ) :=
  propLogicVXPYTCAQVOBL _ _ _ factFL7ND5NHGCOP factC7KR77TKUIPC (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (spJ4KYPUCYA7SJ)))
private theorem factN7FHCUNKXJHM : ¬(CountablyCompactSpace TopologyByExample.RationalSequence) :=
  propLogicHSOW4744KAQM _ _ fact4UK5TDOREFSD (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.RationalSequence)))
private theorem factX4C55QGKWNMG : ¬(CompactSpace TopologyByExample.RationalSequence) :=
  propLogicHSOW4744KAQM _ _ factN7FHCUNKXJHM (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.RationalSequence)))
private theorem factIU6RJ44KQPBW : ¬(DiscreteTopology (spJ4KYPUCYA7SJ)) :=
  propLogicAHLBXSEGHYIE _ _ factX4C55QGKWNMG («conditional_rule.one-point-compactification-not-discrete» (X := (TopologyByExample.RationalSequence)))
private theorem fact7XZ2S2R6425T : ¬(PreconnectedSpace (spJ4KYPUCYA7SJ)) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factZMTOQAJMJDZP factIU6RJ44KQPBW (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (spJ4KYPUCYA7SJ)))
private theorem factWOANP7D3MJNA : ¬(Finite (spN3FCT5KPRBRF)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factZIAOTL3BEJVR («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (spNL3QBAYVV5WQ)))
private theorem factZ7P6VFMSRMKI : ¬(Countable (spN3FCT5KPRBRF)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factI4CIH7HY653J («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := (spNL3QBAYVV5WQ)))
private theorem factYEVUQCZ7F4DD : Cardinal.mk (spN3FCT5KPRBRF) ≤ Cardinal.continuum :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factZAWA42PZE7XQ factBKBYA63MSWKG («conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (spNL3QBAYVV5WQ)))
private theorem factURV5WZXBFF7C : TopologyByExample.WeightAtMostContinuum (spN3FCT5KPRBRF) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact4QQPIY6UIRTA fact44QPJBJF2OCE («conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (spNL3QBAYVV5WQ)))
private theorem factK52LCFDBJB5Y : ¬(TopologicalSpace.MetrizableSpace (spN3FCT5KPRBRF)) :=
  propLogicEORSNBC7IGRK _ _ _ factU5FMA6S4SLWL («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (spNL3QBAYVV5WQ)))
private theorem factWSSDNVZCWBHP : ¬(TopologicalSpace.SeparableSpace (spN3FCT5KPRBRF)) :=
  propLogicEORSNBC7IGRK _ _ _ factD2BIZNJ6MR2L («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (spNL3QBAYVV5WQ)))
private theorem factZOLO4UGWLTMF : ¬(∀ S : Set (Set (spN3FCT5KPRBRF)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogicEORSNBC7IGRK _ _ _ factX3VK56CNMPEQ («conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (spNL3QBAYVV5WQ)))
private theorem factFJPH7ZDY7DM7 : ¬(FirstCountableTopology (spN3FCT5KPRBRF)) :=
  propLogicEORSNBC7IGRK _ _ _ factPPS7SH5E7QP6 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (spNL3QBAYVV5WQ)))
private theorem factBPTPANBM2XKX : ¬(FrechetUrysohnSpace (spN3FCT5KPRBRF)) :=
  propLogicEORSNBC7IGRK _ _ _ factAZFFHJTEB74O («conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (spNL3QBAYVV5WQ)))
private theorem fact5DUI2EBVP2EP : ¬(SequentialSpace (spN3FCT5KPRBRF)) :=
  propLogicEORSNBC7IGRK _ _ _ factRQ6XBGKZAX2F («conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (spNL3QBAYVV5WQ)))
private theorem fact64AUCGT3ZOXO : ¬(TopologyByExample.CountablyTightSpace (spN3FCT5KPRBRF)) :=
  propLogicEORSNBC7IGRK _ _ _ factMHZCYKVPLHJZ («conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (spNL3QBAYVV5WQ)))
private theorem fact66RWEQRGPN4B : TopologyByExample.RadialSpace (spN3FCT5KPRBRF) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factGHDVPNCEIFKI factNPZ4T6MYK2TT («conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (spNL3QBAYVV5WQ)))
private theorem factS7QGYLH6BKI6 : SeqCompactSpace (spN3FCT5KPRBRF) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factFMHGCWFU3HG5 factXU3SNOZNGWYC («conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (spNL3QBAYVV5WQ)))
private theorem factWSMVLXCDRVEU : TopologyByExample.HasNontrivialConvergentSequence (spN3FCT5KPRBRF) :=
  propLogic6MSAPPXFRMD7 _ _ _ Shared00.factGPIYWK2LOKOY («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (spNL3QBAYVV5WQ)))
private theorem factF4OY75KOE7NO : ¬(TopologyByExample.ContainsBetaNat (spN3FCT5KPRBRF)) :=
  propLogicSDYYPOFVIXUN _ _ _ Shared00.factEREFWQ6V76DC factWLK2R5BRI4BD («conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (spNL3QBAYVV5WQ)))
private theorem fact3MD6XRECGPIH : ¬(PerfectlyNormalSpace (spN3FCT5KPRBRF)) :=
  propLogicEORSNBC7IGRK _ _ _ factKICJK23ZT6GI («conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (spNL3QBAYVV5WQ)))
private theorem factWJG3DLHZYKJW : ¬(TopologyByExample.HereditarilyParacompactSpace (spN3FCT5KPRBRF)) :=
  propLogicEORSNBC7IGRK _ _ _ factU5DFB7NCQAB6 («conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (spNL3QBAYVV5WQ)))
private theorem factPJUZBHX4YL3G : CompletelyNormalSpace (spN3FCT5KPRBRF) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factKSLWHEGVZ7VW factOD362PPKWRPU («conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (spNL3QBAYVV5WQ)))
private theorem factFRQ6TEE43QD7 : ¬(TopologyByExample.HereditarilySeparableSpace (spN3FCT5KPRBRF)) :=
  propLogicEORSNBC7IGRK _ _ _ factMMGTMLHELXEZ («conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (spNL3QBAYVV5WQ)))
private theorem factNMKWATJ6EPV7 : ¬(TopologyByExample.ScatteredSpace (spN3FCT5KPRBRF)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factNNXT7O6VL4F6 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (spNL3QBAYVV5WQ)))
private theorem fact4QPHOPXZCTOP : ¬(ZeroDimensionalSpace (spN3FCT5KPRBRF)) :=
  propLogicEORSNBC7IGRK _ _ _ factTJ7QUCND6UEA («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (spNL3QBAYVV5WQ)))
private theorem fact5A2FOA2GFGLT : ¬(ExtremallyDisconnected (spN3FCT5KPRBRF)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factYROHH5PF4ZNI («conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (spNL3QBAYVV5WQ)))
private theorem factZRACJ667JTT7 : ¬(TopologyByExample.FSpace (spN3FCT5KPRBRF)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact6JGW7JXF7SEC («conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (spNL3QBAYVV5WQ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factBGTOCT2VWAXX : ∃ o : LinearOrder (spN3FCT5KPRBRF), @OrderTopology (spN3FCT5KPRBRF) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h551 : (((CompactSpace (ℕ → Bool)) → (CompactSpace (spNL3QBAYVV5WQ)) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder (spNL3QBAYVV5WQ), @OrderTopology (spNL3QBAYVV5WQ) _ o.toPreorder) → (∃ o : LinearOrder (spN3FCT5KPRBRF), @OrderTopology (spN3FCT5KPRBRF) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (spNL3QBAYVV5WQ)) → (∃ o : LinearOrder (spN3FCT5KPRBRF), @OrderTopology (spN3FCT5KPRBRF) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (spNL3QBAYVV5WQ)) → (∃ o : LinearOrder (spN3FCT5KPRBRF), @OrderTopology (spN3FCT5KPRBRF) _ o.toPreorder) → (∃ o : LinearOrder (spNL3QBAYVV5WQ), @OrderTopology (spNL3QBAYVV5WQ) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℕ → Bool
      let Y : Type _ := spNL3QBAYVV5WQ
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace (ℕ → Bool)) → (CompactSpace (spNL3QBAYVV5WQ)) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder (spNL3QBAYVV5WQ), @OrderTopology (spNL3QBAYVV5WQ) _ o.toPreorder) → (∃ o : LinearOrder (spN3FCT5KPRBRF), @OrderTopology (spN3FCT5KPRBRF) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (spNL3QBAYVV5WQ)) → (∃ o : LinearOrder (spN3FCT5KPRBRF), @OrderTopology (spN3FCT5KPRBRF) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (spNL3QBAYVV5WQ)) → (∃ o : LinearOrder (spN3FCT5KPRBRF), @OrderTopology (spN3FCT5KPRBRF) _ o.toPreorder) → (∃ o : LinearOrder (spNL3QBAYVV5WQ), @OrderTopology (spNL3QBAYVV5WQ) _ o.toPreorder)))
    have h550 : ∃ o : LinearOrder (spN3FCT5KPRBRF), @OrderTopology (spN3FCT5KPRBRF) _ o.toPreorder := propLogicMARAV6SXHC4R (CompactSpace (spNL3QBAYVV5WQ)) (CompactSpace (ℕ → Bool)) (∃ o : LinearOrder (spN3FCT5KPRBRF), @OrderTopology (spN3FCT5KPRBRF) _ o.toPreorder) (∃ o : LinearOrder (spNL3QBAYVV5WQ), @OrderTopology (spNL3QBAYVV5WQ) _ o.toPreorder) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) Shared00.factD66FVHDWD7OV factVW7XIE3LPWRE Shared00.fact5RWTF7NYENFW factF3WLFJANZYSB h551
    exact h550
private theorem factMVQYITNVTWWJ : ¬(TopologyByExample.DyadicSpace (spN3FCT5KPRBRF)) :=
  propLogicEORSNBC7IGRK _ _ _ factIFJB6KZQ2AYE («conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (spNL3QBAYVV5WQ)))
private theorem factHN5KBP4RCECS : ¬(TopologyByExample.EberleinCompactSpace (spN3FCT5KPRBRF)) :=
  propLogicEORSNBC7IGRK _ _ _ factK2XO3YKULGUS («conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (spNL3QBAYVV5WQ)))
private theorem factBTMMGPGFV6PP : ¬(TopologyByExample.CorsonCompactSpace (spN3FCT5KPRBRF)) :=
  propLogicEORSNBC7IGRK _ _ _ fact7NWLE6FUARSN («conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (spNL3QBAYVV5WQ)))
private theorem factEABCSPUAGRJW : ¬(PreconnectedSpace (spN3FCT5KPRBRF)) :=
  have _h559 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h560 : Nonempty (spNL3QBAYVV5WQ) := conditionZOPIUTNM3S56
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (spNL3QBAYVV5WQ)))
private theorem factWT6JBQKYT43I : CompactSpace (spN3FCT5KPRBRF) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factD66FVHDWD7OV factVW7XIE3LPWRE («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (spNL3QBAYVV5WQ)))
private theorem factYLYKTYJ7QA62 : T2Space (spN3FCT5KPRBRF) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factE6LKLEVN3DST factTIF52HH2IJH4 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (spNL3QBAYVV5WQ)))
private theorem factSLQQFVXTCOAJ : ¬(Finite (spTA4ZUMNLPGQB)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factZIAOTL3BEJVR («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factHSEGQJAAB3EA : ¬(Countable (spTA4ZUMNLPGQB)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factI4CIH7HY653J («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factIWD7RMEQLDT5 : ¬(Cardinal.mk (spTA4ZUMNLPGQB) ≤ Cardinal.continuum) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factWC3BLUILH223 («conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factN2VXNDOF2XRI : ¬(TopologyByExample.WeightAtMostContinuum (spTA4ZUMNLPGQB)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factUCP4KUT76PMN («conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factWHUHIX7BTSPD : ¬(TopologicalSpace.MetrizableSpace (spTA4ZUMNLPGQB)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factGW3PWAKDWMXW («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factQE6OSMSJOSDL : ¬(TopologicalSpace.SeparableSpace (spTA4ZUMNLPGQB)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factQCXVDIWNNY3G («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact3PNJKJWIVFH5 : ¬(∀ S : Set (Set (spTA4ZUMNLPGQB)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact5CRK32YYBDWA («conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factCMQ5N4U57DQS : ¬(FirstCountableTopology (spTA4ZUMNLPGQB)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact7DDDC6CMZVUL («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact6QGMLPGUJ2Z4 : ¬(FrechetUrysohnSpace (spTA4ZUMNLPGQB)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factZ4U6367FUL5I («conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factI45YEB4D6EVH : ¬(SequentialSpace (spTA4ZUMNLPGQB)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factRFCCHNRIFVT5 («conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factXBX42R2DGOMD : ¬(TopologyByExample.CountablyTightSpace (spTA4ZUMNLPGQB)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factPEEJ4AJ35MHI («conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factEZCHP5B2T2AF : TopologyByExample.RadialSpace (spTA4ZUMNLPGQB) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factGHDVPNCEIFKI Shared00.factUV3DJFL5DEQC («conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factNME7T7N2BX6F : SeqCompactSpace (spTA4ZUMNLPGQB) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factFMHGCWFU3HG5 Shared00.fact2PASNVZOFM5D («conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factTIVZG4WZHDVH : TopologyByExample.HasNontrivialConvergentSequence (spTA4ZUMNLPGQB) :=
  propLogic6MSAPPXFRMD7 _ _ _ Shared00.factGPIYWK2LOKOY («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factDEQ7AY7GXZE5 : ¬(TopologyByExample.ContainsBetaNat (spTA4ZUMNLPGQB)) :=
  propLogicSDYYPOFVIXUN _ _ _ Shared00.factEREFWQ6V76DC Shared00.factMGROI6TS6VYG («conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factR443BEOMSSQW : ¬(PerfectlyNormalSpace (spTA4ZUMNLPGQB)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factGGAFOKVAVQ36 («conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact6GWEUAUN7FGK : ¬(TopologyByExample.HereditarilyParacompactSpace (spTA4ZUMNLPGQB)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factT4RNSPEEPU7F («conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factPOVER57K7BTA : CompletelyNormalSpace (spTA4ZUMNLPGQB) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factKSLWHEGVZ7VW Shared00.fact3R37JMNHRGKU («conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factA52K6Y5KDF6V : ¬(TopologyByExample.HereditarilySeparableSpace (spTA4ZUMNLPGQB)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factJU4JHWOSARPQ («conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact4CU6FWBGD4XI : ¬(TopologyByExample.ScatteredSpace (spTA4ZUMNLPGQB)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factNNXT7O6VL4F6 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factY7EZQQ4V3EVC : ZeroDimensionalSpace (spTA4ZUMNLPGQB) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factGEQMZFXENIYF Shared00.factX5YXNEM6WMTG («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factYDA252SOSGGJ : ¬(ExtremallyDisconnected (spTA4ZUMNLPGQB)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factYROHH5PF4ZNI («conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factG5C27IOCEC4M : ¬(TopologyByExample.FSpace (spTA4ZUMNLPGQB)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact6JGW7JXF7SEC («conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factESSRIWNRWMUK : ∃ o : LinearOrder (spTA4ZUMNLPGQB), @OrderTopology (spTA4ZUMNLPGQB) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h613 : (((CompactSpace (ℕ → Bool)) → (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (∃ o : LinearOrder (spTA4ZUMNLPGQB), @OrderTopology (spTA4ZUMNLPGQB) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (∃ o : LinearOrder (spTA4ZUMNLPGQB), @OrderTopology (spTA4ZUMNLPGQB) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (∃ o : LinearOrder (spTA4ZUMNLPGQB), @OrderTopology (spTA4ZUMNLPGQB) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℕ → Bool
      let Y : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace (ℕ → Bool)) → (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (∃ o : LinearOrder (spTA4ZUMNLPGQB), @OrderTopology (spTA4ZUMNLPGQB) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (∃ o : LinearOrder (spTA4ZUMNLPGQB), @OrderTopology (spTA4ZUMNLPGQB) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (∃ o : LinearOrder (spTA4ZUMNLPGQB), @OrderTopology (spTA4ZUMNLPGQB) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder)))
    have h612 : ∃ o : LinearOrder (spTA4ZUMNLPGQB), @OrderTopology (spTA4ZUMNLPGQB) _ o.toPreorder := propLogicMARAV6SXHC4R (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (CompactSpace (ℕ → Bool)) (∃ o : LinearOrder (spTA4ZUMNLPGQB), @OrderTopology (spTA4ZUMNLPGQB) _ o.toPreorder) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) Shared00.factD66FVHDWD7OV Shared00.factNDQ53TSBUXHU Shared00.fact5RWTF7NYENFW Shared00.fact6HUXWP45RCCZ h613
    exact h612
private theorem factGRV3SBNWR53A : ¬(TopologyByExample.DyadicSpace (spTA4ZUMNLPGQB)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factB5E6FHQN75WR («conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factPJN3LKP6PPJW : ¬(TopologyByExample.EberleinCompactSpace (spTA4ZUMNLPGQB)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact4O4WRQWK5ECZ («conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factXOCCQ5DWPWAB : ¬(TopologyByExample.CorsonCompactSpace (spTA4ZUMNLPGQB)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factF7FJU3ZAUPIR («conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factX76SC4NDG56W : ¬(PreconnectedSpace (spTA4ZUMNLPGQB)) :=
  have _h621 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h622 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := conditionYD467XQHQ3N7
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factHVFF4VJMCMVU : CompactSpace (spTA4ZUMNLPGQB) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factD66FVHDWD7OV Shared00.factNDQ53TSBUXHU («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factLYH2W5DG4FG7 : T2Space (spTA4ZUMNLPGQB) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factE6LKLEVN3DST Shared00.factCFKXWTVWWK5X («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionLZMBMHKXBKZA : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := by
  have h630 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  exact h630
private theorem factNSBH5XWE2VYQ : ¬(Finite (spJAKXAX2J23XG)) :=
  have _h629 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h631 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := conditionLZMBMHKXBKZA
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factJETZUMMSPDJB («conditional_rule.product-finite» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factA4J5FSSLBORX : ¬(Countable (spJAKXAX2J23XG)) :=
  have _h634 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h635 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := conditionLZMBMHKXBKZA
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact2PKR7OFCGQRC («conditional_rule.product-countable» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factVAF2UEXEJRYL : Cardinal.mk (spJAKXAX2J23XG) ≤ Cardinal.continuum :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.fact4OMJWGQB52JK Shared00.factCYVZILQG7AEW (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) (h1 := h1) (h2 := h2))
private theorem factMFS6D7W4AFS2 : TopologyByExample.WeightAtMostContinuum (spJAKXAX2J23XG) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factUKNK7ELM27IC Shared00.factPUKIBX7QNL2U (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factSZKR2EYPUJVV : ¬(TopologicalSpace.MetrizableSpace (spJAKXAX2J23XG)) :=
  have _h642 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h643 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := conditionLZMBMHKXBKZA
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factVNQIBCC2NA5P («conditional_rule.product-metrizable» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact7EOWULJA5LTN : ¬(TopologicalSpace.SeparableSpace (spJAKXAX2J23XG)) :=
  have _h646 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicFMFBO3QBI4TO _ _ Shared00.factRJL4VBGKKJWQ («conditional_rule.product-separable-second-factor» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factURJGJLNDMUAI : ¬(∀ S : Set (Set (spJAKXAX2J23XG)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h649 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicFMFBO3QBI4TO _ _ Shared00.factJCHATGQTPS6J («conditional_rule.product-countable-chain-condition-second-factor» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factMTZVFUFY44LA : FirstCountableTopology (spJAKXAX2J23XG) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factKYHRFZJUFH7A Shared00.factFNNJWAXQC2Q2 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factNBBPJZA3OVTG : FrechetUrysohnSpace (spJAKXAX2J23XG) :=
  propLogic2ONNXVYZFURY _ _ factMTZVFUFY44LA (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (spJAKXAX2J23XG)))
private theorem factK2JCL73ZIF25 : SequentialSpace (spJAKXAX2J23XG) :=
  propLogic5NZIUHTSNP7B _ _ _ _ _ _ _ _ _ Shared00.factZDGZINGKFVX6 Shared00.factWAWTMTDH57HF Shared00.factKYHRFZJUFH7A Shared00.factQX44ME3CKP6Y («conditional_rule.product-sequential-compact-t2-first-countable» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factQXSFD6CTJTL6 : TopologyByExample.CountablyTightSpace (spJAKXAX2J23XG) :=
  propLogicQQKEV3KZTFF6 _ _ _ _ _ _ _ Shared00.factZDGZINGKFVX6 Shared00.factWAWTMTDH57HF Shared00.factBCSK4AP5S37X Shared00.fact33AEKCBGGCXX («conditional_rule.product-countable-tightness-compact-t2» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact7P63EIKRBXDP : TopologyByExample.RadialSpace (spJAKXAX2J23XG) :=
  propLogic2ONNXVYZFURY _ _ factNBBPJZA3OVTG (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (spJAKXAX2J23XG)))
private theorem fact6IPGTQMTUTMA : SeqCompactSpace (spJAKXAX2J23XG) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factYQ4BY4LAWPVG Shared00.factDI2RCENWXP75 (fun _ _ ↦ «conditional_rule.product-sequentially-compact.forward» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factWHDBTAJO7OQ7 : TopologyByExample.HasNontrivialConvergentSequence (spJAKXAX2J23XG) :=
  have _h664 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h665 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := conditionLZMBMHKXBKZA
  propLogicVQRFM6QVM4GF _ _ _ Shared00.factP4RYFTBNYFES («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factXUZEKSYIA3RV : ¬(TopologyByExample.ContainsBetaNat (spJAKXAX2J23XG)) :=
  propLogic2LID34P6SCUI _ _ factQXSFD6CTJTL6 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (spJAKXAX2J23XG)))
private theorem factV5NOIO4EGCME : ¬(PerfectlyNormalSpace (spJAKXAX2J23XG)) :=
  have _h670 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicFMFBO3QBI4TO _ _ Shared00.factH26SBHIV6C4Q («conditional_rule.product-perfectly-normal-second-factor» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factYTQLAFVXDKM7 : T2Space (spJAKXAX2J23XG) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factWAWTMTDH57HF Shared00.factE3BJSZGHRY5Y (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact7RDFY5LHHBSY : ¬(CompletelyNormalSpace (spJAKXAX2J23XG)) :=
  propLogic4KF7HVAP6TY3 _ _ _ _ _ _ _ _ _ Shared00.factH26SBHIV6C4Q Shared00.factOVXCWNN4WN4W Shared00.factKYHRFZJUFH7A Shared00.factUJDPTQDS4S74 («conditional_rule.product-first-countable-not-completely-normal» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact3UFS6UWBIW2Q : ¬(TopologyByExample.HereditarilyParacompactSpace (spJAKXAX2J23XG)) :=
  propLogic4UB2S7LKD7V7 _ _ _ factYTQLAFVXDKM7 fact7RDFY5LHHBSY (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (spJAKXAX2J23XG)))
private theorem factFP5UEGTT4CBN : ¬(TopologyByExample.HereditarilySeparableSpace (spJAKXAX2J23XG)) :=
  have _h679 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h680 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := conditionLZMBMHKXBKZA
  propLogicJTINVRQPEKBV _ _ _ Shared00.factCXX4A2CTGG75 («conditional_rule.product-hereditarily-separable-factors» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact5MFFWCS3SCW7 : ¬(TopologyByExample.ScatteredSpace (spJAKXAX2J23XG)) :=
  have _h683 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h684 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := conditionLZMBMHKXBKZA
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factS7TSYJ6LNJIU («conditional_rule.product-scattered» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factODG5Q2WCH27U : ¬(ZeroDimensionalSpace (spJAKXAX2J23XG)) :=
  have _h687 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h688 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := conditionLZMBMHKXBKZA
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factQXCBVKXH47MD («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factIZVHXTFYEDGS : ¬(ExtremallyDisconnected (spJAKXAX2J23XG)) :=
  have _h691 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := conditionLZMBMHKXBKZA
  propLogicFMFBO3QBI4TO _ _ Shared00.factPOWGB4AUKFSZ («conditional_rule.product-extremally-disconnected-first-factor» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factDTHZIMHQ2W42 : ¬(TopologyByExample.FSpace (spJAKXAX2J23XG)) :=
  have _h694 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h695 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := conditionLZMBMHKXBKZA
  propLogicNACS6WE5I6RT _ _ _ Shared00.factBJWUOZIXA3HI («conditional_rule.product-f-space-factors» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factPU5OJB2KX5FO : ¬(∃ o : LinearOrder (spJAKXAX2J23XG), @OrderTopology (spJAKXAX2J23XG) _ o.toPreorder) :=
  have _h698 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h699 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := conditionLZMBMHKXBKZA
  propLogicUDR2UYFCEUGC _ _ _ _ _ Shared00.factZDGZINGKFVX6 Shared00.factHX7DJF3KQS3K («conditional_rule.product-linearly-orderable-compact-factors» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factQDD7V6Z53FZM : ¬(TopologyByExample.DyadicSpace (spJAKXAX2J23XG)) :=
  have _h702 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h703 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := conditionLZMBMHKXBKZA
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact6NTU7QQ6BJCC («conditional_rule.product-dyadic» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact4QRO4OL6LV56 : ¬(TopologyByExample.EberleinCompactSpace (spJAKXAX2J23XG)) :=
  have _h706 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h707 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := conditionLZMBMHKXBKZA
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factTVZJ523JGDEX («conditional_rule.product-eberlein-compact» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factBBBWNFPN64MH : TopologyByExample.CorsonCompactSpace (spJAKXAX2J23XG) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factDGVY4QSE4H6D Shared00.factU6QFYDYQNJN7 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factTA6YMHDAC5HR : ¬(PreconnectedSpace (spJAKXAX2J23XG)) :=
  have _h712 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h713 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := conditionLZMBMHKXBKZA
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factFSLCPN4TRY3Q («conditional_rule.product-connected» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact7ZPZRKWDHHAM : CompactSpace (spJAKXAX2J23XG) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factZDGZINGKFVX6 Shared00.factGJW6IU2KCVDK (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factONIJAG4IHOEV : ¬(Finite (sp5UOLPHCOG7Z7)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factJETZUMMSPDJB («conditional_rule.sum-finite» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factGSQYG3UGIF4H : ¬(Countable (sp5UOLPHCOG7Z7)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact2PKR7OFCGQRC («conditional_rule.sum-countable» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factDCOBADKGAVZG : Cardinal.mk (sp5UOLPHCOG7Z7) ≤ Cardinal.continuum :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact4OMJWGQB52JK Shared00.factCYVZILQG7AEW («conditional_rule.sum-cardinality-at-most-c» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factYHSR3XBO63N2 : TopologyByExample.WeightAtMostContinuum (sp5UOLPHCOG7Z7) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factUKNK7ELM27IC Shared00.factPUKIBX7QNL2U («conditional_rule.sum-weight-at-most-c» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factXLH35UMU5HZP : ¬(TopologicalSpace.MetrizableSpace (sp5UOLPHCOG7Z7)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factVNQIBCC2NA5P («conditional_rule.sum-metrizable» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact3BS4EPWNKFSQ : ¬(TopologicalSpace.SeparableSpace (sp5UOLPHCOG7Z7)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factRJL4VBGKKJWQ («conditional_rule.sum-separable» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact2FOVIASXWC4Z : ¬(∀ S : Set (Set (sp5UOLPHCOG7Z7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factJCHATGQTPS6J («conditional_rule.sum-countable-chain-condition» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factXNVQWYNA42XS : FirstCountableTopology (sp5UOLPHCOG7Z7) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factKYHRFZJUFH7A Shared00.factFNNJWAXQC2Q2 («conditional_rule.sum-first-countable» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact4MNM3AT2KPUV : FrechetUrysohnSpace (sp5UOLPHCOG7Z7) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factA7247NBVPTEW Shared00.fact2I6SZU4R3EIH («conditional_rule.sum-frechet-urysohn» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact42ZU2ZVXW2AW : SequentialSpace (sp5UOLPHCOG7Z7) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factWTZG65JWWGJQ Shared00.factQX44ME3CKP6Y («conditional_rule.sum-sequential» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact5AJRWSMAHVWQ : TopologyByExample.CountablyTightSpace (sp5UOLPHCOG7Z7) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factBCSK4AP5S37X Shared00.fact33AEKCBGGCXX («conditional_rule.sum-countable-tightness» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factEEOS52S27K7R : TopologyByExample.RadialSpace (sp5UOLPHCOG7Z7) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factICC7UWVIMQXP Shared00.factYMC6UMJVD2Z3 («conditional_rule.sum-radial» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factECZVSLGE66C2 : SeqCompactSpace (sp5UOLPHCOG7Z7) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factYQ4BY4LAWPVG Shared00.factDI2RCENWXP75 («conditional_rule.sum-sequentially-compact» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factPGHXRQ3HXQJK : TopologyByExample.HasNontrivialConvergentSequence (sp5UOLPHCOG7Z7) :=
  propLogicVQRFM6QVM4GF _ _ _ Shared00.factP4RYFTBNYFES («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factS6BW7IFBMBXT : ¬(TopologyByExample.ContainsBetaNat (sp5UOLPHCOG7Z7)) :=
  propLogicJZ4QQWTL2QRT _ _ _ factMDYOI4WLEVRY Shared00.fact4BSGAUJBJ664 («conditional_rule.sum-contains-beta-nat» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factFWWS52CGPCMV : ¬(PerfectlyNormalSpace (sp5UOLPHCOG7Z7)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factH26SBHIV6C4Q («conditional_rule.sum-perfectly-normal» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factKJFKTENFAIYN : TopologyByExample.HereditarilyParacompactSpace (sp5UOLPHCOG7Z7) :=
  propLogicEZ2KJRZJYXM4 _ _ _ fact4AIOL22SDVZ7 Shared00.factKPUZ3ISKC2JU («conditional_rule.sum-hereditarily-paracompact» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factOUKDBBV26XAD : CompletelyNormalSpace (sp5UOLPHCOG7Z7) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factSBD3ZWPS66YB Shared00.factA5OLWYSGIUUI («conditional_rule.sum-completely-normal» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factNHPBJKA6D7FP : ¬(TopologyByExample.HereditarilySeparableSpace (sp5UOLPHCOG7Z7)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factCXX4A2CTGG75 («conditional_rule.sum-hereditarily-separable» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factABYUWLRHEL72 : ¬(TopologyByExample.ScatteredSpace (sp5UOLPHCOG7Z7)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factS7TSYJ6LNJIU («conditional_rule.sum-scattered» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factLUY7R6CZKDU2 : ¬(ZeroDimensionalSpace (sp5UOLPHCOG7Z7)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factQXCBVKXH47MD («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factI3ZMKYTSJFNQ : ¬(ExtremallyDisconnected (sp5UOLPHCOG7Z7)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factPOWGB4AUKFSZ («conditional_rule.sum-extremally-disconnected» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factEJ4B6WY7LBGW : ¬(TopologyByExample.FSpace (sp5UOLPHCOG7Z7)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factBJWUOZIXA3HI («conditional_rule.sum-f-space» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factBLGQ4N5NQTVV : ¬(∃ o : LinearOrder (sp5UOLPHCOG7Z7), @OrderTopology (sp5UOLPHCOG7Z7) _ o.toPreorder) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ Shared00.factZDGZINGKFVX6 Shared00.factGJW6IU2KCVDK Shared00.factHX7DJF3KQS3K («conditional_rule.sum-linearly-orderable-compact» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factKYBGNAFTLTV6 : ¬(TopologyByExample.DyadicSpace (sp5UOLPHCOG7Z7)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact6NTU7QQ6BJCC («conditional_rule.sum-dyadic» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factFW5VBNDPMPFG : ¬(TopologyByExample.EberleinCompactSpace (sp5UOLPHCOG7Z7)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factTVZJ523JGDEX («conditional_rule.sum-eberlein-compact» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factKLVZ2IXWSOOV : TopologyByExample.CorsonCompactSpace (sp5UOLPHCOG7Z7) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factDGVY4QSE4H6D Shared00.factU6QFYDYQNJN7 («conditional_rule.sum-corson-compact» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact37CITJWWOSW3 : ¬(PreconnectedSpace (sp5UOLPHCOG7Z7)) :=
  have _h772 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h773 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := conditionLZMBMHKXBKZA
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factMQV4LBVQKTCJ : CompactSpace (sp5UOLPHCOG7Z7) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factZDGZINGKFVX6 Shared00.factGJW6IU2KCVDK («conditional_rule.sum-compact» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factT4355I6IVVVJ : T2Space (sp5UOLPHCOG7Z7) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factWAWTMTDH57HF Shared00.factE3BJSZGHRY5Y («conditional_rule.sum-t2» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factGYRQ7XH2FSQM : ¬(SecondCountableTopology (spJI22Z6KEANIL)) :=
  propLogicAHLBXSEGHYIE _ _ Shared00.factS2AF2R5BT6WS («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factUOB6MONO3LSV : ¬(Finite (spJI22Z6KEANIL)) :=
  propLogicHSOW4744KAQM _ _ factGYRQ7XH2FSQM (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (spJI22Z6KEANIL)))
private theorem factCODMLOM7DDWC : ¬(TopologicalSpace.SeparableSpace (spJI22Z6KEANIL)) :=
  propLogicNKU4AAMQSKQG _ _ Shared00.factQCXVDIWNNY3G («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factXT537WFV6AJH : ¬(Countable (spJI22Z6KEANIL)) :=
  propLogicHSOW4744KAQM _ _ factCODMLOM7DDWC (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (spJI22Z6KEANIL)))
private theorem factOUDJSRWYAGKG : ¬(Cardinal.mk (spJI22Z6KEANIL) ≤ Cardinal.continuum) :=
  propLogicNKU4AAMQSKQG _ _ Shared00.factWC3BLUILH223 («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact6FDN3VZHZB53 : ¬(TopologyByExample.WeightAtMostContinuum (spJI22Z6KEANIL)) :=
  propLogicNKU4AAMQSKQG _ _ Shared00.factUCP4KUT76PMN («conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact2XXGKX6S7V5P : ¬(TopologicalSpace.MetrizableSpace (spJI22Z6KEANIL)) :=
  propLogicAHLBXSEGHYIE _ _ Shared00.factGW3PWAKDWMXW («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factS22A3MFA2VAV : ¬(∀ S : Set (Set (spJI22Z6KEANIL)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogicNKU4AAMQSKQG _ _ Shared00.fact5CRK32YYBDWA («conditional_rule.uniform-cone-countable-chain-condition» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact6SUUWJGTV7KW : ¬(FirstCountableTopology (spJI22Z6KEANIL)) :=
  propLogicNKU4AAMQSKQG _ _ Shared00.fact7DDDC6CMZVUL («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factS23JDFWHDBPQ : ¬(FrechetUrysohnSpace (spJI22Z6KEANIL)) :=
  propLogicAHLBXSEGHYIE _ _ Shared00.factZ4U6367FUL5I («conditional_rule.uniform-cone-frechet-urysohn-reflection» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factQV2G6H6XVHXN : ¬(SequentialSpace (spJI22Z6KEANIL)) :=
  propLogicNKU4AAMQSKQG _ _ Shared00.factRFCCHNRIFVT5 («conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact62DWGXIA74PS : ¬(TopologyByExample.CountablyTightSpace (spJI22Z6KEANIL)) :=
  propLogicAHLBXSEGHYIE _ _ Shared00.factPEEJ4AJ35MHI («conditional_rule.uniform-cone-countable-tightness-reflection» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factMLMP6IX4ANMA : ¬(TopologyByExample.RadialSpace (spJI22Z6KEANIL)) :=
  propLogicAHLBXSEGHYIE _ _ Shared00.factPEEJ4AJ35MHI («conditional_rule.uniform-cone-not-radial-non-countably-tight» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factXYWGAWWHDBHT : SeqCompactSpace (spJI22Z6KEANIL) :=
  propLogic4PMWLDHUWOJX _ _ Shared00.fact2PASNVZOFM5D («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factQ3CVFBNUPLQZ : TopologyByExample.HasNontrivialConvergentSequence (spJI22Z6KEANIL) :=
  have _h808 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := conditionYD467XQHQ3N7
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factJJUQCW3AUXUF : ¬(TopologyByExample.ContainsBetaNat (spJI22Z6KEANIL)) :=
  propLogicNKU4AAMQSKQG _ _ Shared00.factMGROI6TS6VYG («conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact6ASHHLYTPZVU : ¬(PerfectlyNormalSpace (spJI22Z6KEANIL)) :=
  propLogicNKU4AAMQSKQG _ _ Shared00.factGGAFOKVAVQ36 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factSCC3NXQRTERH : T2Space (spJI22Z6KEANIL) :=
  propLogic2ONNXVYZFURY _ _ Shared00.factCFKXWTVWWK5X (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factMXQ5Y6F6JIP6 : ¬(CompletelyNormalSpace (spJI22Z6KEANIL)) :=
  propLogicFMFBO3QBI4TO _ _ Shared00.factGGAFOKVAVQ36 («conditional_rule.uniform-cone-not-completely-normal» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factFJU53FE5UH5F : ¬(TopologyByExample.HereditarilyParacompactSpace (spJI22Z6KEANIL)) :=
  propLogic4UB2S7LKD7V7 _ _ _ factSCC3NXQRTERH factMXQ5Y6F6JIP6 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (spJI22Z6KEANIL)))
private theorem factKQUZ3PH3D66A : ¬(TopologyByExample.HereditarilySeparableSpace (spJI22Z6KEANIL)) :=
  propLogicNKU4AAMQSKQG _ _ Shared00.factJU4JHWOSARPQ («conditional_rule.uniform-cone-hereditarily-separable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact3PKXQ3YYOZMB : ¬(TopologyByExample.ScatteredSpace (spJI22Z6KEANIL)) :=
  have _h823 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := conditionYD467XQHQ3N7
  propLogicR6E4PL2BOPDS _ («conditional_rule.uniform-cone-not-scattered» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factZYVSPV5CSQPI : ¬(ZeroDimensionalSpace (spJI22Z6KEANIL)) :=
  have _h826 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := conditionYD467XQHQ3N7
  propLogicR6E4PL2BOPDS _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factK3FSQUMCH5IT : ¬(LocallyConnectedSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogicT6Q6UI2ZKA6R _ _ _ Shared00.factX5YXNEM6WMTG Shared00.factGGAFOKVAVQ36 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factDNEBBBUUJGAD : ¬(LocallyConnectedSpace (spJI22Z6KEANIL)) :=
  propLogicAHLBXSEGHYIE _ _ factK3FSQUMCH5IT («conditional_rule.uniform-cone-locally-connected-reflection» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact2NJYJZCVM3FD : ¬(ExtremallyDisconnected (spJI22Z6KEANIL)) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factXYWGAWWHDBHT factDNEBBBUUJGAD (fun _ _ ↦ «conditional_rule.extremally-disconnected-sequentially-compact-implies-locally-connected» (X := (spJI22Z6KEANIL)))
private theorem factZNSGPQPRYNFA : ¬(TopologyByExample.FSpace (spJI22Z6KEANIL)) :=
  have _h835 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := conditionYD467XQHQ3N7
  propLogicR6E4PL2BOPDS _ («conditional_rule.uniform-cone-not-f-space» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factY3QLOMDIHI2H : ¬(∃ o : LinearOrder (spJI22Z6KEANIL), @OrderTopology (spJI22Z6KEANIL) _ o.toPreorder) :=
  propLogicAHLBXSEGHYIE _ _ Shared00.factPO3CHGZ4KQ2Y («conditional_rule.uniform-cone-not-linearly-orderable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factC7DHU3DSNSWG : ¬(TopologyByExample.DyadicSpace (spJI22Z6KEANIL)) :=
  propLogicAHLBXSEGHYIE _ _ Shared00.factB5E6FHQN75WR («conditional_rule.uniform-cone-dyadic-reflection» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factZLG6H5CK4UPG : ¬(TopologyByExample.EberleinCompactSpace (spJI22Z6KEANIL)) :=
  propLogicNKU4AAMQSKQG _ _ Shared00.fact4O4WRQWK5ECZ («conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factQ5NEKFSU6LOC : ¬(TopologyByExample.CorsonCompactSpace (spJI22Z6KEANIL)) :=
  propLogicNKU4AAMQSKQG _ _ Shared00.factF7FJU3ZAUPIR («conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factO7RQGFYFEWYT : TopologyByExample.PathPreconnectedSpace (spJI22Z6KEANIL) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factJZJMB352CE6Y : PreconnectedSpace (spJI22Z6KEANIL) :=
  propLogicOVQ5B3QYRHE2 _ _ factO7RQGFYFEWYT (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (spJI22Z6KEANIL)))
private theorem factMXXMGUD3IKUV : CompactSpace (spJI22Z6KEANIL) :=
  have _h850 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := conditionYD467XQHQ3N7
  propLogic2ONNXVYZFURY _ _ Shared00.factNDQ53TSBUXHU (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factJVXFJKX2KUA2 : ¬(Finite (spNITLV2IETCJK)) :=
  have _h853 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h854 : Nonempty (spNL3QBAYVV5WQ) := conditionZOPIUTNM3S56
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factJETZUMMSPDJB («conditional_rule.product-finite» (X := (Circle)) (Y := (spNL3QBAYVV5WQ)))
private theorem factIZIDSXRE3DWJ : ¬(Countable (spNITLV2IETCJK)) :=
  have _h857 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h858 : Nonempty (spNL3QBAYVV5WQ) := conditionZOPIUTNM3S56
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact2PKR7OFCGQRC («conditional_rule.product-countable» (X := (Circle)) (Y := (spNL3QBAYVV5WQ)))
private theorem factX6LMBPZ6WWTA : Cardinal.mk (spNITLV2IETCJK) ≤ Cardinal.continuum :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.fact4OMJWGQB52JK factBKBYA63MSWKG (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (Circle)) (Y := (spNL3QBAYVV5WQ)) (h1 := h1) (h2 := h2))
private theorem fact4KGKL2AXDBCP : TopologyByExample.WeightAtMostContinuum (spNITLV2IETCJK) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factUKNK7ELM27IC fact44QPJBJF2OCE (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (Circle)) (Y := (spNL3QBAYVV5WQ)))
private theorem factENLB7F6RAWPV : ¬(TopologicalSpace.MetrizableSpace (spNITLV2IETCJK)) :=
  have _h865 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h866 : Nonempty (spNL3QBAYVV5WQ) := conditionZOPIUTNM3S56
  propLogicFV2LFWBCLOWO _ _ _ factU5FMA6S4SLWL («conditional_rule.product-metrizable» (X := (Circle)) (Y := (spNL3QBAYVV5WQ)))
private theorem factBVVBHMZPVSQG : ¬(TopologicalSpace.SeparableSpace (spNITLV2IETCJK)) :=
  have _h869 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicFMFBO3QBI4TO _ _ factD2BIZNJ6MR2L («conditional_rule.product-separable-second-factor» (X := (Circle)) (Y := (spNL3QBAYVV5WQ)))
private theorem factYIKH4PBCLK2K : ¬(∀ S : Set (Set (spNITLV2IETCJK)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h872 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicFMFBO3QBI4TO _ _ factX3VK56CNMPEQ («conditional_rule.product-countable-chain-condition-second-factor» (X := (Circle)) (Y := (spNL3QBAYVV5WQ)))
private theorem factDNOVFVHAXKZP : ¬(FirstCountableTopology (spNITLV2IETCJK)) :=
  have _h875 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicFMFBO3QBI4TO _ _ factPPS7SH5E7QP6 («conditional_rule.product-first-countable-second-factor» (X := (Circle)) (Y := (spNL3QBAYVV5WQ)))
private theorem factKETKWPWLEWBK : ¬(SequentialSpace (spNITLV2IETCJK)) :=
  have _h879 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h880 : Nonempty (spNL3QBAYVV5WQ) := conditionZOPIUTNM3S56
  propLogicJTINVRQPEKBV _ _ _ factRQ6XBGKZAX2F («conditional_rule.product-sequential-factors» (X := (Circle)) (Y := (spNL3QBAYVV5WQ)))
private theorem factQWINWHOTW6R5 : ¬(FrechetUrysohnSpace (spNITLV2IETCJK)) :=
  propLogicHSOW4744KAQM _ _ factKETKWPWLEWBK (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (spNITLV2IETCJK)))
private theorem factHZEVJMWWZAQF : ¬(TopologyByExample.CountablyTightSpace (spNITLV2IETCJK)) :=
  have _h884 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h885 : Nonempty (spNL3QBAYVV5WQ) := conditionZOPIUTNM3S56
  propLogicJTINVRQPEKBV _ _ _ factMHZCYKVPLHJZ («conditional_rule.product-countable-tightness-factors» (X := (Circle)) (Y := (spNL3QBAYVV5WQ)))
private theorem factDEVVOWQTAVJB : ¬(TopologyByExample.RadialSpace (spNITLV2IETCJK)) :=
  propLogicFU3MSHPELVP3 _ _ _ _ _ _ _ Shared00.factOVXCWNN4WN4W factMHZCYKVPLHJZ Shared00.factP4RYFTBNYFES («conditional_rule.product-not-radial-non-countably-tight-convergent-sequence» (X := (Circle)) (Y := (spNL3QBAYVV5WQ)))
private theorem factG4U2OXIPUBYF : SeqCompactSpace (spNITLV2IETCJK) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factYQ4BY4LAWPVG factXU3SNOZNGWYC (fun _ _ ↦ «conditional_rule.product-sequentially-compact.forward» (X := (Circle)) (Y := (spNL3QBAYVV5WQ)))
private theorem factQNC3MD5I4V6H : TopologyByExample.HasNontrivialConvergentSequence (spNITLV2IETCJK) :=
  have _h892 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h893 : Nonempty (spNL3QBAYVV5WQ) := conditionZOPIUTNM3S56
  propLogicVQRFM6QVM4GF _ _ _ Shared00.factP4RYFTBNYFES («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (Circle)) (Y := (spNL3QBAYVV5WQ)))
private theorem factXGDEELLI6DVJ : T2Space (spNITLV2IETCJK) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factWAWTMTDH57HF factTIF52HH2IJH4 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (spNL3QBAYVV5WQ)))
private theorem factGQBTGBISS2F7 : ¬(TopologyByExample.ContainsBetaNat (spNITLV2IETCJK)) :=
  propLogicZGL55DEJL2HQ _ _ _ factXGDEELLI6DVJ factG4U2OXIPUBYF (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (spNITLV2IETCJK)))
private theorem factURYTWNZWFTDK : ¬(PerfectlyNormalSpace (spNITLV2IETCJK)) :=
  have _h900 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicFMFBO3QBI4TO _ _ factKICJK23ZT6GI («conditional_rule.product-perfectly-normal-second-factor» (X := (Circle)) (Y := (spNL3QBAYVV5WQ)))
private theorem factCRQIFTVPM6E2 : ¬(TopologyByExample.HereditarilyParacompactSpace (spNITLV2IETCJK)) :=
  have _h903 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h904 : Nonempty (spNL3QBAYVV5WQ) := conditionZOPIUTNM3S56
  propLogicJTINVRQPEKBV _ _ _ factU5DFB7NCQAB6 («conditional_rule.product-hereditarily-paracompact-factors» (X := (Circle)) (Y := (spNL3QBAYVV5WQ)))
private theorem factDOL3MXJN2NXR : ¬(CompletelyNormalSpace (spNITLV2IETCJK)) :=
  propLogic4KF7HVAP6TY3 _ _ _ _ _ _ _ _ _ factKICJK23ZT6GI Shared00.factOVXCWNN4WN4W Shared00.factKYHRFZJUFH7A Shared00.factUJDPTQDS4S74 («conditional_rule.product-first-countable-not-completely-normal» (X := (Circle)) (Y := (spNL3QBAYVV5WQ)))
private theorem fact5CPVDMCCN4AG : ¬(TopologyByExample.HereditarilySeparableSpace (spNITLV2IETCJK)) :=
  have _h909 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h910 : Nonempty (spNL3QBAYVV5WQ) := conditionZOPIUTNM3S56
  propLogicJTINVRQPEKBV _ _ _ factMMGTMLHELXEZ («conditional_rule.product-hereditarily-separable-factors» (X := (Circle)) (Y := (spNL3QBAYVV5WQ)))
private theorem factXXQ74T224AMP : ¬(TopologyByExample.ScatteredSpace (spNITLV2IETCJK)) :=
  have _h913 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h914 : Nonempty (spNL3QBAYVV5WQ) := conditionZOPIUTNM3S56
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factS7TSYJ6LNJIU («conditional_rule.product-scattered» (X := (Circle)) (Y := (spNL3QBAYVV5WQ)))
private theorem factUWV2KZDMAAY4 : ¬(ZeroDimensionalSpace (spNITLV2IETCJK)) :=
  have _h917 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h918 : Nonempty (spNL3QBAYVV5WQ) := conditionZOPIUTNM3S56
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factQXCBVKXH47MD («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (spNL3QBAYVV5WQ)))
private theorem factCDPKLCEVLFEK : ¬(ExtremallyDisconnected (spNITLV2IETCJK)) :=
  have _h921 : Nonempty (spNL3QBAYVV5WQ) := conditionZOPIUTNM3S56
  propLogicFMFBO3QBI4TO _ _ Shared00.factPOWGB4AUKFSZ («conditional_rule.product-extremally-disconnected-first-factor» (X := (Circle)) (Y := (spNL3QBAYVV5WQ)))
private theorem factYFHLXYICGHUC : ¬(TopologyByExample.FSpace (spNITLV2IETCJK)) :=
  have _h924 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h925 : Nonempty (spNL3QBAYVV5WQ) := conditionZOPIUTNM3S56
  propLogicNACS6WE5I6RT _ _ _ Shared00.factBJWUOZIXA3HI («conditional_rule.product-f-space-factors» (X := (Circle)) (Y := (spNL3QBAYVV5WQ)))
private theorem fact65Y45LG6R32L : ¬(∃ o : LinearOrder (spNITLV2IETCJK), @OrderTopology (spNITLV2IETCJK) _ o.toPreorder) :=
  have _h928 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h929 : Nonempty (spNL3QBAYVV5WQ) := conditionZOPIUTNM3S56
  propLogicUDR2UYFCEUGC _ _ _ _ _ Shared00.factZDGZINGKFVX6 Shared00.factHX7DJF3KQS3K («conditional_rule.product-linearly-orderable-compact-factors» (X := (Circle)) (Y := (spNL3QBAYVV5WQ)))
private theorem fact2KKOZTWIHIVC : ¬(TopologyByExample.DyadicSpace (spNITLV2IETCJK)) :=
  have _h932 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h933 : Nonempty (spNL3QBAYVV5WQ) := conditionZOPIUTNM3S56
  propLogicFV2LFWBCLOWO _ _ _ factIFJB6KZQ2AYE («conditional_rule.product-dyadic» (X := (Circle)) (Y := (spNL3QBAYVV5WQ)))
private theorem factMWEB3WHQ3RS5 : ¬(TopologyByExample.EberleinCompactSpace (spNITLV2IETCJK)) :=
  have _h936 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h937 : Nonempty (spNL3QBAYVV5WQ) := conditionZOPIUTNM3S56
  propLogicFV2LFWBCLOWO _ _ _ factK2XO3YKULGUS («conditional_rule.product-eberlein-compact» (X := (Circle)) (Y := (spNL3QBAYVV5WQ)))
private theorem factITFL6DVIVTRL : ¬(TopologyByExample.CorsonCompactSpace (spNITLV2IETCJK)) :=
  have _h940 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h941 : Nonempty (spNL3QBAYVV5WQ) := conditionZOPIUTNM3S56
  propLogicFV2LFWBCLOWO _ _ _ fact7NWLE6FUARSN («conditional_rule.product-corson-compact» (X := (Circle)) (Y := (spNL3QBAYVV5WQ)))
private theorem factTSC4N3S2LMXY : TopologyByExample.InjectivelyPathConnectedSpace Circle := TopologyByExample.injectivelyPathConnectedSpace_circle
private theorem fact4KY3B2TUSJY7 : TopologyByExample.PathPreconnectedSpace Circle :=
  propLogic2ONNXVYZFURY _ _ factTSC4N3S2LMXY (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Circle)))
private theorem fact7IOEVKABKI3D : PreconnectedSpace Circle :=
  propLogicOVQ5B3QYRHE2 _ _ fact4KY3B2TUSJY7 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Circle)))
private theorem fact6KEQ3QSRHBQB : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instPathPreconnectedSpace
private theorem factCZTIVE3B7QKK : PreconnectedSpace TopologyByExample.LongRay :=
  propLogicOVQ5B3QYRHE2 _ _ fact6KEQ3QSRHBQB (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongRay)))
private theorem factZHB2DQG2G6I7 : PreconnectedSpace (spNL3QBAYVV5WQ) :=
  propLogicCKJA4JJI635J _ _ _ factJQVBATZEF2AA factCZTIVE3B7QKK («conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.LongRay)))
private theorem factDUVBWGJFHLYP : PreconnectedSpace (spNITLV2IETCJK) :=
  propLogicNA4FZDH3CX7X _ _ _ fact7IOEVKABKI3D factZHB2DQG2G6I7 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Circle)) (Y := (spNL3QBAYVV5WQ)))
private theorem factJ2UV6WWDCWUB : CompactSpace (spNITLV2IETCJK) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factZDGZINGKFVX6 factVW7XIE3LPWRE (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (spNL3QBAYVV5WQ)))
private theorem factTBLMNH7WPGHU : ¬(Finite TopologyByExample.LongRay) :=
  propLogicBTI3WTX5LYSO _ _ factJQVBATZEF2AA (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.LongRay)))
private theorem fact35KKYTZZKYGH : ¬(Finite (spNL3QBAYVV5WQ)) :=
  propLogic65OWCPMFE6TS _ _ factTBLMNH7WPGHU («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.LongRay)))
private theorem fact3BBQYQCNK5UU : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.LongRay) := TopologyByExample.Theorems.DispersionSetOnlyMainClosures.longRay_not_hasCountableDispersionSet
private theorem factCONA65RM6AD3 : ¬(Countable TopologyByExample.LongRay) :=
  propLogicHSOW4744KAQM _ _ fact3BBQYQCNK5UU (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.LongRay)))
private theorem factVWPBEARK2DBI : ¬(Countable (spNL3QBAYVV5WQ)) :=
  propLogic65OWCPMFE6TS _ _ factCONA65RM6AD3 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.LongRay)))
private theorem factPADNMOVRC2GW : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LongRay :=
  propLogicFEAQZA76HAL6 _ _ _ fact3SJ6XSWWM6IA factTBLMNH7WPGHU (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LongRay)) (h2 := h2))
private theorem factT72IQSWSXHDV : TopologyByExample.HasNontrivialConvergentSequence (spNL3QBAYVV5WQ) :=
  propLogicOVQ5B3QYRHE2 _ _ factPADNMOVRC2GW (fun _ ↦ «conditional_rule.one-point-compactification-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LongRay)))
private theorem factJPH2GFAPAVJO : TopologyByExample.LocalModels.Charts TopologyByExample.LongRay (Set.Ici (0 : ℝ)) := TopologyByExample.LocalModels.long_ray
private theorem factB3GLMIO3XEQY : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.LongRay) :=
  propLogic27A7SAUGIGCQ _ _ factJPH2GFAPAVJO (fun h1 ↦ «conditional_rule.locally-half-line-implies-not-has-isolated-point» (X := (TopologyByExample.LongRay)) (h1 := h1))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionQIJZHSDOWJ73 : Nonempty TopologyByExample.LongRay := by
  have h972 : Nonempty TopologyByExample.LongRay := inferInstance
  exact h972
private theorem factAOGAK2M2VGYL : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.LongRay) :=
  have _h973 : Nonempty TopologyByExample.LongRay := conditionQIJZHSDOWJ73
  propLogic27A7SAUGIGCQ _ _ factSNY7H6RGHRKR (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.LongRay)))
private theorem factY2XQEA25GK6Y : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LongRay) :=
  propLogicLWJE4IVQAAPA _ _ _ factB3GLMIO3XEQY factAOGAK2M2VGYL (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-nowhere-locally-compact» (X := (TopologyByExample.LongRay)) (h2 := h2))
private theorem factVTWUFOXCIN5Y : ¬(TopologyByExample.ScatteredSpace (spNL3QBAYVV5WQ)) :=
  propLogic65OWCPMFE6TS _ _ factY2XQEA25GK6Y («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.LongRay)))
private theorem fact3V3VB6TIBKKL : ¬(ExtremallyDisconnected TopologyByExample.LongRay) :=
  propLogic4UB2S7LKD7V7 _ _ _ factHLX46WFH4U3T factAKOY7CP2MEPQ (fun _ h2 ↦ «conditional_rule.extremally-disconnected-weakly-contractible-implies-countable-chain-condition» (X := (TopologyByExample.LongRay)) (h2 := h2))
private theorem fact5R2QIBHPG4KO : ¬(ExtremallyDisconnected (spNL3QBAYVV5WQ)) :=
  propLogicFMFBO3QBI4TO _ _ fact3V3VB6TIBKKL («conditional_rule.one-point-compactification-extremally-disconnected» (X := (TopologyByExample.LongRay)))
private theorem fact2FKC4JVL4MWL : CompletelyRegularSpace (spNL3QBAYVV5WQ) :=
  propLogicXNMFIWURJSDA _ _ _ _ factJ2FL5GYVFVZF factSNY7H6RGHRKR («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.LongRay)))
private theorem factGT4WRX5SMFDC : ¬(TopologyByExample.FSpace (spNL3QBAYVV5WQ)) :=
  propLogicXQ3FXTAH5SJH _ _ _ _ fact2FKC4JVL4MWL factTIF52HH2IJH4 factT72IQSWSXHDV (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (spNL3QBAYVV5WQ)))
private theorem factLOTL7VIOLW67 : ¬(SecondCountableTopology TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogicHSOW4744KAQM _ _ Shared00.factRJL4VBGKKJWQ (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factJXCPCYUXSRH5 : ¬(SecondCountableTopology (spA2JRJPX7Y6MJ)) :=
  propLogicAHLBXSEGHYIE _ _ factLOTL7VIOLW67 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factGBQLRZFKWD6J : ¬(Finite (spA2JRJPX7Y6MJ)) :=
  propLogicHSOW4744KAQM _ _ factJXCPCYUXSRH5 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (spA2JRJPX7Y6MJ)))
private theorem factARG2HQB2Q4P5 : ¬(TopologicalSpace.SeparableSpace (spA2JRJPX7Y6MJ)) :=
  propLogicNKU4AAMQSKQG _ _ Shared00.factRJL4VBGKKJWQ («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factI3NNJ464ZYB3 : ¬(Countable (spA2JRJPX7Y6MJ)) :=
  propLogicHSOW4744KAQM _ _ factARG2HQB2Q4P5 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (spA2JRJPX7Y6MJ)))
private theorem factJFYFXUZGMBUW : Cardinal.mk (spA2JRJPX7Y6MJ) ≤ Cardinal.continuum :=
  propLogic4PMWLDHUWOJX _ _ Shared00.factCYVZILQG7AEW («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factL6LC5ST6TPS6 : TopologyByExample.WeightAtMostContinuum (spA2JRJPX7Y6MJ) :=
  propLogic4PMWLDHUWOJX _ _ Shared00.factPUKIBX7QNL2U («conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factDKGREXPMWPGT : ¬(TopologicalSpace.MetrizableSpace (spA2JRJPX7Y6MJ)) :=
  propLogicAHLBXSEGHYIE _ _ Shared00.factVNQIBCC2NA5P («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factHPTRFPK6QTZT : ¬(∀ S : Set (Set (spA2JRJPX7Y6MJ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogicNKU4AAMQSKQG _ _ Shared00.factJCHATGQTPS6J («conditional_rule.uniform-cone-countable-chain-condition» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact452JI5KJ5A3M : FirstCountableTopology (spA2JRJPX7Y6MJ) :=
  propLogic4PMWLDHUWOJX _ _ Shared00.factFNNJWAXQC2Q2 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factTNW3LPAEIGWF : FrechetUrysohnSpace (spA2JRJPX7Y6MJ) :=
  propLogic2ONNXVYZFURY _ _ fact452JI5KJ5A3M (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (spA2JRJPX7Y6MJ)))
private theorem factRAO5J33PJODM : SequentialSpace (spA2JRJPX7Y6MJ) :=
  propLogic4PMWLDHUWOJX _ _ Shared00.factQX44ME3CKP6Y («conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact6U4WJ4QEBQFE : TopologyByExample.CountablyTightSpace (spA2JRJPX7Y6MJ) :=
  propLogicKLL6N4T3N4IC _ _ _ _ Shared00.factGJW6IU2KCVDK Shared00.factE3BJSZGHRY5Y Shared00.fact33AEKCBGGCXX («conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factF4EQEYCDHFD7 : TopologyByExample.RadialSpace (spA2JRJPX7Y6MJ) :=
  propLogic2ONNXVYZFURY _ _ factTNW3LPAEIGWF (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (spA2JRJPX7Y6MJ)))
private theorem factDWFSFCCGOGK7 : SeqCompactSpace (spA2JRJPX7Y6MJ) :=
  propLogic4PMWLDHUWOJX _ _ Shared00.factDI2RCENWXP75 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact3AJ2AQKE6ZXF : TopologyByExample.HasNontrivialConvergentSequence (spA2JRJPX7Y6MJ) :=
  have _h1016 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := conditionLZMBMHKXBKZA
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factVYOHC3MYGSB3 : ¬(TopologyByExample.ContainsBetaNat (spA2JRJPX7Y6MJ)) :=
  propLogicNKU4AAMQSKQG _ _ Shared00.fact4BSGAUJBJ664 («conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factY4IX4XULK3TF : ¬(PerfectlyNormalSpace (spA2JRJPX7Y6MJ)) :=
  propLogicNKU4AAMQSKQG _ _ Shared00.factH26SBHIV6C4Q («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factJ7KV6JJFK7DE : T2Space (spA2JRJPX7Y6MJ) :=
  propLogic2ONNXVYZFURY _ _ Shared00.factE3BJSZGHRY5Y (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factCXQHLQLLSNIH : ¬(CompletelyNormalSpace (spA2JRJPX7Y6MJ)) :=
  propLogicFMFBO3QBI4TO _ _ Shared00.factH26SBHIV6C4Q («conditional_rule.uniform-cone-not-completely-normal» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factTQYWKYL5IQ56 : ¬(TopologyByExample.HereditarilyParacompactSpace (spA2JRJPX7Y6MJ)) :=
  propLogic4UB2S7LKD7V7 _ _ _ factJ7KV6JJFK7DE factCXQHLQLLSNIH (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (spA2JRJPX7Y6MJ)))
private theorem factEOYUWT5OBJEM : ¬(TopologyByExample.HereditarilySeparableSpace (spA2JRJPX7Y6MJ)) :=
  propLogicNKU4AAMQSKQG _ _ Shared00.factCXX4A2CTGG75 («conditional_rule.uniform-cone-hereditarily-separable» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factX3D5JNCNEGOH : ¬(TopologyByExample.ScatteredSpace (spA2JRJPX7Y6MJ)) :=
  have _h1031 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := conditionLZMBMHKXBKZA
  propLogicR6E4PL2BOPDS _ («conditional_rule.uniform-cone-not-scattered» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factFYPQOAZZGQCW : ¬(ZeroDimensionalSpace (spA2JRJPX7Y6MJ)) :=
  have _h1034 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := conditionLZMBMHKXBKZA
  propLogicR6E4PL2BOPDS _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factY57AAOVRU3YJ : SigmaCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
  propLogic2ONNXVYZFURY _ _ Shared00.factGJW6IU2KCVDK (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factEPM6CYIDAKMJ : LindelofSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factY57AAOVRU3YJ (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factXJOSZORXYFG2 : ¬(LocallyConnectedSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogicIC6WYX7FFY7B _ _ _ _ Shared00.factIGUBXPGEDN6Q factEPM6CYIDAKMJ factLOTL7VIOLW67 (fun _ _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-lindelof-implies-second-countable» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factGQ3YNPNKHSUH : ¬(LocallyConnectedSpace (spA2JRJPX7Y6MJ)) :=
  propLogicAHLBXSEGHYIE _ _ factXJOSZORXYFG2 («conditional_rule.uniform-cone-locally-connected-reflection» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factATYYJTGWV5YG : ¬(ExtremallyDisconnected (spA2JRJPX7Y6MJ)) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factDWFSFCCGOGK7 factGQ3YNPNKHSUH (fun _ _ ↦ «conditional_rule.extremally-disconnected-sequentially-compact-implies-locally-connected» (X := (spA2JRJPX7Y6MJ)))
private theorem factSQ2F7PWG6OSG : ¬(TopologyByExample.FSpace (spA2JRJPX7Y6MJ)) :=
  have _h1047 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := conditionLZMBMHKXBKZA
  propLogicR6E4PL2BOPDS _ («conditional_rule.uniform-cone-not-f-space» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact6ECIWB2QUDZA : ¬(∃ o : LinearOrder (spA2JRJPX7Y6MJ), @OrderTopology (spA2JRJPX7Y6MJ) _ o.toPreorder) :=
  propLogicAHLBXSEGHYIE _ _ Shared00.factH6YGRYUHWE73 («conditional_rule.uniform-cone-not-linearly-orderable» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factHF7SMGNJRGVP : ¬(TopologyByExample.DyadicSpace (spA2JRJPX7Y6MJ)) :=
  propLogicAHLBXSEGHYIE _ _ Shared00.fact6NTU7QQ6BJCC («conditional_rule.uniform-cone-dyadic-reflection» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factJBFUMZFRU42T : ¬(TopologyByExample.EberleinCompactSpace (spA2JRJPX7Y6MJ)) :=
  propLogicNKU4AAMQSKQG _ _ Shared00.factTVZJ523JGDEX («conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact6IBB5KOTNJEF : TopologyByExample.CorsonCompactSpace (spA2JRJPX7Y6MJ) :=
  propLogic4PMWLDHUWOJX _ _ Shared00.factU6QFYDYQNJN7 («conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact4EGXXQRWRJTB : TopologyByExample.PathPreconnectedSpace (spA2JRJPX7Y6MJ) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact5X6LCOVNLDI6 : PreconnectedSpace (spA2JRJPX7Y6MJ) :=
  propLogicOVQ5B3QYRHE2 _ _ fact4EGXXQRWRJTB (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (spA2JRJPX7Y6MJ)))
private theorem factNSWERJNOZOX2 : CompactSpace (spA2JRJPX7Y6MJ) :=
  have _h1062 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := conditionLZMBMHKXBKZA
  propLogic2ONNXVYZFURY _ _ Shared00.factGJW6IU2KCVDK (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
-- 0011000000001100000000000000: product(cantor-set, closed-long-ray)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness2 : (¬(Finite ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(Countable ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (Cardinal.mk ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(SequentialSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.RadialSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (SeqCompactSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)), @OrderTopology ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) := ⟨fact6HXQBOCAJTTL, factIPY7QXSLNKHW, factCDA3ZY7BS2ZG, factCFGSEG67VG6F, factZEVHIUX75TUB, factO4RMBRMFNAD5, fact25I6SSVAZMHM, factHFUIEKHFYVGB, factS3Q2VB4NFSC2, factMAP7ZIOSTO73, factHZGJ3QSP77EE, fact4OZD6PKYUUZ3, factVWUY4LX72SFT, factINDEYD47QPSY, factUCUJB6HOYCJ7, factOWHXZ3ZTGL5T, fact43USUCADGPF2, factVBTCZTVSQCRI, fact4WZ2KPYB4WAK, factGVTDE7RQMNK4, factV5KUXIAKV2AC, factOPWGALVQFNKD, factB7X5GAJZPYAA, factJPB3C6BW7TRL, fact4G2X2HKACQBG, factV6UN7Q4IKP4E, fact5ZBTUE63332Z, factCEHTER4KAEGJ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises2 : Core.studyRow ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)) = (fun i ↦ (12300 : Nat).testBit i.val) :=
  Core.mk_realises 12300 (dec_false fact6HXQBOCAJTTL) (dec_false factIPY7QXSLNKHW) (dec_true factCDA3ZY7BS2ZG) (dec_true factCFGSEG67VG6F) (dec_false factZEVHIUX75TUB) (dec_false factO4RMBRMFNAD5) (dec_false fact25I6SSVAZMHM) (dec_false factHFUIEKHFYVGB) (dec_false factS3Q2VB4NFSC2) (dec_false factMAP7ZIOSTO73) (dec_false factHZGJ3QSP77EE) (dec_false fact4OZD6PKYUUZ3) (dec_true factVWUY4LX72SFT) (dec_true factINDEYD47QPSY) (dec_false factUCUJB6HOYCJ7) (dec_false factOWHXZ3ZTGL5T) (dec_false fact43USUCADGPF2) (dec_false factVBTCZTVSQCRI) (dec_false fact4WZ2KPYB4WAK) (dec_false factGVTDE7RQMNK4) (dec_false factV5KUXIAKV2AC) (dec_false factOPWGALVQFNKD) (dec_false factB7X5GAJZPYAA) (dec_false factJPB3C6BW7TRL) (dec_false fact4G2X2HKACQBG) (dec_false factV6UN7Q4IKP4E) (dec_false fact5ZBTUE63332Z) (dec_false factCEHTER4KAEGJ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow2 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (12300 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)), inferInstance, ⟨factYPW3JQAINTIK, factY24D7JQZ2KQN⟩, realises2⟩
-- 0011000000011100010000000000: sum(circle, closed-long-ray)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness24 : (¬(Finite ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(Countable ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (Cardinal.mk ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((Circle) ⊕ (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologicalSpace.SeparableSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(∀ S : Set (Set ((Circle) ⊕ (OnePoint TopologyByExample.LongRay))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(FrechetUrysohnSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(SequentialSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (TopologyByExample.RadialSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay))) ∧ (SeqCompactSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((Circle) ⊕ (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.ContainsBetaNat ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(PerfectlyNormalSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (CompletelyNormalSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(ExtremallyDisconnected ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.FSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)), @OrderTopology ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(PreconnectedSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) := ⟨factOC5ISA23K7RL, fact2RTLPIPFKYMZ, factRJSR65AVNDG4, factXQCW3ZKZ5VKE, fact4UPJE2IZHCJP, factABCBFXFDGYJS, factM5ZNWSTCA6RM, factKY45S6FFNVWG, fact6FBCKLXAFRFR, factYCOIMT6EY4P5, factGOMSN7BR54JI, factRWBKTE3W4XQ4, factRGKEARLNRJ6W, factQKJ4TALZKR5H, fact3JDI7YYA5BWS, fact6LEW4SQSSFT3, factEEUDVJBHUHLZ, factODD3HHKX7IRO, factLF47WMCM52U5, factB7EIQTF6PBCH, factOFFP7OYOEULF, factDIOEHTA2JQBK, factJ6E2WMKADCXP, factXKRVQNQSRNZL, factVBSUCFS2ZICP, factDIYE5AHUULWZ, factRUSAAZNDOERP, fact6USDRVOFGTXX⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises24 : Core.studyRow ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)) = (fun i ↦ (145420 : Nat).testBit i.val) :=
  Core.mk_realises 145420 (dec_false factOC5ISA23K7RL) (dec_false fact2RTLPIPFKYMZ) (dec_true factRJSR65AVNDG4) (dec_true factXQCW3ZKZ5VKE) (dec_false fact4UPJE2IZHCJP) (dec_false factABCBFXFDGYJS) (dec_false factM5ZNWSTCA6RM) (dec_false factKY45S6FFNVWG) (dec_false fact6FBCKLXAFRFR) (dec_false factYCOIMT6EY4P5) (dec_false factGOMSN7BR54JI) (dec_true factRWBKTE3W4XQ4) (dec_true factRGKEARLNRJ6W) (dec_true factQKJ4TALZKR5H) (dec_false fact3JDI7YYA5BWS) (dec_false fact6LEW4SQSSFT3) (dec_false factEEUDVJBHUHLZ) (dec_true factODD3HHKX7IRO) (dec_false factLF47WMCM52U5) (dec_false factB7EIQTF6PBCH) (dec_false factOFFP7OYOEULF) (dec_false factDIOEHTA2JQBK) (dec_false factJ6E2WMKADCXP) (dec_false factXKRVQNQSRNZL) (dec_false factVBSUCFS2ZICP) (dec_false factDIYE5AHUULWZ) (dec_false factRUSAAZNDOERP) (dec_false fact6USDRVOFGTXX)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow24 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (145420 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (OnePoint TopologyByExample.LongRay)), inferInstance, ⟨factEUGDIK2N7ZTE, factE3HFIV2DYCW3⟩, realises24⟩
-- 0000000000001100000010000000: product(cantor-set, closed-ordinal-c-plus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness29 : (¬(Finite ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(Countable ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(Cardinal.mk ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(SequentialSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (SeqCompactSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) := ⟨factUBJXDYCSHSL2, factUNDP5SYGYTZC, factKJZCQNMI6YWV, factNN2F6EBI7TAD, factWCDIA3BX2UOE, factZYBJRF7C5RTG, factI2KGNESIL4YM, fact6MUBFPLOUO4Z, factS2NBL2ME7XSH, fact2GLPXGM7JCJO, factO2X3EUBQSBXI, factB2UXBWC5VXIP, factTVGYLTERGMVC, factY53P6XXNTWZA, factOY7SE4RXG7QR, fact7HN5UAXSXLN2, factZ3ZJZHNFTJYJ, fact6BQICMRUBS6M, factOX644XFQ3TKO, factLSATLEEK32UP, factAXNIAEKPEU6S, fact5DLEQLJXROF6, factCIDXYPBUMGZE, fact6VIKY25EA3FP, fact2BNK6BZQO7IE, factPO5DPV6Y4GTO, factRBJLMPDPUYXY, factPSRFJ6LYYISM⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises29 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)) = (fun i ↦ (1060864 : Nat).testBit i.val) :=
  Core.mk_realises 1060864 (dec_false factUBJXDYCSHSL2) (dec_false factUNDP5SYGYTZC) (dec_false factKJZCQNMI6YWV) (dec_false factNN2F6EBI7TAD) (dec_false factWCDIA3BX2UOE) (dec_false factZYBJRF7C5RTG) (dec_false factI2KGNESIL4YM) (dec_false fact6MUBFPLOUO4Z) (dec_false factS2NBL2ME7XSH) (dec_false fact2GLPXGM7JCJO) (dec_false factO2X3EUBQSBXI) (dec_false factB2UXBWC5VXIP) (dec_true factTVGYLTERGMVC) (dec_true factY53P6XXNTWZA) (dec_false factOY7SE4RXG7QR) (dec_false fact7HN5UAXSXLN2) (dec_false factZ3ZJZHNFTJYJ) (dec_false fact6BQICMRUBS6M) (dec_false factOX644XFQ3TKO) (dec_false factLSATLEEK32UP) (dec_true factAXNIAEKPEU6S) (dec_false fact5DLEQLJXROF6) (dec_false factCIDXYPBUMGZE) (dec_false fact6VIKY25EA3FP) (dec_false fact2BNK6BZQO7IE) (dec_false factPO5DPV6Y4GTO) (dec_false factRBJLMPDPUYXY) (dec_false factPSRFJ6LYYISM)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow29 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1060864 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)), inferInstance, ⟨factDGPZBSRU4B32, fact27YQKHAKJ7L6⟩, realises29⟩
-- 0000000000011100000110000000: sum(closed-ordinal-c-plus, rational-sequence-compactification)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness66 : (¬(Finite ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(Countable ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(Cardinal.mk ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(SequentialSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (SeqCompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (TopologyByExample.ScatteredSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (ZeroDimensionalSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)), @OrderTopology ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) := ⟨factFNVE7Y53TPLW, factIVY7DNW4VG74, fact2XIGGRZE3EQO, factQVE75EJYKAFV, fact2PUFYRQMRGU4, factPQCYPFB2LDXJ, fact4GJKDPQASYFZ, factUO6T3U2RBYWJ, factJQIHMPANVPKZ, factLMONJTWHIM3A, factSKOTL55CPIPB, fact6NS3HVGICRVQ, factPRV3Q4JU6RD3, factUGLQCJOQ5Z3K, factPCEL2WPGLHSE, factRKBJRMG3S2GY, factQMRVZUKQZG4M, factAOBC3X42TET3, factUKHFNKVS4UN6, factE5I2VHK2FJ2O, factUHQM6IXTVYTY, factBY6X7JIQ5OKW, factIJZUXTXI6ZR3, factSLQFHJZ65EUH, factLRWEPVJ6OJNT, factE3MLEOTKO6JR, factEY6RN3ZDKZWH, factYMJWMVWSGGCT⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises66 : Core.studyRow ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)) = (fun i ↦ (1587200 : Nat).testBit i.val) :=
  Core.mk_realises 1587200 (dec_false factFNVE7Y53TPLW) (dec_false factIVY7DNW4VG74) (dec_false fact2XIGGRZE3EQO) (dec_false factQVE75EJYKAFV) (dec_false fact2PUFYRQMRGU4) (dec_false factPQCYPFB2LDXJ) (dec_false fact4GJKDPQASYFZ) (dec_false factUO6T3U2RBYWJ) (dec_false factJQIHMPANVPKZ) (dec_false factLMONJTWHIM3A) (dec_false factSKOTL55CPIPB) (dec_true fact6NS3HVGICRVQ) (dec_true factPRV3Q4JU6RD3) (dec_true factUGLQCJOQ5Z3K) (dec_false factPCEL2WPGLHSE) (dec_false factRKBJRMG3S2GY) (dec_false factQMRVZUKQZG4M) (dec_false factAOBC3X42TET3) (dec_false factUKHFNKVS4UN6) (dec_true factE5I2VHK2FJ2O) (dec_true factUHQM6IXTVYTY) (dec_false factBY6X7JIQ5OKW) (dec_false factIJZUXTXI6ZR3) (dec_false factSLQFHJZ65EUH) (dec_false factLRWEPVJ6OJNT) (dec_false factE3MLEOTKO6JR) (dec_false factEY6RN3ZDKZWH) (dec_false factYMJWMVWSGGCT)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow66 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1587200 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)), inferInstance, ⟨fact2XVJ2XMAAFD2, factQFUFGDIUW6F6⟩, realises66⟩
-- 0011011011111100000110000000: rational-sequence-compactification
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness70 : (¬(Finite (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(Countable (OnePoint TopologyByExample.RationalSequence))) ∧ (Cardinal.mk (OnePoint TopologyByExample.RationalSequence) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.RationalSequence)) ∧ (¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.RationalSequence)) ∧ (∀ S : Set (Set (OnePoint TopologyByExample.RationalSequence)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.RationalSequence))) ∧ (FrechetUrysohnSpace (OnePoint TopologyByExample.RationalSequence)) ∧ (SequentialSpace (OnePoint TopologyByExample.RationalSequence)) ∧ (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.RationalSequence)) ∧ (TopologyByExample.RadialSpace (OnePoint TopologyByExample.RationalSequence)) ∧ (SeqCompactSpace (OnePoint TopologyByExample.RationalSequence)) ∧ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.RationalSequence)) ∧ (¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(PerfectlyNormalSpace (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.RationalSequence)) ∧ (ZeroDimensionalSpace (OnePoint TopologyByExample.RationalSequence)) ∧ (¬(ExtremallyDisconnected (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologyByExample.FSpace (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(PreconnectedSpace (OnePoint TopologyByExample.RationalSequence))) := ⟨factWMI7C356I6RP, factOWI63LXWWKID, factGTJAR3KXT3VN, fact4XXBESVIXLEP, factDRUX7CJ6QQKO, factYAUB26GA7XYU, fact3DVDV2XQHVI2, factJ5KKRQYMBUVX, factXZIP5LACEELL, fact47BWTCDC3JVG, factBSOQ5PSKCMYZ, factOLRQNDBD7INU, factGSQCQCQ2XSOH, factHTIROTIGWGVK, factQONBBEDA3U7E, factMAHYXANRX2RM, factDPQTADKK3JXN, factREVVUPPF2BUM, factTIFHNWQ6S33I, factFL7ND5NHGCOP, fact24P3CFB27KDY, factAHYGEIOYRM6E, factGNBHUTDXXL6H, factBO27ON2A4VRX, factPTT5UTJDJJKM, factVTY3UFGESGTH, factU4NFOSJJWL64, fact7XZ2S2R6425T⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises70 : Core.studyRow (OnePoint TopologyByExample.RationalSequence) = (fun i ↦ (1589100 : Nat).testBit i.val) :=
  Core.mk_realises 1589100 (dec_false factWMI7C356I6RP) (dec_false factOWI63LXWWKID) (dec_true factGTJAR3KXT3VN) (dec_true fact4XXBESVIXLEP) (dec_false factDRUX7CJ6QQKO) (dec_true factYAUB26GA7XYU) (dec_true fact3DVDV2XQHVI2) (dec_false factJ5KKRQYMBUVX) (dec_true factXZIP5LACEELL) (dec_true fact47BWTCDC3JVG) (dec_true factBSOQ5PSKCMYZ) (dec_true factOLRQNDBD7INU) (dec_true factGSQCQCQ2XSOH) (dec_true factHTIROTIGWGVK) (dec_false factQONBBEDA3U7E) (dec_false factMAHYXANRX2RM) (dec_false factDPQTADKK3JXN) (dec_false factREVVUPPF2BUM) (dec_false factTIFHNWQ6S33I) (dec_true factFL7ND5NHGCOP) (dec_true fact24P3CFB27KDY) (dec_false factAHYGEIOYRM6E) (dec_false factGNBHUTDXXL6H) (dec_false factBO27ON2A4VRX) (dec_false factPTT5UTJDJJKM) (dec_false factVTY3UFGESGTH) (dec_false factU4NFOSJJWL64) (dec_false fact7XZ2S2R6425T)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow70 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1589100 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.RationalSequence), inferInstance, ⟨factSSERX6OJ3MDK, factJFY2NLAP5A33⟩, realises70⟩
-- 0011000000011100010000010000: sum(cantor-set, closed-long-ray)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness83 : (¬(Finite ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (Cardinal.mk ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(SequentialSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay))) ∧ (SeqCompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (CompletelyNormalSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)), @OrderTopology ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)) _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) := ⟨factWOANP7D3MJNA, factZ7P6VFMSRMKI, factYEVUQCZ7F4DD, factURV5WZXBFF7C, factK52LCFDBJB5Y, factWSSDNVZCWBHP, factZOLO4UGWLTMF, factFJPH7ZDY7DM7, factBPTPANBM2XKX, fact5DUI2EBVP2EP, fact64AUCGT3ZOXO, fact66RWEQRGPN4B, factS7QGYLH6BKI6, factWSMVLXCDRVEU, factF4OY75KOE7NO, fact3MD6XRECGPIH, factWJG3DLHZYKJW, factPJUZBHX4YL3G, factFRQ6TEE43QD7, factNMKWATJ6EPV7, fact4QPHOPXZCTOP, fact5A2FOA2GFGLT, factZRACJ667JTT7, factBGTOCT2VWAXX, factMVQYITNVTWWJ, factHN5KBP4RCECS, factBTMMGPGFV6PP, factEABCSPUAGRJW⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises83 : Core.studyRow ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)) = (fun i ↦ (8534028 : Nat).testBit i.val) :=
  Core.mk_realises 8534028 (dec_false factWOANP7D3MJNA) (dec_false factZ7P6VFMSRMKI) (dec_true factYEVUQCZ7F4DD) (dec_true factURV5WZXBFF7C) (dec_false factK52LCFDBJB5Y) (dec_false factWSSDNVZCWBHP) (dec_false factZOLO4UGWLTMF) (dec_false factFJPH7ZDY7DM7) (dec_false factBPTPANBM2XKX) (dec_false fact5DUI2EBVP2EP) (dec_false fact64AUCGT3ZOXO) (dec_true fact66RWEQRGPN4B) (dec_true factS7QGYLH6BKI6) (dec_true factWSMVLXCDRVEU) (dec_false factF4OY75KOE7NO) (dec_false fact3MD6XRECGPIH) (dec_false factWJG3DLHZYKJW) (dec_true factPJUZBHX4YL3G) (dec_false factFRQ6TEE43QD7) (dec_false factNMKWATJ6EPV7) (dec_false fact4QPHOPXZCTOP) (dec_false fact5A2FOA2GFGLT) (dec_false factZRACJ667JTT7) (dec_true factBGTOCT2VWAXX) (dec_false factMVQYITNVTWWJ) (dec_false factHN5KBP4RCECS) (dec_false factBTMMGPGFV6PP) (dec_false factEABCSPUAGRJW)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow83 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8534028 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)), inferInstance, ⟨factWT6JBQKYT43I, factYLYKTYJ7QA62⟩, realises83⟩
-- 0000000000011100010010010000: sum(cantor-set, closed-ordinal-c-plus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness86 : (¬(Finite ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(Cardinal.mk ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(SequentialSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (SeqCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (CompletelyNormalSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)) _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) := ⟨factSLQQFVXTCOAJ, factHSEGQJAAB3EA, factIWD7RMEQLDT5, factN2VXNDOF2XRI, factWHUHIX7BTSPD, factQE6OSMSJOSDL, fact3PNJKJWIVFH5, factCMQ5N4U57DQS, fact6QGMLPGUJ2Z4, factI45YEB4D6EVH, factXBX42R2DGOMD, factEZCHP5B2T2AF, factNME7T7N2BX6F, factTIVZG4WZHDVH, factDEQ7AY7GXZE5, factR443BEOMSSQW, fact6GWEUAUN7FGK, factPOVER57K7BTA, factA52K6Y5KDF6V, fact4CU6FWBGD4XI, factY7EZQQ4V3EVC, factYDA252SOSGGJ, factG5C27IOCEC4M, factESSRIWNRWMUK, factGRV3SBNWR53A, factPJN3LKP6PPJW, factXOCCQ5DWPWAB, factX76SC4NDG56W⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises86 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)) = (fun i ↦ (9582592 : Nat).testBit i.val) :=
  Core.mk_realises 9582592 (dec_false factSLQQFVXTCOAJ) (dec_false factHSEGQJAAB3EA) (dec_false factIWD7RMEQLDT5) (dec_false factN2VXNDOF2XRI) (dec_false factWHUHIX7BTSPD) (dec_false factQE6OSMSJOSDL) (dec_false fact3PNJKJWIVFH5) (dec_false factCMQ5N4U57DQS) (dec_false fact6QGMLPGUJ2Z4) (dec_false factI45YEB4D6EVH) (dec_false factXBX42R2DGOMD) (dec_true factEZCHP5B2T2AF) (dec_true factNME7T7N2BX6F) (dec_true factTIVZG4WZHDVH) (dec_false factDEQ7AY7GXZE5) (dec_false factR443BEOMSSQW) (dec_false fact6GWEUAUN7FGK) (dec_true factPOVER57K7BTA) (dec_false factA52K6Y5KDF6V) (dec_false fact4CU6FWBGD4XI) (dec_true factY7EZQQ4V3EVC) (dec_false factYDA252SOSGGJ) (dec_false factG5C27IOCEC4M) (dec_true factESSRIWNRWMUK) (dec_false factGRV3SBNWR53A) (dec_false factPJN3LKP6PPJW) (dec_false factXOCCQ5DWPWAB) (dec_false factX76SC4NDG56W)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow86 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (9582592 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)), inferInstance, ⟨factHVFF4VJMCMVU, factLYH2W5DG4FG7⟩, realises86⟩
-- 0011000111111100000000000010: product(circle, first-countable-corson-non-eberlein)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness99 : (¬(Finite ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(Countable ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (Cardinal.mk ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(∀ S : Set (Set ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (FrechetUrysohnSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (SequentialSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (TopologyByExample.CountablyTightSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (TopologyByExample.RadialSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (SeqCompactSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(PerfectlyNormalSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(CompletelyNormalSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(ZeroDimensionalSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(ExtremallyDisconnected ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.FSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(∃ o : LinearOrder ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)), @OrderTopology ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (TopologyByExample.CorsonCompactSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (¬(PreconnectedSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) := ⟨factNSBH5XWE2VYQ, factA4J5FSSLBORX, factVAF2UEXEJRYL, factMFS6D7W4AFS2, factSZKR2EYPUJVV, fact7EOWULJA5LTN, factURJGJLNDMUAI, factMTZVFUFY44LA, factNBBPJZA3OVTG, factK2JCL73ZIF25, factQXSFD6CTJTL6, fact7P63EIKRBXDP, fact6IPGTQMTUTMA, factWHDBTAJO7OQ7, factXUZEKSYIA3RV, factV5NOIO4EGCME, fact3UFS6UWBIW2Q, fact7RDFY5LHHBSY, factFP5UEGTT4CBN, fact5MFFWCS3SCW7, factODG5Q2WCH27U, factIZVHXTFYEDGS, factDTHZIMHQ2W42, factPU5OJB2KX5FO, factQDD7V6Z53FZM, fact4QRO4OL6LV56, factBBBWNFPN64MH, factTA6YMHDAC5HR⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises99 : Core.studyRow ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) = (fun i ↦ (67125132 : Nat).testBit i.val) :=
  Core.mk_realises 67125132 (dec_false factNSBH5XWE2VYQ) (dec_false factA4J5FSSLBORX) (dec_true factVAF2UEXEJRYL) (dec_true factMFS6D7W4AFS2) (dec_false factSZKR2EYPUJVV) (dec_false fact7EOWULJA5LTN) (dec_false factURJGJLNDMUAI) (dec_true factMTZVFUFY44LA) (dec_true factNBBPJZA3OVTG) (dec_true factK2JCL73ZIF25) (dec_true factQXSFD6CTJTL6) (dec_true fact7P63EIKRBXDP) (dec_true fact6IPGTQMTUTMA) (dec_true factWHDBTAJO7OQ7) (dec_false factXUZEKSYIA3RV) (dec_false factV5NOIO4EGCME) (dec_false fact3UFS6UWBIW2Q) (dec_false fact7RDFY5LHHBSY) (dec_false factFP5UEGTT4CBN) (dec_false fact5MFFWCS3SCW7) (dec_false factODG5Q2WCH27U) (dec_false factIZVHXTFYEDGS) (dec_false factDTHZIMHQ2W42) (dec_false factPU5OJB2KX5FO) (dec_false factQDD7V6Z53FZM) (dec_false fact4QRO4OL6LV56) (dec_true factBBBWNFPN64MH) (dec_false factTA6YMHDAC5HR)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow99 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (67125132 : Nat).testBit i.val) :=
  ⟨((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)), inferInstance, ⟨fact7ZPZRKWDHHAM, factYTQLAFVXDKM7⟩, realises99⟩
-- 0011000111111100110000000010: sum(circle, first-countable-corson-non-eberlein)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness102 : (¬(Finite ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(Countable ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (Cardinal.mk ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(∀ S : Set (Set ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (FrechetUrysohnSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (SequentialSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (TopologyByExample.CountablyTightSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (TopologyByExample.RadialSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (SeqCompactSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(PerfectlyNormalSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (CompletelyNormalSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(ExtremallyDisconnected ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.FSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)), @OrderTopology ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (TopologyByExample.CorsonCompactSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (¬(PreconnectedSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) := ⟨factONIJAG4IHOEV, factGSQYG3UGIF4H, factDCOBADKGAVZG, factYHSR3XBO63N2, factXLH35UMU5HZP, fact3BS4EPWNKFSQ, fact2FOVIASXWC4Z, factXNVQWYNA42XS, fact4MNM3AT2KPUV, fact42ZU2ZVXW2AW, fact5AJRWSMAHVWQ, factEEOS52S27K7R, factECZVSLGE66C2, factPGHXRQ3HXQJK, factS6BW7IFBMBXT, factFWWS52CGPCMV, factKJFKTENFAIYN, factOUKDBBV26XAD, factNHPBJKA6D7FP, factABYUWLRHEL72, factLUY7R6CZKDU2, factI3ZMKYTSJFNQ, factEJ4B6WY7LBGW, factBLGQ4N5NQTVV, factKYBGNAFTLTV6, factFW5VBNDPMPFG, factKLVZ2IXWSOOV, fact37CITJWWOSW3⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises102 : Core.studyRow ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) = (fun i ↦ (67321740 : Nat).testBit i.val) :=
  Core.mk_realises 67321740 (dec_false factONIJAG4IHOEV) (dec_false factGSQYG3UGIF4H) (dec_true factDCOBADKGAVZG) (dec_true factYHSR3XBO63N2) (dec_false factXLH35UMU5HZP) (dec_false fact3BS4EPWNKFSQ) (dec_false fact2FOVIASXWC4Z) (dec_true factXNVQWYNA42XS) (dec_true fact4MNM3AT2KPUV) (dec_true fact42ZU2ZVXW2AW) (dec_true fact5AJRWSMAHVWQ) (dec_true factEEOS52S27K7R) (dec_true factECZVSLGE66C2) (dec_true factPGHXRQ3HXQJK) (dec_false factS6BW7IFBMBXT) (dec_false factFWWS52CGPCMV) (dec_true factKJFKTENFAIYN) (dec_true factOUKDBBV26XAD) (dec_false factNHPBJKA6D7FP) (dec_false factABYUWLRHEL72) (dec_false factLUY7R6CZKDU2) (dec_false factI3ZMKYTSJFNQ) (dec_false factEJ4B6WY7LBGW) (dec_false factBLGQ4N5NQTVV) (dec_false factKYBGNAFTLTV6) (dec_false factFW5VBNDPMPFG) (dec_true factKLVZ2IXWSOOV) (dec_false fact37CITJWWOSW3)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow102 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (67321740 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)), inferInstance, ⟨factMQV4LBVQKTCJ, factT4355I6IVVVJ⟩, realises102⟩
-- 0000000000001100000000000001: uniform-cone(closed-ordinal-c-plus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness130 : (¬(Finite (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(Countable (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)), @OrderTopology (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space))) := ⟨factUOB6MONO3LSV, factXT537WFV6AJH, factOUDJSRWYAGKG, fact6FDN3VZHZB53, fact2XXGKX6S7V5P, factCODMLOM7DDWC, factS22A3MFA2VAV, fact6SUUWJGTV7KW, factS23JDFWHDBPQ, factQV2G6H6XVHXN, fact62DWGXIA74PS, factMLMP6IX4ANMA, factXYWGAWWHDBHT, factQ3CVFBNUPLQZ, factJJUQCW3AUXUF, fact6ASHHLYTPZVU, factFJU53FE5UH5F, factMXQ5Y6F6JIP6, factKQUZ3PH3D66A, fact3PKXQ3YYOZMB, factZYVSPV5CSQPI, fact2NJYJZCVM3FD, factZNSGPQPRYNFA, factY3QLOMDIHI2H, factC7DHU3DSNSWG, factZLG6H5CK4UPG, factQ5NEKFSU6LOC, factJZJMB352CE6Y⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises130 : Core.studyRow (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)) = (fun i ↦ (134230016 : Nat).testBit i.val) :=
  Core.mk_realises 134230016 (dec_false factUOB6MONO3LSV) (dec_false factXT537WFV6AJH) (dec_false factOUDJSRWYAGKG) (dec_false fact6FDN3VZHZB53) (dec_false fact2XXGKX6S7V5P) (dec_false factCODMLOM7DDWC) (dec_false factS22A3MFA2VAV) (dec_false fact6SUUWJGTV7KW) (dec_false factS23JDFWHDBPQ) (dec_false factQV2G6H6XVHXN) (dec_false fact62DWGXIA74PS) (dec_false factMLMP6IX4ANMA) (dec_true factXYWGAWWHDBHT) (dec_true factQ3CVFBNUPLQZ) (dec_false factJJUQCW3AUXUF) (dec_false fact6ASHHLYTPZVU) (dec_false factFJU53FE5UH5F) (dec_false factMXQ5Y6F6JIP6) (dec_false factKQUZ3PH3D66A) (dec_false fact3PKXQ3YYOZMB) (dec_false factZYVSPV5CSQPI) (dec_false fact2NJYJZCVM3FD) (dec_false factZNSGPQPRYNFA) (dec_false factY3QLOMDIHI2H) (dec_false factC7DHU3DSNSWG) (dec_false factZLG6H5CK4UPG) (dec_false factQ5NEKFSU6LOC) (dec_true factJZJMB352CE6Y)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow130 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134230016 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)), inferInstance, ⟨factMXXMGUD3IKUV, factSCC3NXQRTERH⟩, realises130⟩
-- 0011000000001100000000000001: product(circle, closed-long-ray)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness132 : (¬(Finite ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(Countable ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (Cardinal.mk ((Circle) × (OnePoint TopologyByExample.LongRay)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((Circle) × (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologicalSpace.SeparableSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(∀ S : Set (Set ((Circle) × (OnePoint TopologyByExample.LongRay))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(FrechetUrysohnSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(SequentialSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.RadialSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (SeqCompactSpace ((Circle) × (OnePoint TopologyByExample.LongRay))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((Circle) × (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.ContainsBetaNat ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(PerfectlyNormalSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(CompletelyNormalSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(ExtremallyDisconnected ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.FSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(∃ o : LinearOrder ((Circle) × (OnePoint TopologyByExample.LongRay)), @OrderTopology ((Circle) × (OnePoint TopologyByExample.LongRay)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (PreconnectedSpace ((Circle) × (OnePoint TopologyByExample.LongRay))) := ⟨factJVXFJKX2KUA2, factIZIDSXRE3DWJ, factX6LMBPZ6WWTA, fact4KGKL2AXDBCP, factENLB7F6RAWPV, factBVVBHMZPVSQG, factYIKH4PBCLK2K, factDNOVFVHAXKZP, factQWINWHOTW6R5, factKETKWPWLEWBK, factHZEVJMWWZAQF, factDEVVOWQTAVJB, factG4U2OXIPUBYF, factQNC3MD5I4V6H, factGQBTGBISS2F7, factURYTWNZWFTDK, factCRQIFTVPM6E2, factDOL3MXJN2NXR, fact5CPVDMCCN4AG, factXXQ74T224AMP, factUWV2KZDMAAY4, factCDPKLCEVLFEK, factYFHLXYICGHUC, fact65Y45LG6R32L, fact2KKOZTWIHIVC, factMWEB3WHQ3RS5, factITFL6DVIVTRL, factDUVBWGJFHLYP⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises132 : Core.studyRow ((Circle) × (OnePoint TopologyByExample.LongRay)) = (fun i ↦ (134230028 : Nat).testBit i.val) :=
  Core.mk_realises 134230028 (dec_false factJVXFJKX2KUA2) (dec_false factIZIDSXRE3DWJ) (dec_true factX6LMBPZ6WWTA) (dec_true fact4KGKL2AXDBCP) (dec_false factENLB7F6RAWPV) (dec_false factBVVBHMZPVSQG) (dec_false factYIKH4PBCLK2K) (dec_false factDNOVFVHAXKZP) (dec_false factQWINWHOTW6R5) (dec_false factKETKWPWLEWBK) (dec_false factHZEVJMWWZAQF) (dec_false factDEVVOWQTAVJB) (dec_true factG4U2OXIPUBYF) (dec_true factQNC3MD5I4V6H) (dec_false factGQBTGBISS2F7) (dec_false factURYTWNZWFTDK) (dec_false factCRQIFTVPM6E2) (dec_false factDOL3MXJN2NXR) (dec_false fact5CPVDMCCN4AG) (dec_false factXXQ74T224AMP) (dec_false factUWV2KZDMAAY4) (dec_false factCDPKLCEVLFEK) (dec_false factYFHLXYICGHUC) (dec_false fact65Y45LG6R32L) (dec_false fact2KKOZTWIHIVC) (dec_false factMWEB3WHQ3RS5) (dec_false factITFL6DVIVTRL) (dec_true factDUVBWGJFHLYP)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow132 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134230028 : Nat).testBit i.val) :=
  ⟨((Circle) × (OnePoint TopologyByExample.LongRay)), inferInstance, ⟨factJ2UV6WWDCWUB, factXGDEELLI6DVJ⟩, realises132⟩
-- 0011000000011100010000010001: closed-long-ray
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness163 : (¬(Finite (OnePoint TopologyByExample.LongRay))) ∧ (¬(Countable (OnePoint TopologyByExample.LongRay))) ∧ (Cardinal.mk (OnePoint TopologyByExample.LongRay) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.LongRay)) ∧ (¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(∀ S : Set (Set (OnePoint TopologyByExample.LongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.LongRay))) ∧ (¬(FrechetUrysohnSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(SequentialSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.LongRay))) ∧ (TopologyByExample.RadialSpace (OnePoint TopologyByExample.LongRay)) ∧ (SeqCompactSpace (OnePoint TopologyByExample.LongRay)) ∧ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.LongRay))) ∧ (¬(PerfectlyNormalSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.LongRay))) ∧ (CompletelyNormalSpace (OnePoint TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(ZeroDimensionalSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(ExtremallyDisconnected (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.FSpace (OnePoint TopologyByExample.LongRay))) ∧ (∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.LongRay))) ∧ (PreconnectedSpace (OnePoint TopologyByExample.LongRay)) := ⟨fact35KKYTZZKYGH, factVWPBEARK2DBI, factBKBYA63MSWKG, fact44QPJBJF2OCE, factU5FMA6S4SLWL, factD2BIZNJ6MR2L, factX3VK56CNMPEQ, factPPS7SH5E7QP6, factAZFFHJTEB74O, factRQ6XBGKZAX2F, factMHZCYKVPLHJZ, factNPZ4T6MYK2TT, factXU3SNOZNGWYC, factT72IQSWSXHDV, factWLK2R5BRI4BD, factKICJK23ZT6GI, factU5DFB7NCQAB6, factOD362PPKWRPU, factMMGTMLHELXEZ, factVTWUFOXCIN5Y, factTJ7QUCND6UEA, fact5R2QIBHPG4KO, factGT4WRX5SMFDC, factF3WLFJANZYSB, factIFJB6KZQ2AYE, factK2XO3YKULGUS, fact7NWLE6FUARSN, factZHB2DQG2G6I7⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises163 : Core.studyRow (OnePoint TopologyByExample.LongRay) = (fun i ↦ (142751756 : Nat).testBit i.val) :=
  Core.mk_realises 142751756 (dec_false fact35KKYTZZKYGH) (dec_false factVWPBEARK2DBI) (dec_true factBKBYA63MSWKG) (dec_true fact44QPJBJF2OCE) (dec_false factU5FMA6S4SLWL) (dec_false factD2BIZNJ6MR2L) (dec_false factX3VK56CNMPEQ) (dec_false factPPS7SH5E7QP6) (dec_false factAZFFHJTEB74O) (dec_false factRQ6XBGKZAX2F) (dec_false factMHZCYKVPLHJZ) (dec_true factNPZ4T6MYK2TT) (dec_true factXU3SNOZNGWYC) (dec_true factT72IQSWSXHDV) (dec_false factWLK2R5BRI4BD) (dec_false factKICJK23ZT6GI) (dec_false factU5DFB7NCQAB6) (dec_true factOD362PPKWRPU) (dec_false factMMGTMLHELXEZ) (dec_false factVTWUFOXCIN5Y) (dec_false factTJ7QUCND6UEA) (dec_false fact5R2QIBHPG4KO) (dec_false factGT4WRX5SMFDC) (dec_true factF3WLFJANZYSB) (dec_false factIFJB6KZQ2AYE) (dec_false factK2XO3YKULGUS) (dec_false fact7NWLE6FUARSN) (dec_true factZHB2DQG2G6I7)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow163 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (142751756 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.LongRay), inferInstance, ⟨factVW7XIE3LPWRE, factTIF52HH2IJH4⟩, realises163⟩
-- 0011000111111100000000000011: uniform-cone(first-countable-corson-non-eberlein)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness169 : (¬(Finite (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(Countable (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)), @OrderTopology (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) := ⟨factGBQLRZFKWD6J, factI3NNJ464ZYB3, factJFYFXUZGMBUW, factL6LC5ST6TPS6, factDKGREXPMWPGT, factARG2HQB2Q4P5, factHPTRFPK6QTZT, fact452JI5KJ5A3M, factTNW3LPAEIGWF, factRAO5J33PJODM, fact6U4WJ4QEBQFE, factF4EQEYCDHFD7, factDWFSFCCGOGK7, fact3AJ2AQKE6ZXF, factVYOHC3MYGSB3, factY4IX4XULK3TF, factTQYWKYL5IQ56, factCXQHLQLLSNIH, factEOYUWT5OBJEM, factX3D5JNCNEGOH, factFYPQOAZZGQCW, factATYYJTGWV5YG, factSQ2F7PWG6OSG, fact6ECIWB2QUDZA, factHF7SMGNJRGVP, factJBFUMZFRU42T, fact6IBB5KOTNJEF, fact5X6LCOVNLDI6⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises169 : Core.studyRow (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) = (fun i ↦ (201342860 : Nat).testBit i.val) :=
  Core.mk_realises 201342860 (dec_false factGBQLRZFKWD6J) (dec_false factI3NNJ464ZYB3) (dec_true factJFYFXUZGMBUW) (dec_true factL6LC5ST6TPS6) (dec_false factDKGREXPMWPGT) (dec_false factARG2HQB2Q4P5) (dec_false factHPTRFPK6QTZT) (dec_true fact452JI5KJ5A3M) (dec_true factTNW3LPAEIGWF) (dec_true factRAO5J33PJODM) (dec_true fact6U4WJ4QEBQFE) (dec_true factF4EQEYCDHFD7) (dec_true factDWFSFCCGOGK7) (dec_true fact3AJ2AQKE6ZXF) (dec_false factVYOHC3MYGSB3) (dec_false factY4IX4XULK3TF) (dec_false factTQYWKYL5IQ56) (dec_false factCXQHLQLLSNIH) (dec_false factEOYUWT5OBJEM) (dec_false factX3D5JNCNEGOH) (dec_false factFYPQOAZZGQCW) (dec_false factATYYJTGWV5YG) (dec_false factSQ2F7PWG6OSG) (dec_false fact6ECIWB2QUDZA) (dec_false factHF7SMGNJRGVP) (dec_false factJBFUMZFRU42T) (dec_true fact6IBB5KOTNJEF) (dec_true fact5X6LCOVNLDI6)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow169 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (201342860 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)), inferInstance, ⟨factNSWERJNOZOX2, factJ7KV6JJFK7DE⟩, realises169⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
