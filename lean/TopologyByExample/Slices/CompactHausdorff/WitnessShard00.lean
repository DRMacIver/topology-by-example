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
import TopologyByExample.Cardinals.Bases
import TopologyByExample.Cardinals.Basic
import TopologyByExample.Cardinals.StandardCubeValues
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
public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Spaces.ArclessDecomposableContinuum
public import TopologyByExample.Spaces.ArclessDecomposableProperties
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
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
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactTests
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
import TopologyByExample.Theorems.CountableDispersionSet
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
import TopologyByExample.Theorems.FullNormalityTransfers
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.KCSquare
import TopologyByExample.Theorems.KappaDowker.Basic
import TopologyByExample.Theorems.KappaDowker.Cardinals
import TopologyByExample.Theorems.KappaDowker.Normal
import TopologyByExample.Theorems.Lawrence.PressingDown
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LongOrderArcs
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
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PiBases
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.RearrangementNumber.Riemann
import TopologyByExample.Theorems.RegularOpenAlgebra
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SeparationMore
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
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated witness proof shard 00 for explicit study spaces.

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
private noncomputable abbrev spDEPAQ42YKAAF := TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))
private noncomputable abbrev spZL4ZA4WLRYC3 := (TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)
private noncomputable abbrev spSPVAYWTTCTCY := (TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)
private noncomputable abbrev spKITVP4P2E5IW := (TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)
private noncomputable abbrev spULQA7HKX5DGP := TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)
private noncomputable abbrev spG4MNWOPE4KQO := (TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)
private noncomputable abbrev spXHF6HSDRACZF := (TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition5OA4TI4T5EJ5 : Nonempty TopologyByExample.FortTwoToC.Space := by
  have h2 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  exact h2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2N6CL2QKITK5 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := by
  have h4 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := inferInstance
  exact h4
private theorem factHUVBFN7KMENQ : ¬(Finite (spG4MNWOPE4KQO)) :=
  have _h3 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h5 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition2N6CL2QKITK5
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factFQKAQDVCYZC7 («conditional_rule.product-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factCV4NHCOY65LU : ¬(Countable (spG4MNWOPE4KQO)) :=
  have _h8 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h9 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition2N6CL2QKITK5
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factWH6HOEJ2V4Q6 («conditional_rule.product-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factAX7MYFXTUTYO : ¬(Cardinal.mk (spG4MNWOPE4KQO) ≤ Cardinal.continuum) :=
  have _h12 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h13 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition2N6CL2QKITK5
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factDEBE6IUXNGFQ («conditional_rule.product-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factQA62LMUV2ONF : ¬(TopologyByExample.WeightAtMostContinuum (spG4MNWOPE4KQO)) :=
  have _h16 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h17 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition2N6CL2QKITK5
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact6DWMH6SKLV7F («conditional_rule.product-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factOLIDMGURMFOU : ¬(TopologicalSpace.MetrizableSpace (spG4MNWOPE4KQO)) :=
  have _h20 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h21 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition2N6CL2QKITK5
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factPR5S4H7ZNX2D («conditional_rule.product-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factV2AMNIHRNF44 : ¬(TopologicalSpace.SeparableSpace (spG4MNWOPE4KQO)) :=
  have _h24 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition2N6CL2QKITK5
  propLogicFMFBO3QBI4TO _ _ Shared00.factER7QJZGDO7KY («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factYMHWFOUS2QVZ : ¬(∀ S : Set (Set (spG4MNWOPE4KQO)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h27 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition2N6CL2QKITK5
  propLogicFMFBO3QBI4TO _ _ Shared00.factZVCKO4AFFPXF («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factX2DUMMG5RHXF : ¬(FirstCountableTopology (spG4MNWOPE4KQO)) :=
  have _h30 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition2N6CL2QKITK5
  propLogicFMFBO3QBI4TO _ _ Shared00.factDTVAOUG7MAUL («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factO4BOVYQXXHCU : ¬(SequentialSpace (spG4MNWOPE4KQO)) :=
  have _h34 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h35 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition2N6CL2QKITK5
  propLogicYVBQRYXDBRBZ _ _ _ Shared00.factE763N4FKNJ4K («conditional_rule.product-sequential-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact5JPPWA7YNF4M : ¬(FrechetUrysohnSpace (spG4MNWOPE4KQO)) :=
  propLogicHSOW4744KAQM _ _ factO4BOVYQXXHCU (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (spG4MNWOPE4KQO)))
private theorem factXMDFCDCVDSFU : ¬(TopologyByExample.CountablyTightSpace (spG4MNWOPE4KQO)) :=
  have _h39 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h40 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition2N6CL2QKITK5
  propLogicYVBQRYXDBRBZ _ _ _ Shared00.factU3GB6ULNG6PR («conditional_rule.product-countable-tightness-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact2NLJOCJBTMET : ¬(TopologyByExample.RadialSpace (spG4MNWOPE4KQO)) :=
  propLogicPJMUZAZIDRS5 _ _ _ _ _ _ _ Shared00.factFQRKGSYNHZJO Shared00.factU3GB6ULNG6PR Shared00.factSRRF2PPWFUPQ («conditional_rule.product-not-radial-non-countably-tight-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factW3IJ4K3WGCWA : SeqCompactSpace (spG4MNWOPE4KQO) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factYGZG7QJKMZ7F Shared00.factO4I6DT6P2TF2 (fun _ _ ↦ «conditional_rule.product-sequentially-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factHT7Y35MSYQJI : TopologyByExample.HasNontrivialConvergentSequence (spG4MNWOPE4KQO) :=
  have _h47 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h48 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition2N6CL2QKITK5
  propLogic6MSAPPXFRMD7 _ _ _ Shared00.factSRRF2PPWFUPQ («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factQ46OA4GEVJO6 : T2Space (spG4MNWOPE4KQO) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factCYRCHJDVSCFT Shared00.factCPTUS6S7DHNH (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact63AQDFDY4IFX : ¬(TopologyByExample.ContainsBetaNat (spG4MNWOPE4KQO)) :=
  propLogicZGL55DEJL2HQ _ _ _ factQ46OA4GEVJO6 factW3IJ4K3WGCWA (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (spG4MNWOPE4KQO)))
private theorem factPLDAEXQIVLQZ : ¬(PerfectlyNormalSpace (spG4MNWOPE4KQO)) :=
  have _h55 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition2N6CL2QKITK5
  propLogicFMFBO3QBI4TO _ _ Shared00.factEQKV4KHPLLF3 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factQQIP3HJYO5EG : ¬(TopologyByExample.HereditarilyParacompactSpace (spG4MNWOPE4KQO)) :=
  have _h58 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h59 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition2N6CL2QKITK5
  propLogicYVBQRYXDBRBZ _ _ _ Shared00.fact6ROQQOQTFA5G («conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factURYUGZEBB5WS : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
private theorem factYQVTORCW4FSN : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicFMFBO3QBI4TO _ _ factURYUGZEBB5WS («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
private theorem fact3RBSMDTGERZR : ¬(CompletelyNormalSpace (spG4MNWOPE4KQO)) :=
  propLogicQVZ43UGTFQBG _ _ _ _ _ _ _ _ _ factYQVTORCW4FSN Shared00.factFQRKGSYNHZJO Shared00.fact2F43EBUMJVVB Shared00.factY44TPLLBPOZS («conditional_rule.product-frechet-urysohn-not-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factB3L3G4VRGUQK : ¬(TopologyByExample.HereditarilySeparableSpace (spG4MNWOPE4KQO)) :=
  have _h66 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h67 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition2N6CL2QKITK5
  propLogicAQEP42RROULG _ _ _ Shared00.factZHB4VHYFTL2F («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact4A7QBJ32HIBO : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.locallyInjectivelyPathConnectedSpace
private theorem factYJTS7GXPZ5QV : ¬(TopologyByExample.FullyT4Space TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_fullyT4Space
private theorem factZ7TANQX5OKYJ : ¬(DiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogicHSOW4744KAQM _ _ factYJTS7GXPZ5QV (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.OpenLongRay)))
private theorem fact5E43MLIYQYXN : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OpenLongRay) :=
  propLogicHXGCY2TARWSJ _ _ _ fact4A7QBJ32HIBO factZ7TANQX5OKYJ (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.OpenLongRay)))
private theorem fact3R4ABHCNG7DK : ¬(TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic65OWCPMFE6TS _ _ fact5E43MLIYQYXN («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.OpenLongRay)))
private theorem factHLDRWP4E5VKZ : ¬(TopologyByExample.ScatteredSpace (spG4MNWOPE4KQO)) :=
  have _h76 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h77 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition2N6CL2QKITK5
  propLogicEORSNBC7IGRK _ _ _ fact3R4ABHCNG7DK («conditional_rule.product-scattered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factRVRQDH2K3QAJ : TopologyByExample.LocalModels.Charts TopologyByExample.OpenLongRay ℝ := TopologyByExample.LocalModels.open_long_ray
private theorem factIJN7UX2PLAVK : LocallyConnectedSpace TopologyByExample.OpenLongRay :=
  propLogicOVQ5B3QYRHE2 _ _ factRVRQDH2K3QAJ (fun h1 ↦ «conditional_rule.locally-one-euclidean-implies-locally-connected» (X := (TopologyByExample.OpenLongRay)) (h1 := h1))
private theorem factUZWS5SXWW4B2 : ¬(ZeroDimensionalSpace TopologyByExample.OpenLongRay) :=
  propLogic35ABAMOZBBM3 _ _ _ factIJN7UX2PLAVK factURYUGZEBB5WS (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
private theorem factAVLZFL4I7HBP : ¬(ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicFMFBO3QBI4TO _ _ factUZWS5SXWW4B2 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.OpenLongRay)))
private theorem factA3LYSZSQQSLD : ¬(ZeroDimensionalSpace (spG4MNWOPE4KQO)) :=
  have _h86 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h87 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition2N6CL2QKITK5
  propLogicEORSNBC7IGRK _ _ _ factAVLZFL4I7HBP («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factBOQLJD3UG5YX : ¬(ExtremallyDisconnected (spG4MNWOPE4KQO)) :=
  have _h90 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition2N6CL2QKITK5
  propLogicFMFBO3QBI4TO _ _ Shared00.fact4TQE5EMTVIBU («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factDZ7FFJQ3XJMU : ¬(TopologyByExample.FSpace (spG4MNWOPE4KQO)) :=
  have _h93 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h94 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition2N6CL2QKITK5
  propLogicAQEP42RROULG _ _ _ Shared00.factQJ3OAQK5RQHC («conditional_rule.product-f-space-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factDRRGZFOW5J4B : ¬(∃ o : LinearOrder (spG4MNWOPE4KQO), @OrderTopology (spG4MNWOPE4KQO) _ o.toPreorder) :=
  have _h97 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h98 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition2N6CL2QKITK5
  propLogic2MUNLGQSMBXY _ _ _ _ _ Shared00.fact4WJLSJXGPYTC Shared00.factZWXI3AVTVBPE («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factK3PEQBCOH3N6 : ¬(TopologyByExample.DyadicSpace (spG4MNWOPE4KQO)) :=
  have _h101 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h102 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition2N6CL2QKITK5
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factXL5FRITCNBE5 («conditional_rule.product-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factAEOJF3IBA4IY : ¬(TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicHSOW4744KAQM _ _ Shared00.factPKUXGHPLNBNU (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factVGOGFFIAGV65 : ¬(TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicBTI3WTX5LYSO _ _ factAEOJF3IBA4IY (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factWIFOGHOQRUGM : ¬(TopologyByExample.EberleinCompactSpace (spG4MNWOPE4KQO)) :=
  have _h109 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h110 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition2N6CL2QKITK5
  propLogicEORSNBC7IGRK _ _ _ factVGOGFFIAGV65 («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factRGLMBV3A72PS : ¬(TopologyByExample.CorsonCompactSpace (spG4MNWOPE4KQO)) :=
  have _h113 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h114 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition2N6CL2QKITK5
  propLogicEORSNBC7IGRK _ _ _ factAEOJF3IBA4IY («conditional_rule.product-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact74FQAGC3YCPT : ¬(PreconnectedSpace (spG4MNWOPE4KQO)) :=
  have _h117 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h118 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition2N6CL2QKITK5
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factYNUVKO4TE2EY («conditional_rule.product-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factBLO5RDDWB2JU : CompactSpace (spG4MNWOPE4KQO) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.fact4WJLSJXGPYTC Shared00.fact7YDBE7P2X2UL (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factM5MPRHCKCQ6J : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogicBTI3WTX5LYSO _ _ Shared00.factKKRTZSTH62TP (fun _ ↦ «conditional_rule.noetherian-implies-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factCP6WAQLTYK6T : ¬(Finite TopologyByExample.SineInsertionConstruction.Space) :=
  propLogicHSOW4744KAQM _ _ factM5MPRHCKCQ6J (fun _ ↦ «conditional_rule.finite-implies-noetherian» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact57YEOXEZFDPY : ¬(Finite (spZL4ZA4WLRYC3)) :=
  propLogicFV2LFWBCLOWO _ _ _ factCP6WAQLTYK6T («conditional_rule.sum-finite» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factEHQHR4P2DJ4W : ¬(Countable (spZL4ZA4WLRYC3)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factCILXCDWPQ42C («conditional_rule.sum-countable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factTY2SQ4R6EW5S : ExtremallyDisconnected TopologyByExample.MeasureAlgebraStoneSpace.Space := TopologyByExample.MeasureAlgebraStoneSpace.extremallyDisconnected
private theorem fact657E6WZH7ZII : TopologyByExample.FSpace TopologyByExample.MeasureAlgebraStoneSpace.Space :=
  propLogic2ONNXVYZFURY _ _ factTY2SQ4R6EW5S (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem factGZNOCPVCF6KN : CompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space := TopologyByExample.MeasureAlgebraStoneSpace.compactSpace
private theorem factZFFLZHK4M7OK : T2Space TopologyByExample.MeasureAlgebraStoneSpace.Space := TopologyByExample.MeasureAlgebraStoneSpace.t2Space
private theorem factH62JJQS7AIZB : ¬(Finite TopologyByExample.MeasureAlgebraStoneSpace.Space) := TopologyByExample.MeasureAlgebraStoneSpace.not_finite
private theorem factN4Z5IU53NYFQ : TopologyByExample.ContainsBetaNat TopologyByExample.MeasureAlgebraStoneSpace.Space :=
  propLogicGNMDZKDMK7SW _ _ _ _ _ fact657E6WZH7ZII factGZNOCPVCF6KN factZFFLZHK4M7OK factH62JJQS7AIZB (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (h4 := h4))
private theorem factLJ4OLA6QYU25 : ¬(Cardinal.mk TopologyByExample.MeasureAlgebraStoneSpace.Space ≤ Cardinal.continuum) :=
  propLogic27A7SAUGIGCQ _ _ factN4Z5IU53NYFQ (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem factTOCKVCVYNEXA : ¬(Cardinal.mk (spZL4ZA4WLRYC3) ≤ Cardinal.continuum) :=
  propLogic6X4LPGK4BAIJ _ _ _ factLJ4OLA6QYU25 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factJ5XTEXSBFU46 : TopologyByExample.WeightAtMostContinuum TopologyByExample.MeasureAlgebraStoneSpace.Space := TopologyByExample.MeasureAlgebraStoneSpace.weightAtMostContinuum
private theorem fact64BLBIUN5VGO : TopologyByExample.WeightAtMostContinuum (spZL4ZA4WLRYC3) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factJ5XTEXSBFU46 Shared00.factDQJI6F5T3IRJ («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factR33IXTWFC56J : ¬(TopologicalSpace.SeparableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) := TopologyByExample.MeasureAlgebraStoneSpace.not_separableSpace
private theorem factJ3ZFB4YWSHUS : ¬(TopologyByExample.DyadicSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factJ5XTEXSBFU46 factR33IXTWFC56J (fun _ _ ↦ «conditional_rule.dyadic-weight-at-most-c-implies-separable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem factK53RADR7OJ3B : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic35ABAMOZBBM3 _ _ _ factGZNOCPVCF6KN factJ3ZFB4YWSHUS (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem factT63KPQXLVYIP : ¬(TopologicalSpace.MetrizableSpace (spZL4ZA4WLRYC3)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factK53RADR7OJ3B («conditional_rule.sum-metrizable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factDCYNCXAV2STI : ¬(TopologicalSpace.SeparableSpace (spZL4ZA4WLRYC3)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factR33IXTWFC56J («conditional_rule.sum-separable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factMSBJDLMRSSXD : ∀ S : Set (Set TopologyByExample.MeasureAlgebraStoneSpace.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := TopologyByExample.MeasureAlgebraStoneSpace.countableChainCondition
private theorem factZUY77FSDSHP3 : TopologicalSpace.SeparableSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic2ONNXVYZFURY _ _ Shared00.factAUU37Q44PXNP (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factOIQMZOSHLQFZ : ∀ S : Set (Set TopologyByExample.SineInsertionConstruction.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogicOVQ5B3QYRHE2 _ _ factZUY77FSDSHP3 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factR7PFA25JRQD3 : ∀ S : Set (Set (spZL4ZA4WLRYC3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogicEZ2KJRZJYXM4 _ _ _ factMSBJDLMRSSXD factOIQMZOSHLQFZ («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factLVYS6UHOH4IS : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.MeasureAlgebraStoneSpace.Space :=
  propLogicB6XQEAJICZUX _ _ _ factTY2SQ4R6EW5S factZFFLZHK4M7OK (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem factU2H2Q4HAOLBN : ¬(DiscreteTopology TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogicYBXLQPAK6EFF _ _ _ factGZNOCPVCF6KN factH62JJQS7AIZB (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact26CSYGA2T5WO : ¬(FrechetUrysohnSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic7P4VMALEVM6E _ _ _ factLVYS6UHOH4IS factU2H2Q4HAOLBN (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact5ZX7ANB36O64 : ¬(FirstCountableTopology TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogicHSOW4744KAQM _ _ fact26CSYGA2T5WO (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem factDUTYLCXEQ5OJ : ¬(FirstCountableTopology (spZL4ZA4WLRYC3)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact5ZX7ANB36O64 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factKAOFDQGEMC3D : ¬(FrechetUrysohnSpace (spZL4ZA4WLRYC3)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact26CSYGA2T5WO («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factQ2GV4WQJ4FFY : ¬(SequentialSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic4UB2S7LKD7V7 _ _ _ factLVYS6UHOH4IS factU2H2Q4HAOLBN (fun _ _ ↦ «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem factERTWQLT62LUU : ¬(SequentialSpace (spZL4ZA4WLRYC3)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factQ2GV4WQJ4FFY («conditional_rule.sum-sequential» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factLDSUEW76REKV : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic5WFBFOOQH3TN _ _ factN4Z5IU53NYFQ (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem factRWU4HNNZBSAM : ¬(TopologyByExample.CountablyTightSpace (spZL4ZA4WLRYC3)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factLDSUEW76REKV («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factPWFDCEPACUM7 : ¬(SeqCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic7P4VMALEVM6E _ _ _ factLVYS6UHOH4IS factH62JJQS7AIZB (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem factUVCGD6QXBWSY : ¬(TopologyByExample.RadialSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogicZZGHTQPGM6GV _ _ _ factGZNOCPVCF6KN factPWFDCEPACUM7 (fun _ _ ↦ «conditional_rule.compact-radial-implies-sequentially-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem factG3FCLRFY2LJK : ¬(TopologyByExample.RadialSpace (spZL4ZA4WLRYC3)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factUVCGD6QXBWSY («conditional_rule.sum-radial» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact6CUYFC3QILUR : ¬(SeqCompactSpace (spZL4ZA4WLRYC3)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factPWFDCEPACUM7 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact2MNZSOLI56IH : TopologyByExample.HasNontrivialConvergentSequence (spZL4ZA4WLRYC3) :=
  propLogicJLNDTZPK3LVZ _ _ _ Shared00.fact564KUAYGATCE («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factTM4XCFXCW4RN : TopologyByExample.ContainsBetaNat (spZL4ZA4WLRYC3) :=
  propLogicVQRFM6QVM4GF _ _ _ factN4Z5IU53NYFQ («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact5PSF553O3ZKD : ¬(TopologyByExample.AnticompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogicPO62FX7M2V75 _ _ _ factGZNOCPVCF6KN factH62JJQS7AIZB (fun _ _ ↦ «conditional_rule.anticompact-compact-implies-finite» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem factPEQATGRB4EPI : ¬(TopologyByExample.GDeltaSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic7P4VMALEVM6E _ _ _ factLVYS6UHOH4IS fact5PSF553O3ZKD (fun _ _ ↦ «conditional_rule.sequentially-discrete-gdelta-space-implies-anticompact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem factNLMNANNRV3WQ : ¬(PerfectlyNormalSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogicBTI3WTX5LYSO _ _ factPEQATGRB4EPI (fun _ ↦ «conditional_rule.perfectly-normal-implies-gdelta-space» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem factVACIJOT6TLZQ : ¬(PerfectlyNormalSpace (spZL4ZA4WLRYC3)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factNLMNANNRV3WQ («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factQE6WHLWYJTWI : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogicJ54KLJ3CLPXU _ _ _ _ factGZNOCPVCF6KN factZFFLZHK4M7OK fact26CSYGA2T5WO (fun _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-implies-frechet-urysohn» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact7NWNO4DQDAV6 : ¬(TopologyByExample.HereditarilyParacompactSpace (spZL4ZA4WLRYC3)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factQE6WHLWYJTWI («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factPZDJHSBVT3M2 : ¬(CompletelyNormalSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic27A7SAUGIGCQ _ _ factN4Z5IU53NYFQ (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem factF7RFQKGVAPDO : ¬(CompletelyNormalSpace (spZL4ZA4WLRYC3)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factPZDJHSBVT3M2 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact26PVA5ASOVIK : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogicHSOW4744KAQM _ _ factR33IXTWFC56J (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem factEWHOXEVYUIFI : ¬(TopologyByExample.HereditarilySeparableSpace (spZL4ZA4WLRYC3)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact26PVA5ASOVIK («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factOGKBVD6IYYIX : ¬(TopologyByExample.ScatteredSpace (spZL4ZA4WLRYC3)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factEUAVOGUMJNTK («conditional_rule.sum-scattered» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factBPSQZPN4YSCG : ¬(ZeroDimensionalSpace (spZL4ZA4WLRYC3)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factSFOY7CFT7Z7L («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact2VEHY42TTZCP : ¬(ExtremallyDisconnected (spZL4ZA4WLRYC3)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factY7MUKWWJAOC2 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact76Z5A2X7IVLF : ¬(TopologyByExample.FSpace (spZL4ZA4WLRYC3)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factFQIKYRLOKIAU («conditional_rule.sum-f-space» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factUNEQPDVETLPD : ¬(∃ o : LinearOrder (spZL4ZA4WLRYC3), @OrderTopology (spZL4ZA4WLRYC3) _ o.toPreorder) :=
  propLogicMCLWPFQYMM7N _ _ _ _ _ factGZNOCPVCF6KN Shared00.factU7327HKGUHSV Shared00.factMVCELT3VKN66 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factTGL7XJCMUZBK : ¬(TopologyByExample.DyadicSpace (spZL4ZA4WLRYC3)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factJ3ZFB4YWSHUS («conditional_rule.sum-dyadic» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factECCC7ADS77Q2 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogicYBXLQPAK6EFF _ _ _ factMSBJDLMRSSXD factK53RADR7OJ3B (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (h2 := h2))
private theorem fact3QZO6IFTRI77 : ¬(TopologyByExample.EberleinCompactSpace (spZL4ZA4WLRYC3)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factECCC7ADS77Q2 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factOEHS4ND72BUD : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogicHSOW4744KAQM _ _ fact26CSYGA2T5WO (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem factFYOUVOD7Z7ZN : ¬(TopologyByExample.CorsonCompactSpace (spZL4ZA4WLRYC3)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factOEHS4ND72BUD («conditional_rule.sum-corson-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionQVSGH7H6MHHU : Nonempty TopologyByExample.MeasureAlgebraStoneSpace.Space := by
  have h227 : Nonempty TopologyByExample.MeasureAlgebraStoneSpace.Space := TopologyByExample.MeasureAlgebraStoneSpace.nonempty
  exact h227
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionMCTCSG7SBOVM : Nonempty TopologyByExample.SineInsertionConstruction.Space := by
  have h229 : Nonempty TopologyByExample.SineInsertionConstruction.Space := inferInstance
  exact h229
private theorem factXZ2NQFLWLXNC : ¬(PreconnectedSpace (spZL4ZA4WLRYC3)) :=
  have _h228 : Nonempty TopologyByExample.MeasureAlgebraStoneSpace.Space := conditionQVSGH7H6MHHU
  have _h230 : Nonempty TopologyByExample.SineInsertionConstruction.Space := conditionMCTCSG7SBOVM
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factG5M6BSRDMFGH : CompactSpace (spZL4ZA4WLRYC3) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factGZNOCPVCF6KN Shared00.factU7327HKGUHSV («conditional_rule.sum-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factWEKKPLCLRCMV : T2Space (spZL4ZA4WLRYC3) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factZFFLZHK4M7OK Shared00.factQM3XS4CFQSZK («conditional_rule.sum-t2» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factG4Z5SW46W6T2 : ¬(Finite (spXHF6HSDRACZF)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factFQKAQDVCYZC7 («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact6YFHKLLCB7IP : ¬(Countable (spXHF6HSDRACZF)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factWH6HOEJ2V4Q6 («conditional_rule.sum-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factUSABOUYMTZZL : ¬(Cardinal.mk (spXHF6HSDRACZF) ≤ Cardinal.continuum) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factDEBE6IUXNGFQ («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factL7OFR4XL4N3O : ¬(TopologyByExample.WeightAtMostContinuum (spXHF6HSDRACZF)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact6DWMH6SKLV7F («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factXL5Q73YXRWHJ : ¬(TopologicalSpace.MetrizableSpace (spXHF6HSDRACZF)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factPR5S4H7ZNX2D («conditional_rule.sum-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factMZPBAOYDO2YL : ¬(TopologicalSpace.SeparableSpace (spXHF6HSDRACZF)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factER7QJZGDO7KY («conditional_rule.sum-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factRBQIACOSEAIP : ¬(∀ S : Set (Set (spXHF6HSDRACZF)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factZVCKO4AFFPXF («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factHPVSVGEON6Q7 : ¬(FirstCountableTopology (spXHF6HSDRACZF)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factDTVAOUG7MAUL («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factOY6FT6C5354V : ¬(FrechetUrysohnSpace (spXHF6HSDRACZF)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factPKUXGHPLNBNU («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factXFYITI6PSLWV : ¬(SequentialSpace (spXHF6HSDRACZF)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factE763N4FKNJ4K («conditional_rule.sum-sequential» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factEXGN4XZ4JNOF : ¬(TopologyByExample.CountablyTightSpace (spXHF6HSDRACZF)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factU3GB6ULNG6PR («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factWORFY5H4ZGEZ : TopologyByExample.RadialSpace (spXHF6HSDRACZF) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factDW5VBLM4TWIX Shared00.factXDSGXKHRDHY7 («conditional_rule.sum-radial» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factZSSRUDVXIPYQ : SeqCompactSpace (spXHF6HSDRACZF) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factYGZG7QJKMZ7F Shared00.factO4I6DT6P2TF2 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factCXU4TMA3CYRO : TopologyByExample.HasNontrivialConvergentSequence (spXHF6HSDRACZF) :=
  propLogic6MSAPPXFRMD7 _ _ _ Shared00.factSRRF2PPWFUPQ («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact72EFGGHHA2A4 : ¬(TopologyByExample.ContainsBetaNat (spXHF6HSDRACZF)) :=
  propLogicSDYYPOFVIXUN _ _ _ Shared00.fact6OWNHUPOCXLM Shared00.factTH4KO2XCZMLJ («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factM57D7ZS7EHVI : ¬(PerfectlyNormalSpace (spXHF6HSDRACZF)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factEQKV4KHPLLF3 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factHLH6CQBZ4YDJ : ¬(TopologyByExample.HereditarilyParacompactSpace (spXHF6HSDRACZF)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact6ROQQOQTFA5G («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factBK3FSSXJXCUV : CompletelyNormalSpace (spXHF6HSDRACZF) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factPQHVF2AGLFBD Shared00.factO6TREBAM5TBR («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factZ6RAJC4L7OIF : ¬(TopologyByExample.HereditarilySeparableSpace (spXHF6HSDRACZF)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factZHB4VHYFTL2F («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factJ2HRK7A7I3TJ : ¬(TopologyByExample.ScatteredSpace (spXHF6HSDRACZF)) :=
  propLogicEORSNBC7IGRK _ _ _ fact3R4ABHCNG7DK («conditional_rule.sum-scattered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factZYBDVRP6KZ7G : ¬(ZeroDimensionalSpace (spXHF6HSDRACZF)) :=
  propLogicEORSNBC7IGRK _ _ _ factAVLZFL4I7HBP («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factQE6T3STLLXUJ : ¬(ExtremallyDisconnected (spXHF6HSDRACZF)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact4TQE5EMTVIBU («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factWIAHVUDLKKUP : ¬(TopologyByExample.FSpace (spXHF6HSDRACZF)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factQJ3OAQK5RQHC («conditional_rule.sum-f-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factOTL2RUTOXJBD : ¬(∃ o : LinearOrder (spXHF6HSDRACZF), @OrderTopology (spXHF6HSDRACZF) _ o.toPreorder) :=
  propLogic2ZOTYS5NKFXK _ _ _ _ _ Shared00.fact4WJLSJXGPYTC Shared00.fact7YDBE7P2X2UL Shared00.factZWXI3AVTVBPE («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factJXUH5Y7QXCLW : ¬(TopologyByExample.DyadicSpace (spXHF6HSDRACZF)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factXL5FRITCNBE5 («conditional_rule.sum-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factFRK5SCTKF5IL : ¬(TopologyByExample.EberleinCompactSpace (spXHF6HSDRACZF)) :=
  propLogicEORSNBC7IGRK _ _ _ factVGOGFFIAGV65 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factPJTEFHBAZICD : ¬(TopologyByExample.CorsonCompactSpace (spXHF6HSDRACZF)) :=
  propLogicEORSNBC7IGRK _ _ _ factAEOJF3IBA4IY («conditional_rule.sum-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factBVI6ASMVN575 : ¬(PreconnectedSpace (spXHF6HSDRACZF)) :=
  have _h291 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h292 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition2N6CL2QKITK5
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factBXI2OG4UGXFK : CompactSpace (spXHF6HSDRACZF) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact4WJLSJXGPYTC Shared00.fact7YDBE7P2X2UL («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factLKWDXTBD25QH : T2Space (spXHF6HSDRACZF) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factCYRCHJDVSCFT Shared00.factCPTUS6S7DHNH («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact3OII5DAZIVAR : ¬(TopologyByExample.FSpace TopologyByExample.BetaNatIdentifiedPair.Space) := TopologyByExample.BetaNatIdentifiedPair.not_fSpace
private theorem fact3CE6M4MMPAFG : ¬(Finite TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogicBTI3WTX5LYSO _ _ fact3OII5DAZIVAR (fun _ ↦ «conditional_rule.finite-implies-f-space» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact5SNFWW3WMVXK : ¬(Finite (spSPVAYWTTCTCY)) :=
  propLogicEORSNBC7IGRK _ _ _ fact3CE6M4MMPAFG («conditional_rule.sum-finite» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem factM7BUSHEF6DDP : CompactSpace TopologyByExample.BetaNatIdentifiedPair.Space := TopologyByExample.BetaNatIdentifiedPair.compactSpace
private theorem factOJAJUNFMVFHD : TopologyByExample.ContainsBetaNat TopologyByExample.BetaNatIdentifiedPair.Space := TopologyByExample.BetaNatIdentifiedPair.containsBetaNat
private theorem fact36FBSPNMDF4R : T2Space TopologyByExample.BetaNatIdentifiedPair.Space := TopologyByExample.BetaNatIdentifiedPair.t2Space
private theorem factX7TCQBDTIWNS : ¬(SeqCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogicAMRZNMI74BUA _ _ _ factOJAJUNFMVFHD fact36FBSPNMDF4R (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem factD7QUAD73OWKW : ¬(Countable TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogicZZGHTQPGM6GV _ _ _ factM7BUSHEF6DDP factX7TCQBDTIWNS (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem factANLIGHWEOOKM : ¬(Countable (spSPVAYWTTCTCY)) :=
  propLogicEORSNBC7IGRK _ _ _ factD7QUAD73OWKW («conditional_rule.sum-countable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem factBAMQ2XO5ER4W : ¬(Cardinal.mk TopologyByExample.BetaNatIdentifiedPair.Space ≤ Cardinal.continuum) :=
  propLogic27A7SAUGIGCQ _ _ factOJAJUNFMVFHD (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact5TW6EZTKHTNG : ¬(Cardinal.mk (spSPVAYWTTCTCY) ≤ Cardinal.continuum) :=
  propLogicEORSNBC7IGRK _ _ _ factBAMQ2XO5ER4W («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact33455CIW4SBV : TopologicalSpace.SeparableSpace TopologyByExample.BetaNatIdentifiedPair.Space := TopologyByExample.BetaNatIdentifiedPair.separableSpace
private theorem factIBHINF43JPSX : ZeroDimensionalSpace TopologyByExample.BetaNatIdentifiedPair.Space := TopologyByExample.BetaNatIdentifiedPair.zeroDimensionalSpace
private theorem factIDKHYM6AD6CL : CompletelyRegularSpace TopologyByExample.BetaNatIdentifiedPair.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factIBHINF43JPSX (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem factCXPMW4UHEHND : RegularSpace TopologyByExample.BetaNatIdentifiedPair.Space :=
  propLogic2ONNXVYZFURY _ _ factIDKHYM6AD6CL (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem factOAHO6OSBJ56A : TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaNatIdentifiedPair.Space :=
  propLogicIRMZMUXRMMDI _ _ _ fact33455CIW4SBV factCXPMW4UHEHND (fun _ _ ↦ «conditional_rule.separable-regular-implies-weight-at-most-c» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem factKIV5HLDVYRO2 : TopologyByExample.WeightAtMostContinuum (spSPVAYWTTCTCY) :=
  propLogicWZFWVUAVDWQS _ _ _ factJ5XTEXSBFU46 factOAHO6OSBJ56A («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact7MNS5FRTBD63 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic5WFBFOOQH3TN _ _ factOJAJUNFMVFHD (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-hereditarily-paracompact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem factB2NZ7ORCGMRI : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogicBTI3WTX5LYSO _ _ fact7MNS5FRTBD63 (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact4DARLRVGNNHI : ¬(TopologicalSpace.MetrizableSpace (spSPVAYWTTCTCY)) :=
  propLogicEORSNBC7IGRK _ _ _ factB2NZ7ORCGMRI («conditional_rule.sum-metrizable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact2RY5QU72JNLW : ¬(TopologicalSpace.SeparableSpace (spSPVAYWTTCTCY)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factR33IXTWFC56J («conditional_rule.sum-separable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem factCQLZPRKDMRNG : ∀ S : Set (Set TopologyByExample.BetaNatIdentifiedPair.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogicOVQ5B3QYRHE2 _ _ fact33455CIW4SBV (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem factMDIZIGJBREQQ : ∀ S : Set (Set (spSPVAYWTTCTCY)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogicWZFWVUAVDWQS _ _ _ factMSBJDLMRSSXD factCQLZPRKDMRNG («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem factK3MWZJNWDFYW : T1Space TopologyByExample.BetaNatIdentifiedPair.Space :=
  propLogicOVQ5B3QYRHE2 _ _ fact36FBSPNMDF4R (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem factSJNLWY4USEXL : ¬(∀ x : TopologyByExample.BetaNatIdentifiedPair.Space, IsGδ ({x} : Set TopologyByExample.BetaNatIdentifiedPair.Space)) :=
  propLogic5WFBFOOQH3TN _ _ factOJAJUNFMVFHD (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-gdelta-points» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem factENIQA4ZVMHKO : ¬(FirstCountableTopology TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factK3MWZJNWDFYW factSJNLWY4USEXL (fun _ _ ↦ «conditional_rule.first-countable-t1-implies-gdelta-points» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem factLQKHSR6E7MFD : ¬(FirstCountableTopology (spSPVAYWTTCTCY)) :=
  propLogicEORSNBC7IGRK _ _ _ factENIQA4ZVMHKO («conditional_rule.sum-first-countable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact5BRSFUA2NHEN : ¬(TopologyByExample.RadialSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic5WFBFOOQH3TN _ _ factOJAJUNFMVFHD (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-radial» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem factTEWNLTYGZT6S : ¬(FrechetUrysohnSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogicHSOW4744KAQM _ _ fact5BRSFUA2NHEN (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact3XNJKZHNI4JT : ¬(FrechetUrysohnSpace (spSPVAYWTTCTCY)) :=
  propLogicEORSNBC7IGRK _ _ _ factTEWNLTYGZT6S («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem factQ7H3CQQNAACT : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic5WFBFOOQH3TN _ _ factOJAJUNFMVFHD (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem factY3XHL4YY2AIQ : ¬(SequentialSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogicBTI3WTX5LYSO _ _ factQ7H3CQQNAACT (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem factBM2H7APQB4RY : ¬(SequentialSpace (spSPVAYWTTCTCY)) :=
  propLogicEORSNBC7IGRK _ _ _ factY3XHL4YY2AIQ («conditional_rule.sum-sequential» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem factA2HYVWR6QWUM : ¬(TopologyByExample.CountablyTightSpace (spSPVAYWTTCTCY)) :=
  propLogicEORSNBC7IGRK _ _ _ factQ7H3CQQNAACT («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem factVSXBBJ2RSLQU : ¬(TopologyByExample.RadialSpace (spSPVAYWTTCTCY)) :=
  propLogicEORSNBC7IGRK _ _ _ fact5BRSFUA2NHEN («conditional_rule.sum-radial» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem factFFJXXE6APW2W : ¬(SeqCompactSpace (spSPVAYWTTCTCY)) :=
  propLogicEORSNBC7IGRK _ _ _ factX7TCQBDTIWNS («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem factSB7IK74SBDMW : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic27A7SAUGIGCQ _ _ factLVYS6UHOH4IS (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact4XXTBPXU3VPN : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaNatIdentifiedPair.Space) := TopologyByExample.BetaNatIdentifiedPair.not_hasNontrivialConvergentSequence
private theorem factIVPF3JMDSJ2S : ¬(TopologyByExample.HasNontrivialConvergentSequence (spSPVAYWTTCTCY)) :=
  propLogicSDYYPOFVIXUN _ _ _ factSB7IK74SBDMW fact4XXTBPXU3VPN («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem factJW2C5OVX55DV : TopologyByExample.ContainsBetaNat (spSPVAYWTTCTCY) :=
  propLogic6HVVHUFGWDES _ _ _ factOJAJUNFMVFHD («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact3GRTISVV4AZD : ¬(CompletelyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic27A7SAUGIGCQ _ _ factOJAJUNFMVFHD (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem factGMTL7KC43W6P : ¬(PerfectlyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogicBTI3WTX5LYSO _ _ fact3GRTISVV4AZD (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem factRCDOR7D2PYLO : ¬(PerfectlyNormalSpace (spSPVAYWTTCTCY)) :=
  propLogicEORSNBC7IGRK _ _ _ factGMTL7KC43W6P («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem factFFXWRMRRC25H : ¬(TopologyByExample.HereditarilyParacompactSpace (spSPVAYWTTCTCY)) :=
  propLogicEORSNBC7IGRK _ _ _ fact7MNS5FRTBD63 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem factWY3JRBWZ72Z5 : ¬(CompletelyNormalSpace (spSPVAYWTTCTCY)) :=
  propLogicEORSNBC7IGRK _ _ _ fact3GRTISVV4AZD («conditional_rule.sum-completely-normal» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem factTDRBNWLGCOLS : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogicBTI3WTX5LYSO _ _ factQ7H3CQQNAACT (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact67JELPUQUV7U : ¬(TopologyByExample.HereditarilySeparableSpace (spSPVAYWTTCTCY)) :=
  propLogicEORSNBC7IGRK _ _ _ factTDRBNWLGCOLS («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact75MDZNUD2WJT : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic5WFBFOOQH3TN _ _ factOJAJUNFMVFHD (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-scattered» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact4JJK3XBU2SB5 : ¬(TopologyByExample.ScatteredSpace (spSPVAYWTTCTCY)) :=
  propLogicEORSNBC7IGRK _ _ _ fact75MDZNUD2WJT («conditional_rule.sum-scattered» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem factLFQPP7YKCX52 : TopologyByExample.CompactTests.KOmega false TopologyByExample.MeasureAlgebraStoneSpace.Space :=
  propLogic2ONNXVYZFURY _ _ factGZNOCPVCF6KN (fun _ ↦ «conditional_rule.compact-implies-k-omega-1-space» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact52JD74MVQHCY : TopologyByExample.KCSquare TopologyByExample.MeasureAlgebraStoneSpace.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factZFFLZHK4M7OK (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem factVIHOLMMXKJUG : TopologyByExample.SemiregularSpace TopologyByExample.MeasureAlgebraStoneSpace.Space :=
  propLogicVXPYTCAQVOBL _ _ _ factLFQPP7YKCX52 fact52JD74MVQHCY (fun h1 _ ↦ «conditional_rule.k-omega-1-space-kc-square-implies-semiregular» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (h1 := h1))
private theorem factNDX7NZXVNJA3 : ZeroDimensionalSpace TopologyByExample.MeasureAlgebraStoneSpace.Space :=
  propLogicVXPYTCAQVOBL _ _ _ factTY2SQ4R6EW5S factVIHOLMMXKJUG (fun _ _ ↦ «conditional_rule.extremally-disconnected-semiregular-implies-zero-dimensional» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem factSAZFKWYPYNN2 : ZeroDimensionalSpace (spSPVAYWTTCTCY) :=
  propLogicWZFWVUAVDWQS _ _ _ factNDX7NZXVNJA3 factIBHINF43JPSX («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem factNOUEDAWUNIOE : ¬(ExtremallyDisconnected TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogicHSOW4744KAQM _ _ fact3OII5DAZIVAR (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem factSA3NISVUG4DA : ¬(ExtremallyDisconnected (spSPVAYWTTCTCY)) :=
  propLogicEORSNBC7IGRK _ _ _ factNOUEDAWUNIOE («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem factDSNSJHFEFOQL : ¬(TopologyByExample.FSpace (spSPVAYWTTCTCY)) :=
  propLogicEORSNBC7IGRK _ _ _ fact3OII5DAZIVAR («conditional_rule.sum-f-space» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factNT6KIWTQVDKC : ¬(∃ o : LinearOrder TopologyByExample.BetaNatIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaNatIdentifiedPair.Space _ o.toPreorder) := by
  have h400 : (∃ o : LinearOrder TopologyByExample.BetaNatIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaNatIdentifiedPair.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.BetaNatIdentifiedPair.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space)
  have h399 : ¬(∃ o : LinearOrder TopologyByExample.BetaNatIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaNatIdentifiedPair.Space _ o.toPreorder) := propLogicBTI3WTX5LYSO (CompletelyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space) (∃ o : LinearOrder TopologyByExample.BetaNatIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaNatIdentifiedPair.Space _ o.toPreorder) fact3GRTISVV4AZD h400
  exact h399
private theorem fact7QIKF7IHKHPG : ¬(∃ o : LinearOrder (spSPVAYWTTCTCY), @OrderTopology (spSPVAYWTTCTCY) _ o.toPreorder) :=
  propLogicWLSQJ2RNPE6Z _ _ _ _ _ factGZNOCPVCF6KN factM7BUSHEF6DDP factNT6KIWTQVDKC («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem factVWIFJT76DP4D : ¬(TopologyByExample.DyadicSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogicVAIWCZCIORJ4 _ _ _ fact3CE6M4MMPAFG fact4XXTBPXU3VPN (fun _ h2 ↦ «conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (h2 := h2))
private theorem factNIDOWQ2GFIPL : ¬(TopologyByExample.DyadicSpace (spSPVAYWTTCTCY)) :=
  propLogicEORSNBC7IGRK _ _ _ factVWIFJT76DP4D («conditional_rule.sum-dyadic» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem factBYHPA7PYVZQI : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogicYBXLQPAK6EFF _ _ _ factCQLZPRKDMRNG factB2NZ7ORCGMRI (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (h2 := h2))
private theorem factIGSYSWSLNRQL : ¬(TopologyByExample.EberleinCompactSpace (spSPVAYWTTCTCY)) :=
  propLogicEORSNBC7IGRK _ _ _ factBYHPA7PYVZQI («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem factNW37YO6KWKOF : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogicHSOW4744KAQM _ _ factTEWNLTYGZT6S (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem factDVLGYZN32D4I : ¬(TopologyByExample.CorsonCompactSpace (spSPVAYWTTCTCY)) :=
  propLogicEORSNBC7IGRK _ _ _ factNW37YO6KWKOF («conditional_rule.sum-corson-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionWAZTCQP5FTE2 : Nonempty TopologyByExample.BetaNatIdentifiedPair.Space := by
  have h416 : Nonempty TopologyByExample.BetaNatIdentifiedPair.Space := TopologyByExample.BetaNatIdentifiedPair.nonempty_space
  exact h416
private theorem factYGJH5T3GPRUI : ¬(PreconnectedSpace (spSPVAYWTTCTCY)) :=
  have _h415 : Nonempty TopologyByExample.MeasureAlgebraStoneSpace.Space := conditionQVSGH7H6MHHU
  have _h417 : Nonempty TopologyByExample.BetaNatIdentifiedPair.Space := conditionWAZTCQP5FTE2
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem factTHDIWVUXNGW6 : CompactSpace (spSPVAYWTTCTCY) :=
  propLogicWZFWVUAVDWQS _ _ _ factGZNOCPVCF6KN factM7BUSHEF6DDP («conditional_rule.sum-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem factQH3BCMM6KNSY : T2Space (spSPVAYWTTCTCY) :=
  propLogicWZFWVUAVDWQS _ _ _ factZFFLZHK4M7OK fact36FBSPNMDF4R («conditional_rule.sum-t2» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem factVTTCJEEKPMVU : ¬(IndiscreteTopology TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogicHSOW4744KAQM _ _ factX7TCQBDTIWNS (fun _ ↦ «conditional_rule.indiscrete-implies-sequentially-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem factT7GOYX7WUJYX : ¬(PreconnectedSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factIBHINF43JPSX factVTTCJEEKPMVU (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem factCE6ZUSMRQZRC : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.hasNontrivialConvergentSequence
private theorem factBQPRXUJEFK7W : ¬(Finite TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic2LID34P6SCUI _ _ factCE6ZUSMRQZRC (fun _ ↦ «conditional_rule.finite-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem factFAZFL5QCAZQI : ¬(Finite (spKITVP4P2E5IW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factBQPRXUJEFK7W («conditional_rule.sum-finite» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem factUPZMMXAU2WGX : CompactSpace TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.compactSpace
private theorem factWWFF5YLF4SGA : TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.containsBetaNat
private theorem factWIIELJ43IZT6 : T2Space TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.t2Space
private theorem factWGYQ4P3JYF3R : ¬(SeqCompactSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogicAMRZNMI74BUA _ _ _ factWWFF5YLF4SGA factWIIELJ43IZT6 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem factHX5RS2HYGNMW : ¬(Countable TopologyByExample.CantorCubeContinuum.Space) :=
  propLogicZZGHTQPGM6GV _ _ _ factUPZMMXAU2WGX factWGYQ4P3JYF3R (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem factGSNAETWQUO6T : ¬(Countable (spKITVP4P2E5IW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factHX5RS2HYGNMW («conditional_rule.sum-countable» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem factQX5L6K6OQ33Y : ¬(Cardinal.mk TopologyByExample.CantorCubeContinuum.Space ≤ Cardinal.continuum) :=
  propLogic27A7SAUGIGCQ _ _ factWWFF5YLF4SGA (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem factY7UKR7N7KNWX : ¬(Cardinal.mk (spKITVP4P2E5IW) ≤ Cardinal.continuum) :=
  propLogic6X4LPGK4BAIJ _ _ _ factQX5L6K6OQ33Y («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem factBXMYGRVUQHG2 : TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.weightAtMostContinuum
private theorem factLBVCOBOHF3SD : TopologyByExample.WeightAtMostContinuum (spKITVP4P2E5IW) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factBXMYGRVUQHG2 factJ5XTEXSBFU46 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem factFO5HTSZA5AV4 : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.CantorCubeContinuum.Space) := mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.cantorCubeReal_piCharacter))
private theorem factZZKHGWQOTNQN : ¬(FirstCountableTopology TopologyByExample.CantorCubeContinuum.Space) :=
  propLogicBTI3WTX5LYSO _ _ factFO5HTSZA5AV4 (fun _ ↦ «conditional_rule.first-countable-implies-countable-pi-character» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact75JGGIZD5RSJ : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogicBTI3WTX5LYSO _ _ factZZKHGWQOTNQN (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem factF7UGRIZHIQL4 : ¬(TopologicalSpace.MetrizableSpace (spKITVP4P2E5IW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact75JGGIZD5RSJ («conditional_rule.sum-metrizable» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem factJSIM63OAECFR : ¬(TopologicalSpace.SeparableSpace (spKITVP4P2E5IW)) :=
  propLogicFV2LFWBCLOWO _ _ _ factR33IXTWFC56J («conditional_rule.sum-separable» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem factJ665OG7JBF63 : TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.separableSpace
private theorem fact7C5BMQ3NR67E : ∀ S : Set (Set TopologyByExample.CantorCubeContinuum.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogicOVQ5B3QYRHE2 _ _ factJ665OG7JBF63 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem factNBD6PX6EN46P : ∀ S : Set (Set (spKITVP4P2E5IW)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogicEZ2KJRZJYXM4 _ _ _ fact7C5BMQ3NR67E factMSBJDLMRSSXD («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem factG3FZTCKRAEXF : ¬(FirstCountableTopology (spKITVP4P2E5IW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factZZKHGWQOTNQN («conditional_rule.sum-first-countable» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem factV3JWHHHMSHNW : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeContinuum.Space) := mt TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.cantorCubeReal_tightness))
private theorem factDVUSVAUUV576 : ¬(SequentialSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogicBTI3WTX5LYSO _ _ factV3JWHHHMSHNW (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem factN63T7GPOBF3W : ¬(FrechetUrysohnSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogicHSOW4744KAQM _ _ factDVUSVAUUV576 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem factBEEKCOYEQNGC : ¬(FrechetUrysohnSpace (spKITVP4P2E5IW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factN63T7GPOBF3W («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem factUT6Q3RUICDFG : ¬(SequentialSpace (spKITVP4P2E5IW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factDVUSVAUUV576 («conditional_rule.sum-sequential» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem factX6QFVOHHFNEX : ¬(TopologyByExample.CountablyTightSpace (spKITVP4P2E5IW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factV3JWHHHMSHNW («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact36RUL74A4ML7 : ¬(TopologyByExample.RadialSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic5WFBFOOQH3TN _ _ factWWFF5YLF4SGA (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-radial» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact4SG75YBVIJT7 : ¬(TopologyByExample.RadialSpace (spKITVP4P2E5IW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact36RUL74A4ML7 («conditional_rule.sum-radial» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem factWQMEQJQTBNN2 : ¬(SeqCompactSpace (spKITVP4P2E5IW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factWGYQ4P3JYF3R («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact3Q3TJ3LAOCLO : TopologyByExample.HasNontrivialConvergentSequence (spKITVP4P2E5IW) :=
  propLogicVQRFM6QVM4GF _ _ _ factCE6ZUSMRQZRC («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem factJSX67GURTET6 : TopologyByExample.ContainsBetaNat (spKITVP4P2E5IW) :=
  propLogicVQRFM6QVM4GF _ _ _ factWWFF5YLF4SGA («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem factT5AW7TAW7QLD : ¬(CompletelyNormalSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic27A7SAUGIGCQ _ _ factWWFF5YLF4SGA (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem factW5WWY4KJ2SI4 : ¬(PerfectlyNormalSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogicBTI3WTX5LYSO _ _ factT5AW7TAW7QLD (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact43GC57HCJQXY : ¬(PerfectlyNormalSpace (spKITVP4P2E5IW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factW5WWY4KJ2SI4 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem factLXPVDBVFXLCP : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic5WFBFOOQH3TN _ _ factWWFF5YLF4SGA (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-hereditarily-paracompact» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact6WNDLCZJ2ONC : ¬(TopologyByExample.HereditarilyParacompactSpace (spKITVP4P2E5IW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factLXPVDBVFXLCP («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem factS7L5NRAU6N4F : ¬(CompletelyNormalSpace (spKITVP4P2E5IW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factT5AW7TAW7QLD («conditional_rule.sum-completely-normal» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem factOLYV6Q3FYDYG : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogicBTI3WTX5LYSO _ _ factV3JWHHHMSHNW (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem factVLGYP6MOHICX : ¬(TopologyByExample.HereditarilySeparableSpace (spKITVP4P2E5IW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factOLYV6Q3FYDYG («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact36UVPIUMQJ66 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic5WFBFOOQH3TN _ _ factWWFF5YLF4SGA (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-scattered» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem factZUKEFT5L6QOG : ¬(TopologyByExample.ScatteredSpace (spKITVP4P2E5IW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact36UVPIUMQJ66 («conditional_rule.sum-scattered» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem factMEAHXZOEB3PN : ZeroDimensionalSpace TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.zeroDimensionalSpace
private theorem factHZSIXWGVPIQ3 : ZeroDimensionalSpace (spKITVP4P2E5IW) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factMEAHXZOEB3PN factNDX7NZXVNJA3 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem factHT4DCOOLVB6J : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogicMWKKQGY7A2YT _ _ factCE6ZUSMRQZRC (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem factA5N6I72WSDGX : ¬(ExtremallyDisconnected TopologyByExample.CantorCubeContinuum.Space) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factWIIELJ43IZT6 factHT4DCOOLVB6J (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact5BXFRJ6E4ZS7 : ¬(ExtremallyDisconnected (spKITVP4P2E5IW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factA5N6I72WSDGX («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact5KSVQIRVJDKH : CompletelyRegularSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factMEAHXZOEB3PN (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact3QDBCCUUI3KC : ¬(TopologyByExample.FSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogicXQ3FXTAH5SJH _ _ _ _ fact5KSVQIRVJDKH factWIIELJ43IZT6 factCE6ZUSMRQZRC (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem factLOQF7T4KCBYH : ¬(TopologyByExample.FSpace (spKITVP4P2E5IW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact3QDBCCUUI3KC («conditional_rule.sum-f-space» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factY6HBJTLLE2CR : ¬(∃ o : LinearOrder TopologyByExample.CantorCubeContinuum.Space, @OrderTopology TopologyByExample.CantorCubeContinuum.Space _ o.toPreorder) := by
  have h513 : (∃ o : LinearOrder TopologyByExample.CantorCubeContinuum.Space, @OrderTopology TopologyByExample.CantorCubeContinuum.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.CantorCubeContinuum.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.CantorCubeContinuum.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.CantorCubeContinuum.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.CantorCubeContinuum.Space)
  have h512 : ¬(∃ o : LinearOrder TopologyByExample.CantorCubeContinuum.Space, @OrderTopology TopologyByExample.CantorCubeContinuum.Space _ o.toPreorder) := propLogicBTI3WTX5LYSO (CompletelyNormalSpace TopologyByExample.CantorCubeContinuum.Space) (∃ o : LinearOrder TopologyByExample.CantorCubeContinuum.Space, @OrderTopology TopologyByExample.CantorCubeContinuum.Space _ o.toPreorder) factT5AW7TAW7QLD h513
  exact h512
private theorem factLINYA3QXEWQD : ¬(∃ o : LinearOrder (spKITVP4P2E5IW), @OrderTopology (spKITVP4P2E5IW) _ o.toPreorder) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ factUPZMMXAU2WGX factGZNOCPVCF6KN factY6HBJTLLE2CR («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem factSGBFR2WPHNMQ : ¬(TopologyByExample.DyadicSpace (spKITVP4P2E5IW)) :=
  propLogicFV2LFWBCLOWO _ _ _ factJ3ZFB4YWSHUS («conditional_rule.sum-dyadic» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem factPBQPIIR7IDTS : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogicYBXLQPAK6EFF _ _ _ fact7C5BMQ3NR67E fact75JGGIZD5RSJ (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.CantorCubeContinuum.Space)) (h2 := h2))
private theorem factXU4YS66BGCIS : ¬(TopologyByExample.EberleinCompactSpace (spKITVP4P2E5IW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factPBQPIIR7IDTS («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem factRN67IN4W65KN : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic4UB2S7LKD7V7 _ _ _ factBXMYGRVUQHG2 factQX5L6K6OQ33Y (fun _ _ ↦ «conditional_rule.corson-compact-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem factGFQGBQRIBUO6 : ¬(TopologyByExample.CorsonCompactSpace (spKITVP4P2E5IW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factRN67IN4W65KN («conditional_rule.sum-corson-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionUDPJ2WKFMHK2 : Nonempty TopologyByExample.CantorCubeContinuum.Space := by
  have h526 : Nonempty TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.nonempty
  exact h526
private theorem factOTLPGIZOVBYN : ¬(PreconnectedSpace (spKITVP4P2E5IW)) :=
  have _h527 : Nonempty TopologyByExample.CantorCubeContinuum.Space := conditionUDPJ2WKFMHK2
  have _h528 : Nonempty TopologyByExample.MeasureAlgebraStoneSpace.Space := conditionQVSGH7H6MHHU
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact3VWDZZHBCJGD : CompactSpace (spKITVP4P2E5IW) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factUPZMMXAU2WGX factGZNOCPVCF6KN («conditional_rule.sum-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact54H47565476L : T2Space (spKITVP4P2E5IW) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factWIIELJ43IZT6 factZFFLZHK4M7OK («conditional_rule.sum-t2» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem factM72OP2ZPOLI4 : ¬(Countable TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogicHSOW4744KAQM _ _ factR33IXTWFC56J (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem factK7NKVO2Z36I6 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogicYBXLQPAK6EFF _ _ _ factMSBJDLMRSSXD factR33IXTWFC56J (fun _ h2 ↦ «conditional_rule.scattered-ccc-implies-separable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (h2 := h2))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factJPXSZ2OAAIXH : ¬(∃ o : LinearOrder TopologyByExample.MeasureAlgebraStoneSpace.Space, @OrderTopology TopologyByExample.MeasureAlgebraStoneSpace.Space _ o.toPreorder) := by
  have h539 : (∃ o : LinearOrder TopologyByExample.MeasureAlgebraStoneSpace.Space, @OrderTopology TopologyByExample.MeasureAlgebraStoneSpace.Space _ o.toPreorder) → (ExtremallyDisconnected TopologyByExample.MeasureAlgebraStoneSpace.Space) → (DiscreteTopology TopologyByExample.MeasureAlgebraStoneSpace.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.MeasureAlgebraStoneSpace.Space
    intro h1 h2
    let : ExtremallyDisconnected TopologyByExample.MeasureAlgebraStoneSpace.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-extremally-disconnected-implies-discrete» (X := X) (h1 := h1) : DiscreteTopology TopologyByExample.MeasureAlgebraStoneSpace.Space)
    | exact («conditional_rule.linearly-orderable-extremally-disconnected-implies-discrete» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : DiscreteTopology TopologyByExample.MeasureAlgebraStoneSpace.Space)
  have h538 : ¬(∃ o : LinearOrder TopologyByExample.MeasureAlgebraStoneSpace.Space, @OrderTopology TopologyByExample.MeasureAlgebraStoneSpace.Space _ o.toPreorder) := propLogic4Y7JZ2XRXGXJ (DiscreteTopology TopologyByExample.MeasureAlgebraStoneSpace.Space) (ExtremallyDisconnected TopologyByExample.MeasureAlgebraStoneSpace.Space) (∃ o : LinearOrder TopologyByExample.MeasureAlgebraStoneSpace.Space, @OrderTopology TopologyByExample.MeasureAlgebraStoneSpace.Space _ o.toPreorder) factTY2SQ4R6EW5S factU2H2Q4HAOLBN h539
  exact h538
private theorem factU4EFBYZ4WC7Z : TotallySeparatedSpace TopologyByExample.MeasureAlgebraStoneSpace.Space :=
  propLogicVXPYTCAQVOBL _ _ _ factTY2SQ4R6EW5S factZFFLZHK4M7OK (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem factQ7IK3ZBRLYMI : TotallyDisconnectedSpace TopologyByExample.MeasureAlgebraStoneSpace.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factU4EFBYZ4WC7Z (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem factQCOBJ22XTE7S : ¬(PreconnectedSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factQ7IK3ZBRLYMI factU2H2Q4HAOLBN (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem factDKSTVI3UXSFB : TopologyByExample.DyadicSpace TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.dyadicSpace
private theorem factRQ3UCZOO5P76 : ¬(PreconnectedSpace TopologyByExample.CantorCubeContinuum.Space) := TopologyByExample.CantorCubeContinuum.not_preconnectedSpace
private theorem factGFWDHV3JJBYK : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem factNRZQOQJ42MJB : ¬(∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OpenLongRay.not_countableChainCondition
private theorem fact4YRMU56EA6V5 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay) :=
  propLogicBTI3WTX5LYSO _ _ factNRZQOQJ42MJB (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)))
private theorem fact4PSXUU27DIQJ : ¬(SecondCountableTopology TopologyByExample.OpenLongRay) :=
  propLogicHSOW4744KAQM _ _ fact4YRMU56EA6V5 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
private theorem factU4MM4N7RJPHZ : ¬(SecondCountableTopology (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicFMFBO3QBI4TO _ _ fact4PSXUU27DIQJ («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem factZIUZUMO5D2CH : ¬(SecondCountableTopology (spDEPAQ42YKAAF)) :=
  propLogicCOMKXTUXAOLK _ _ _ _ _ Shared00.fact4OMAANSW3OAS factGFWDHV3JJBYK factU4MM4N7RJPHZ («conditional_rule.wedge-second-countable» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem factDARFWRP44S6N : ¬(Finite (spDEPAQ42YKAAF)) :=
  propLogicHSOW4744KAQM _ _ factZIUZUMO5D2CH (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (spDEPAQ42YKAAF)))
private theorem factIOXPBW44UDLG : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OpenLongRay) := TopologyByExample.Theorems.DispersionSetOnlyMainClosures.openLongRay_not_hasCountableDispersionSet
private theorem factRF3TNQLFR7JJ : ¬(Countable TopologyByExample.OpenLongRay) :=
  propLogicHSOW4744KAQM _ _ factIOXPBW44UDLG (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.OpenLongRay)))
private theorem factG7B3FT3CVSXA : ¬(Countable (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic65OWCPMFE6TS _ _ factRF3TNQLFR7JJ («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem factJYMVFHE5DAUT : ¬(Countable (spDEPAQ42YKAAF)) :=
  propLogic756L63QYE452 _ _ _ _ _ Shared00.fact4OMAANSW3OAS factGFWDHV3JJBYK factG7B3FT3CVSXA («conditional_rule.wedge-countable» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem factKMWZJINZQLEM : ¬(Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum) :=
  propLogicNKU4AAMQSKQG _ _ Shared00.factDEBE6IUXNGFQ («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem factV6BFHAACY5FB : ¬(Cardinal.mk (spDEPAQ42YKAAF) ≤ Cardinal.continuum) :=
  propLogicP5P7ALPFNFJU _ _ _ _ _ Shared00.fact4OMAANSW3OAS factGFWDHV3JJBYK factKMWZJINZQLEM («conditional_rule.wedge-cardinality-at-most-c» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact2T26K76C47YY : ¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) :=
  propLogicNKU4AAMQSKQG _ _ Shared00.fact6DWMH6SKLV7F («conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem factT3HXYGFGBRWH : ¬(TopologyByExample.WeightAtMostContinuum (spDEPAQ42YKAAF)) :=
  propLogicSKHQXGJ5MYBB _ _ _ _ _ Shared00.fact4OMAANSW3OAS factGFWDHV3JJBYK fact2T26K76C47YY («conditional_rule.wedge-weight-at-most-c» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem factPDWYEUSX6EWY : ¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicHSOW4744KAQM _ _ factYQVTORCW4FSN (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact2OR4NUOWN36L : ¬(TopologicalSpace.MetrizableSpace (spDEPAQ42YKAAF)) :=
  propLogicCOMKXTUXAOLK _ _ _ _ _ Shared00.fact4OMAANSW3OAS factGFWDHV3JJBYK factPDWYEUSX6EWY («conditional_rule.wedge-metrizable» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact6PS73B5LFXIS : ¬(TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic65OWCPMFE6TS _ _ fact4YRMU56EA6V5 («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.OpenLongRay)))
private theorem factJU57FPUW2BKQ : ¬(TopologicalSpace.SeparableSpace (spDEPAQ42YKAAF)) :=
  propLogicCOMKXTUXAOLK _ _ _ _ _ Shared00.fact4OMAANSW3OAS factGFWDHV3JJBYK fact6PS73B5LFXIS («conditional_rule.wedge-separable» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem factPOETG7NC6QTN : ¬(∀ S : Set (Set (OnePoint TopologyByExample.OpenLongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic65OWCPMFE6TS _ _ factNRZQOQJ42MJB («conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)))
private theorem factBCP2TV52X6TQ : ¬(∀ S : Set (Set (spDEPAQ42YKAAF)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic756L63QYE452 _ _ _ _ _ Shared00.fact4OMAANSW3OAS factGFWDHV3JJBYK factPOETG7NC6QTN («conditional_rule.wedge-countable-chain-condition» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem factQ74HLNCGXS6H : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instCountablyParacompactSpace
private theorem factTR3I34IEQ3RQ : ¬(LindelofSpace TopologyByExample.OpenLongRay) :=
  propLogicYBXLQPAK6EFF _ _ _ factQ74HLNCGXS6H Shared00.factAGN26JBZK2DK (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.OpenLongRay)))
private theorem factNHUPBJ6KSZDK : ¬(FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicTEVUGE4BC52B _ _ _ Shared00.factUNCEYRTH5C7K factTR3I34IEQ3RQ («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem factNZ5IOLF3QQ6D : ¬(FirstCountableTopology (spDEPAQ42YKAAF)) :=
  propLogic756L63QYE452 _ _ _ _ _ Shared00.fact4OMAANSW3OAS factGFWDHV3JJBYK factNHUPBJ6KSZDK («conditional_rule.wedge-first-countable» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact7VCA4XUWTH7X : ¬(FrechetUrysohnSpace (spDEPAQ42YKAAF)) :=
  propLogic756L63QYE452 _ _ _ _ _ Shared00.fact4OMAANSW3OAS factGFWDHV3JJBYK Shared00.factPKUXGHPLNBNU («conditional_rule.wedge-frechet-urysohn» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem factREXW2LQ23QAR : ¬(SequentialSpace (spDEPAQ42YKAAF)) :=
  propLogicCOMKXTUXAOLK _ _ _ _ _ Shared00.fact4OMAANSW3OAS factGFWDHV3JJBYK Shared00.factE763N4FKNJ4K («conditional_rule.wedge-sequential» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem factCD3BTMRS2XK5 : ¬(TopologyByExample.CountablyTightSpace (spDEPAQ42YKAAF)) :=
  propLogic756L63QYE452 _ _ _ _ _ Shared00.fact4OMAANSW3OAS factGFWDHV3JJBYK Shared00.factU3GB6ULNG6PR («conditional_rule.wedge-countable-tightness» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem factLHR45MMYOPOU : TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogic4PMWLDHUWOJX _ _ Shared00.factC2LD6EID6CN2 («conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem factLPB5MGL622PI : FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogic2ONNXVYZFURY _ _ factLHR45MMYOPOU (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem factPNS5FG55IWU5 : TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogic2ONNXVYZFURY _ _ factLPB5MGL622PI (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem factNCSLJDFAKCTB : TopologyByExample.RadialSpace (spDEPAQ42YKAAF) :=
  propLogic6VE3T535C3BS _ _ _ _ _ Shared00.fact4OMAANSW3OAS factGFWDHV3JJBYK Shared00.factXDSGXKHRDHY7 factPNS5FG55IWU5 («conditional_rule.wedge-radial» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem factILDKMERICQUS : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogic4PMWLDHUWOJX _ _ Shared00.factYGZG7QJKMZ7F («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem factTRVGPNT4STPW : SeqCompactSpace (spDEPAQ42YKAAF) :=
  propLogic6VE3T535C3BS _ _ _ _ _ Shared00.fact4OMAANSW3OAS factGFWDHV3JJBYK Shared00.factO4I6DT6P2TF2 factILDKMERICQUS («conditional_rule.wedge-sequentially-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem factW5KZ77LLSZYO : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OpenLongRay :=
  propLogicX473YDSLEZCU _ _ _ fact4A7QBJ32HIBO factZ7TANQX5OKYJ (fun _ h2 ↦ «conditional_rule.locally-arc-connected-not-has-nontrivial-convergent-sequence-implies-discrete» (X := (TopologyByExample.OpenLongRay)) (h2 := h2))
private theorem factWDAW5AZ4A3Z5 : TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OpenLongRay) :=
  propLogicOVQ5B3QYRHE2 _ _ factW5KZ77LLSZYO (fun _ ↦ «conditional_rule.one-point-compactification-has-nontrivial-convergent-sequence» (X := (TopologyByExample.OpenLongRay)))
private theorem fact4OPC6M3U2GVD : TopologyByExample.HasNontrivialConvergentSequence (spDEPAQ42YKAAF) :=
  propLogicPVT3DUK26CFV _ _ _ _ _ Shared00.fact4OMAANSW3OAS factGFWDHV3JJBYK factWDAW5AZ4A3Z5 («conditional_rule.wedge-has-nontrivial-convergent-sequence» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem factKN4TELSYWFCY : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) :=
  propLogicNKU4AAMQSKQG _ _ Shared00.fact6OWNHUPOCXLM («conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem factSR2X4BW2PG5J : ¬(TopologyByExample.ContainsBetaNat (spDEPAQ42YKAAF)) :=
  propLogicKRCK3BGM3QIF _ _ _ _ _ Shared00.fact4OMAANSW3OAS factGFWDHV3JJBYK Shared00.factTH4KO2XCZMLJ factKN4TELSYWFCY («conditional_rule.wedge-contains-beta-nat» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem factUZ33CDTZKCGL : ¬(PerfectlyNormalSpace (spDEPAQ42YKAAF)) :=
  propLogicCOMKXTUXAOLK _ _ _ _ _ Shared00.fact4OMAANSW3OAS factGFWDHV3JJBYK factYQVTORCW4FSN («conditional_rule.wedge-perfectly-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem factF6J5Q6N2UFXW : ¬(TopologyByExample.HereditarilyParacompactSpace (spDEPAQ42YKAAF)) :=
  propLogicCOMKXTUXAOLK _ _ _ _ _ Shared00.fact4OMAANSW3OAS factGFWDHV3JJBYK Shared00.fact6ROQQOQTFA5G («conditional_rule.wedge-hereditarily-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem factYJHUZ6HA43RB : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) :=
  propLogicFMFBO3QBI4TO _ _ Shared00.factEQKV4KHPLLF3 («conditional_rule.uniform-cone-not-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact3E32ZUGQKIGB : ¬(CompletelyNormalSpace (spDEPAQ42YKAAF)) :=
  propLogicP5P7ALPFNFJU _ _ _ _ _ Shared00.fact4OMAANSW3OAS factGFWDHV3JJBYK factYJHUZ6HA43RB («conditional_rule.wedge-completely-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem factV6NYXRVUQKNY : ¬(TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicBTI3WTX5LYSO _ _ Shared00.factU3GB6ULNG6PR (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factP7MLLRMND7HL : ¬(TopologyByExample.HereditarilySeparableSpace (spDEPAQ42YKAAF)) :=
  propLogicCOMKXTUXAOLK _ _ _ _ _ Shared00.fact4OMAANSW3OAS factGFWDHV3JJBYK factV6NYXRVUQKNY («conditional_rule.wedge-hereditarily-separable» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem factQX3ZF6JES2WK : ¬(TopologyByExample.ScatteredSpace (spDEPAQ42YKAAF)) :=
  propLogicCOMKXTUXAOLK _ _ _ _ _ Shared00.fact4OMAANSW3OAS factGFWDHV3JJBYK fact3R4ABHCNG7DK («conditional_rule.wedge-scattered» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact6FUFYMHDKVCB : ¬(ZeroDimensionalSpace (spDEPAQ42YKAAF)) :=
  propLogicCOMKXTUXAOLK _ _ _ _ _ Shared00.fact4OMAANSW3OAS factGFWDHV3JJBYK factAVLZFL4I7HBP («conditional_rule.wedge-zero-dimensional» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem factQONFLZ6VPDVH : T2Space (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogic2ONNXVYZFURY _ _ Shared00.factCYRCHJDVSCFT (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem factSWXGEEXGEO3V : T2Space (spDEPAQ42YKAAF) :=
  propLogic6VE3T535C3BS _ _ _ _ _ Shared00.fact4OMAANSW3OAS factGFWDHV3JJBYK Shared00.factCPTUS6S7DHNH factQONFLZ6VPDVH («conditional_rule.wedge-t2» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem factGTFHUQJPGITP : ¬(TotallyDisconnectedSpace TopologyByExample.OpenLongRay) :=
  propLogicBTI3WTX5LYSO _ _ factIOXPBW44UDLG (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.OpenLongRay)))
private theorem factZRG74A3ZHJQU : ¬(TotallySeparatedSpace TopologyByExample.OpenLongRay) :=
  propLogicBTI3WTX5LYSO _ _ factGTFHUQJPGITP (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.OpenLongRay)))
private theorem factXATKMZWIIUR3 : ¬(TotallySeparatedSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicFMFBO3QBI4TO _ _ factZRG74A3ZHJQU («conditional_rule.one-point-compactification-totally-separated» (X := (TopologyByExample.OpenLongRay)))
private theorem factZR2DZV345IKW : ¬(TotallySeparatedSpace (spDEPAQ42YKAAF)) :=
  propLogicCOMKXTUXAOLK _ _ _ _ _ Shared00.fact4OMAANSW3OAS factGFWDHV3JJBYK factXATKMZWIIUR3 («conditional_rule.wedge-totally-separated» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact435KD2HDXMRD : ¬(ExtremallyDisconnected (spDEPAQ42YKAAF)) :=
  propLogicPO62FX7M2V75 _ _ _ factSWXGEEXGEO3V factZR2DZV345IKW (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (spDEPAQ42YKAAF)))
private theorem factHC6YSM6DSQLD : CompletelyRegularSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogicXNMFIWURJSDA _ _ _ _ Shared00.factHRVL7DIBQ5TE Shared00.factSSSCJYWGMKME («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.OpenLongRay)))
private theorem factN4CRSZGGZA2B : ¬(TopologyByExample.FSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicXQ3FXTAH5SJH _ _ _ _ factHC6YSM6DSQLD Shared00.factCPTUS6S7DHNH factWDAW5AZ4A3Z5 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factYTEUPTF45LAM : ¬(TopologyByExample.FSpace (spDEPAQ42YKAAF)) :=
  propLogicFYEGRD2A3PUP _ _ _ _ _ Shared00.fact4OMAANSW3OAS factGFWDHV3JJBYK factN4CRSZGGZA2B («conditional_rule.wedge-f-space-reflection» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factALMK3O6IXVSR : ¬(∃ o : LinearOrder (spDEPAQ42YKAAF), @OrderTopology (spDEPAQ42YKAAF) _ o.toPreorder) := by
  have h655 : (∃ o : LinearOrder (spDEPAQ42YKAAF), @OrderTopology (spDEPAQ42YKAAF) _ o.toPreorder) → (CompletelyNormalSpace (spDEPAQ42YKAAF)) := by
    clear * -
    let X : Type _ := spDEPAQ42YKAAF
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (spDEPAQ42YKAAF))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (spDEPAQ42YKAAF))
  have h654 : ¬(∃ o : LinearOrder (spDEPAQ42YKAAF), @OrderTopology (spDEPAQ42YKAAF) _ o.toPreorder) := propLogicBTI3WTX5LYSO (CompletelyNormalSpace (spDEPAQ42YKAAF)) (∃ o : LinearOrder (spDEPAQ42YKAAF), @OrderTopology (spDEPAQ42YKAAF) _ o.toPreorder) fact3E32ZUGQKIGB h655
  exact h654
private theorem factXVHPFQT3S4QC : ¬(TopologyByExample.DyadicSpace (spDEPAQ42YKAAF)) :=
  propLogicBTI3WTX5LYSO _ _ factBCP2TV52X6TQ (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (spDEPAQ42YKAAF)))
private theorem factWVQD3HHJVESQ : ¬(TopologyByExample.EberleinCompactSpace (spDEPAQ42YKAAF)) :=
  propLogic756L63QYE452 _ _ _ _ _ Shared00.fact4OMAANSW3OAS factGFWDHV3JJBYK factVGOGFFIAGV65 («conditional_rule.wedge-eberlein-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem factR7FEVYV7IH2W : ¬(TopologyByExample.CorsonCompactSpace (spDEPAQ42YKAAF)) :=
  propLogic756L63QYE452 _ _ _ _ _ Shared00.fact4OMAANSW3OAS factGFWDHV3JJBYK factAEOJF3IBA4IY («conditional_rule.wedge-corson-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact36SBFV3KL3NB : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact3FLU2GTNEMZZ : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogicOVQ5B3QYRHE2 _ _ fact36SBFV3KL3NB (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem factYMGJIOCO33W2 : PreconnectedSpace (spDEPAQ42YKAAF) :=
  propLogic6QYYBAVIYYYO _ _ _ _ _ Shared00.fact4OMAANSW3OAS factGFWDHV3JJBYK Shared00.fact2IA6JFPZ7FDZ fact3FLU2GTNEMZZ («conditional_rule.wedge-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem factWNLZWMF4ERJY : CompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  have _h670 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  propLogic2ONNXVYZFURY _ _ Shared00.fact4WJLSJXGPYTC (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact5MRDKGOCAPKZ : CompactSpace (spDEPAQ42YKAAF) :=
  propLogic6QYYBAVIYYYO _ _ _ _ _ Shared00.fact4OMAANSW3OAS factGFWDHV3JJBYK Shared00.fact7YDBE7P2X2UL factWNLZWMF4ERJY («conditional_rule.wedge-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem factSFYTCGTGG4WD : ¬(SecondCountableTopology TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogicHSOW4744KAQM _ _ factR33IXTWFC56J (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem factRZYDNKH6UUDH : ¬(SecondCountableTopology (spULQA7HKX5DGP)) :=
  propLogicAHLBXSEGHYIE _ _ factSFYTCGTGG4WD («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact55LTRH5N33GR : ¬(Finite (spULQA7HKX5DGP)) :=
  propLogicHSOW4744KAQM _ _ factRZYDNKH6UUDH (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (spULQA7HKX5DGP)))
private theorem factL2UJFC6QIOOX : ¬(TopologicalSpace.SeparableSpace (spULQA7HKX5DGP)) :=
  propLogicNKU4AAMQSKQG _ _ factR33IXTWFC56J («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem factQL5UGLGDGJU2 : ¬(Countable (spULQA7HKX5DGP)) :=
  propLogicHSOW4744KAQM _ _ factL2UJFC6QIOOX (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (spULQA7HKX5DGP)))
private theorem factL3ALAFSZAOD6 : ¬(Cardinal.mk (spULQA7HKX5DGP) ≤ Cardinal.continuum) :=
  propLogicNKU4AAMQSKQG _ _ factLJ4OLA6QYU25 («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact4PGCKHVNGPHJ : TopologyByExample.WeightAtMostContinuum (spULQA7HKX5DGP) :=
  propLogic4PMWLDHUWOJX _ _ factJ5XTEXSBFU46 («conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem factBRYAMWY52KHY : ¬(TopologicalSpace.MetrizableSpace (spULQA7HKX5DGP)) :=
  propLogicAHLBXSEGHYIE _ _ factK53RADR7OJ3B («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem factNIKCUNMBHKNY : ∀ S : Set (Set (spULQA7HKX5DGP)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic4PMWLDHUWOJX _ _ factMSBJDLMRSSXD («conditional_rule.uniform-cone-countable-chain-condition» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem factLO7DXNSX25VR : ¬(FirstCountableTopology (spULQA7HKX5DGP)) :=
  propLogicNKU4AAMQSKQG _ _ fact5ZX7ANB36O64 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem factQYRKBPZOTRT2 : ¬(FrechetUrysohnSpace (spULQA7HKX5DGP)) :=
  propLogicAHLBXSEGHYIE _ _ fact26CSYGA2T5WO («conditional_rule.uniform-cone-frechet-urysohn-reflection» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem factV3ULTM7MUE7Z : ¬(SequentialSpace (spULQA7HKX5DGP)) :=
  propLogicNKU4AAMQSKQG _ _ factQ2GV4WQJ4FFY («conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem factDRYSNCSIXHVX : ¬(TopologyByExample.CountablyTightSpace (spULQA7HKX5DGP)) :=
  propLogicAHLBXSEGHYIE _ _ factLDSUEW76REKV («conditional_rule.uniform-cone-countable-tightness-reflection» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem factEZYZDEWJ3WGH : ¬(TopologyByExample.RadialSpace (spULQA7HKX5DGP)) :=
  propLogicAHLBXSEGHYIE _ _ factLDSUEW76REKV («conditional_rule.uniform-cone-not-radial-non-countably-tight» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem factCBU56WOOWKAZ : ¬(SeqCompactSpace (spULQA7HKX5DGP)) :=
  propLogicNKU4AAMQSKQG _ _ factPWFDCEPACUM7 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem factG7QZS46ODHJJ : TopologyByExample.HasNontrivialConvergentSequence (spULQA7HKX5DGP) :=
  have _h704 : Nonempty TopologyByExample.MeasureAlgebraStoneSpace.Space := conditionQVSGH7H6MHHU
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact6QJSJK7ZCC4L : TopologyByExample.ContainsBetaNat (spULQA7HKX5DGP) :=
  propLogic4PMWLDHUWOJX _ _ factN4Z5IU53NYFQ («conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem factHV36EJ55A7CM : ¬(PerfectlyNormalSpace (spULQA7HKX5DGP)) :=
  propLogicNKU4AAMQSKQG _ _ factNLMNANNRV3WQ («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem factTTVOZDRPUHCA : T2Space (spULQA7HKX5DGP) :=
  propLogic2ONNXVYZFURY _ _ factZFFLZHK4M7OK (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem factZQ3CBPO57TF2 : ¬(CompletelyNormalSpace (spULQA7HKX5DGP)) :=
  propLogicAHLBXSEGHYIE _ _ factPZDJHSBVT3M2 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem factTFO7745XMUUD : ¬(TopologyByExample.HereditarilyParacompactSpace (spULQA7HKX5DGP)) :=
  propLogic4UB2S7LKD7V7 _ _ _ factTTVOZDRPUHCA factZQ3CBPO57TF2 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (spULQA7HKX5DGP)))
private theorem factLP7EUBK2DZ57 : ¬(TopologyByExample.HereditarilySeparableSpace (spULQA7HKX5DGP)) :=
  propLogicNKU4AAMQSKQG _ _ fact26PVA5ASOVIK («conditional_rule.uniform-cone-hereditarily-separable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem factAPQOKBSR77CE : ¬(TopologyByExample.ScatteredSpace (spULQA7HKX5DGP)) :=
  have _h719 : Nonempty TopologyByExample.MeasureAlgebraStoneSpace.Space := conditionQVSGH7H6MHHU
  propLogicR6E4PL2BOPDS _ («conditional_rule.uniform-cone-not-scattered» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem factKMH3IIFQPVH5 : ¬(ZeroDimensionalSpace (spULQA7HKX5DGP)) :=
  have _h722 : Nonempty TopologyByExample.MeasureAlgebraStoneSpace.Space := conditionQVSGH7H6MHHU
  propLogicR6E4PL2BOPDS _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem factTVYCLMWXRAOB : ¬(TopologyByExample.FSpace (spULQA7HKX5DGP)) :=
  have _h726 : Nonempty TopologyByExample.MeasureAlgebraStoneSpace.Space := conditionQVSGH7H6MHHU
  propLogicR6E4PL2BOPDS _ («conditional_rule.uniform-cone-not-f-space» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem factWWASSBU24Z6B : ¬(ExtremallyDisconnected (spULQA7HKX5DGP)) :=
  propLogicHSOW4744KAQM _ _ factTVYCLMWXRAOB (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (spULQA7HKX5DGP)))
private theorem factGNMIXSRVO2XY : ¬(∃ o : LinearOrder (spULQA7HKX5DGP), @OrderTopology (spULQA7HKX5DGP) _ o.toPreorder) :=
  propLogicAHLBXSEGHYIE _ _ factH62JJQS7AIZB («conditional_rule.uniform-cone-not-linearly-orderable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem factNSHETPUE56EE : ¬(TopologyByExample.DyadicSpace (spULQA7HKX5DGP)) :=
  propLogicAHLBXSEGHYIE _ _ factJ3ZFB4YWSHUS («conditional_rule.uniform-cone-dyadic-reflection» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem factK6L6TTQUJPXZ : ¬(TopologyByExample.EberleinCompactSpace (spULQA7HKX5DGP)) :=
  propLogicNKU4AAMQSKQG _ _ factECCC7ADS77Q2 («conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem factCXB7ELHRPGXA : ¬(TopologyByExample.CorsonCompactSpace (spULQA7HKX5DGP)) :=
  propLogicNKU4AAMQSKQG _ _ factOEHS4ND72BUD («conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem factCU55GTDTOTAY : TopologyByExample.PathPreconnectedSpace (spULQA7HKX5DGP) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem factMWBJ4YNXP6RJ : PreconnectedSpace (spULQA7HKX5DGP) :=
  propLogicOVQ5B3QYRHE2 _ _ factCU55GTDTOTAY (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (spULQA7HKX5DGP)))
private theorem fact5Z6DPRW7NTKU : CompactSpace (spULQA7HKX5DGP) :=
  have _h742 : Nonempty TopologyByExample.MeasureAlgebraStoneSpace.Space := conditionQVSGH7H6MHHU
  propLogic2ONNXVYZFURY _ _ factGZNOCPVCF6KN (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
-- 0000000000001100000000000000: product(fort-two-to-c, long-circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness0 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(SequentialSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) := ⟨factHUVBFN7KMENQ, factCV4NHCOY65LU, factAX7MYFXTUTYO, factQA62LMUV2ONF, factOLIDMGURMFOU, factV2AMNIHRNF44, factYMHWFOUS2QVZ, factX2DUMMG5RHXF, fact5JPPWA7YNF4M, factO4BOVYQXXHCU, factXMDFCDCVDSFU, fact2NLJOCJBTMET, factW3IJ4K3WGCWA, factHT7Y35MSYQJI, fact63AQDFDY4IFX, factPLDAEXQIVLQZ, factQQIP3HJYO5EG, fact3RBSMDTGERZR, factB3L3G4VRGUQK, factHLDRWP4E5VKZ, factA3LYSZSQQSLD, factBOQLJD3UG5YX, factDZ7FFJQ3XJMU, factDRRGZFOW5J4B, factK3PEQBCOH3N6, factWIFOGHOQRUGM, factRGLMBV3A72PS, fact74FQAGC3YCPT⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises0 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)) = (fun i ↦ (12288 : Nat).testBit i.val) :=
  Core.mk_realises 12288 (dec_false factHUVBFN7KMENQ) (dec_false factCV4NHCOY65LU) (dec_false factAX7MYFXTUTYO) (dec_false factQA62LMUV2ONF) (dec_false factOLIDMGURMFOU) (dec_false factV2AMNIHRNF44) (dec_false factYMHWFOUS2QVZ) (dec_false factX2DUMMG5RHXF) (dec_false fact5JPPWA7YNF4M) (dec_false factO4BOVYQXXHCU) (dec_false factXMDFCDCVDSFU) (dec_false fact2NLJOCJBTMET) (dec_true factW3IJ4K3WGCWA) (dec_true factHT7Y35MSYQJI) (dec_false fact63AQDFDY4IFX) (dec_false factPLDAEXQIVLQZ) (dec_false factQQIP3HJYO5EG) (dec_false fact3RBSMDTGERZR) (dec_false factB3L3G4VRGUQK) (dec_false factHLDRWP4E5VKZ) (dec_false factA3LYSZSQQSLD) (dec_false factBOQLJD3UG5YX) (dec_false factDZ7FFJQ3XJMU) (dec_false factDRRGZFOW5J4B) (dec_false factK3PEQBCOH3N6) (dec_false factWIFOGHOQRUGM) (dec_false factRGLMBV3A72PS) (dec_false fact74FQAGC3YCPT)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow0 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (12288 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)), inferInstance, ⟨factBLO5RDDWB2JU, factQ46OA4GEVJO6⟩, realises0⟩
-- 0001001000000110000000000000: sum(measure-algebra-stone-space, arcless-hereditarily-decomposable-continuum)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness20 : (¬(Finite ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(Countable ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (∀ S : Set (Set ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)), @OrderTopology ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) := ⟨fact57YEOXEZFDPY, factEHQHR4P2DJ4W, factTOCKVCVYNEXA, fact64BLBIUN5VGO, factT63KPQXLVYIP, factDCYNCXAV2STI, factR7PFA25JRQD3, factDUTYLCXEQ5OJ, factKAOFDQGEMC3D, factERTWQLT62LUU, factRWU4HNNZBSAM, factG3FCLRFY2LJK, fact6CUYFC3QILUR, fact2MNZSOLI56IH, factTM4XCFXCW4RN, factVACIJOT6TLZQ, fact7NWNO4DQDAV6, factF7RFQKGVAPDO, factEWHOXEVYUIFI, factOGKBVD6IYYIX, factBPSQZPN4YSCG, fact2VEHY42TTZCP, fact76Z5A2X7IVLF, factUNEQPDVETLPD, factTGL7XJCMUZBK, fact3QZO6IFTRI77, factFYOUVOD7Z7ZN, factXZ2NQFLWLXNC⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises20 : Core.studyRow ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)) = (fun i ↦ (24648 : Nat).testBit i.val) :=
  Core.mk_realises 24648 (dec_false fact57YEOXEZFDPY) (dec_false factEHQHR4P2DJ4W) (dec_false factTOCKVCVYNEXA) (dec_true fact64BLBIUN5VGO) (dec_false factT63KPQXLVYIP) (dec_false factDCYNCXAV2STI) (dec_true factR7PFA25JRQD3) (dec_false factDUTYLCXEQ5OJ) (dec_false factKAOFDQGEMC3D) (dec_false factERTWQLT62LUU) (dec_false factRWU4HNNZBSAM) (dec_false factG3FCLRFY2LJK) (dec_false fact6CUYFC3QILUR) (dec_true fact2MNZSOLI56IH) (dec_true factTM4XCFXCW4RN) (dec_false factVACIJOT6TLZQ) (dec_false fact7NWNO4DQDAV6) (dec_false factF7RFQKGVAPDO) (dec_false factEWHOXEVYUIFI) (dec_false factOGKBVD6IYYIX) (dec_false factBPSQZPN4YSCG) (dec_false fact2VEHY42TTZCP) (dec_false fact76Z5A2X7IVLF) (dec_false factUNEQPDVETLPD) (dec_false factTGL7XJCMUZBK) (dec_false fact3QZO6IFTRI77) (dec_false factFYOUVOD7Z7ZN) (dec_false factXZ2NQFLWLXNC)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow20 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (24648 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)), inferInstance, ⟨factG5M6BSRDMFGH, factWEKKPLCLRCMV⟩, realises20⟩
-- 0000000000011100010000000000: sum(fort-two-to-c, long-circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness22 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(SequentialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) := ⟨factG4Z5SW46W6T2, fact6YFHKLLCB7IP, factUSABOUYMTZZL, factL7OFR4XL4N3O, factXL5Q73YXRWHJ, factMZPBAOYDO2YL, factRBQIACOSEAIP, factHPVSVGEON6Q7, factOY6FT6C5354V, factXFYITI6PSLWV, factEXGN4XZ4JNOF, factWORFY5H4ZGEZ, factZSSRUDVXIPYQ, factCXU4TMA3CYRO, fact72EFGGHHA2A4, factM57D7ZS7EHVI, factHLH6CQBZ4YDJ, factBK3FSSXJXCUV, factZ6RAJC4L7OIF, factJ2HRK7A7I3TJ, factZYBDVRP6KZ7G, factQE6T3STLLXUJ, factWIAHVUDLKKUP, factOTL2RUTOXJBD, factJXUH5Y7QXCLW, factFRK5SCTKF5IL, factPJTEFHBAZICD, factBVI6ASMVN575⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises22 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)) = (fun i ↦ (145408 : Nat).testBit i.val) :=
  Core.mk_realises 145408 (dec_false factG4Z5SW46W6T2) (dec_false fact6YFHKLLCB7IP) (dec_false factUSABOUYMTZZL) (dec_false factL7OFR4XL4N3O) (dec_false factXL5Q73YXRWHJ) (dec_false factMZPBAOYDO2YL) (dec_false factRBQIACOSEAIP) (dec_false factHPVSVGEON6Q7) (dec_false factOY6FT6C5354V) (dec_false factXFYITI6PSLWV) (dec_false factEXGN4XZ4JNOF) (dec_true factWORFY5H4ZGEZ) (dec_true factZSSRUDVXIPYQ) (dec_true factCXU4TMA3CYRO) (dec_false fact72EFGGHHA2A4) (dec_false factM57D7ZS7EHVI) (dec_false factHLH6CQBZ4YDJ) (dec_true factBK3FSSXJXCUV) (dec_false factZ6RAJC4L7OIF) (dec_false factJ2HRK7A7I3TJ) (dec_false factZYBDVRP6KZ7G) (dec_false factQE6T3STLLXUJ) (dec_false factWIAHVUDLKKUP) (dec_false factOTL2RUTOXJBD) (dec_false factJXUH5Y7QXCLW) (dec_false factFRK5SCTKF5IL) (dec_false factPJTEFHBAZICD) (dec_false factBVI6ASMVN575)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow22 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (145408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)), inferInstance, ⟨factBXI2OG4UGXFK, factLKWDXTBD25QH⟩, realises22⟩
-- 0001001000000010000010000000: sum(measure-algebra-stone-space, beta-nat-identified-pair)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness46 : (¬(Finite ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(Countable ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (∀ S : Set (Set ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)), @OrderTopology ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) := ⟨fact5SNFWW3WMVXK, factANLIGHWEOOKM, fact5TW6EZTKHTNG, factKIV5HLDVYRO2, fact4DARLRVGNNHI, fact2RY5QU72JNLW, factMDIZIGJBREQQ, factLQKHSR6E7MFD, fact3XNJKZHNI4JT, factBM2H7APQB4RY, factA2HYVWR6QWUM, factVSXBBJ2RSLQU, factFFJXXE6APW2W, factIVPF3JMDSJ2S, factJW2C5OVX55DV, factRCDOR7D2PYLO, factFFXWRMRRC25H, factWY3JRBWZ72Z5, fact67JELPUQUV7U, fact4JJK3XBU2SB5, factSAZFKWYPYNN2, factSA3NISVUG4DA, factDSNSJHFEFOQL, fact7QIKF7IHKHPG, factNIDOWQ2GFIPL, factIGSYSWSLNRQL, factDVLGYZN32D4I, factYGJH5T3GPRUI⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises46 : Core.studyRow ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)) = (fun i ↦ (1065032 : Nat).testBit i.val) :=
  Core.mk_realises 1065032 (dec_false fact5SNFWW3WMVXK) (dec_false factANLIGHWEOOKM) (dec_false fact5TW6EZTKHTNG) (dec_true factKIV5HLDVYRO2) (dec_false fact4DARLRVGNNHI) (dec_false fact2RY5QU72JNLW) (dec_true factMDIZIGJBREQQ) (dec_false factLQKHSR6E7MFD) (dec_false fact3XNJKZHNI4JT) (dec_false factBM2H7APQB4RY) (dec_false factA2HYVWR6QWUM) (dec_false factVSXBBJ2RSLQU) (dec_false factFFJXXE6APW2W) (dec_false factIVPF3JMDSJ2S) (dec_true factJW2C5OVX55DV) (dec_false factRCDOR7D2PYLO) (dec_false factFFXWRMRRC25H) (dec_false factWY3JRBWZ72Z5) (dec_false fact67JELPUQUV7U) (dec_false fact4JJK3XBU2SB5) (dec_true factSAZFKWYPYNN2) (dec_false factSA3NISVUG4DA) (dec_false factDSNSJHFEFOQL) (dec_false fact7QIKF7IHKHPG) (dec_false factNIDOWQ2GFIPL) (dec_false factIGSYSWSLNRQL) (dec_false factDVLGYZN32D4I) (dec_false factYGJH5T3GPRUI)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow46 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1065032 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)), inferInstance, ⟨factTHDIWVUXNGW6, factQH3BCMM6KNSY⟩, realises46⟩
-- 0001011000000010000010000000: beta-nat-identified-pair
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness47 : (¬(Finite TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(Countable TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(Cardinal.mk TopologyByExample.BetaNatIdentifiedPair.Space ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaNatIdentifiedPair.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.BetaNatIdentifiedPair.Space) ∧ (∀ S : Set (Set TopologyByExample.BetaNatIdentifiedPair.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(SequentialSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(SeqCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.BetaNatIdentifiedPair.Space) ∧ (¬(PerfectlyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.BetaNatIdentifiedPair.Space) ∧ (¬(ExtremallyDisconnected TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.BetaNatIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaNatIdentifiedPair.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(PreconnectedSpace TopologyByExample.BetaNatIdentifiedPair.Space)) := ⟨fact3CE6M4MMPAFG, factD7QUAD73OWKW, factBAMQ2XO5ER4W, factOAHO6OSBJ56A, factB2NZ7ORCGMRI, fact33455CIW4SBV, factCQLZPRKDMRNG, factENIQA4ZVMHKO, factTEWNLTYGZT6S, factY3XHL4YY2AIQ, factQ7H3CQQNAACT, fact5BRSFUA2NHEN, factX7TCQBDTIWNS, fact4XXTBPXU3VPN, factOJAJUNFMVFHD, factGMTL7KC43W6P, fact7MNS5FRTBD63, fact3GRTISVV4AZD, factTDRBNWLGCOLS, fact75MDZNUD2WJT, factIBHINF43JPSX, factNOUEDAWUNIOE, fact3OII5DAZIVAR, factNT6KIWTQVDKC, factVWIFJT76DP4D, factBYHPA7PYVZQI, factNW37YO6KWKOF, factT7GOYX7WUJYX⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises47 : Core.studyRow (TopologyByExample.BetaNatIdentifiedPair.Space) = (fun i ↦ (1065064 : Nat).testBit i.val) :=
  Core.mk_realises 1065064 (dec_false fact3CE6M4MMPAFG) (dec_false factD7QUAD73OWKW) (dec_false factBAMQ2XO5ER4W) (dec_true factOAHO6OSBJ56A) (dec_false factB2NZ7ORCGMRI) (dec_true fact33455CIW4SBV) (dec_true factCQLZPRKDMRNG) (dec_false factENIQA4ZVMHKO) (dec_false factTEWNLTYGZT6S) (dec_false factY3XHL4YY2AIQ) (dec_false factQ7H3CQQNAACT) (dec_false fact5BRSFUA2NHEN) (dec_false factX7TCQBDTIWNS) (dec_false fact4XXTBPXU3VPN) (dec_true factOJAJUNFMVFHD) (dec_false factGMTL7KC43W6P) (dec_false fact7MNS5FRTBD63) (dec_false fact3GRTISVV4AZD) (dec_false factTDRBNWLGCOLS) (dec_false fact75MDZNUD2WJT) (dec_true factIBHINF43JPSX) (dec_false factNOUEDAWUNIOE) (dec_false fact3OII5DAZIVAR) (dec_false factNT6KIWTQVDKC) (dec_false factVWIFJT76DP4D) (dec_false factBYHPA7PYVZQI) (dec_false factNW37YO6KWKOF) (dec_false factT7GOYX7WUJYX)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow47 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1065064 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.BetaNatIdentifiedPair.Space), inferInstance, ⟨factM7BUSHEF6DDP, fact36FBSPNMDF4R⟩, realises47⟩
-- 0001001000000110000010000000: sum(cantor-cube-continuum, measure-algebra-stone-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness51 : (¬(Finite ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(Countable ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (∀ S : Set (Set ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)), @OrderTopology ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) := ⟨factFAZFL5QCAZQI, factGSNAETWQUO6T, factY7UKR7N7KNWX, factLBVCOBOHF3SD, factF7UGRIZHIQL4, factJSIM63OAECFR, factNBD6PX6EN46P, factG3FZTCKRAEXF, factBEEKCOYEQNGC, factUT6Q3RUICDFG, factX6QFVOHHFNEX, fact4SG75YBVIJT7, factWQMEQJQTBNN2, fact3Q3TJ3LAOCLO, factJSX67GURTET6, fact43GC57HCJQXY, fact6WNDLCZJ2ONC, factS7L5NRAU6N4F, factVLGYP6MOHICX, factZUKEFT5L6QOG, factHZSIXWGVPIQ3, fact5BXFRJ6E4ZS7, factLOQF7T4KCBYH, factLINYA3QXEWQD, factSGBFR2WPHNMQ, factXU4YS66BGCIS, factGFQGBQRIBUO6, factOTLPGIZOVBYN⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises51 : Core.studyRow ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)) = (fun i ↦ (1073224 : Nat).testBit i.val) :=
  Core.mk_realises 1073224 (dec_false factFAZFL5QCAZQI) (dec_false factGSNAETWQUO6T) (dec_false factY7UKR7N7KNWX) (dec_true factLBVCOBOHF3SD) (dec_false factF7UGRIZHIQL4) (dec_false factJSIM63OAECFR) (dec_true factNBD6PX6EN46P) (dec_false factG3FZTCKRAEXF) (dec_false factBEEKCOYEQNGC) (dec_false factUT6Q3RUICDFG) (dec_false factX6QFVOHHFNEX) (dec_false fact4SG75YBVIJT7) (dec_false factWQMEQJQTBNN2) (dec_true fact3Q3TJ3LAOCLO) (dec_true factJSX67GURTET6) (dec_false fact43GC57HCJQXY) (dec_false fact6WNDLCZJ2ONC) (dec_false factS7L5NRAU6N4F) (dec_false factVLGYP6MOHICX) (dec_false factZUKEFT5L6QOG) (dec_true factHZSIXWGVPIQ3) (dec_false fact5BXFRJ6E4ZS7) (dec_false factLOQF7T4KCBYH) (dec_false factLINYA3QXEWQD) (dec_false factSGBFR2WPHNMQ) (dec_false factXU4YS66BGCIS) (dec_false factGFQGBQRIBUO6) (dec_false factOTLPGIZOVBYN)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow51 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1073224 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)), inferInstance, ⟨fact3VWDZZHBCJGD, fact54H47565476L⟩, realises51⟩
-- 0001001000000010000011100000: measure-algebra-stone-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness79 : (¬(Finite TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(Countable TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(Cardinal.mk TopologyByExample.MeasureAlgebraStoneSpace.Space ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (∀ S : Set (Set TopologyByExample.MeasureAlgebraStoneSpace.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(SequentialSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(SeqCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (¬(PerfectlyNormalSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (ExtremallyDisconnected TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (TopologyByExample.FSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (¬(∃ o : LinearOrder TopologyByExample.MeasureAlgebraStoneSpace.Space, @OrderTopology TopologyByExample.MeasureAlgebraStoneSpace.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(PreconnectedSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) := ⟨factH62JJQS7AIZB, factM72OP2ZPOLI4, factLJ4OLA6QYU25, factJ5XTEXSBFU46, factK53RADR7OJ3B, factR33IXTWFC56J, factMSBJDLMRSSXD, fact5ZX7ANB36O64, fact26CSYGA2T5WO, factQ2GV4WQJ4FFY, factLDSUEW76REKV, factUVCGD6QXBWSY, factPWFDCEPACUM7, factSB7IK74SBDMW, factN4Z5IU53NYFQ, factNLMNANNRV3WQ, factQE6WHLWYJTWI, factPZDJHSBVT3M2, fact26PVA5ASOVIK, factK7NKVO2Z36I6, factNDX7NZXVNJA3, factTY2SQ4R6EW5S, fact657E6WZH7ZII, factJPXSZ2OAAIXH, factJ3ZFB4YWSHUS, factECCC7ADS77Q2, factOEHS4ND72BUD, factQCOBJ22XTE7S⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises79 : Core.studyRow (TopologyByExample.MeasureAlgebraStoneSpace.Space) = (fun i ↦ (7356488 : Nat).testBit i.val) :=
  Core.mk_realises 7356488 (dec_false factH62JJQS7AIZB) (dec_false factM72OP2ZPOLI4) (dec_false factLJ4OLA6QYU25) (dec_true factJ5XTEXSBFU46) (dec_false factK53RADR7OJ3B) (dec_false factR33IXTWFC56J) (dec_true factMSBJDLMRSSXD) (dec_false fact5ZX7ANB36O64) (dec_false fact26CSYGA2T5WO) (dec_false factQ2GV4WQJ4FFY) (dec_false factLDSUEW76REKV) (dec_false factUVCGD6QXBWSY) (dec_false factPWFDCEPACUM7) (dec_false factSB7IK74SBDMW) (dec_true factN4Z5IU53NYFQ) (dec_false factNLMNANNRV3WQ) (dec_false factQE6WHLWYJTWI) (dec_false factPZDJHSBVT3M2) (dec_false fact26PVA5ASOVIK) (dec_false factK7NKVO2Z36I6) (dec_true factNDX7NZXVNJA3) (dec_true factTY2SQ4R6EW5S) (dec_true fact657E6WZH7ZII) (dec_false factJPXSZ2OAAIXH) (dec_false factJ3ZFB4YWSHUS) (dec_false factECCC7ADS77Q2) (dec_false factOEHS4ND72BUD) (dec_false factQCOBJ22XTE7S)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow79 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7356488 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.MeasureAlgebraStoneSpace.Space), inferInstance, ⟨factGZNOCPVCF6KN, factZFFLZHK4M7OK⟩, realises79⟩
-- 0001011000000110000010001000: cantor-cube-continuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness96 : (¬(Finite TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(Countable TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(Cardinal.mk TopologyByExample.CantorCubeContinuum.Space ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeContinuum.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeContinuum.Space) ∧ (∀ S : Set (Set TopologyByExample.CantorCubeContinuum.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(SequentialSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(SeqCompactSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeContinuum.Space) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeContinuum.Space) ∧ (¬(PerfectlyNormalSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.CantorCubeContinuum.Space) ∧ (¬(ExtremallyDisconnected TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.CantorCubeContinuum.Space, @OrderTopology TopologyByExample.CantorCubeContinuum.Space _ o.toPreorder)) ∧ (TopologyByExample.DyadicSpace TopologyByExample.CantorCubeContinuum.Space) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(PreconnectedSpace TopologyByExample.CantorCubeContinuum.Space)) := ⟨factBQPRXUJEFK7W, factHX5RS2HYGNMW, factQX5L6K6OQ33Y, factBXMYGRVUQHG2, fact75JGGIZD5RSJ, factJ665OG7JBF63, fact7C5BMQ3NR67E, factZZKHGWQOTNQN, factN63T7GPOBF3W, factDVUSVAUUV576, factV3JWHHHMSHNW, fact36RUL74A4ML7, factWGYQ4P3JYF3R, factCE6ZUSMRQZRC, factWWFF5YLF4SGA, factW5WWY4KJ2SI4, factLXPVDBVFXLCP, factT5AW7TAW7QLD, factOLYV6Q3FYDYG, fact36UVPIUMQJ66, factMEAHXZOEB3PN, factA5N6I72WSDGX, fact3QDBCCUUI3KC, factY6HBJTLLE2CR, factDKSTVI3UXSFB, factPBQPIIR7IDTS, factRN67IN4W65KN, factRQ3UCZOO5P76⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises96 : Core.studyRow (TopologyByExample.CantorCubeContinuum.Space) = (fun i ↦ (17850472 : Nat).testBit i.val) :=
  Core.mk_realises 17850472 (dec_false factBQPRXUJEFK7W) (dec_false factHX5RS2HYGNMW) (dec_false factQX5L6K6OQ33Y) (dec_true factBXMYGRVUQHG2) (dec_false fact75JGGIZD5RSJ) (dec_true factJ665OG7JBF63) (dec_true fact7C5BMQ3NR67E) (dec_false factZZKHGWQOTNQN) (dec_false factN63T7GPOBF3W) (dec_false factDVUSVAUUV576) (dec_false factV3JWHHHMSHNW) (dec_false fact36RUL74A4ML7) (dec_false factWGYQ4P3JYF3R) (dec_true factCE6ZUSMRQZRC) (dec_true factWWFF5YLF4SGA) (dec_false factW5WWY4KJ2SI4) (dec_false factLXPVDBVFXLCP) (dec_false factT5AW7TAW7QLD) (dec_false factOLYV6Q3FYDYG) (dec_false fact36UVPIUMQJ66) (dec_true factMEAHXZOEB3PN) (dec_false factA5N6I72WSDGX) (dec_false fact3QDBCCUUI3KC) (dec_false factY6HBJTLLE2CR) (dec_true factDKSTVI3UXSFB) (dec_false factPBQPIIR7IDTS) (dec_false factRN67IN4W65KN) (dec_false factRQ3UCZOO5P76)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow96 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (17850472 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CantorCubeContinuum.Space), inferInstance, ⟨factUPZMMXAU2WGX, factWIIELJ43IZT6⟩, realises96⟩
-- 0000000011111100110110000110: fort-two-to-c
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness123 : (¬(Finite TopologyByExample.FortTwoToC.Space)) ∧ (¬(Countable TopologyByExample.FortTwoToC.Space)) ∧ (¬(Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.FortTwoToC.Space)) ∧ (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) ∧ (SequentialSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space) ∧ (SeqCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.FortTwoToC.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space)) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space) ∧ (CompletelyNormalSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FortTwoToC.Space)) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space) ∧ (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(ExtremallyDisconnected TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.FortTwoToC.Space)) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(PreconnectedSpace TopologyByExample.FortTwoToC.Space)) := ⟨Shared00.factFQKAQDVCYZC7, Shared00.factWH6HOEJ2V4Q6, Shared00.factDEBE6IUXNGFQ, Shared00.fact6DWMH6SKLV7F, Shared00.factPR5S4H7ZNX2D, Shared00.factER7QJZGDO7KY, Shared00.factZVCKO4AFFPXF, Shared00.factDTVAOUG7MAUL, Shared00.fact2F43EBUMJVVB, Shared00.factDCC4QNC222MC, Shared00.factB5EROFDRKRVN, Shared00.factDW5VBLM4TWIX, Shared00.factYGZG7QJKMZ7F, Shared00.factSRRF2PPWFUPQ, Shared00.fact6OWNHUPOCXLM, Shared00.factEQKV4KHPLLF3, Shared00.factGHTAYTMPYPSB, Shared00.factPQHVF2AGLFBD, Shared00.factZHB4VHYFTL2F, Shared00.factJNCWB67SN4MT, Shared00.factVNEYAVCNQRSQ, Shared00.fact4TQE5EMTVIBU, Shared00.factQJ3OAQK5RQHC, Shared00.factZWXI3AVTVBPE, Shared00.factXL5FRITCNBE5, Shared00.factD2LAZ6SLI7FY, Shared00.factC2LD6EID6CN2, Shared00.factYNUVKO4TE2EY⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises123 : Core.studyRow (TopologyByExample.FortTwoToC.Space) = (fun i ↦ (102448896 : Nat).testBit i.val) :=
  Core.mk_realises 102448896 (dec_false Shared00.factFQKAQDVCYZC7) (dec_false Shared00.factWH6HOEJ2V4Q6) (dec_false Shared00.factDEBE6IUXNGFQ) (dec_false Shared00.fact6DWMH6SKLV7F) (dec_false Shared00.factPR5S4H7ZNX2D) (dec_false Shared00.factER7QJZGDO7KY) (dec_false Shared00.factZVCKO4AFFPXF) (dec_false Shared00.factDTVAOUG7MAUL) (dec_true Shared00.fact2F43EBUMJVVB) (dec_true Shared00.factDCC4QNC222MC) (dec_true Shared00.factB5EROFDRKRVN) (dec_true Shared00.factDW5VBLM4TWIX) (dec_true Shared00.factYGZG7QJKMZ7F) (dec_true Shared00.factSRRF2PPWFUPQ) (dec_false Shared00.fact6OWNHUPOCXLM) (dec_false Shared00.factEQKV4KHPLLF3) (dec_true Shared00.factGHTAYTMPYPSB) (dec_true Shared00.factPQHVF2AGLFBD) (dec_false Shared00.factZHB4VHYFTL2F) (dec_true Shared00.factJNCWB67SN4MT) (dec_true Shared00.factVNEYAVCNQRSQ) (dec_false Shared00.fact4TQE5EMTVIBU) (dec_false Shared00.factQJ3OAQK5RQHC) (dec_false Shared00.factZWXI3AVTVBPE) (dec_false Shared00.factXL5FRITCNBE5) (dec_true Shared00.factD2LAZ6SLI7FY) (dec_true Shared00.factC2LD6EID6CN2) (dec_false Shared00.factYNUVKO4TE2EY)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow123 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (102448896 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.FortTwoToC.Space), inferInstance, ⟨Shared00.fact4WJLSJXGPYTC, Shared00.factCYRCHJDVSCFT⟩, realises123⟩
-- 0000000000011100000000000001: wedge(long-circle, uniform-cone(fort-two-to-c))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness137 : (¬(Finite (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(Countable (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(Cardinal.mk (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(SequentialSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (SeqCompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))), @OrderTopology (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) := ⟨factDARFWRP44S6N, factJYMVFHE5DAUT, factV6BFHAACY5FB, factT3HXYGFGBRWH, fact2OR4NUOWN36L, factJU57FPUW2BKQ, factBCP2TV52X6TQ, factNZ5IOLF3QQ6D, fact7VCA4XUWTH7X, factREXW2LQ23QAR, factCD3BTMRS2XK5, factNCSLJDFAKCTB, factTRVGPNT4STPW, fact4OPC6M3U2GVD, factSR2X4BW2PG5J, factUZ33CDTZKCGL, factF6J5Q6N2UFXW, fact3E32ZUGQKIGB, factP7MLLRMND7HL, factQX3ZF6JES2WK, fact6FUFYMHDKVCB, fact435KD2HDXMRD, factYTEUPTF45LAM, factALMK3O6IXVSR, factXVHPFQT3S4QC, factWVQD3HHJVESQ, factR7FEVYV7IH2W, factYMGJIOCO33W2⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises137 : Core.studyRow (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) = (fun i ↦ (134232064 : Nat).testBit i.val) :=
  Core.mk_realises 134232064 (dec_false factDARFWRP44S6N) (dec_false factJYMVFHE5DAUT) (dec_false factV6BFHAACY5FB) (dec_false factT3HXYGFGBRWH) (dec_false fact2OR4NUOWN36L) (dec_false factJU57FPUW2BKQ) (dec_false factBCP2TV52X6TQ) (dec_false factNZ5IOLF3QQ6D) (dec_false fact7VCA4XUWTH7X) (dec_false factREXW2LQ23QAR) (dec_false factCD3BTMRS2XK5) (dec_true factNCSLJDFAKCTB) (dec_true factTRVGPNT4STPW) (dec_true fact4OPC6M3U2GVD) (dec_false factSR2X4BW2PG5J) (dec_false factUZ33CDTZKCGL) (dec_false factF6J5Q6N2UFXW) (dec_false fact3E32ZUGQKIGB) (dec_false factP7MLLRMND7HL) (dec_false factQX3ZF6JES2WK) (dec_false fact6FUFYMHDKVCB) (dec_false fact435KD2HDXMRD) (dec_false factYTEUPTF45LAM) (dec_false factALMK3O6IXVSR) (dec_false factXVHPFQT3S4QC) (dec_false factWVQD3HHJVESQ) (dec_false factR7FEVYV7IH2W) (dec_true factYMGJIOCO33W2)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow137 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134232064 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))), inferInstance, ⟨fact5MRDKGOCAPKZ, factSWXGEEXGEO3V⟩, realises137⟩
-- 0001001000000110000000000001: uniform-cone(measure-algebra-stone-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness150 : (¬(Finite (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(Countable (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space))) ∧ (TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)), @OrderTopology (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space))) := ⟨fact55LTRH5N33GR, factQL5UGLGDGJU2, factL3ALAFSZAOD6, fact4PGCKHVNGPHJ, factBRYAMWY52KHY, factL2UJFC6QIOOX, factNIKCUNMBHKNY, factLO7DXNSX25VR, factQYRKBPZOTRT2, factV3ULTM7MUE7Z, factDRYSNCSIXHVX, factEZYZDEWJ3WGH, factCBU56WOOWKAZ, factG7QZS46ODHJJ, fact6QJSJK7ZCC4L, factHV36EJ55A7CM, factTFO7745XMUUD, factZQ3CBPO57TF2, factLP7EUBK2DZ57, factAPQOKBSR77CE, factKMH3IIFQPVH5, factWWASSBU24Z6B, factTVYCLMWXRAOB, factGNMIXSRVO2XY, factNSHETPUE56EE, factK6L6TTQUJPXZ, factCXB7ELHRPGXA, factMWBJ4YNXP6RJ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises150 : Core.studyRow (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)) = (fun i ↦ (134242376 : Nat).testBit i.val) :=
  Core.mk_realises 134242376 (dec_false fact55LTRH5N33GR) (dec_false factQL5UGLGDGJU2) (dec_false factL3ALAFSZAOD6) (dec_true fact4PGCKHVNGPHJ) (dec_false factBRYAMWY52KHY) (dec_false factL2UJFC6QIOOX) (dec_true factNIKCUNMBHKNY) (dec_false factLO7DXNSX25VR) (dec_false factQYRKBPZOTRT2) (dec_false factV3ULTM7MUE7Z) (dec_false factDRYSNCSIXHVX) (dec_false factEZYZDEWJ3WGH) (dec_false factCBU56WOOWKAZ) (dec_true factG7QZS46ODHJJ) (dec_true fact6QJSJK7ZCC4L) (dec_false factHV36EJ55A7CM) (dec_false factTFO7745XMUUD) (dec_false factZQ3CBPO57TF2) (dec_false factLP7EUBK2DZ57) (dec_false factAPQOKBSR77CE) (dec_false factKMH3IIFQPVH5) (dec_false factWWASSBU24Z6B) (dec_false factTVYCLMWXRAOB) (dec_false factGNMIXSRVO2XY) (dec_false factNSHETPUE56EE) (dec_false factK6L6TTQUJPXZ) (dec_false factCXB7ELHRPGXA) (dec_true factMWBJ4YNXP6RJ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow150 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134242376 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)), inferInstance, ⟨fact5Z6DPRW7NTKU, factTTVOZDRPUHCA⟩, realises150⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
