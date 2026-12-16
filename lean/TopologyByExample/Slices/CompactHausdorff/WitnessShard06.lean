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
import TopologyByExample.Cardinals.StandardOrdinals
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
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.BucketHandle
public import TopologyByExample.Spaces.CompactHausdorffBatch6ZfcEdF
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.ConeLexicographicSquare
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
import TopologyByExample.Spaces.FixedPointPseudocircle
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.IndecomposableExamples
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.NoetherianTests
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePlusOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.Presentation.Cells
public import TopologyByExample.Spaces.RigidContinuumCube
import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.TsabanDSpace
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BlockPermutations
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CantorBendixsonRank
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactAbelian.ProductChars
import TopologyByExample.Theorems.CompactHausdorffExamples
import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactTests
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.CompleteProperties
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
import TopologyByExample.Theorems.CountableSpread
import TopologyByExample.Theorems.CozeroComplements
import TopologyByExample.Theorems.CozeroMore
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
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.ExtremallyDisconnectedOrder
import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FortSpaces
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
import TopologyByExample.Theorems.LocalOrder
import TopologyByExample.Theorems.LowerSetTopology
import TopologyByExample.Theorems.MediumCluster10MainClosures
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
import TopologyByExample.Theorems.OrderedOrbitCounts
import TopologyByExample.Theorems.OrdinalCardinalities
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PointGames
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
import TopologyByExample.Theorems.RealCardinalities
import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.RearrangementNumber.Riemann
import TopologyByExample.Theorems.Refinements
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
import TopologyByExample.Theorems.SquareConeArcs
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
import TopologyByExample.Theorems.UltranormalAndRealcompact
public import TopologyByExample.Theorems.UniformCone
import TopologyByExample.Theorems.WeaklyLindelof
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated witness proof shard 06 for explicit study spaces.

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
private noncomputable abbrev spHS54S4H373QK := (TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))
private noncomputable abbrev spMR46ZFHR2TPU := (OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))
private noncomputable abbrev spYSUG4CV2OI7K := (TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)
private noncomputable abbrev spD24MN34Y4BD5 := (TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)
private noncomputable abbrev spOYOJNO3ZERTI := (OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)
private noncomputable abbrev spXQ3GBMMK4K4Y := (OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)
private noncomputable abbrev spYM6VW55ODBT3 := TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)
private noncomputable abbrev spRNKIBVE2R7EL := OnePoint TopologyByExample.OmegaOne
private noncomputable abbrev sp2XGA6Z7C6BFO := OnePoint (WithDiscreteTopology ℝ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionYRPAVMEHOXME : Nonempty TopologyByExample.BucketHandle.Space := by
  have h2 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  exact h2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionUI37MSZ2UWZE : Nonempty TopologyByExample.FranklinCompact.Space := by
  have h4 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  exact h4
private theorem factALNIBYSTUIYY : ¬(Finite (spYSUG4CV2OI7K)) :=
  have _h3 : Nonempty TopologyByExample.BucketHandle.Space := conditionYRPAVMEHOXME
  have _h5 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factHVK3HWDK7EEW («conditional_rule.product-finite» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factQBXAZUHQMR53 : ¬(Countable (spYSUG4CV2OI7K)) :=
  have _h8 : Nonempty TopologyByExample.BucketHandle.Space := conditionYRPAVMEHOXME
  have _h9 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factZVL22WAS2YCP («conditional_rule.product-countable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factCDSHJPQXNG5F : Cardinal.mk (spYSUG4CV2OI7K) ≤ Cardinal.continuum :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.fact7VAL5Y3C2AM7 Shared00.factJIIPJCNEI63Y (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) (h1 := h1) (h2 := h2))
private theorem factCCW7VP4Y7CDT : TopologyByExample.WeightAtMostContinuum (spYSUG4CV2OI7K) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factY5APFRY7QGDI Shared00.fact2A2KWPDAAIQD (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factRZDOVOI3XENN : ¬(TopologicalSpace.MetrizableSpace (spYSUG4CV2OI7K)) :=
  have _h16 : Nonempty TopologyByExample.BucketHandle.Space := conditionYRPAVMEHOXME
  have _h17 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factUO6I45WEVW4M («conditional_rule.product-metrizable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact6IPEEPM75TJ5 : TopologicalSpace.SeparableSpace (spYSUG4CV2OI7K) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factSPWEUUAAIKAH Shared00.factC3TI6OPIVH46 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factHCORQUWALOV5 : ∀ S : Set (Set (spYSUG4CV2OI7K)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogicOVQ5B3QYRHE2 _ _ fact6IPEEPM75TJ5 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (spYSUG4CV2OI7K)))
private theorem factC6YMF4N4EUZ2 : ¬(FirstCountableTopology (spYSUG4CV2OI7K)) :=
  have _h24 : Nonempty TopologyByExample.BucketHandle.Space := conditionYRPAVMEHOXME
  propLogicFMFBO3QBI4TO _ _ Shared00.factEIF6WO4HPCG6 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factFGWM32TT5QK4 : ¬(TopologyByExample.RadialSpace (spYSUG4CV2OI7K)) :=
  have _h28 : Nonempty TopologyByExample.BucketHandle.Space := conditionYRPAVMEHOXME
  have _h29 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogicJTINVRQPEKBV _ _ _ Shared00.factO7UQWY7RDTW3 («conditional_rule.product-radial-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factX5KXB7PMTBTT : ¬(FrechetUrysohnSpace (spYSUG4CV2OI7K)) :=
  propLogicHSOW4744KAQM _ _ factFGWM32TT5QK4 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (spYSUG4CV2OI7K)))
private theorem factOF5FPX7SQORT : SequentialSpace (spYSUG4CV2OI7K) :=
  propLogic5NZIUHTSNP7B _ _ _ _ _ _ _ _ _ Shared00.factEBSWG6JQ4BLC Shared00.fact43CIMYUXFNVP Shared00.fact2PTWVBL4V5AZ Shared00.factVLPGSHHQMWD3 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factREYTMWZCBOQP : TopologyByExample.CountablyTightSpace (spYSUG4CV2OI7K) :=
  propLogicQQKEV3KZTFF6 _ _ _ _ _ _ _ Shared00.factEBSWG6JQ4BLC Shared00.fact43CIMYUXFNVP Shared00.fact55WWCSHVCDMI Shared00.factTEJQOTZ3D6ZQ («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factAF65ERYZOODG : SeqCompactSpace (spYSUG4CV2OI7K) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.fact4RZFVR5V2TGZ Shared00.factRA7XJQW73JG6 (fun _ _ ↦ «conditional_rule.product-sequentially-compact.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factMFFAFJEQA4B3 : TopologyByExample.HasNontrivialConvergentSequence (spYSUG4CV2OI7K) :=
  have _h39 : Nonempty TopologyByExample.BucketHandle.Space := conditionYRPAVMEHOXME
  have _h40 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogicVQRFM6QVM4GF _ _ _ Shared00.factVMIITXTTAOJG («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factMWEZTE3B27MP : ¬(TopologyByExample.ContainsBetaNat (spYSUG4CV2OI7K)) :=
  propLogic2LID34P6SCUI _ _ factREYTMWZCBOQP (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (spYSUG4CV2OI7K)))
private theorem factOOJ5G3LNHUPZ : ¬(PerfectlyNormalSpace (spYSUG4CV2OI7K)) :=
  have _h45 : Nonempty TopologyByExample.BucketHandle.Space := conditionYRPAVMEHOXME
  propLogicFMFBO3QBI4TO _ _ Shared00.factFBROMSH5GSO3 («conditional_rule.product-perfectly-normal-second-factor» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact7Q22F2VUIWXD : ¬(TopologyByExample.HereditarilyParacompactSpace (spYSUG4CV2OI7K)) :=
  have _h48 : Nonempty TopologyByExample.BucketHandle.Space := conditionYRPAVMEHOXME
  have _h49 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogicJTINVRQPEKBV _ _ _ Shared00.factSPKR4ATCU4V4 («conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factL2UEZRZWIMCF : ¬(CompletelyNormalSpace (spYSUG4CV2OI7K)) :=
  have _h52 : Nonempty TopologyByExample.BucketHandle.Space := conditionYRPAVMEHOXME
  propLogicFMFBO3QBI4TO _ _ Shared00.factFAQIG5DQJV4H («conditional_rule.product-completely-normal-second-factor» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factMVYCUD2F6IHY : ¬(TopologyByExample.HereditarilySeparableSpace (spYSUG4CV2OI7K)) :=
  have _h55 : Nonempty TopologyByExample.BucketHandle.Space := conditionYRPAVMEHOXME
  have _h56 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogicJTINVRQPEKBV _ _ _ Shared00.factAEOQW4B4QPH7 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factSFCL5B3KQHCX : ¬(TopologyByExample.ScatteredSpace (spYSUG4CV2OI7K)) :=
  have _h59 : Nonempty TopologyByExample.BucketHandle.Space := conditionYRPAVMEHOXME
  have _h60 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factRX3DR46FZQPO («conditional_rule.product-scattered» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factEZKUWSUUHTEH : ¬(ZeroDimensionalSpace (spYSUG4CV2OI7K)) :=
  have _h63 : Nonempty TopologyByExample.BucketHandle.Space := conditionYRPAVMEHOXME
  have _h64 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factUKZ4ZSRKKNH4 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factXTZGRXXM6Y46 : ¬(ExtremallyDisconnected (spYSUG4CV2OI7K)) :=
  have _h67 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogicFMFBO3QBI4TO _ _ Shared00.factK62F5IBDMIPC («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factC3DCKWGROU2X : ¬(TopologyByExample.FSpace (spYSUG4CV2OI7K)) :=
  have _h70 : Nonempty TopologyByExample.BucketHandle.Space := conditionYRPAVMEHOXME
  have _h71 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogicNACS6WE5I6RT _ _ _ Shared00.fact4TO44WBDH47H («conditional_rule.product-f-space-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factZJP3KQITBTKD : ¬(∃ o : LinearOrder (spYSUG4CV2OI7K), @OrderTopology (spYSUG4CV2OI7K) _ o.toPreorder) :=
  have _h74 : Nonempty TopologyByExample.BucketHandle.Space := conditionYRPAVMEHOXME
  have _h75 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogicUDR2UYFCEUGC _ _ _ _ _ Shared00.factEBSWG6JQ4BLC Shared00.factRL274OXG3ED2 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact6UTSFO2RGKZQ : ¬(TopologyByExample.DyadicSpace (spYSUG4CV2OI7K)) :=
  have _h78 : Nonempty TopologyByExample.BucketHandle.Space := conditionYRPAVMEHOXME
  have _h79 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factTNUGHZRTCVX6 («conditional_rule.product-dyadic» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factIGAH2HNJEWS2 : ¬(TopologyByExample.EberleinCompactSpace (spYSUG4CV2OI7K)) :=
  have _h82 : Nonempty TopologyByExample.BucketHandle.Space := conditionYRPAVMEHOXME
  have _h83 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factEZ3MOJN4UPKM («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact4VYBWSTPV4IE : ¬(TopologyByExample.CorsonCompactSpace (spYSUG4CV2OI7K)) :=
  have _h86 : Nonempty TopologyByExample.BucketHandle.Space := conditionYRPAVMEHOXME
  have _h87 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact2C3Y6Q7X4HUX («conditional_rule.product-corson-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factAFGLHITYD4KZ : ¬(PreconnectedSpace (spYSUG4CV2OI7K)) :=
  have _h90 : Nonempty TopologyByExample.BucketHandle.Space := conditionYRPAVMEHOXME
  have _h91 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factMCMRDRU3ELGX («conditional_rule.product-connected» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factA2PKUGFSJQZC : CompactSpace (spYSUG4CV2OI7K) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factEBSWG6JQ4BLC Shared00.factRC3FUE2NFOHG (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factLWZL3FM5RU4B : T2Space (spYSUG4CV2OI7K) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.fact43CIMYUXFNVP Shared00.factBXZE7NGBNAYX (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factBLMYDPTOCQCK : ¬(Finite (spD24MN34Y4BD5)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factRYLFTEEO3W5O («conditional_rule.sum-finite» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (spRNKIBVE2R7EL)))
private theorem factGZPC5LAURW4F : ¬(Countable (spD24MN34Y4BD5)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact7REO7X5VBPRO («conditional_rule.sum-countable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (spRNKIBVE2R7EL)))
private theorem factLEKF6G35IW7T : Cardinal.mk (spRNKIBVE2R7EL) ≤ Cardinal.continuum := TopologyByExample.CompactHausdorff.omegaOnePlusOne_cardinalityAtMostContinuum
private theorem factLQ5FJOPKTVOP : Cardinal.mk (spD24MN34Y4BD5) ≤ Cardinal.continuum :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factJIIPJCNEI63Y factLEKF6G35IW7T («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (spRNKIBVE2R7EL)))
private theorem factP5HOSEHRKAKJ : TopologyByExample.WeightAtMostContinuum (spRNKIBVE2R7EL) := TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.weight_omegaOnePlusOne.trans Cardinal.aleph_one_le_continuum)
private theorem fact6BC55BPZHHTU : TopologyByExample.WeightAtMostContinuum (spD24MN34Y4BD5) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact2A2KWPDAAIQD factP5HOSEHRKAKJ («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (spRNKIBVE2R7EL)))
private theorem fact3DKW474PEYGJ : ¬(TopologicalSpace.MetrizableSpace (spD24MN34Y4BD5)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factUO6I45WEVW4M («conditional_rule.sum-metrizable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (spRNKIBVE2R7EL)))
private theorem fact243YVZU4OLM5 : ¬(∀ S : Set (Set TopologyByExample.OmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OmegaOne.not_countableChainCondition
private theorem factDUDRNMEDA4DZ : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne) :=
  propLogicBTI3WTX5LYSO _ _ fact243YVZU4OLM5 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OmegaOne)))
private theorem factOBDQG3PBW3GX : ¬(TopologicalSpace.SeparableSpace (spRNKIBVE2R7EL)) :=
  propLogic65OWCPMFE6TS _ _ factDUDRNMEDA4DZ («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.OmegaOne)))
private theorem factXOUIMPPC7G37 : ¬(TopologicalSpace.SeparableSpace (spD24MN34Y4BD5)) :=
  propLogicEORSNBC7IGRK _ _ _ factOBDQG3PBW3GX («conditional_rule.sum-separable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (spRNKIBVE2R7EL)))
private theorem factDD45PIVKUR2P : ¬(∀ S : Set (Set (spRNKIBVE2R7EL)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic65OWCPMFE6TS _ _ fact243YVZU4OLM5 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.OmegaOne)))
private theorem factCWCYRE2G7X32 : ¬(∀ S : Set (Set (spD24MN34Y4BD5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogicEORSNBC7IGRK _ _ _ factDD45PIVKUR2P («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (spRNKIBVE2R7EL)))
private theorem factOPYZEJSDEHD7 : ¬(FirstCountableTopology (spD24MN34Y4BD5)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factEIF6WO4HPCG6 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (spRNKIBVE2R7EL)))
private theorem fact76AR6HWXVEJB : ¬(FrechetUrysohnSpace (spD24MN34Y4BD5)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factNYM7LZU4CV6S («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (spRNKIBVE2R7EL)))
private theorem factVNYAJGND3PRA : ¬(SequentialSpace (spRNKIBVE2R7EL)) := TopologyByExample.OmegaOnePlusOne.not_sequentialSpace
private theorem fact5SUVH7BAL6M3 : ¬(SequentialSpace (spD24MN34Y4BD5)) :=
  propLogicEORSNBC7IGRK _ _ _ factVNYAJGND3PRA («conditional_rule.sum-sequential» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (spRNKIBVE2R7EL)))
private theorem fact5EG6BHBOUQGK : ∃ o : LinearOrder (spRNKIBVE2R7EL), @OrderTopology (spRNKIBVE2R7EL) _ o.toPreorder := TopologyByExample.OmegaOnePlusOne.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factNPC4Q5N5DMT5 : TopologyByExample.GeneralizedOrderedSpace (spRNKIBVE2R7EL) := by
  first
  | infer_instance
  |
    have h126 : (∃ o : LinearOrder (spRNKIBVE2R7EL), @OrderTopology (spRNKIBVE2R7EL) _ o.toPreorder) → (TopologyByExample.GeneralizedOrderedSpace (spRNKIBVE2R7EL)) := by
      clear * -
      let X : Type _ := spRNKIBVE2R7EL
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-go-space» (X := X) (h1 := h1) : TopologyByExample.GeneralizedOrderedSpace (spRNKIBVE2R7EL))
      | exact («conditional_rule.linearly-orderable-implies-go-space» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.GeneralizedOrderedSpace (spRNKIBVE2R7EL))
    have h125 : TopologyByExample.GeneralizedOrderedSpace (spRNKIBVE2R7EL) := propLogicOVQ5B3QYRHE2 (TopologyByExample.GeneralizedOrderedSpace (spRNKIBVE2R7EL)) (∃ o : LinearOrder (spRNKIBVE2R7EL), @OrderTopology (spRNKIBVE2R7EL) _ o.toPreorder) fact5EG6BHBOUQGK h126
    exact h125
private theorem factGSBMQ3UJGMFN : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factGH3LC7OEYI4T : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h130 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h129 : T2Space TopologyByExample.OmegaOne := propLogic2ONNXVYZFURY (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) factGSBMQ3UJGMFN h130
    exact h129
private theorem factTRFS4PSNK5OC : T1Space TopologyByExample.OmegaOne :=
  propLogicOVQ5B3QYRHE2 _ _ factGH3LC7OEYI4T (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)))
private theorem factNQTXWWFPNQLI : ¬(TopologyByExample.WeaklyLindelofSpace TopologyByExample.OmegaOne) := TopologyByExample.WeaklyLindelofSpace.not_of_bounded TopologyByExample.OmegaOne.bddAbove_of_countable
private theorem factHINXEOS2MYFW : ¬(LindelofSpace TopologyByExample.OmegaOne) :=
  propLogicHSOW4744KAQM _ _ factNQTXWWFPNQLI (fun _ ↦ «conditional_rule.lindelof-implies-weakly-lindelof» (X := (TopologyByExample.OmegaOne)))
private theorem factHSXXWUSJ7WKL : ¬(FirstCountableTopology (spRNKIBVE2R7EL)) :=
  propLogicTEVUGE4BC52B _ _ _ factTRFS4PSNK5OC factHINXEOS2MYFW («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OmegaOne)))
private theorem factZURRHSNF35KK : ¬(TopologyByExample.CountablyTightSpace (spRNKIBVE2R7EL)) :=
  propLogicNDFIW4KYMVYV _ _ _ factNPC4Q5N5DMT5 factHSXXWUSJ7WKL (fun _ _ ↦ «conditional_rule.go-space-countable-tightness-implies-first-countable» (X := (spRNKIBVE2R7EL)))
private theorem fact4Q6QFEBPFZ6N : ¬(TopologyByExample.CountablyTightSpace (spD24MN34Y4BD5)) :=
  propLogicEORSNBC7IGRK _ _ _ factZURRHSNF35KK («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (spRNKIBVE2R7EL)))
private theorem fact2B6JXNQMJKZJ : ¬(TopologyByExample.RadialSpace (spD24MN34Y4BD5)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factO7UQWY7RDTW3 («conditional_rule.sum-radial» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (spRNKIBVE2R7EL)))
private theorem factPFVCTJAWE3TN : FirstCountableTopology TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instFirstCountableTopology
private theorem factMGP5QLGHJWZ5 : SeqCompactSpace (spRNKIBVE2R7EL) :=
  propLogicDA662PRTXB2T _ _ factPFVCTJAWE3TN («conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (TopologyByExample.OmegaOne)))
private theorem factZS36UIOPROX6 : SeqCompactSpace (spD24MN34Y4BD5) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factRA7XJQW73JG6 factMGP5QLGHJWZ5 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (spRNKIBVE2R7EL)))
private theorem fact2MKKBCHL5L4T : TopologyByExample.HasNontrivialConvergentSequence (spD24MN34Y4BD5) :=
  propLogic6MSAPPXFRMD7 _ _ _ Shared00.factKOSUUJDHOPB6 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (spRNKIBVE2R7EL)))
private theorem factNPO35C7KRHRH : ¬(TopologyByExample.ContainsBetaNat (spRNKIBVE2R7EL)) :=
  propLogicMWKKQGY7A2YT _ _ factLEKF6G35IW7T (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (spRNKIBVE2R7EL)))
private theorem factBSRYS3LKNJNG : ¬(TopologyByExample.ContainsBetaNat (spD24MN34Y4BD5)) :=
  propLogicSDYYPOFVIXUN _ _ _ Shared00.fact5VU652EE3NVX factNPO35C7KRHRH («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (spRNKIBVE2R7EL)))
private theorem factFFVSOAFLJAZT : ¬(PerfectlyNormalSpace (spD24MN34Y4BD5)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factFBROMSH5GSO3 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (spRNKIBVE2R7EL)))
private theorem fact3SEOJW6ODEQ4 : ¬(TopologyByExample.HereditarilyParacompactSpace (spD24MN34Y4BD5)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factSPKR4ATCU4V4 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (spRNKIBVE2R7EL)))
private theorem factX75KJNJSXCJW : ¬(CompletelyNormalSpace (spD24MN34Y4BD5)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factFAQIG5DQJV4H («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (spRNKIBVE2R7EL)))
private theorem factCTJSHZZMOB7I : ¬(TopologyByExample.HereditarilySeparableSpace (spD24MN34Y4BD5)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factAEOQW4B4QPH7 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (spRNKIBVE2R7EL)))
private theorem factXBTHZGKA47CI : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.scatteredSpace
private theorem factHEMWJ52YLN37 : TopologyByExample.ScatteredSpace (spRNKIBVE2R7EL) :=
  propLogicKYWSBY647C7G _ _ factXBTHZGKA47CI («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.OmegaOne)))
private theorem factGYT266N6XT27 : TopologyByExample.ScatteredSpace (spD24MN34Y4BD5) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factUWOM2CZDALP3 factHEMWJ52YLN37 («conditional_rule.sum-scattered» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (spRNKIBVE2R7EL)))
private theorem fact2SYIIM7GHO6C : TopologyByExample.EmbedsInWGroup TopologyByExample.OmegaOne := TopologyByExample.PointGames.omegaOne.2
private theorem factRCR7TN7KAGII : CompletelyRegularSpace TopologyByExample.OmegaOne :=
  propLogicOVQ5B3QYRHE2 _ _ fact2SYIIM7GHO6C (fun _ ↦ «conditional_rule.embeds-in-w-group-implies-completely-regular» (X := (TopologyByExample.OmegaOne)))
private theorem factMCNEPDYGSTKR : TopologyByExample.UltranormalSpace TopologyByExample.OmegaOne := TopologyByExample.SatV3.omegaOne_ultranormalSpace
private theorem factV2G4PWJH4DC3 : TopologyByExample.StronglyZeroDimensionalSpace TopologyByExample.OmegaOne :=
  propLogicOVQ5B3QYRHE2 _ _ factMCNEPDYGSTKR (fun _ ↦ «conditional_rule.ultranormal-implies-strongly-zero-dimensional» (X := (TopologyByExample.OmegaOne)))
private theorem factZORQET23CO7T : ZeroDimensionalSpace TopologyByExample.OmegaOne :=
  propLogicVXPYTCAQVOBL _ _ _ factRCR7TN7KAGII factV2G4PWJH4DC3 (fun _ _ ↦ «conditional_rule.completely-regular-strongly-zero-dimensional-implies-zero-dimensional» (X := (TopologyByExample.OmegaOne)))
private theorem factBTKGR7VPDLO2 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
private theorem factZIPIIYJQBRDN : ZeroDimensionalSpace (spRNKIBVE2R7EL) :=
  propLogicVSDGXN4GWEPC _ _ _ factZORQET23CO7T factBTKGR7VPDLO2 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.OmegaOne)))
private theorem factOCLPY3HYINSQ : ZeroDimensionalSpace (spD24MN34Y4BD5) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factWKO3QUECFLR2 factZIPIIYJQBRDN («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (spRNKIBVE2R7EL)))
private theorem fact2KADVB5USNYQ : ¬(ExtremallyDisconnected (spD24MN34Y4BD5)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factUD4YVGD7Q5L4 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (spRNKIBVE2R7EL)))
private theorem factCQHKNYZPN3QJ : ¬(TopologyByExample.FSpace (spD24MN34Y4BD5)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factLWF364ITCI4I («conditional_rule.sum-f-space» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (spRNKIBVE2R7EL)))
private theorem factAIZ67CZPNW6O : CompactSpace (spRNKIBVE2R7EL) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact7F22GKFMPX7J : ¬(∃ o : LinearOrder (spD24MN34Y4BD5), @OrderTopology (spD24MN34Y4BD5) _ o.toPreorder) :=
  propLogic2ZOTYS5NKFXK _ _ _ _ _ Shared00.factRC3FUE2NFOHG factAIZ67CZPNW6O Shared00.factBRMAT63EQX53 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (spRNKIBVE2R7EL)))
private theorem factWNRP5PKWVADL : ¬(TopologyByExample.DyadicSpace (spD24MN34Y4BD5)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factTNUGHZRTCVX6 («conditional_rule.sum-dyadic» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (spRNKIBVE2R7EL)))
private theorem factDY7XW6SVYBWR : ¬(TopologyByExample.EberleinCompactSpace (spD24MN34Y4BD5)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factEZ3MOJN4UPKM («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (spRNKIBVE2R7EL)))
private theorem fact37KNOLW2GPMZ : ¬(TopologyByExample.CorsonCompactSpace (spD24MN34Y4BD5)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact2C3Y6Q7X4HUX («conditional_rule.sum-corson-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (spRNKIBVE2R7EL)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionQ4554BANPSWP : Nonempty (spRNKIBVE2R7EL) := by
  have h187 : Nonempty (spRNKIBVE2R7EL) := inferInstance
  exact h187
private theorem fact2QBJUQGEOLMP : ¬(PreconnectedSpace (spD24MN34Y4BD5)) :=
  have _h186 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  have _h188 : Nonempty (spRNKIBVE2R7EL) := conditionQ4554BANPSWP
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (spRNKIBVE2R7EL)))
private theorem factGO3RWIUQIKWO : CompactSpace (spD24MN34Y4BD5) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factRC3FUE2NFOHG factAIZ67CZPNW6O («conditional_rule.sum-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (spRNKIBVE2R7EL)))
private theorem factL544KUHROBJD : T2Space (spRNKIBVE2R7EL) :=
  propLogicEKXBWKHCEO2D _ _ _ factGH3LC7OEYI4T factBTKGR7VPDLO2 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OmegaOne)))
private theorem factFKOT2ZA5BDAS : T2Space (spD24MN34Y4BD5) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factBXZE7NGBNAYX factL544KUHROBJD («conditional_rule.sum-t2» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (spRNKIBVE2R7EL)))
private theorem factXGGWA6T72CA5 : ¬(Finite (sp2XGA6Z7C6BFO)) :=
  have h198 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h198
  have h199 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h198
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h199
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h198
    let h_infinite := h199
    exact (TopologyByExample.FortSpaces.not_finite))
private theorem factK6XG72J2UUBU : ¬(Finite (spOYOJNO3ZERTI)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factXGGWA6T72CA5 («conditional_rule.sum-finite» (X := (sp2XGA6Z7C6BFO)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factTZHH6JI2E5QA : Cardinal.mk (sp2XGA6Z7C6BFO) = Cardinal.continuum := TopologyByExample.RealCardinalities.option TopologyByExample.RealCardinalities.withTopology_real
private theorem factFASFHCZQC5B4 : ¬(Cardinal.mk (sp2XGA6Z7C6BFO) < Cardinal.continuum) :=
  propLogic5WFBFOOQH3TN _ _ factTZHH6JI2E5QA (fun h1 ↦ «conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := (sp2XGA6Z7C6BFO)) (h1 := h1))
private theorem factSOI2FPG3PAXW : ¬(Countable (sp2XGA6Z7C6BFO)) :=
  propLogicBTI3WTX5LYSO _ _ factFASFHCZQC5B4 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (sp2XGA6Z7C6BFO)))
private theorem factTB2KNFCQQLOA : ¬(Countable (spOYOJNO3ZERTI)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factSOI2FPG3PAXW («conditional_rule.sum-countable» (X := (sp2XGA6Z7C6BFO)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factKCMSIYXW644X : Cardinal.mk (sp2XGA6Z7C6BFO) ≤ Cardinal.continuum :=
  propLogicOVQ5B3QYRHE2 _ _ factTZHH6JI2E5QA (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (sp2XGA6Z7C6BFO)) (h1 := h1))
private theorem factG3MUAMDROFAS : Cardinal.mk (spOYOJNO3ZERTI) ≤ Cardinal.continuum :=
  propLogicEZ2KJRZJYXM4 _ _ _ factKCMSIYXW644X Shared00.factJIIPJCNEI63Y («conditional_rule.sum-cardinality-at-most-c» (X := (sp2XGA6Z7C6BFO)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factETN4BRUTGKJX : CompactSpace (sp2XGA6Z7C6BFO) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
private theorem factQFEUWTQOGMLB : T2Space (sp2XGA6Z7C6BFO) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.t2Space))
private theorem factOUOUR2PIL5A7 : TopologyByExample.WeightAtMostContinuum (sp2XGA6Z7C6BFO) :=
  propLogic6OOMF226FIUI _ _ _ _ factETN4BRUTGKJX factQFEUWTQOGMLB factKCMSIYXW644X (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (sp2XGA6Z7C6BFO)) (h3 := h3))
private theorem fact2C3SERTMLPDT : TopologyByExample.WeightAtMostContinuum (spOYOJNO3ZERTI) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factOUOUR2PIL5A7 Shared00.fact2A2KWPDAAIQD («conditional_rule.sum-weight-at-most-c» (X := (sp2XGA6Z7C6BFO)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factRZJS3TLA354M : ¬(FirstCountableTopology (sp2XGA6Z7C6BFO)) :=
  have h220 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h220
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h220
    exact (TopologyByExample.FortSpaces.not_firstCountableTopology))
private theorem factNFOBKWHH7JOP : ¬(TopologicalSpace.MetrizableSpace (sp2XGA6Z7C6BFO)) :=
  propLogicBTI3WTX5LYSO _ _ factRZJS3TLA354M (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (sp2XGA6Z7C6BFO)))
private theorem factOFW6KT5BRNJQ : ¬(TopologicalSpace.MetrizableSpace (spOYOJNO3ZERTI)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factNFOBKWHH7JOP («conditional_rule.sum-metrizable» (X := (sp2XGA6Z7C6BFO)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factLUJEPORA3BDK : TopologyByExample.CorsonCompactSpace (sp2XGA6Z7C6BFO) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.PointGames.fort))
private theorem factOCKNGKYP26I7 : TopologyByExample.ProximalSpace (sp2XGA6Z7C6BFO) :=
  propLogic2ONNXVYZFURY _ _ factLUJEPORA3BDK (fun _ ↦ «conditional_rule.corson-compact-implies-proximal» (X := (sp2XGA6Z7C6BFO)))
private theorem factS32NY5KBYKQ4 : ¬(SecondCountableTopology (sp2XGA6Z7C6BFO)) :=
  propLogicBTI3WTX5LYSO _ _ factRZJS3TLA354M (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (sp2XGA6Z7C6BFO)))
private theorem factAS5EE7FQUA4R : ¬(TopologicalSpace.SeparableSpace (sp2XGA6Z7C6BFO)) :=
  propLogic35ABAMOZBBM3 _ _ _ factOCKNGKYP26I7 factS32NY5KBYKQ4 (fun _ _ ↦ «conditional_rule.proximal-separable-implies-second-countable» (X := (sp2XGA6Z7C6BFO)))
private theorem factPTLGTTRGVOQH : ¬(TopologicalSpace.SeparableSpace (spOYOJNO3ZERTI)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factAS5EE7FQUA4R («conditional_rule.sum-separable» (X := (sp2XGA6Z7C6BFO)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact6KNDTE6ONL4G : ZeroDimensionalSpace (sp2XGA6Z7C6BFO) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.zeroDimensionalSpace))
private theorem factE4GBCWWB6TQ6 : CompletelyRegularSpace (sp2XGA6Z7C6BFO) :=
  propLogicOVQ5B3QYRHE2 _ _ fact6KNDTE6ONL4G (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (sp2XGA6Z7C6BFO)))
private theorem fact7CSN7YTYLMOM : ¬(TopologyByExample.CozeroComplementedSpace (sp2XGA6Z7C6BFO)) :=
  have h238 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h238
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h238
    exact (TopologyByExample.CozeroMore.fort))
private theorem factUAKDCMN7R2NS : ¬(∀ S : Set (Set (sp2XGA6Z7C6BFO)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogicZZGHTQPGM6GV _ _ _ factE4GBCWWB6TQ6 fact7CSN7YTYLMOM (fun _ h2 ↦ «conditional_rule.completely-regular-countable-chain-condition-implies-cozero-complemented» (X := (sp2XGA6Z7C6BFO)) (h2 := h2))
private theorem factW3RJBPFX7YXY : ¬(∀ S : Set (Set (spOYOJNO3ZERTI)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic6X4LPGK4BAIJ _ _ _ factUAKDCMN7R2NS («conditional_rule.sum-countable-chain-condition» (X := (sp2XGA6Z7C6BFO)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factNNKCAQLCXDDR : ¬(FirstCountableTopology (spOYOJNO3ZERTI)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factRZJS3TLA354M («conditional_rule.sum-first-countable» (X := (sp2XGA6Z7C6BFO)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factOCN3GAG5DUMV : ¬(FrechetUrysohnSpace (spOYOJNO3ZERTI)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factNYM7LZU4CV6S («conditional_rule.sum-frechet-urysohn» (X := (sp2XGA6Z7C6BFO)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factTHM5UX7HV42K : FrechetUrysohnSpace (sp2XGA6Z7C6BFO) :=
  propLogic2ONNXVYZFURY _ _ factLUJEPORA3BDK (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp2XGA6Z7C6BFO)))
private theorem factAYLDFLMK5VDH : SequentialSpace (sp2XGA6Z7C6BFO) :=
  propLogic2ONNXVYZFURY _ _ factTHM5UX7HV42K (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (sp2XGA6Z7C6BFO)))
private theorem factMVAQFM4LGFEI : SequentialSpace (spOYOJNO3ZERTI) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factAYLDFLMK5VDH Shared00.factVLPGSHHQMWD3 («conditional_rule.sum-sequential» (X := (sp2XGA6Z7C6BFO)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factGU5KZCBFTLNH : TopologyByExample.CountablyTightSpace (sp2XGA6Z7C6BFO) :=
  propLogicOVQ5B3QYRHE2 _ _ factAYLDFLMK5VDH (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (sp2XGA6Z7C6BFO)))
private theorem factQFOSKMVWDALN : TopologyByExample.CountablyTightSpace (spOYOJNO3ZERTI) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factGU5KZCBFTLNH Shared00.factTEJQOTZ3D6ZQ («conditional_rule.sum-countable-tightness» (X := (sp2XGA6Z7C6BFO)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factE74MIIPX7XHI : ¬(TopologyByExample.RadialSpace (spOYOJNO3ZERTI)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factO7UQWY7RDTW3 («conditional_rule.sum-radial» (X := (sp2XGA6Z7C6BFO)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factXGT2H3YXZO2Q : SeqCompactSpace (sp2XGA6Z7C6BFO) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.seqCompactSpace))
private theorem fact7FLYCBHTSHHH : SeqCompactSpace (spOYOJNO3ZERTI) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factXGT2H3YXZO2Q Shared00.factRA7XJQW73JG6 («conditional_rule.sum-sequentially-compact» (X := (sp2XGA6Z7C6BFO)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factTDDDXFVUBHIO : TopologyByExample.HasNontrivialConvergentSequence (sp2XGA6Z7C6BFO) :=
  propLogicFEAQZA76HAL6 _ _ _ factXGT2H3YXZO2Q factXGGWA6T72CA5 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (sp2XGA6Z7C6BFO)) (h2 := h2))
private theorem factB4KIHAP7HYVI : TopologyByExample.HasNontrivialConvergentSequence (spOYOJNO3ZERTI) :=
  propLogicVQRFM6QVM4GF _ _ _ factTDDDXFVUBHIO («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (sp2XGA6Z7C6BFO)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factRW7Q33CBEOWE : ¬(TopologyByExample.ContainsBetaNat (sp2XGA6Z7C6BFO)) :=
  propLogicZGL55DEJL2HQ _ _ _ factQFEUWTQOGMLB factXGT2H3YXZO2Q (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp2XGA6Z7C6BFO)))
private theorem fact6V5NVN3X3ASG : ¬(TopologyByExample.ContainsBetaNat (spOYOJNO3ZERTI)) :=
  propLogicJZ4QQWTL2QRT _ _ _ factRW7Q33CBEOWE Shared00.fact5VU652EE3NVX («conditional_rule.sum-contains-beta-nat» (X := (sp2XGA6Z7C6BFO)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact2JEIYKMIGJ3N : ¬(PerfectlyNormalSpace (sp2XGA6Z7C6BFO)) :=
  propLogicBTI3WTX5LYSO _ _ fact7CSN7YTYLMOM (fun _ ↦ «conditional_rule.perfectly-normal-implies-cozero-complemented» (X := (sp2XGA6Z7C6BFO)))
private theorem factX2CRGOP76WB2 : ¬(PerfectlyNormalSpace (spOYOJNO3ZERTI)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact2JEIYKMIGJ3N («conditional_rule.sum-perfectly-normal» (X := (sp2XGA6Z7C6BFO)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factZXRLBHP7HPDU : ¬(TopologyByExample.HereditarilyParacompactSpace (spOYOJNO3ZERTI)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factSPKR4ATCU4V4 («conditional_rule.sum-hereditarily-paracompact» (X := (sp2XGA6Z7C6BFO)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factDCDPRBZKLJ7G : ¬(CompletelyNormalSpace (spOYOJNO3ZERTI)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factFAQIG5DQJV4H («conditional_rule.sum-completely-normal» (X := (sp2XGA6Z7C6BFO)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factZRK4S3YKXPAF : ¬(TopologyByExample.HereditarilySeparableSpace (sp2XGA6Z7C6BFO)) :=
  propLogicHSOW4744KAQM _ _ factAS5EE7FQUA4R (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (sp2XGA6Z7C6BFO)))
private theorem fact56HU7FDQM355 : ¬(TopologyByExample.HereditarilySeparableSpace (spOYOJNO3ZERTI)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factZRK4S3YKXPAF («conditional_rule.sum-hereditarily-separable» (X := (sp2XGA6Z7C6BFO)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact6GULTMIQBX7R : TopologyByExample.AlmostDiscreteSpace (sp2XGA6Z7C6BFO) :=
  have h283 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h283
  have h284 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h283
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h284
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h283
    let h_infinite := h284
    exact (TopologyByExample.FortSpaces.almostDiscreteSpace))
private theorem factYTBY4PP6J4AK : TopologyByExample.ScatteredSpace (sp2XGA6Z7C6BFO) :=
  propLogic2ONNXVYZFURY _ _ fact6GULTMIQBX7R (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (sp2XGA6Z7C6BFO)))
private theorem factLEHYIBUKGBMM : TopologyByExample.ScatteredSpace (spOYOJNO3ZERTI) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factYTBY4PP6J4AK Shared00.factUWOM2CZDALP3 («conditional_rule.sum-scattered» (X := (sp2XGA6Z7C6BFO)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factDVQXT7BUMX6Q : ZeroDimensionalSpace (spOYOJNO3ZERTI) :=
  propLogicEZ2KJRZJYXM4 _ _ _ fact6KNDTE6ONL4G Shared00.factWKO3QUECFLR2 («conditional_rule.sum-zero-dimensional» (X := (sp2XGA6Z7C6BFO)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact3HAMFKARJVOQ : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp2XGA6Z7C6BFO)) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factXGT2H3YXZO2Q factXGGWA6T72CA5 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (sp2XGA6Z7C6BFO)))
private theorem fact4KUF6CYUWR2M : ¬(ExtremallyDisconnected (sp2XGA6Z7C6BFO)) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factQFEUWTQOGMLB fact3HAMFKARJVOQ (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (sp2XGA6Z7C6BFO)))
private theorem factOF3BTZ5UVK3B : ¬(ExtremallyDisconnected (spOYOJNO3ZERTI)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact4KUF6CYUWR2M («conditional_rule.sum-extremally-disconnected» (X := (sp2XGA6Z7C6BFO)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factEYCV2VCWMOWN : ¬(TopologyByExample.FSpace (sp2XGA6Z7C6BFO)) :=
  propLogicXQ3FXTAH5SJH _ _ _ _ factE4GBCWWB6TQ6 factQFEUWTQOGMLB factTDDDXFVUBHIO (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (sp2XGA6Z7C6BFO)))
private theorem factOMGBKRB6UF5Y : ¬(TopologyByExample.FSpace (spOYOJNO3ZERTI)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factEYCV2VCWMOWN («conditional_rule.sum-f-space» (X := (sp2XGA6Z7C6BFO)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factZBMWXWFU4I3Y : ¬(TopologyByExample.LocallyOrderableSpace (sp2XGA6Z7C6BFO)) :=
  have h302 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h302
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h302
    exact (TopologyByExample.LocalOrder.fort))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factKMKPKR3N6N4T : ¬(∃ o : LinearOrder (sp2XGA6Z7C6BFO), @OrderTopology (sp2XGA6Z7C6BFO) _ o.toPreorder) := by
  have h303 : (∃ o : LinearOrder (sp2XGA6Z7C6BFO), @OrderTopology (sp2XGA6Z7C6BFO) _ o.toPreorder) → (TopologyByExample.LocallyOrderableSpace (sp2XGA6Z7C6BFO)) := by
    clear * -
    let X : Type _ := sp2XGA6Z7C6BFO
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-locally-orderable» (X := X) (h1 := h1) : TopologyByExample.LocallyOrderableSpace (sp2XGA6Z7C6BFO))
    | exact («conditional_rule.linearly-orderable-implies-locally-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.LocallyOrderableSpace (sp2XGA6Z7C6BFO))
  have h300 : ¬(∃ o : LinearOrder (sp2XGA6Z7C6BFO), @OrderTopology (sp2XGA6Z7C6BFO) _ o.toPreorder) := propLogicHSOW4744KAQM (∃ o : LinearOrder (sp2XGA6Z7C6BFO), @OrderTopology (sp2XGA6Z7C6BFO) _ o.toPreorder) (TopologyByExample.LocallyOrderableSpace (sp2XGA6Z7C6BFO)) factZBMWXWFU4I3Y h303
  exact h300
private theorem fact57BPELFPWUVP : ¬(∃ o : LinearOrder (spOYOJNO3ZERTI), @OrderTopology (spOYOJNO3ZERTI) _ o.toPreorder) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ factETN4BRUTGKJX Shared00.factRC3FUE2NFOHG factKMKPKR3N6N4T («conditional_rule.sum-linearly-orderable-compact» (X := (sp2XGA6Z7C6BFO)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact4UFAYPPJQZJG : CompletelyNormalSpace (sp2XGA6Z7C6BFO) :=
  propLogic2ONNXVYZFURY _ _ fact6GULTMIQBX7R (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (sp2XGA6Z7C6BFO)))
private theorem factUGW2I5PJCV57 : ¬(TopologyByExample.DyadicSpace (sp2XGA6Z7C6BFO)) :=
  propLogicYBXLQPAK6EFF _ _ _ fact4UFAYPPJQZJG factNFOBKWHH7JOP (fun _ _ ↦ «conditional_rule.dyadic-completely-normal-implies-metrizable» (X := (sp2XGA6Z7C6BFO)))
private theorem factFBSMHXGXGI4R : ¬(TopologyByExample.DyadicSpace (spOYOJNO3ZERTI)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factUGW2I5PJCV57 («conditional_rule.sum-dyadic» (X := (sp2XGA6Z7C6BFO)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factQH4ZQQD23PVH : ¬(TopologyByExample.EberleinCompactSpace (spOYOJNO3ZERTI)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factEZ3MOJN4UPKM («conditional_rule.sum-eberlein-compact» (X := (sp2XGA6Z7C6BFO)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factWQ6WTQHPXTKL : ¬(TopologyByExample.CorsonCompactSpace (spOYOJNO3ZERTI)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact2C3Y6Q7X4HUX («conditional_rule.sum-corson-compact» (X := (sp2XGA6Z7C6BFO)) (Y := (TopologyByExample.FranklinCompact.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition33CIWE6LXOFH : Nonempty (sp2XGA6Z7C6BFO) := by
  have h316 : Nonempty (sp2XGA6Z7C6BFO) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h316
private theorem factJVWCWV2HJVRK : ¬(PreconnectedSpace (spOYOJNO3ZERTI)) :=
  have _h317 : Nonempty (sp2XGA6Z7C6BFO) := condition33CIWE6LXOFH
  have _h318 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (sp2XGA6Z7C6BFO)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factELXFCQQPCGRO : CompactSpace (spOYOJNO3ZERTI) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factETN4BRUTGKJX Shared00.factRC3FUE2NFOHG («conditional_rule.sum-compact» (X := (sp2XGA6Z7C6BFO)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factU6DZMYXUAH3X : T2Space (spOYOJNO3ZERTI) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factQFEUWTQOGMLB Shared00.factBXZE7NGBNAYX («conditional_rule.sum-t2» (X := (sp2XGA6Z7C6BFO)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factFFB4FLLUSQ2K : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
private theorem fact3PCI24ENLMYF : ¬(Finite TopologyByExample.OmegaOne) :=
  propLogicBTI3WTX5LYSO _ _ factFFB4FLLUSQ2K (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OmegaOne)))
private theorem factEZX2MB4PGGYV : ¬(Finite (spRNKIBVE2R7EL)) :=
  propLogic65OWCPMFE6TS _ _ fact3PCI24ENLMYF («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.OmegaOne)))
private theorem factO2X37OZMPPWZ : ¬(Finite (spMR46ZFHR2TPU)) :=
  propLogicWFCSY5LTMVY4 _ _ _ factEZX2MB4PGGYV («conditional_rule.sum-finite» (X := (spRNKIBVE2R7EL)) (Y := ((sp2XGA6Z7C6BFO) × (sp2XGA6Z7C6BFO))))
private theorem factZRLES25Y2THW : Cardinal.mk TopologyByExample.OmegaOne = Cardinal.aleph 1 := TopologyByExample.OrdinalCardinalities.omegaOne
private theorem factZB6ASR4NVNGO : ¬(Countable TopologyByExample.OmegaOne) :=
  propLogic5WFBFOOQH3TN _ _ factZRLES25Y2THW (fun h1 ↦ «conditional_rule.cardinality-aleph-one-implies-uncountable» (X := (TopologyByExample.OmegaOne)) (h1 := h1))
private theorem factCBN6ADZ6IDU4 : ¬(Countable (spRNKIBVE2R7EL)) :=
  propLogic65OWCPMFE6TS _ _ factZB6ASR4NVNGO («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.OmegaOne)))
private theorem fact2IS4HHSJQTJP : ¬(Countable (spMR46ZFHR2TPU)) :=
  propLogicWFCSY5LTMVY4 _ _ _ factCBN6ADZ6IDU4 («conditional_rule.sum-countable» (X := (spRNKIBVE2R7EL)) (Y := ((sp2XGA6Z7C6BFO) × (sp2XGA6Z7C6BFO))))
private theorem factAFBIJHVVYE4K : Cardinal.mk ((sp2XGA6Z7C6BFO) × (sp2XGA6Z7C6BFO)) ≤ Cardinal.continuum :=
  propLogic4Q5CNDSGR3JZ _ _ factKCMSIYXW644X factKCMSIYXW644X (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (sp2XGA6Z7C6BFO)) (Y := (sp2XGA6Z7C6BFO)) (h1 := h1) (h2 := h2))
private theorem factMSXO35DWDSUI : Cardinal.mk (spMR46ZFHR2TPU) ≤ Cardinal.continuum :=
  propLogicKINAS5AIREAH _ _ _ factLEKF6G35IW7T factAFBIJHVVYE4K («conditional_rule.sum-cardinality-at-most-c» (X := (spRNKIBVE2R7EL)) (Y := ((sp2XGA6Z7C6BFO) × (sp2XGA6Z7C6BFO))))
private theorem factAW62MXJ3YTY7 : TopologyByExample.WeightAtMostContinuum ((sp2XGA6Z7C6BFO) × (sp2XGA6Z7C6BFO)) :=
  propLogic4Q5CNDSGR3JZ _ _ factOUOUR2PIL5A7 factOUOUR2PIL5A7 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (sp2XGA6Z7C6BFO)) (Y := (sp2XGA6Z7C6BFO)))
private theorem fact3TLZ2UQJXYGW : TopologyByExample.WeightAtMostContinuum (spMR46ZFHR2TPU) :=
  propLogicKINAS5AIREAH _ _ _ factP5HOSEHRKAKJ factAW62MXJ3YTY7 («conditional_rule.sum-weight-at-most-c» (X := (spRNKIBVE2R7EL)) (Y := ((sp2XGA6Z7C6BFO) × (sp2XGA6Z7C6BFO))))
private theorem factMC2V5BRH4ELF : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_perfectlyNormalSpace
private theorem factHZ6YPBRZK2WB : ¬(PerfectlyNormalSpace (spRNKIBVE2R7EL)) :=
  propLogicFMFBO3QBI4TO _ _ factMC2V5BRH4ELF («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.OmegaOne)))
private theorem factGAC6U45AYHAH : ¬(TopologicalSpace.MetrizableSpace (spRNKIBVE2R7EL)) :=
  propLogicHSOW4744KAQM _ _ factHZ6YPBRZK2WB (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (spRNKIBVE2R7EL)))
private theorem fact6QKSWEP6IP7Z : ¬(TopologicalSpace.MetrizableSpace (spMR46ZFHR2TPU)) :=
  propLogicWFCSY5LTMVY4 _ _ _ factGAC6U45AYHAH («conditional_rule.sum-metrizable» (X := (spRNKIBVE2R7EL)) (Y := ((sp2XGA6Z7C6BFO) × (sp2XGA6Z7C6BFO))))
private theorem factZT4RWLJ6DOMA : ¬(TopologicalSpace.SeparableSpace (spMR46ZFHR2TPU)) :=
  propLogicWFCSY5LTMVY4 _ _ _ factOBDQG3PBW3GX («conditional_rule.sum-separable» (X := (spRNKIBVE2R7EL)) (Y := ((sp2XGA6Z7C6BFO) × (sp2XGA6Z7C6BFO))))
private theorem fact7RVU75GXXK35 : ¬(∀ S : Set (Set (spMR46ZFHR2TPU)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogicWFCSY5LTMVY4 _ _ _ factDD45PIVKUR2P («conditional_rule.sum-countable-chain-condition» (X := (spRNKIBVE2R7EL)) (Y := ((sp2XGA6Z7C6BFO) × (sp2XGA6Z7C6BFO))))
private theorem fact5VBWCKDEN7I3 : ¬(FirstCountableTopology (spMR46ZFHR2TPU)) :=
  propLogicWFCSY5LTMVY4 _ _ _ factHSXXWUSJ7WKL («conditional_rule.sum-first-countable» (X := (spRNKIBVE2R7EL)) (Y := ((sp2XGA6Z7C6BFO) × (sp2XGA6Z7C6BFO))))
private theorem factHMB2O7T7IIU5 : ¬(FrechetUrysohnSpace (spRNKIBVE2R7EL)) :=
  propLogicHSOW4744KAQM _ _ factVNYAJGND3PRA (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (spRNKIBVE2R7EL)))
private theorem factIFIZQLZ4ZEKJ : ¬(FrechetUrysohnSpace (spMR46ZFHR2TPU)) :=
  propLogicWFCSY5LTMVY4 _ _ _ factHMB2O7T7IIU5 («conditional_rule.sum-frechet-urysohn» (X := (spRNKIBVE2R7EL)) (Y := ((sp2XGA6Z7C6BFO) × (sp2XGA6Z7C6BFO))))
private theorem factB6QF7QBECAZY : ¬(SequentialSpace (spMR46ZFHR2TPU)) :=
  propLogicWFCSY5LTMVY4 _ _ _ factVNYAJGND3PRA («conditional_rule.sum-sequential» (X := (spRNKIBVE2R7EL)) (Y := ((sp2XGA6Z7C6BFO) × (sp2XGA6Z7C6BFO))))
private theorem factYOVJNISUDWZN : ¬(TopologyByExample.CountablyTightSpace (spMR46ZFHR2TPU)) :=
  propLogicWFCSY5LTMVY4 _ _ _ factZURRHSNF35KK («conditional_rule.sum-countable-tightness» (X := (spRNKIBVE2R7EL)) (Y := ((sp2XGA6Z7C6BFO) × (sp2XGA6Z7C6BFO))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact2LH7U5PDNGNT : TopologyByExample.RadialSpace (spRNKIBVE2R7EL) := by
  first
  | infer_instance
  |
    have h366 : (∃ o : LinearOrder (spRNKIBVE2R7EL), @OrderTopology (spRNKIBVE2R7EL) _ o.toPreorder) → (TopologyByExample.RadialSpace (spRNKIBVE2R7EL)) := by
      clear * -
      let X : Type _ := spRNKIBVE2R7EL
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace (spRNKIBVE2R7EL))
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace (spRNKIBVE2R7EL))
    have h365 : TopologyByExample.RadialSpace (spRNKIBVE2R7EL) := propLogic2ONNXVYZFURY (∃ o : LinearOrder (spRNKIBVE2R7EL), @OrderTopology (spRNKIBVE2R7EL) _ o.toPreorder) (TopologyByExample.RadialSpace (spRNKIBVE2R7EL)) fact5EG6BHBOUQGK h366
    exact h365
private theorem factHUC2VZ6UKX23 : TopologyByExample.CorsonCompactSpace ((sp2XGA6Z7C6BFO) × (sp2XGA6Z7C6BFO)) :=
  propLogic4Q5CNDSGR3JZ _ _ factLUJEPORA3BDK factLUJEPORA3BDK (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (sp2XGA6Z7C6BFO)) (Y := (sp2XGA6Z7C6BFO)))
private theorem factZXNJ25U6V3SG : FrechetUrysohnSpace ((sp2XGA6Z7C6BFO) × (sp2XGA6Z7C6BFO)) :=
  propLogic2ONNXVYZFURY _ _ factHUC2VZ6UKX23 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := ((sp2XGA6Z7C6BFO) × (sp2XGA6Z7C6BFO))))
private theorem factOPRYE23SEXLD : TopologyByExample.RadialSpace ((sp2XGA6Z7C6BFO) × (sp2XGA6Z7C6BFO)) :=
  propLogic2ONNXVYZFURY _ _ factZXNJ25U6V3SG (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := ((sp2XGA6Z7C6BFO) × (sp2XGA6Z7C6BFO))))
private theorem factE7RQWQISRGY5 : TopologyByExample.RadialSpace (spMR46ZFHR2TPU) :=
  propLogicKINAS5AIREAH _ _ _ fact2LH7U5PDNGNT factOPRYE23SEXLD («conditional_rule.sum-radial» (X := (spRNKIBVE2R7EL)) (Y := ((sp2XGA6Z7C6BFO) × (sp2XGA6Z7C6BFO))))
private theorem factNMQJRMYHBMUV : SeqCompactSpace ((sp2XGA6Z7C6BFO) × (sp2XGA6Z7C6BFO)) :=
  propLogic4Q5CNDSGR3JZ _ _ factXGT2H3YXZO2Q factXGT2H3YXZO2Q (fun _ _ ↦ «conditional_rule.product-sequentially-compact.forward» (X := (sp2XGA6Z7C6BFO)) (Y := (sp2XGA6Z7C6BFO)))
private theorem factCYQX53BW2EMV : SeqCompactSpace (spMR46ZFHR2TPU) :=
  propLogicKINAS5AIREAH _ _ _ factMGP5QLGHJWZ5 factNMQJRMYHBMUV («conditional_rule.sum-sequentially-compact» (X := (spRNKIBVE2R7EL)) (Y := ((sp2XGA6Z7C6BFO) × (sp2XGA6Z7C6BFO))))
private theorem factYZBFWDCTUUWD : FrechetUrysohnSpace TopologyByExample.OmegaOne :=
  propLogic2ONNXVYZFURY _ _ factPFVCTJAWE3TN (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.OmegaOne)))
private theorem factNC2T23T56SVA : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_finiteRank
private theorem factL26MC52ZZ6NR : ¬(DiscreteTopology TopologyByExample.OmegaOne) :=
  propLogicHSOW4744KAQM _ _ factNC2T23T56SVA (fun _ ↦ «conditional_rule.discrete-implies-finite-cantor-bendixson-rank» (X := (TopologyByExample.OmegaOne)))
private theorem factTEMCBTUMLK3V : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OmegaOne) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factYZBFWDCTUUWD factL26MC52ZZ6NR (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.OmegaOne)))
private theorem factTLC6XMQGC5QA : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OmegaOne :=
  propLogic64LFZQ3K5FAQ _ _ _ factTRFS4PSNK5OC factTEMCBTUMLK3V (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.OmegaOne)) (h2 := h2))
private theorem factH33WZEUVHPEE : TopologyByExample.HasNontrivialConvergentSequence (spRNKIBVE2R7EL) :=
  propLogicOVQ5B3QYRHE2 _ _ factTLC6XMQGC5QA (fun _ ↦ «conditional_rule.one-point-compactification-has-nontrivial-convergent-sequence» (X := (TopologyByExample.OmegaOne)))
private theorem factFFA3PL4H2UL7 : TopologyByExample.HasNontrivialConvergentSequence (spMR46ZFHR2TPU) :=
  propLogicLCZJEQRNWAJB _ _ _ factH33WZEUVHPEE («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (spRNKIBVE2R7EL)) (Y := ((sp2XGA6Z7C6BFO) × (sp2XGA6Z7C6BFO))))
private theorem factUI5UBVJGDSLD : TopologyByExample.ScatteredSpace ((sp2XGA6Z7C6BFO) × (sp2XGA6Z7C6BFO)) :=
  propLogic4Q5CNDSGR3JZ _ _ factYTBY4PP6J4AK factYTBY4PP6J4AK (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (sp2XGA6Z7C6BFO)) (Y := (sp2XGA6Z7C6BFO)))
private theorem factW6I5STGOMUB3 : ¬(TopologyByExample.ContainsBetaNat ((sp2XGA6Z7C6BFO) × (sp2XGA6Z7C6BFO))) :=
  propLogic2LID34P6SCUI _ _ factUI5UBVJGDSLD (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-scattered» (X := ((sp2XGA6Z7C6BFO) × (sp2XGA6Z7C6BFO))))
private theorem fact5AOUMKGMWLHL : ¬(TopologyByExample.ContainsBetaNat (spMR46ZFHR2TPU)) :=
  propLogicHHXNY4GWFWA3 _ _ _ factNPO35C7KRHRH factW6I5STGOMUB3 («conditional_rule.sum-contains-beta-nat» (X := (spRNKIBVE2R7EL)) (Y := ((sp2XGA6Z7C6BFO) × (sp2XGA6Z7C6BFO))))
private theorem fact7JC3ZRUZSC2M : ¬(PerfectlyNormalSpace (spMR46ZFHR2TPU)) :=
  propLogicWFCSY5LTMVY4 _ _ _ factHZ6YPBRZK2WB («conditional_rule.sum-perfectly-normal» (X := (spRNKIBVE2R7EL)) (Y := ((sp2XGA6Z7C6BFO) × (sp2XGA6Z7C6BFO))))
private theorem factNO77NSTZ6KHM : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
private theorem factAVAMQJU6MMT3 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogicOVQ5B3QYRHE2 _ _ factNO77NSTZ6KHM (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1))
private theorem factDX3HXASZPRLB : ¬(ParacompactSpace TopologyByExample.OmegaOne) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factAVAMQJU6MMT3 factFFB4FLLUSQ2K (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne)))
private theorem factQRW5KGH2BUTU : ¬(TopologyByExample.HereditarilyParacompactSpace (spRNKIBVE2R7EL)) :=
  propLogicFMFBO3QBI4TO _ _ factDX3HXASZPRLB («conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.OmegaOne)))
private theorem factOWDV53WQNLSX : ¬(TopologyByExample.HereditarilyParacompactSpace (spMR46ZFHR2TPU)) :=
  propLogicWFCSY5LTMVY4 _ _ _ factQRW5KGH2BUTU («conditional_rule.sum-hereditarily-paracompact» (X := (spRNKIBVE2R7EL)) (Y := ((sp2XGA6Z7C6BFO) × (sp2XGA6Z7C6BFO))))
private theorem factH73YK43WRY66 : T1Space (sp2XGA6Z7C6BFO) :=
  propLogicOVQ5B3QYRHE2 _ _ factQFEUWTQOGMLB (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (sp2XGA6Z7C6BFO)))
private theorem factJEBHSMYSZ74X : ¬(DiscreteTopology (sp2XGA6Z7C6BFO)) :=
  propLogic5WFBFOOQH3TN _ _ fact6GULTMIQBX7R (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (sp2XGA6Z7C6BFO)))
private theorem factN6FJDPBQJTRV : ¬(CompletelyNormalSpace ((sp2XGA6Z7C6BFO) × (sp2XGA6Z7C6BFO))) :=
  propLogicIEN7F4XGOQ2R _ _ _ _ _ fact2JEIYKMIGJ3N factH73YK43WRY66 factTHM5UX7HV42K factJEBHSMYSZ74X («conditional_rule.product-frechet-urysohn-not-completely-normal» (X := (sp2XGA6Z7C6BFO)) (Y := (sp2XGA6Z7C6BFO)))
private theorem factBO44AEBXDZ2C : ¬(CompletelyNormalSpace (spMR46ZFHR2TPU)) :=
  propLogicAHF5TYLWUN4T _ _ _ factN6FJDPBQJTRV («conditional_rule.sum-completely-normal» (X := (spRNKIBVE2R7EL)) (Y := ((sp2XGA6Z7C6BFO) × (sp2XGA6Z7C6BFO))))
private theorem fact6XXB5CVE72NX : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.OmegaOne) :=
  propLogicHSOW4744KAQM _ _ factDUDRNMEDA4DZ (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.OmegaOne)))
private theorem factCNBA7FKZPPHI : ¬(TopologyByExample.HereditarilySeparableSpace (spRNKIBVE2R7EL)) :=
  propLogic65OWCPMFE6TS _ _ fact6XXB5CVE72NX («conditional_rule.one-point-compactification-hereditarily-separable» (X := (TopologyByExample.OmegaOne)))
private theorem factOUDOPMATJ47P : ¬(TopologyByExample.HereditarilySeparableSpace (spMR46ZFHR2TPU)) :=
  propLogicWFCSY5LTMVY4 _ _ _ factCNBA7FKZPPHI («conditional_rule.sum-hereditarily-separable» (X := (spRNKIBVE2R7EL)) (Y := ((sp2XGA6Z7C6BFO) × (sp2XGA6Z7C6BFO))))
private theorem factXVYNZ2YLLH5W : TopologyByExample.ScatteredSpace (spMR46ZFHR2TPU) :=
  propLogicKINAS5AIREAH _ _ _ factHEMWJ52YLN37 factUI5UBVJGDSLD («conditional_rule.sum-scattered» (X := (spRNKIBVE2R7EL)) (Y := ((sp2XGA6Z7C6BFO) × (sp2XGA6Z7C6BFO))))
private theorem fact35RTSZOWM35K : ZeroDimensionalSpace ((sp2XGA6Z7C6BFO) × (sp2XGA6Z7C6BFO)) :=
  propLogic4Q5CNDSGR3JZ _ _ fact6KNDTE6ONL4G fact6KNDTE6ONL4G (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (sp2XGA6Z7C6BFO)) (Y := (sp2XGA6Z7C6BFO)))
private theorem fact7BMJLFS5WT7T : ZeroDimensionalSpace (spMR46ZFHR2TPU) :=
  propLogicKINAS5AIREAH _ _ _ factZIPIIYJQBRDN fact35RTSZOWM35K («conditional_rule.sum-zero-dimensional» (X := (spRNKIBVE2R7EL)) (Y := ((sp2XGA6Z7C6BFO) × (sp2XGA6Z7C6BFO))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factW3KWK4JTSDCE : TopologyByExample.GeneralizedOrderedSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h430 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (TopologyByExample.GeneralizedOrderedSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-go-space» (X := X) (h1 := h1) : TopologyByExample.GeneralizedOrderedSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-go-space» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.GeneralizedOrderedSpace TopologyByExample.OmegaOne)
    have h429 : TopologyByExample.GeneralizedOrderedSpace TopologyByExample.OmegaOne := propLogicOVQ5B3QYRHE2 (TopologyByExample.GeneralizedOrderedSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) factGSBMQ3UJGMFN h430
    exact h429
private theorem factEX7IXIQKIYLT : ¬(ExtremallyDisconnected TopologyByExample.OmegaOne) :=
  propLogic7P4VMALEVM6E _ _ _ factW3KWK4JTSDCE factL26MC52ZZ6NR (fun _ _ ↦ «conditional_rule.go-space-extremally-disconnected-implies-discrete» (X := (TopologyByExample.OmegaOne)))
private theorem factZLQGQELZOXX5 : ¬(ExtremallyDisconnected (spRNKIBVE2R7EL)) :=
  propLogicFMFBO3QBI4TO _ _ factEX7IXIQKIYLT («conditional_rule.one-point-compactification-extremally-disconnected» (X := (TopologyByExample.OmegaOne)))
private theorem factNNBQYAJMBKPM : ¬(ExtremallyDisconnected (spMR46ZFHR2TPU)) :=
  propLogicWFCSY5LTMVY4 _ _ _ factZLQGQELZOXX5 («conditional_rule.sum-extremally-disconnected» (X := (spRNKIBVE2R7EL)) (Y := ((sp2XGA6Z7C6BFO) × (sp2XGA6Z7C6BFO))))
private theorem factEZ5GVZAS5IF7 : CompletelyRegularSpace (spRNKIBVE2R7EL) :=
  propLogicXNMFIWURJSDA _ _ _ _ factGH3LC7OEYI4T factBTKGR7VPDLO2 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.OmegaOne)))
private theorem factUAJXVPVNLZ5N : ¬(TopologyByExample.FSpace (spRNKIBVE2R7EL)) :=
  propLogicXQ3FXTAH5SJH _ _ _ _ factEZ5GVZAS5IF7 factL544KUHROBJD factH33WZEUVHPEE (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (spRNKIBVE2R7EL)))
private theorem factPWE6OWNEWBQE : ¬(TopologyByExample.FSpace (spMR46ZFHR2TPU)) :=
  propLogicWFCSY5LTMVY4 _ _ _ factUAJXVPVNLZ5N («conditional_rule.sum-f-space» (X := (spRNKIBVE2R7EL)) (Y := ((sp2XGA6Z7C6BFO) × (sp2XGA6Z7C6BFO))))
private theorem factCW36GVAYSHCN : CompactSpace ((sp2XGA6Z7C6BFO) × (sp2XGA6Z7C6BFO)) :=
  propLogic4Q5CNDSGR3JZ _ _ factETN4BRUTGKJX factETN4BRUTGKJX (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp2XGA6Z7C6BFO)) (Y := (sp2XGA6Z7C6BFO)))
private theorem factZHJUTFTMB77P : ¬(∃ o : LinearOrder ((sp2XGA6Z7C6BFO) × (sp2XGA6Z7C6BFO)), @OrderTopology ((sp2XGA6Z7C6BFO) × (sp2XGA6Z7C6BFO)) _ o.toPreorder) :=
  have _h444 : Nonempty (sp2XGA6Z7C6BFO) := condition33CIWE6LXOFH
  have _h445 : Nonempty (sp2XGA6Z7C6BFO) := condition33CIWE6LXOFH
  propLogicUSHU6F4T2OID _ _ _ factETN4BRUTGKJX factKMKPKR3N6N4T («conditional_rule.product-linearly-orderable-compact-factors» (X := (sp2XGA6Z7C6BFO)) (Y := (sp2XGA6Z7C6BFO)))
private theorem factXQIVC26TJOX3 : ¬(∃ o : LinearOrder (spMR46ZFHR2TPU), @OrderTopology (spMR46ZFHR2TPU) _ o.toPreorder) :=
  propLogicDQWBWCXTILRU _ _ _ _ _ factAIZ67CZPNW6O factCW36GVAYSHCN factZHJUTFTMB77P («conditional_rule.sum-linearly-orderable-compact» (X := (spRNKIBVE2R7EL)) (Y := ((sp2XGA6Z7C6BFO) × (sp2XGA6Z7C6BFO))))
private theorem factSOFVYUDEPZTM : ¬(TopologyByExample.DyadicSpace (spRNKIBVE2R7EL)) :=
  propLogicBTI3WTX5LYSO _ _ factDD45PIVKUR2P (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (spRNKIBVE2R7EL)))
private theorem factQIMQLZWRTKVQ : ¬(TopologyByExample.DyadicSpace (spMR46ZFHR2TPU)) :=
  propLogicWFCSY5LTMVY4 _ _ _ factSOFVYUDEPZTM («conditional_rule.sum-dyadic» (X := (spRNKIBVE2R7EL)) (Y := ((sp2XGA6Z7C6BFO) × (sp2XGA6Z7C6BFO))))
private theorem factEF3C7IA4MLBO : ¬(TopologyByExample.CorsonCompactSpace (spRNKIBVE2R7EL)) :=
  propLogicHSOW4744KAQM _ _ factHMB2O7T7IIU5 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (spRNKIBVE2R7EL)))
private theorem factP5U5YBOY7O7Y : ¬(TopologyByExample.EberleinCompactSpace (spRNKIBVE2R7EL)) :=
  propLogicBTI3WTX5LYSO _ _ factEF3C7IA4MLBO (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (spRNKIBVE2R7EL)))
private theorem factDZOWAEVXKLIU : ¬(TopologyByExample.EberleinCompactSpace (spMR46ZFHR2TPU)) :=
  propLogicWFCSY5LTMVY4 _ _ _ factP5U5YBOY7O7Y («conditional_rule.sum-eberlein-compact» (X := (spRNKIBVE2R7EL)) (Y := ((sp2XGA6Z7C6BFO) × (sp2XGA6Z7C6BFO))))
private theorem factQ4EAYKIIAG4Y : ¬(TopologyByExample.CorsonCompactSpace (spMR46ZFHR2TPU)) :=
  propLogicWFCSY5LTMVY4 _ _ _ factEF3C7IA4MLBO («conditional_rule.sum-corson-compact» (X := (spRNKIBVE2R7EL)) (Y := ((sp2XGA6Z7C6BFO) × (sp2XGA6Z7C6BFO))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition6OLUMB4PV5MZ : Nonempty ((sp2XGA6Z7C6BFO) × (sp2XGA6Z7C6BFO)) := by
  have h463 : Nonempty (sp2XGA6Z7C6BFO) := condition33CIWE6LXOFH
  let : Nonempty (sp2XGA6Z7C6BFO) := h463
  have h464 : Nonempty (sp2XGA6Z7C6BFO) := condition33CIWE6LXOFH
  let : Nonempty (sp2XGA6Z7C6BFO) := h464
  have h462 : Nonempty ((sp2XGA6Z7C6BFO) × (sp2XGA6Z7C6BFO)) := inferInstance
  exact h462
private theorem factVQ6QU7ESWZ2A : ¬(PreconnectedSpace (spMR46ZFHR2TPU)) :=
  have _h461 : Nonempty (spRNKIBVE2R7EL) := conditionQ4554BANPSWP
  have _h465 : Nonempty ((sp2XGA6Z7C6BFO) × (sp2XGA6Z7C6BFO)) := condition6OLUMB4PV5MZ
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (spRNKIBVE2R7EL)) (Y := ((sp2XGA6Z7C6BFO) × (sp2XGA6Z7C6BFO))))
private theorem fact3USJD7UJNSR3 : CompactSpace (spMR46ZFHR2TPU) :=
  propLogicKINAS5AIREAH _ _ _ factAIZ67CZPNW6O factCW36GVAYSHCN («conditional_rule.sum-compact» (X := (spRNKIBVE2R7EL)) (Y := ((sp2XGA6Z7C6BFO) × (sp2XGA6Z7C6BFO))))
private theorem factAH3GSVICFD3R : T2Space ((sp2XGA6Z7C6BFO) × (sp2XGA6Z7C6BFO)) :=
  propLogic4Q5CNDSGR3JZ _ _ factQFEUWTQOGMLB factQFEUWTQOGMLB (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (sp2XGA6Z7C6BFO)) (Y := (sp2XGA6Z7C6BFO)))
private theorem factXVGN3OAFUKZO : T2Space (spMR46ZFHR2TPU) :=
  propLogicKINAS5AIREAH _ _ _ factL544KUHROBJD factAH3GSVICFD3R («conditional_rule.sum-t2» (X := (spRNKIBVE2R7EL)) (Y := ((sp2XGA6Z7C6BFO) × (sp2XGA6Z7C6BFO))))
private theorem factKZEOPT52JZ6W : ¬(Finite (spXQ3GBMMK4K4Y)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factXGGWA6T72CA5 («conditional_rule.sum-finite» (X := (sp2XGA6Z7C6BFO)) (Y := (spRNKIBVE2R7EL)))
private theorem factVHGWM2EBFPLZ : ¬(Countable (spXQ3GBMMK4K4Y)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factSOI2FPG3PAXW («conditional_rule.sum-countable» (X := (sp2XGA6Z7C6BFO)) (Y := (spRNKIBVE2R7EL)))
private theorem factUCMCCJB5KQ4I : Cardinal.mk (spXQ3GBMMK4K4Y) ≤ Cardinal.continuum :=
  propLogicEZ2KJRZJYXM4 _ _ _ factKCMSIYXW644X factLEKF6G35IW7T («conditional_rule.sum-cardinality-at-most-c» (X := (sp2XGA6Z7C6BFO)) (Y := (spRNKIBVE2R7EL)))
private theorem factUZWRVPSIYQM4 : TopologyByExample.WeightAtMostContinuum (spXQ3GBMMK4K4Y) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factOUOUR2PIL5A7 factP5HOSEHRKAKJ («conditional_rule.sum-weight-at-most-c» (X := (sp2XGA6Z7C6BFO)) (Y := (spRNKIBVE2R7EL)))
private theorem factMYI4HCQPO5QC : ¬(TopologicalSpace.MetrizableSpace (spXQ3GBMMK4K4Y)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factNFOBKWHH7JOP («conditional_rule.sum-metrizable» (X := (sp2XGA6Z7C6BFO)) (Y := (spRNKIBVE2R7EL)))
private theorem fact3PZDE3JNXEVC : ¬(TopologicalSpace.SeparableSpace (spXQ3GBMMK4K4Y)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factAS5EE7FQUA4R («conditional_rule.sum-separable» (X := (sp2XGA6Z7C6BFO)) (Y := (spRNKIBVE2R7EL)))
private theorem factP6M3IAK3IKUC : ¬(∀ S : Set (Set (spXQ3GBMMK4K4Y)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic6X4LPGK4BAIJ _ _ _ factUAKDCMN7R2NS («conditional_rule.sum-countable-chain-condition» (X := (sp2XGA6Z7C6BFO)) (Y := (spRNKIBVE2R7EL)))
private theorem factEUMSVVV7QESK : ¬(FirstCountableTopology (spXQ3GBMMK4K4Y)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factRZJS3TLA354M («conditional_rule.sum-first-countable» (X := (sp2XGA6Z7C6BFO)) (Y := (spRNKIBVE2R7EL)))
private theorem factUTUMWSTYSBDD : ¬(FrechetUrysohnSpace (spXQ3GBMMK4K4Y)) :=
  propLogicFV2LFWBCLOWO _ _ _ factHMB2O7T7IIU5 («conditional_rule.sum-frechet-urysohn» (X := (sp2XGA6Z7C6BFO)) (Y := (spRNKIBVE2R7EL)))
private theorem factTKGYUVHBGHTN : ¬(SequentialSpace (spXQ3GBMMK4K4Y)) :=
  propLogicFV2LFWBCLOWO _ _ _ factVNYAJGND3PRA («conditional_rule.sum-sequential» (X := (sp2XGA6Z7C6BFO)) (Y := (spRNKIBVE2R7EL)))
private theorem factJSJIGKX2GS2D : ¬(TopologyByExample.CountablyTightSpace (spXQ3GBMMK4K4Y)) :=
  propLogicFV2LFWBCLOWO _ _ _ factZURRHSNF35KK («conditional_rule.sum-countable-tightness» (X := (sp2XGA6Z7C6BFO)) (Y := (spRNKIBVE2R7EL)))
private theorem factQA4ECVQTOUN4 : TopologyByExample.RadialSpace (sp2XGA6Z7C6BFO) :=
  propLogic2ONNXVYZFURY _ _ factTHM5UX7HV42K (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp2XGA6Z7C6BFO)))
private theorem factHFRHUENCCQ5Q : TopologyByExample.RadialSpace (spXQ3GBMMK4K4Y) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factQA4ECVQTOUN4 fact2LH7U5PDNGNT («conditional_rule.sum-radial» (X := (sp2XGA6Z7C6BFO)) (Y := (spRNKIBVE2R7EL)))
private theorem factSBG5RS5T6SJ2 : SeqCompactSpace (spXQ3GBMMK4K4Y) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factXGT2H3YXZO2Q factMGP5QLGHJWZ5 («conditional_rule.sum-sequentially-compact» (X := (sp2XGA6Z7C6BFO)) (Y := (spRNKIBVE2R7EL)))
private theorem factRUOUVC6CRSK6 : TopologyByExample.HasNontrivialConvergentSequence (spXQ3GBMMK4K4Y) :=
  propLogicVQRFM6QVM4GF _ _ _ factTDDDXFVUBHIO («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (sp2XGA6Z7C6BFO)) (Y := (spRNKIBVE2R7EL)))
private theorem fact3FBIG2SYYPPY : ¬(TopologyByExample.ContainsBetaNat (spXQ3GBMMK4K4Y)) :=
  propLogicJZ4QQWTL2QRT _ _ _ factRW7Q33CBEOWE factNPO35C7KRHRH («conditional_rule.sum-contains-beta-nat» (X := (sp2XGA6Z7C6BFO)) (Y := (spRNKIBVE2R7EL)))
private theorem factP3C3V4RMLJLU : ¬(PerfectlyNormalSpace (spXQ3GBMMK4K4Y)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact2JEIYKMIGJ3N («conditional_rule.sum-perfectly-normal» (X := (sp2XGA6Z7C6BFO)) (Y := (spRNKIBVE2R7EL)))
private theorem factMNHTEVXQEJHE : ¬(TopologyByExample.HereditarilyParacompactSpace (spXQ3GBMMK4K4Y)) :=
  propLogicFV2LFWBCLOWO _ _ _ factQRW5KGH2BUTU («conditional_rule.sum-hereditarily-paracompact» (X := (sp2XGA6Z7C6BFO)) (Y := (spRNKIBVE2R7EL)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factLZ62H76HFQFD : CompletelyNormalSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h512 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OmegaOne)
    have h511 : CompletelyNormalSpace TopologyByExample.OmegaOne := propLogicOVQ5B3QYRHE2 (CompletelyNormalSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) factGSBMQ3UJGMFN h512
    exact h511
private theorem factMTBWGPBT4Z2B : CompletelyNormalSpace (spRNKIBVE2R7EL) :=
  propLogicZ5XGN2NQFVB3 _ _ _ _ factLZ62H76HFQFD factGH3LC7OEYI4T factBTKGR7VPDLO2 («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.OmegaOne)))
private theorem factBYYPMO6JP55V : CompletelyNormalSpace (spXQ3GBMMK4K4Y) :=
  propLogicEZ2KJRZJYXM4 _ _ _ fact4UFAYPPJQZJG factMTBWGPBT4Z2B («conditional_rule.sum-completely-normal» (X := (sp2XGA6Z7C6BFO)) (Y := (spRNKIBVE2R7EL)))
private theorem factUMNQM67NGR6U : ¬(TopologyByExample.HereditarilySeparableSpace (spXQ3GBMMK4K4Y)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factZRK4S3YKXPAF («conditional_rule.sum-hereditarily-separable» (X := (sp2XGA6Z7C6BFO)) (Y := (spRNKIBVE2R7EL)))
private theorem factQMADZLZEIMDD : TopologyByExample.ScatteredSpace (spXQ3GBMMK4K4Y) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factYTBY4PP6J4AK factHEMWJ52YLN37 («conditional_rule.sum-scattered» (X := (sp2XGA6Z7C6BFO)) (Y := (spRNKIBVE2R7EL)))
private theorem fact47WF5ASG5CZ2 : ZeroDimensionalSpace (spXQ3GBMMK4K4Y) :=
  propLogicEZ2KJRZJYXM4 _ _ _ fact6KNDTE6ONL4G factZIPIIYJQBRDN («conditional_rule.sum-zero-dimensional» (X := (sp2XGA6Z7C6BFO)) (Y := (spRNKIBVE2R7EL)))
private theorem factAJOW65ECRSEK : ¬(ExtremallyDisconnected (spXQ3GBMMK4K4Y)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact4KUF6CYUWR2M («conditional_rule.sum-extremally-disconnected» (X := (sp2XGA6Z7C6BFO)) (Y := (spRNKIBVE2R7EL)))
private theorem factQK3IDSG6HUNT : ¬(TopologyByExample.FSpace (spXQ3GBMMK4K4Y)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factEYCV2VCWMOWN («conditional_rule.sum-f-space» (X := (sp2XGA6Z7C6BFO)) (Y := (spRNKIBVE2R7EL)))
private theorem fact7RDO5LNYFZCC : ¬(∃ o : LinearOrder (spXQ3GBMMK4K4Y), @OrderTopology (spXQ3GBMMK4K4Y) _ o.toPreorder) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ factETN4BRUTGKJX factAIZ67CZPNW6O factKMKPKR3N6N4T («conditional_rule.sum-linearly-orderable-compact» (X := (sp2XGA6Z7C6BFO)) (Y := (spRNKIBVE2R7EL)))
private theorem fact3ZJWKO43BWRJ : ¬(TopologyByExample.DyadicSpace (spXQ3GBMMK4K4Y)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factUGW2I5PJCV57 («conditional_rule.sum-dyadic» (X := (sp2XGA6Z7C6BFO)) (Y := (spRNKIBVE2R7EL)))
private theorem factZIKFJNFG52JY : ¬(TopologyByExample.EberleinCompactSpace (spXQ3GBMMK4K4Y)) :=
  propLogicFV2LFWBCLOWO _ _ _ factP5U5YBOY7O7Y («conditional_rule.sum-eberlein-compact» (X := (sp2XGA6Z7C6BFO)) (Y := (spRNKIBVE2R7EL)))
private theorem factLBTY5GL4VXYI : ¬(TopologyByExample.CorsonCompactSpace (spXQ3GBMMK4K4Y)) :=
  propLogicFV2LFWBCLOWO _ _ _ factEF3C7IA4MLBO («conditional_rule.sum-corson-compact» (X := (sp2XGA6Z7C6BFO)) (Y := (spRNKIBVE2R7EL)))
private theorem factNQFBZGXM7HDB : ¬(PreconnectedSpace (spXQ3GBMMK4K4Y)) :=
  have _h534 : Nonempty (sp2XGA6Z7C6BFO) := condition33CIWE6LXOFH
  have _h535 : Nonempty (spRNKIBVE2R7EL) := conditionQ4554BANPSWP
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (sp2XGA6Z7C6BFO)) (Y := (spRNKIBVE2R7EL)))
private theorem factT4DB4BWB6JWH : CompactSpace (spXQ3GBMMK4K4Y) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factETN4BRUTGKJX factAIZ67CZPNW6O («conditional_rule.sum-compact» (X := (sp2XGA6Z7C6BFO)) (Y := (spRNKIBVE2R7EL)))
private theorem factAD2JAKTTKXAO : T2Space (spXQ3GBMMK4K4Y) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factQFEUWTQOGMLB factL544KUHROBJD («conditional_rule.sum-t2» (X := (sp2XGA6Z7C6BFO)) (Y := (spRNKIBVE2R7EL)))
private theorem factSZOHCMJ2T4J3 : ¬(LocallyConnectedSpace TopologyByExample.OmegaOne) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factZORQET23CO7T factMC2V5BRH4ELF (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.OmegaOne)))
private theorem factF34QHBERUYVG : ¬(LocallyConnectedSpace (spRNKIBVE2R7EL)) :=
  propLogicFMFBO3QBI4TO _ _ factSZOHCMJ2T4J3 («conditional_rule.one-point-compactification-locally-connected» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factIG7HTTLHB3LV : ¬(PreconnectedSpace (spRNKIBVE2R7EL)) := by
  have h546 : (∃ o : LinearOrder (spRNKIBVE2R7EL), @OrderTopology (spRNKIBVE2R7EL) _ o.toPreorder) → (PreconnectedSpace (spRNKIBVE2R7EL)) → (LocallyConnectedSpace (spRNKIBVE2R7EL)) := by
    clear * -
    let X : Type _ := spRNKIBVE2R7EL
    intro h1 h2
    let : PreconnectedSpace (spRNKIBVE2R7EL) := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (spRNKIBVE2R7EL))
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (spRNKIBVE2R7EL))
  have h541 : ¬(PreconnectedSpace (spRNKIBVE2R7EL)) := propLogicNXLAYIACK4BU (PreconnectedSpace (spRNKIBVE2R7EL)) (∃ o : LinearOrder (spRNKIBVE2R7EL), @OrderTopology (spRNKIBVE2R7EL) _ o.toPreorder) (LocallyConnectedSpace (spRNKIBVE2R7EL)) fact5EG6BHBOUQGK factF34QHBERUYVG h546
  exact h541
private theorem factFQXN36DDGMLT : TopologyByExample.HereditarilyParacompactSpace (sp2XGA6Z7C6BFO) := TopologyByExample.CompactHausdorff.fort_hereditarilyParacompact
private theorem factTP5HOGYCI6LG : TopologyByExample.EberleinCompactSpace (sp2XGA6Z7C6BFO) := TopologyByExample.CompactHausdorff.fort_eberleinCompact
private theorem factOOJENSHFZSUZ : TopologyByExample.UltraparacompactSpace (sp2XGA6Z7C6BFO) :=
  propLogic2ONNXVYZFURY _ _ fact6GULTMIQBX7R (fun _ ↦ «conditional_rule.almost-discrete-implies-ultraparacompact» (X := (sp2XGA6Z7C6BFO)))
private theorem factMVADU5URSIM7 : ¬(Subsingleton (sp2XGA6Z7C6BFO)) :=
  propLogicBTI3WTX5LYSO _ _ factXGGWA6T72CA5 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (sp2XGA6Z7C6BFO)))
private theorem factCWWLT3VMLTAS : ¬(PreconnectedSpace (sp2XGA6Z7C6BFO)) :=
  propLogicK5XH5WZINRTU _ _ _ _ factOOJENSHFZSUZ factH73YK43WRY66 factMVADU5URSIM7 (fun _ _ _ ↦ «conditional_rule.ultraparacompact-connected-t1-implies-subsingleton» (X := (sp2XGA6Z7C6BFO)))
private theorem fact25L45DGMX2DC : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_separableSpace
private theorem factDJLA4GIQDL7W : ¬(SecondCountableTopology TopologyByExample.ConeLexicographicSquare) :=
  propLogicHSOW4744KAQM _ _ fact25L45DGMX2DC (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact4SMKAS4N76DK : ¬(Finite TopologyByExample.ConeLexicographicSquare) :=
  propLogicHSOW4744KAQM _ _ factDJLA4GIQDL7W (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.ConeLexicographicSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionNZYWXCMMEWBN : Nonempty TopologyByExample.ConeLexicographicSquare := by
  have h558 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  exact h558
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionMWX5LH63SCG3 : Nonempty (spYM6VW55ODBT3) := by
  have h560 : Nonempty (spYM6VW55ODBT3) := inferInstance
  exact h560
private theorem fact4DSDAMQPOZSV : ¬(Finite (spHS54S4H373QK)) :=
  have _h559 : Nonempty TopologyByExample.ConeLexicographicSquare := conditionNZYWXCMMEWBN
  have _h561 : Nonempty (spYM6VW55ODBT3) := conditionMWX5LH63SCG3
  propLogic6X4LPGK4BAIJ _ _ _ fact4SMKAS4N76DK («conditional_rule.product-finite» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (spYM6VW55ODBT3)))
private theorem fact7E6KOXXZYTRN : ¬(Countable TopologyByExample.ConeLexicographicSquare) :=
  propLogicHSOW4744KAQM _ _ fact25L45DGMX2DC (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem factPCLT6TLKJ3P6 : ¬(Countable (spHS54S4H373QK)) :=
  have _h566 : Nonempty TopologyByExample.ConeLexicographicSquare := conditionNZYWXCMMEWBN
  have _h567 : Nonempty (spYM6VW55ODBT3) := conditionMWX5LH63SCG3
  propLogic6X4LPGK4BAIJ _ _ _ fact7E6KOXXZYTRN («conditional_rule.product-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (spYM6VW55ODBT3)))
private theorem factJBQ354MC2JTQ : Cardinal.mk TopologyByExample.ConeLexicographicSquare = Cardinal.continuum := TopologyByExample.CoordinateCardinalities.coneLexicographicSquare
private theorem factNFJEIV4FL3DE : Cardinal.mk TopologyByExample.ConeLexicographicSquare ≤ Cardinal.continuum :=
  propLogicOVQ5B3QYRHE2 _ _ factJBQ354MC2JTQ (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.ConeLexicographicSquare)) (h1 := h1))
private theorem factSHALVELSRUZ4 : Cardinal.mk (spYM6VW55ODBT3) ≤ Cardinal.continuum :=
  propLogic4PMWLDHUWOJX _ _ Shared00.factJIIPJCNEI63Y («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem factJR62QQ72VPPP : Cardinal.mk (spHS54S4H373QK) ≤ Cardinal.continuum :=
  propLogicNA4FZDH3CX7X _ _ _ factNFJEIV4FL3DE factSHALVELSRUZ4 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (spYM6VW55ODBT3)) (h1 := h1) (h2 := h2))
private theorem factLEZGJUTPU5RL : FirstCountableTopology TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instFirstCountableTopology
private theorem factSTZ2TY3C7PXN : TopologyByExample.WeightAtMostContinuum TopologyByExample.ConeLexicographicSquare :=
  propLogicIRMZMUXRMMDI _ _ _ factLEZGJUTPU5RL factNFJEIV4FL3DE (fun _ h2 ↦ «conditional_rule.first-countable-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.ConeLexicographicSquare)) (h2 := h2))
private theorem factNGVDKISQNAKT : TopologyByExample.WeightAtMostContinuum (spYM6VW55ODBT3) :=
  propLogic4PMWLDHUWOJX _ _ Shared00.fact2A2KWPDAAIQD («conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem factIXNYMYNNBL5A : TopologyByExample.WeightAtMostContinuum (spHS54S4H373QK) :=
  propLogicNA4FZDH3CX7X _ _ _ factSTZ2TY3C7PXN factNGVDKISQNAKT (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (spYM6VW55ODBT3)))
private theorem fact6ESMR4ZZB3A4 : ¬(CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_completelyNormalSpace
private theorem factG4L2PA3CEEAO : ¬(PerfectlyNormalSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogicBTI3WTX5LYSO _ _ fact6ESMR4ZZB3A4 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem factZVTYKAK4BPUG : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogicHSOW4744KAQM _ _ factG4L2PA3CEEAO (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem factBSDUXNGCDHXJ : ¬(TopologicalSpace.MetrizableSpace (spHS54S4H373QK)) :=
  have _h586 : Nonempty TopologyByExample.ConeLexicographicSquare := conditionNZYWXCMMEWBN
  have _h587 : Nonempty (spYM6VW55ODBT3) := conditionMWX5LH63SCG3
  propLogic6X4LPGK4BAIJ _ _ _ factZVTYKAK4BPUG («conditional_rule.product-metrizable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (spYM6VW55ODBT3)))
private theorem factAJBTX5F2LG7W : ¬(TopologicalSpace.SeparableSpace (spHS54S4H373QK)) :=
  have _h590 : Nonempty (spYM6VW55ODBT3) := conditionMWX5LH63SCG3
  propLogicFMFBO3QBI4TO _ _ fact25L45DGMX2DC («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (spYM6VW55ODBT3)))
private theorem factTO7ACK5Q5NNA : ¬(∀ S : Set (Set TopologyByExample.ConeLexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.ConeLexicographicSquare.not_countableChainCondition
private theorem factCEKC4FBCZKTY : ¬(∀ S : Set (Set (spHS54S4H373QK)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h593 : Nonempty (spYM6VW55ODBT3) := conditionMWX5LH63SCG3
  propLogicFMFBO3QBI4TO _ _ factTO7ACK5Q5NNA («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (spYM6VW55ODBT3)))
private theorem factPZMVKWWERQBY : ¬(FirstCountableTopology (spYM6VW55ODBT3)) :=
  propLogicNKU4AAMQSKQG _ _ Shared00.factEIF6WO4HPCG6 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact3QCQBNKS7BXF : ¬(FirstCountableTopology (spHS54S4H373QK)) :=
  have _h598 : Nonempty TopologyByExample.ConeLexicographicSquare := conditionNZYWXCMMEWBN
  propLogicFMFBO3QBI4TO _ _ factPZMVKWWERQBY («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (spYM6VW55ODBT3)))
private theorem factNTSC3PQGCGPI : ¬(TopologyByExample.RadialSpace (spYM6VW55ODBT3)) :=
  propLogicAHLBXSEGHYIE _ _ Shared00.factO7UQWY7RDTW3 («conditional_rule.uniform-cone-radial-reflection» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem factROJP7HKQZDYF : ¬(TopologyByExample.RadialSpace (spHS54S4H373QK)) :=
  have _h604 : Nonempty TopologyByExample.ConeLexicographicSquare := conditionNZYWXCMMEWBN
  have _h605 : Nonempty (spYM6VW55ODBT3) := conditionMWX5LH63SCG3
  propLogicJTINVRQPEKBV _ _ _ factNTSC3PQGCGPI («conditional_rule.product-radial-factors» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (spYM6VW55ODBT3)))
private theorem factI3XXS7TNSJ57 : ¬(FrechetUrysohnSpace (spHS54S4H373QK)) :=
  propLogicHSOW4744KAQM _ _ factROJP7HKQZDYF (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (spHS54S4H373QK)))
private theorem fact6A2IRNCT4F4Q : CompactSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instCompactSpace
private theorem factSE2LEDIWO5IX : T2Space TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instT2Space
private theorem fact7WBPHDJGQO5F : SequentialSpace (spYM6VW55ODBT3) :=
  propLogic4PMWLDHUWOJX _ _ Shared00.factVLPGSHHQMWD3 («conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem factSBPDSDNAHU6Z : SequentialSpace (spHS54S4H373QK) :=
  propLogic5NZIUHTSNP7B _ _ _ _ _ _ _ _ _ fact6A2IRNCT4F4Q factSE2LEDIWO5IX factLEZGJUTPU5RL fact7WBPHDJGQO5F («conditional_rule.product-sequential-compact-t2-first-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (spYM6VW55ODBT3)))
private theorem factZM5NWOKWOZWT : FrechetUrysohnSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic2ONNXVYZFURY _ _ factLEZGJUTPU5RL (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem factO3XMAKSM6N3D : SequentialSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic2ONNXVYZFURY _ _ factZM5NWOKWOZWT (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem factGX4TWQBOZW6L : TopologyByExample.CountablyTightSpace TopologyByExample.ConeLexicographicSquare :=
  propLogicOVQ5B3QYRHE2 _ _ factO3XMAKSM6N3D (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem factB3IXOSIABCK7 : TopologyByExample.CountablyTightSpace (spYM6VW55ODBT3) :=
  propLogicKLL6N4T3N4IC _ _ _ _ Shared00.factRC3FUE2NFOHG Shared00.factBXZE7NGBNAYX Shared00.factTEJQOTZ3D6ZQ («conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem factHSQINOMR5LHH : TopologyByExample.CountablyTightSpace (spHS54S4H373QK) :=
  propLogicQQKEV3KZTFF6 _ _ _ _ _ _ _ fact6A2IRNCT4F4Q factSE2LEDIWO5IX factGX4TWQBOZW6L factB3IXOSIABCK7 («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (spYM6VW55ODBT3)))
private theorem factZ6TIRKDOXGSC : CountablyCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic2ONNXVYZFURY _ _ fact6A2IRNCT4F4Q (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact7M4W5W6XZLV4 : SeqCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogicIRMZMUXRMMDI _ _ _ factO3XMAKSM6N3D factZ6TIRKDOXGSC (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem factNR7Z5EC22GQ3 : SeqCompactSpace (spYM6VW55ODBT3) :=
  propLogic4PMWLDHUWOJX _ _ Shared00.factRA7XJQW73JG6 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem factVURQPVTKLNMJ : SeqCompactSpace (spHS54S4H373QK) :=
  propLogicNA4FZDH3CX7X _ _ _ fact7M4W5W6XZLV4 factNR7Z5EC22GQ3 (fun _ _ ↦ «conditional_rule.product-sequentially-compact.forward» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (spYM6VW55ODBT3)))
private theorem factJ7VEWPZC4DNL : ¬(LocallyPathConnectedSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_locallyPathConnectedSpace
private theorem fact62WZUG3FHCES : ¬(AlexandrovDiscrete TopologyByExample.ConeLexicographicSquare) :=
  propLogicHSOW4744KAQM _ _ factJ7VEWPZC4DNL (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem factNHKZDDXDV2QK : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConeLexicographicSquare :=
  propLogicOW3YLCBCYJKC _ _ _ factLEZGJUTPU5RL fact62WZUG3FHCES (fun _ h2 ↦ «conditional_rule.first-countable-not-has-nontrivial-convergent-sequence-implies-alexandrov» (X := (TopologyByExample.ConeLexicographicSquare)) (h2 := h2))
private theorem fact4PW7ZTSGZUFH : TopologyByExample.HasNontrivialConvergentSequence (spHS54S4H373QK) :=
  have _h635 : Nonempty TopologyByExample.ConeLexicographicSquare := conditionNZYWXCMMEWBN
  have _h636 : Nonempty (spYM6VW55ODBT3) := conditionMWX5LH63SCG3
  propLogicVQRFM6QVM4GF _ _ _ factNHKZDDXDV2QK («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (spYM6VW55ODBT3)))
private theorem fact52ZNCGC54OBS : ¬(TopologyByExample.ContainsBetaNat (spHS54S4H373QK)) :=
  propLogic2LID34P6SCUI _ _ factHSQINOMR5LHH (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (spHS54S4H373QK)))
private theorem factWTFFARGSG43A : ¬(PerfectlyNormalSpace (spHS54S4H373QK)) :=
  have _h641 : Nonempty (spYM6VW55ODBT3) := conditionMWX5LH63SCG3
  propLogicFMFBO3QBI4TO _ _ factG4L2PA3CEEAO («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (spYM6VW55ODBT3)))
private theorem factHR3LNOVQXF4Z : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic4UB2S7LKD7V7 _ _ _ factSE2LEDIWO5IX fact6ESMR4ZZB3A4 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem factXUNLADX6TFO6 : ¬(TopologyByExample.HereditarilyParacompactSpace (spHS54S4H373QK)) :=
  have _h646 : Nonempty TopologyByExample.ConeLexicographicSquare := conditionNZYWXCMMEWBN
  have _h647 : Nonempty (spYM6VW55ODBT3) := conditionMWX5LH63SCG3
  propLogicNACS6WE5I6RT _ _ _ factHR3LNOVQXF4Z («conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (spYM6VW55ODBT3)))
private theorem factHJGG5IWQDXZC : ¬(CompletelyNormalSpace (spHS54S4H373QK)) :=
  have _h650 : Nonempty (spYM6VW55ODBT3) := conditionMWX5LH63SCG3
  propLogicFMFBO3QBI4TO _ _ fact6ESMR4ZZB3A4 («conditional_rule.product-completely-normal-first-factor» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (spYM6VW55ODBT3)))
private theorem factY7Y5AQYP67FP : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogicHSOW4744KAQM _ _ fact25L45DGMX2DC (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem factBVZUZ27KUO6V : ¬(TopologyByExample.HereditarilySeparableSpace (spHS54S4H373QK)) :=
  have _h655 : Nonempty TopologyByExample.ConeLexicographicSquare := conditionNZYWXCMMEWBN
  have _h656 : Nonempty (spYM6VW55ODBT3) := conditionMWX5LH63SCG3
  propLogicNACS6WE5I6RT _ _ _ factY7Y5AQYP67FP («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (spYM6VW55ODBT3)))
private theorem fact5NUONI32PRV2 : T1Space TopologyByExample.ConeLexicographicSquare :=
  propLogicOVQ5B3QYRHE2 _ _ factSE2LEDIWO5IX (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem factASU277XHL2UY : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.ConeLexicographicSquare) := TopologyByExample.Theorems.DispersionSetOnlyMainClosures.coneLexicographicSquare_not_hasCountableDispersionSet
private theorem factGT72R2BRKJML : ¬(TotallyDisconnectedSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogicBTI3WTX5LYSO _ _ factASU277XHL2UY (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem factHE2H2RLJGIHO : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogicPO62FX7M2V75 _ _ _ fact5NUONI32PRV2 factGT72R2BRKJML (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem factQHHC47LRA7M4 : ¬(TopologyByExample.ScatteredSpace (spHS54S4H373QK)) :=
  have _h665 : Nonempty TopologyByExample.ConeLexicographicSquare := conditionNZYWXCMMEWBN
  have _h666 : Nonempty (spYM6VW55ODBT3) := conditionMWX5LH63SCG3
  propLogic6X4LPGK4BAIJ _ _ _ factHE2H2RLJGIHO («conditional_rule.product-scattered» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (spYM6VW55ODBT3)))
private theorem fact2XXSTUQYTEVW : LocallyConnectedSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instLocallyConnectedSpace
private theorem factC3HTPCC2CR5R : ¬(ZeroDimensionalSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic35ABAMOZBBM3 _ _ _ fact2XXSTUQYTEVW factJ7VEWPZC4DNL (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem factL3PDSHAVC3TR : ¬(ZeroDimensionalSpace (spHS54S4H373QK)) :=
  have _h671 : Nonempty TopologyByExample.ConeLexicographicSquare := conditionNZYWXCMMEWBN
  have _h672 : Nonempty (spYM6VW55ODBT3) := conditionMWX5LH63SCG3
  propLogic6X4LPGK4BAIJ _ _ _ factC3HTPCC2CR5R («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (spYM6VW55ODBT3)))
private theorem factSFSDYOZXWL74 : ¬(TotallySeparatedSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogicBTI3WTX5LYSO _ _ factGT72R2BRKJML (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem factPWE6BQWTZ7J6 : ¬(ExtremallyDisconnected TopologyByExample.ConeLexicographicSquare) :=
  propLogicPO62FX7M2V75 _ _ _ factSE2LEDIWO5IX factSFSDYOZXWL74 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem factV5ZLYKE5YORW : ¬(ExtremallyDisconnected (spHS54S4H373QK)) :=
  have _h679 : Nonempty (spYM6VW55ODBT3) := conditionMWX5LH63SCG3
  propLogicFMFBO3QBI4TO _ _ factPWE6BQWTZ7J6 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (spYM6VW55ODBT3)))
private theorem factJHUDA7MNP67N : TopologyByExample.RealcompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogicB6XQEAJICZUX _ _ _ fact6A2IRNCT4F4Q factSE2LEDIWO5IX (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem factTAKDJDPA7JYY : CompletelyRegularSpace TopologyByExample.ConeLexicographicSquare :=
  propLogicOVQ5B3QYRHE2 _ _ factJHUDA7MNP67N (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem factVFKEQCOBGJKD : ¬(TopologyByExample.FSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogicXQ3FXTAH5SJH _ _ _ _ factTAKDJDPA7JYY factSE2LEDIWO5IX factNHKZDDXDV2QK (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem factFGGRAKA4YHNU : ¬(TopologyByExample.FSpace (spHS54S4H373QK)) :=
  have _h688 : Nonempty TopologyByExample.ConeLexicographicSquare := conditionNZYWXCMMEWBN
  have _h689 : Nonempty (spYM6VW55ODBT3) := conditionMWX5LH63SCG3
  propLogicNACS6WE5I6RT _ _ _ factVFKEQCOBGJKD («conditional_rule.product-f-space-factors» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (spYM6VW55ODBT3)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factMM2MMYTDM4FU : ¬(∃ o : LinearOrder TopologyByExample.ConeLexicographicSquare, @OrderTopology TopologyByExample.ConeLexicographicSquare _ o.toPreorder) := by
  have h693 : (∃ o : LinearOrder TopologyByExample.ConeLexicographicSquare, @OrderTopology TopologyByExample.ConeLexicographicSquare _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare) := by
    clear * -
    let X : Type _ := TopologyByExample.ConeLexicographicSquare
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare)
  have h692 : ¬(∃ o : LinearOrder TopologyByExample.ConeLexicographicSquare, @OrderTopology TopologyByExample.ConeLexicographicSquare _ o.toPreorder) := propLogicBTI3WTX5LYSO (CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare) (∃ o : LinearOrder TopologyByExample.ConeLexicographicSquare, @OrderTopology TopologyByExample.ConeLexicographicSquare _ o.toPreorder) fact6ESMR4ZZB3A4 h693
  exact h692
private theorem factLYZQ3SSYBWNI : ¬(∃ o : LinearOrder (spHS54S4H373QK), @OrderTopology (spHS54S4H373QK) _ o.toPreorder) :=
  have _h694 : Nonempty TopologyByExample.ConeLexicographicSquare := conditionNZYWXCMMEWBN
  have _h695 : Nonempty (spYM6VW55ODBT3) := conditionMWX5LH63SCG3
  propLogicUDR2UYFCEUGC _ _ _ _ _ fact6A2IRNCT4F4Q factMM2MMYTDM4FU («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (spYM6VW55ODBT3)))
private theorem factFEJ23636XISQ : ¬(TopologyByExample.DyadicSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogicBTI3WTX5LYSO _ _ factTO7ACK5Q5NNA (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact7VLXMWSCD5PI : ¬(TopologyByExample.DyadicSpace (spHS54S4H373QK)) :=
  have _h700 : Nonempty TopologyByExample.ConeLexicographicSquare := conditionNZYWXCMMEWBN
  have _h701 : Nonempty (spYM6VW55ODBT3) := conditionMWX5LH63SCG3
  propLogic6X4LPGK4BAIJ _ _ _ factFEJ23636XISQ («conditional_rule.product-dyadic» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (spYM6VW55ODBT3)))
private theorem factO6UHTDKZZ5RV : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.CompactHausdorff.coneLexicographicSquare_not_corsonCompact
private theorem fact37H53COEKIZS : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogicBTI3WTX5LYSO _ _ factO6UHTDKZZ5RV (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem factNG6DBKBRUEM7 : ¬(TopologyByExample.EberleinCompactSpace (spHS54S4H373QK)) :=
  have _h706 : Nonempty TopologyByExample.ConeLexicographicSquare := conditionNZYWXCMMEWBN
  have _h707 : Nonempty (spYM6VW55ODBT3) := conditionMWX5LH63SCG3
  propLogic6X4LPGK4BAIJ _ _ _ fact37H53COEKIZS («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (spYM6VW55ODBT3)))
private theorem factQBLOCBKB7YMI : ¬(TopologyByExample.CorsonCompactSpace (spHS54S4H373QK)) :=
  have _h710 : Nonempty TopologyByExample.ConeLexicographicSquare := conditionNZYWXCMMEWBN
  have _h711 : Nonempty (spYM6VW55ODBT3) := conditionMWX5LH63SCG3
  propLogic6X4LPGK4BAIJ _ _ _ factO6UHTDKZZ5RV («conditional_rule.product-corson-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (spYM6VW55ODBT3)))
private theorem factCV4QYQO7AOOV : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.injectivelyPathConnectedSpace
private theorem fact4LNFZNTLRVJM : TopologyByExample.PathPreconnectedSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic2ONNXVYZFURY _ _ factCV4QYQO7AOOV (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact3B564FDCJYGZ : PreconnectedSpace TopologyByExample.ConeLexicographicSquare :=
  propLogicOVQ5B3QYRHE2 _ _ fact4LNFZNTLRVJM (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem factMYRM6W5CB2HA : TopologyByExample.PathPreconnectedSpace (spYM6VW55ODBT3) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact4SGJ6KZCXWNU : PreconnectedSpace (spYM6VW55ODBT3) :=
  propLogicOVQ5B3QYRHE2 _ _ factMYRM6W5CB2HA (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (spYM6VW55ODBT3)))
private theorem factV27UL6DCXGWO : PreconnectedSpace (spHS54S4H373QK) :=
  propLogicNA4FZDH3CX7X _ _ _ fact3B564FDCJYGZ fact4SGJ6KZCXWNU (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (spYM6VW55ODBT3)))
private theorem factMSUF6SZBUV4G : CompactSpace (spYM6VW55ODBT3) :=
  have _h725 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogic2ONNXVYZFURY _ _ Shared00.factRC3FUE2NFOHG (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem factWY6HL6ID3UX5 : CompactSpace (spHS54S4H373QK) :=
  propLogicNA4FZDH3CX7X _ _ _ fact6A2IRNCT4F4Q factMSUF6SZBUV4G (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (spYM6VW55ODBT3)))
private theorem factB7LK4DI577NP : T2Space (spYM6VW55ODBT3) :=
  propLogic2ONNXVYZFURY _ _ Shared00.factBXZE7NGBNAYX (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem factW2NCBW3OW5FJ : T2Space (spHS54S4H373QK) :=
  propLogicNA4FZDH3CX7X _ _ _ factSE2LEDIWO5IX factB7LK4DI577NP (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (spYM6VW55ODBT3)))
private theorem factP7ZBF4OEASZ7 : ¬(SecondCountableTopology TopologyByExample.FranklinCompact.Space) :=
  propLogicBTI3WTX5LYSO _ _ Shared00.factAEOQW4B4QPH7 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact4IXW5SWBDZYH : ¬(SecondCountableTopology (spYM6VW55ODBT3)) :=
  propLogicAHLBXSEGHYIE _ _ factP7ZBF4OEASZ7 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact4UPKBQ65W2FD : ¬(Finite (spYM6VW55ODBT3)) :=
  propLogicHSOW4744KAQM _ _ fact4IXW5SWBDZYH (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (spYM6VW55ODBT3)))
private theorem fact7JBWNPKVPRAC : TopologyByExample.RealcompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.factRC3FUE2NFOHG Shared00.factBXZE7NGBNAYX (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact2OVGEA5CHO6Q : CompletelyRegularSpace TopologyByExample.FranklinCompact.Space :=
  propLogicOVQ5B3QYRHE2 _ _ fact7JBWNPKVPRAC (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem factVFWFYN6W474M : CompletelyRegularSpace (spYM6VW55ODBT3) :=
  propLogicSJJIIGOIWS2F _ _ fact2OVGEA5CHO6Q («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem factQR5FU3FYALN7 : ¬(ZeroDimensionalSpace (spYM6VW55ODBT3)) :=
  have _h746 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogicR6E4PL2BOPDS _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem factJE5UCQH2JE6U : ¬(Countable (spYM6VW55ODBT3)) :=
  propLogicYBXLQPAK6EFF _ _ _ factVFWFYN6W474M factQR5FU3FYALN7 (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (spYM6VW55ODBT3)))
private theorem factR4YDBE6EE6PO : ¬(TopologicalSpace.MetrizableSpace (spYM6VW55ODBT3)) :=
  propLogicAHLBXSEGHYIE _ _ Shared00.factUO6I45WEVW4M («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem factNCLULK63X46F : TopologicalSpace.SeparableSpace (spYM6VW55ODBT3) :=
  propLogic4PMWLDHUWOJX _ _ Shared00.factC3TI6OPIVH46 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem factVZHDJHFATLMO : ∀ S : Set (Set (spYM6VW55ODBT3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic4PMWLDHUWOJX _ _ Shared00.fact5RBRYQTI42O5 («conditional_rule.uniform-cone-countable-chain-condition» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem factZO3GF2UHUARU : ¬(FrechetUrysohnSpace (spYM6VW55ODBT3)) :=
  propLogicAHLBXSEGHYIE _ _ Shared00.factNYM7LZU4CV6S («conditional_rule.uniform-cone-frechet-urysohn-reflection» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact5DJM3D5XR3TD : TopologyByExample.HasNontrivialConvergentSequence (spYM6VW55ODBT3) :=
  have _h758 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact5BB6ALC62BCC : ¬(TopologyByExample.ContainsBetaNat (spYM6VW55ODBT3)) :=
  propLogicNKU4AAMQSKQG _ _ Shared00.fact5VU652EE3NVX («conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem factLMQYD2R7GBUE : ¬(PerfectlyNormalSpace (spYM6VW55ODBT3)) :=
  propLogicNKU4AAMQSKQG _ _ Shared00.factFBROMSH5GSO3 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem factI2SIDCSPANH4 : ¬(CompletelyNormalSpace (spYM6VW55ODBT3)) :=
  propLogicAHLBXSEGHYIE _ _ Shared00.factFAQIG5DQJV4H («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem factH7YXX2LHHMGP : ¬(TopologyByExample.HereditarilyParacompactSpace (spYM6VW55ODBT3)) :=
  propLogic4UB2S7LKD7V7 _ _ _ factB7LK4DI577NP factI2SIDCSPANH4 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (spYM6VW55ODBT3)))
private theorem factKLIHSZBZSWYS : ¬(TopologyByExample.HereditarilySeparableSpace (spYM6VW55ODBT3)) :=
  propLogicNKU4AAMQSKQG _ _ Shared00.factAEOQW4B4QPH7 («conditional_rule.uniform-cone-hereditarily-separable» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem factMZ53KALZHC6Y : ¬(TopologyByExample.ScatteredSpace (spYM6VW55ODBT3)) :=
  have _h771 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogicR6E4PL2BOPDS _ («conditional_rule.uniform-cone-not-scattered» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem factMEWL257UTL2D : ¬(LocallyConnectedSpace (spYM6VW55ODBT3)) :=
  propLogicAHLBXSEGHYIE _ _ Shared00.factLHRD6ZF7XDX7 («conditional_rule.uniform-cone-locally-connected-reflection» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem factCVVMA42Y7CRL : ¬(ExtremallyDisconnected (spYM6VW55ODBT3)) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factNR7Z5EC22GQ3 factMEWL257UTL2D (fun _ _ ↦ «conditional_rule.extremally-disconnected-sequentially-compact-implies-locally-connected» (X := (spYM6VW55ODBT3)))
private theorem factNSM3BUMPI6OX : ¬(TopologyByExample.FSpace (spYM6VW55ODBT3)) :=
  have _h778 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogicR6E4PL2BOPDS _ («conditional_rule.uniform-cone-not-f-space» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem factVOYD23DRSITJ : ¬(∃ o : LinearOrder (spYM6VW55ODBT3), @OrderTopology (spYM6VW55ODBT3) _ o.toPreorder) :=
  propLogicAHLBXSEGHYIE _ _ Shared00.factRYLFTEEO3W5O («conditional_rule.uniform-cone-not-linearly-orderable» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem factJB2IV6ZI2OM2 : ¬(TopologyByExample.DyadicSpace (spYM6VW55ODBT3)) :=
  propLogicAHLBXSEGHYIE _ _ Shared00.factTNUGHZRTCVX6 («conditional_rule.uniform-cone-dyadic-reflection» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem factNCGUZBWTCFTW : ¬(TopologyByExample.EberleinCompactSpace (spYM6VW55ODBT3)) :=
  propLogicNKU4AAMQSKQG _ _ Shared00.factEZ3MOJN4UPKM («conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem factEFVKUYD3FOUN : ¬(TopologyByExample.CorsonCompactSpace (spYM6VW55ODBT3)) :=
  propLogicNKU4AAMQSKQG _ _ Shared00.fact2C3Y6Q7X4HUX («conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem factSGH5F4NYQMLA : TopologyByExample.RadialSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic2ONNXVYZFURY _ _ factZM5NWOKWOZWT (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem factN4RUU4O7DR23 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.ConeLexicographicSquare) :=
  propLogicMWKKQGY7A2YT _ _ factNFJEIV4FL3DE (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem factDN35V3AHAXBE : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.ConnectedEberleinComb.Space) := TopologyByExample.MediumCluster10.connectedEberleinComb_not_hasCountableDispersionSet
private theorem factQSTRPNFNW3XR : ¬(Countable TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogicHSOW4744KAQM _ _ factDN35V3AHAXBE (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact6YMIA35YAZ2H : ¬(Finite TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogicBTI3WTX5LYSO _ _ factQSTRPNFNW3XR (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem factM57FXZ6FXGKJ : CompactSpace TopologyByExample.ConnectedEberleinComb.Space := TopologyByExample.ConnectedEberleinComb.compactSpace
private theorem factYHCFGEKZOSC5 : T2Space TopologyByExample.ConnectedEberleinComb.Space := TopologyByExample.ConnectedEberleinComb.t2Space
private theorem factT6MDY5IH6X46 : FirstCountableTopology TopologyByExample.ConnectedEberleinComb.Space := TopologyByExample.ConnectedEberleinComb.firstCountableTopology
private theorem fact7W4YD5POWRSW : Cardinal.mk TopologyByExample.ConnectedEberleinComb.Space ≤ Cardinal.continuum :=
  propLogicCZQ7DWUSXZQ7 _ _ _ _ factM57FXZ6FXGKJ factYHCFGEKZOSC5 factT6MDY5IH6X46 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem factI3ETMZEABZLO : TopologyByExample.WeightAtMostContinuum TopologyByExample.ConnectedEberleinComb.Space :=
  propLogicIRMZMUXRMMDI _ _ _ factT6MDY5IH6X46 fact7W4YD5POWRSW (fun _ h2 ↦ «conditional_rule.first-countable-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.ConnectedEberleinComb.Space)) (h2 := h2))
private theorem factOLIYHP7KYUMK : ¬(∀ S : Set (Set TopologyByExample.ConnectedEberleinComb.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.ConnectedEberleinComb.not_countableChainCondition
private theorem factQKPEBJETN7TQ : ¬(TopologyByExample.DyadicSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogicBTI3WTX5LYSO _ _ factOLIYHP7KYUMK (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem factMHJFBWT5ZXOO : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic35ABAMOZBBM3 _ _ _ factM57FXZ6FXGKJ factQKPEBJETN7TQ (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem factH5WOEMUOTYMG : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogicBTI3WTX5LYSO _ _ factOLIYHP7KYUMK (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact7HLWDHXHGCHH : FrechetUrysohnSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic2ONNXVYZFURY _ _ factT6MDY5IH6X46 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem factMJWEAD2444WR : SequentialSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic2ONNXVYZFURY _ _ fact7HLWDHXHGCHH (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem factHPCTLTFDNQVB : TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factMJWEAD2444WR (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem factT25S3RMNJEMH : TopologyByExample.RadialSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic2ONNXVYZFURY _ _ fact7HLWDHXHGCHH (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem factAHMB5IOPWOEL : CountablyCompactSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic2ONNXVYZFURY _ _ factM57FXZ6FXGKJ (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact7Q5US24ZSXOY : SeqCompactSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogicIRMZMUXRMMDI _ _ _ factMJWEAD2444WR factAHMB5IOPWOEL (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem factWLIALPPATFCK : LocallyPathConnectedSpace TopologyByExample.ConnectedEberleinComb.Space := TopologyByExample.MediumCluster10.connectedEberleinComb_locallyPathConnectedSpace
private theorem factJ5RCOOYFOGXQ : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogicZ5QG5UVBVFQI _ _ _ factYHCFGEKZOSC5 factWLIALPPATFCK (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem factYDIKYUTCMZ7Q : ¬(∃ o : LinearOrder TopologyByExample.ConnectedEberleinComb.Space, @OrderTopology TopologyByExample.ConnectedEberleinComb.Space _ o.toPreorder) := TopologyByExample.ConnectedEberleinComb.not_linearlyOrderable
private theorem fact4V7WL56BNSTT : ¬(DiscreteTopology TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogicHSOW4744KAQM _ _ factYDIKYUTCMZ7Q (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact3J4DPILXR5LT : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConnectedEberleinComb.Space :=
  propLogicX473YDSLEZCU _ _ _ factJ5RCOOYFOGXQ fact4V7WL56BNSTT (fun _ h2 ↦ «conditional_rule.locally-arc-connected-not-has-nontrivial-convergent-sequence-implies-discrete» (X := (TopologyByExample.ConnectedEberleinComb.Space)) (h2 := h2))
private theorem fact6UDTLPZUTNLE : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConnectedEberleinComb.Space := TopologyByExample.ConnectedEberleinComb.hereditarilyParacompactSpace
private theorem factYY2626KMTCUC : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic2LID34P6SCUI _ _ fact6UDTLPZUTNLE (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-hereditarily-paracompact» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem factU4OCP2QRD2AA : TopologyByExample.CompactTests.KOmega false TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic2ONNXVYZFURY _ _ factM57FXZ6FXGKJ (fun _ ↦ «conditional_rule.compact-implies-k-omega-1-space» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem factMXVZCUMMTRWW : ¬(TopologyByExample.CountableSpread TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogicBTI3WTX5LYSO _ _ factOLIYHP7KYUMK (fun _ ↦ «conditional_rule.countable-spread-implies-countable-chain-condition» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem factNSDAT5WHEVJC : ¬(TopologyByExample.GDeltaSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic4UB2S7LKD7V7 _ _ _ factU4OCP2QRD2AA factMXVZCUMMTRWW (fun _ h2 ↦ «conditional_rule.gdelta-space-k-omega-1-space-implies-countable-spread» (X := (TopologyByExample.ConnectedEberleinComb.Space)) (h2 := h2))
private theorem factXQ7J4CSVJBM5 : ¬(PerfectlyNormalSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogicBTI3WTX5LYSO _ _ factNSDAT5WHEVJC (fun _ ↦ «conditional_rule.perfectly-normal-implies-gdelta-space» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem factVTODWJI2GJ3B : CompletelyNormalSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogicNA4FZDH3CX7X _ _ _ fact6UDTLPZUTNLE factYHCFGEKZOSC5 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem factRP6YJDGTQ3ZU : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogicHSOW4744KAQM _ _ factH5WOEMUOTYMG (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem factRYDJBP2PQWEG : T1Space TopologyByExample.ConnectedEberleinComb.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factYHCFGEKZOSC5 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem factK3T5ZH7RVKOB : ¬(TotallyDisconnectedSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogicBTI3WTX5LYSO _ _ factDN35V3AHAXBE (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem factVC4OYX5DJDEQ : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogicPO62FX7M2V75 _ _ _ factRYDJBP2PQWEG factK3T5ZH7RVKOB (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem factTW254ZMAQDTQ : T0Space TopologyByExample.ConnectedEberleinComb.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factRYDJBP2PQWEG (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem factQEYNXOT4KZSW : ¬(TotallySeparatedSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogicBTI3WTX5LYSO _ _ factK3T5ZH7RVKOB (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem factIS4CTBDRBM3E : ¬(ZeroDimensionalSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogicCEAWPNL42FWE _ _ _ factTW254ZMAQDTQ factQEYNXOT4KZSW (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem factGZ52VVVUREGB : PreconnectedSpace TopologyByExample.ConnectedEberleinComb.Space := TopologyByExample.ConnectedEberleinComb.preconnectedSpace
private theorem factDTSRNFKGB3E4 : ¬(PreirreducibleSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogicBTI3WTX5LYSO _ _ factOLIYHP7KYUMK (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem factEVH6WJNYVS4Z : ¬(ExtremallyDisconnected TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogicYBXLQPAK6EFF _ _ _ factGZ52VVVUREGB factDTSRNFKGB3E4 (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem factXTQY4SVMK4RG : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogicNA4FZDH3CX7X _ _ _ factU4OCP2QRD2AA factYHCFGEKZOSC5 (fun h1 _ ↦ «conditional_rule.k-omega-1-space-t2-implies-functionally-hausdorff» (X := (TopologyByExample.ConnectedEberleinComb.Space)) (h1 := h1))
private theorem fact2MIKWXOKAOSM : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ fact7HLWDHXHGCHH fact4V7WL56BNSTT (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem factKBPUHSCB67SA : ¬(TopologyByExample.FSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogicNXLAYIACK4BU _ _ _ factXTQY4SVMK4RG fact2MIKWXOKAOSM (fun _ _ ↦ «conditional_rule.functionally-hausdorff-f-space-implies-sequentially-discrete» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact4KH3RKLCHPEU : TopologyByExample.EberleinCompactSpace TopologyByExample.ConnectedEberleinComb.Space := TopologyByExample.ConnectedEberleinComb.eberleinCompactSpace
private theorem fact34MEGHSFZEQC : TopologyByExample.CorsonCompactSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogicOVQ5B3QYRHE2 _ _ fact4KH3RKLCHPEU (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
-- 0011011001101100000000000000: product(bucket-handle, franklin-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness6 : (¬(Finite ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(Countable ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (Cardinal.mk ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space))) ∧ (∀ S : Set (Set ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (SequentialSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (SeqCompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)), @OrderTopology ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) := ⟨factALNIBYSTUIYY, factQBXAZUHQMR53, factCDSHJPQXNG5F, factCCW7VP4Y7CDT, factRZDOVOI3XENN, fact6IPEEPM75TJ5, factHCORQUWALOV5, factC6YMF4N4EUZ2, factX5KXB7PMTBTT, factOF5FPX7SQORT, factREYTMWZCBOQP, factFGWM32TT5QK4, factAF65ERYZOODG, factMFFAFJEQA4B3, factMWEZTE3B27MP, factOOJ5G3LNHUPZ, fact7Q22F2VUIWXD, factL2UEZRZWIMCF, factMVYCUD2F6IHY, factSFCL5B3KQHCX, factEZKUWSUUHTEH, factXTZGRXXM6Y46, factC3DCKWGROU2X, factZJP3KQITBTKD, fact6UTSFO2RGKZQ, factIGAH2HNJEWS2, fact4VYBWSTPV4IE, factAFGLHITYD4KZ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises6 : Core.studyRow ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (13932 : Nat).testBit i.val) :=
  Core.mk_realises 13932 (dec_false factALNIBYSTUIYY) (dec_false factQBXAZUHQMR53) (dec_true factCDSHJPQXNG5F) (dec_true factCCW7VP4Y7CDT) (dec_false factRZDOVOI3XENN) (dec_true fact6IPEEPM75TJ5) (dec_true factHCORQUWALOV5) (dec_false factC6YMF4N4EUZ2) (dec_false factX5KXB7PMTBTT) (dec_true factOF5FPX7SQORT) (dec_true factREYTMWZCBOQP) (dec_false factFGWM32TT5QK4) (dec_true factAF65ERYZOODG) (dec_true factMFFAFJEQA4B3) (dec_false factMWEZTE3B27MP) (dec_false factOOJ5G3LNHUPZ) (dec_false fact7Q22F2VUIWXD) (dec_false factL2UEZRZWIMCF) (dec_false factMVYCUD2F6IHY) (dec_false factSFCL5B3KQHCX) (dec_false factEZKUWSUUHTEH) (dec_false factXTZGRXXM6Y46) (dec_false factC3DCKWGROU2X) (dec_false factZJP3KQITBTKD) (dec_false fact6UTSFO2RGKZQ) (dec_false factIGAH2HNJEWS2) (dec_false fact4VYBWSTPV4IE) (dec_false factAFGLHITYD4KZ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow6 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (13932 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)), inferInstance, ⟨factA2PKUGFSJQZC, factLWZL3FM5RU4B⟩, realises6⟩
-- 0011000000001100000110000000: sum(franklin-compact, omega-one-plus-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness61 : (¬(Finite ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (Cardinal.mk ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SequentialSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (SeqCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.ScatteredSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (ZeroDimensionalSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)), @OrderTopology ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) := ⟨factBLMYDPTOCQCK, factGZPC5LAURW4F, factLQ5FJOPKTVOP, fact6BC55BPZHHTU, fact3DKW474PEYGJ, factXOUIMPPC7G37, factCWCYRE2G7X32, factOPYZEJSDEHD7, fact76AR6HWXVEJB, fact5SUVH7BAL6M3, fact4Q6QFEBPFZ6N, fact2B6JXNQMJKZJ, factZS36UIOPROX6, fact2MKKBCHL5L4T, factBSRYS3LKNJNG, factFFVSOAFLJAZT, fact3SEOJW6ODEQ4, factX75KJNJSXCJW, factCTJSHZZMOB7I, factGYT266N6XT27, factOCLPY3HYINSQ, fact2KADVB5USNYQ, factCQHKNYZPN3QJ, fact7F22GKFMPX7J, factWNRP5PKWVADL, factDY7XW6SVYBWR, fact37KNOLW2GPMZ, fact2QBJUQGEOLMP⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises61 : Core.studyRow ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (1585164 : Nat).testBit i.val) :=
  Core.mk_realises 1585164 (dec_false factBLMYDPTOCQCK) (dec_false factGZPC5LAURW4F) (dec_true factLQ5FJOPKTVOP) (dec_true fact6BC55BPZHHTU) (dec_false fact3DKW474PEYGJ) (dec_false factXOUIMPPC7G37) (dec_false factCWCYRE2G7X32) (dec_false factOPYZEJSDEHD7) (dec_false fact76AR6HWXVEJB) (dec_false fact5SUVH7BAL6M3) (dec_false fact4Q6QFEBPFZ6N) (dec_false fact2B6JXNQMJKZJ) (dec_true factZS36UIOPROX6) (dec_true fact2MKKBCHL5L4T) (dec_false factBSRYS3LKNJNG) (dec_false factFFVSOAFLJAZT) (dec_false fact3SEOJW6ODEQ4) (dec_false factX75KJNJSXCJW) (dec_false factCTJSHZZMOB7I) (dec_true factGYT266N6XT27) (dec_true factOCLPY3HYINSQ) (dec_false fact2KADVB5USNYQ) (dec_false factCQHKNYZPN3QJ) (dec_false fact7F22GKFMPX7J) (dec_false factWNRP5PKWVADL) (dec_false factDY7XW6SVYBWR) (dec_false fact37KNOLW2GPMZ) (dec_false fact2QBJUQGEOLMP)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow61 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1585164 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)), inferInstance, ⟨factGO3RWIUQIKWO, factFKOT2ZA5BDAS⟩, realises61⟩
-- 0011000001101100000110000000: sum(fort-uncountable, franklin-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness64 : (¬(Finite ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(Countable ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (Cardinal.mk ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(∀ S : Set (Set ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FrechetUrysohnSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (SequentialSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.RadialSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (SeqCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(CompletelyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.ScatteredSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (ZeroDimensionalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(ExtremallyDisconnected ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)), @OrderTopology ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PreconnectedSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) := ⟨factK6XG72J2UUBU, factTB2KNFCQQLOA, factG3MUAMDROFAS, fact2C3SERTMLPDT, factOFW6KT5BRNJQ, factPTLGTTRGVOQH, factW3RJBPFX7YXY, factNNKCAQLCXDDR, factOCN3GAG5DUMV, factMVAQFM4LGFEI, factQFOSKMVWDALN, factE74MIIPX7XHI, fact7FLYCBHTSHHH, factB4KIHAP7HYVI, fact6V5NVN3X3ASG, factX2CRGOP76WB2, factZXRLBHP7HPDU, factDCDPRBZKLJ7G, fact56HU7FDQM355, factLEHYIBUKGBMM, factDVQXT7BUMX6Q, factOF3BTZ5UVK3B, factOMGBKRB6UF5Y, fact57BPELFPWUVP, factFBSMHXGXGI4R, factQH4ZQQD23PVH, factWQ6WTQHPXTKL, factJVWCWV2HJVRK⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises64 : Core.studyRow ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (1586700 : Nat).testBit i.val) :=
  Core.mk_realises 1586700 (dec_false factK6XG72J2UUBU) (dec_false factTB2KNFCQQLOA) (dec_true factG3MUAMDROFAS) (dec_true fact2C3SERTMLPDT) (dec_false factOFW6KT5BRNJQ) (dec_false factPTLGTTRGVOQH) (dec_false factW3RJBPFX7YXY) (dec_false factNNKCAQLCXDDR) (dec_false factOCN3GAG5DUMV) (dec_true factMVAQFM4LGFEI) (dec_true factQFOSKMVWDALN) (dec_false factE74MIIPX7XHI) (dec_true fact7FLYCBHTSHHH) (dec_true factB4KIHAP7HYVI) (dec_false fact6V5NVN3X3ASG) (dec_false factX2CRGOP76WB2) (dec_false factZXRLBHP7HPDU) (dec_false factDCDPRBZKLJ7G) (dec_false fact56HU7FDQM355) (dec_true factLEHYIBUKGBMM) (dec_true factDVQXT7BUMX6Q) (dec_false factOF3BTZ5UVK3B) (dec_false factOMGBKRB6UF5Y) (dec_false fact57BPELFPWUVP) (dec_false factFBSMHXGXGI4R) (dec_false factQH4ZQQD23PVH) (dec_false factWQ6WTQHPXTKL) (dec_false factJVWCWV2HJVRK)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow64 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1586700 : Nat).testBit i.val) :=
  ⟨((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, ⟨factELXFCQQPCGRO, factU6DZMYXUAH3X⟩, realises64⟩
-- 0011000000011100000110000000: sum(omega-one-plus-one, product(fort-uncountable, fort-uncountable))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness67 : (¬(Finite ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (Cardinal.mk ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.MetrizableSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.SeparableSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(∀ S : Set (Set ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(FrechetUrysohnSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(SequentialSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CountablyTightSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.RadialSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (SeqCompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.ContainsBetaNat ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(PerfectlyNormalSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(CompletelyNormalSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScatteredSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (ZeroDimensionalSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(ExtremallyDisconnected ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.FSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(∃ o : LinearOrder ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))), @OrderTopology ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(PreconnectedSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) := ⟨factO2X37OZMPPWZ, fact2IS4HHSJQTJP, factMSXO35DWDSUI, fact3TLZ2UQJXYGW, fact6QKSWEP6IP7Z, factZT4RWLJ6DOMA, fact7RVU75GXXK35, fact5VBWCKDEN7I3, factIFIZQLZ4ZEKJ, factB6QF7QBECAZY, factYOVJNISUDWZN, factE7RQWQISRGY5, factCYQX53BW2EMV, factFFA3PL4H2UL7, fact5AOUMKGMWLHL, fact7JC3ZRUZSC2M, factOWDV53WQNLSX, factBO44AEBXDZ2C, factOUDOPMATJ47P, factXVYNZ2YLLH5W, fact7BMJLFS5WT7T, factNNBQYAJMBKPM, factPWE6OWNEWBQE, factXQIVC26TJOX3, factQIMQLZWRTKVQ, factDZOWAEVXKLIU, factQ4EAYKIIAG4Y, factVQ6QU7ESWZ2A⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises67 : Core.studyRow ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) = (fun i ↦ (1587212 : Nat).testBit i.val) :=
  Core.mk_realises 1587212 (dec_false factO2X37OZMPPWZ) (dec_false fact2IS4HHSJQTJP) (dec_true factMSXO35DWDSUI) (dec_true fact3TLZ2UQJXYGW) (dec_false fact6QKSWEP6IP7Z) (dec_false factZT4RWLJ6DOMA) (dec_false fact7RVU75GXXK35) (dec_false fact5VBWCKDEN7I3) (dec_false factIFIZQLZ4ZEKJ) (dec_false factB6QF7QBECAZY) (dec_false factYOVJNISUDWZN) (dec_true factE7RQWQISRGY5) (dec_true factCYQX53BW2EMV) (dec_true factFFA3PL4H2UL7) (dec_false fact5AOUMKGMWLHL) (dec_false fact7JC3ZRUZSC2M) (dec_false factOWDV53WQNLSX) (dec_false factBO44AEBXDZ2C) (dec_false factOUDOPMATJ47P) (dec_true factXVYNZ2YLLH5W) (dec_true fact7BMJLFS5WT7T) (dec_false factNNBQYAJMBKPM) (dec_false factPWE6OWNEWBQE) (dec_false factXQIVC26TJOX3) (dec_false factQIMQLZWRTKVQ) (dec_false factDZOWAEVXKLIU) (dec_false factQ4EAYKIIAG4Y) (dec_false factVQ6QU7ESWZ2A)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow67 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1587212 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))), inferInstance, ⟨fact3USJD7UJNSR3, factXVGN3OAFUKZO⟩, realises67⟩
-- 0011000000011100010110000000: sum(fort-uncountable, omega-one-plus-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness72 : (¬(Finite ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (Cardinal.mk ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.MetrizableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.SeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∀ S : Set (Set ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SequentialSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.RadialSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (SeqCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ContainsBetaNat ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PerfectlyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (CompletelyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.ScatteredSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (ZeroDimensionalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(ExtremallyDisconnected ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.FSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∃ o : LinearOrder ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)), @OrderTopology ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PreconnectedSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) := ⟨factKZEOPT52JZ6W, factVHGWM2EBFPLZ, factUCMCCJB5KQ4I, factUZWRVPSIYQM4, factMYI4HCQPO5QC, fact3PZDE3JNXEVC, factP6M3IAK3IKUC, factEUMSVVV7QESK, factUTUMWSTYSBDD, factTKGYUVHBGHTN, factJSJIGKX2GS2D, factHFRHUENCCQ5Q, factSBG5RS5T6SJ2, factRUOUVC6CRSK6, fact3FBIG2SYYPPY, factP3C3V4RMLJLU, factMNHTEVXQEJHE, factBYYPMO6JP55V, factUMNQM67NGR6U, factQMADZLZEIMDD, fact47WF5ASG5CZ2, factAJOW65ECRSEK, factQK3IDSG6HUNT, fact7RDO5LNYFZCC, fact3ZJWKO43BWRJ, factZIKFJNFG52JY, factLBTY5GL4VXYI, factNQFBZGXM7HDB⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises72 : Core.studyRow ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (1718284 : Nat).testBit i.val) :=
  Core.mk_realises 1718284 (dec_false factKZEOPT52JZ6W) (dec_false factVHGWM2EBFPLZ) (dec_true factUCMCCJB5KQ4I) (dec_true factUZWRVPSIYQM4) (dec_false factMYI4HCQPO5QC) (dec_false fact3PZDE3JNXEVC) (dec_false factP6M3IAK3IKUC) (dec_false factEUMSVVV7QESK) (dec_false factUTUMWSTYSBDD) (dec_false factTKGYUVHBGHTN) (dec_false factJSJIGKX2GS2D) (dec_true factHFRHUENCCQ5Q) (dec_true factSBG5RS5T6SJ2) (dec_true factRUOUVC6CRSK6) (dec_false fact3FBIG2SYYPPY) (dec_false factP3C3V4RMLJLU) (dec_false factMNHTEVXQEJHE) (dec_true factBYYPMO6JP55V) (dec_false factUMNQM67NGR6U) (dec_true factQMADZLZEIMDD) (dec_true fact47WF5ASG5CZ2) (dec_false factAJOW65ECRSEK) (dec_false factQK3IDSG6HUNT) (dec_false fact7RDO5LNYFZCC) (dec_false fact3ZJWKO43BWRJ) (dec_false factZIKFJNFG52JY) (dec_false factLBTY5GL4VXYI) (dec_false factNQFBZGXM7HDB)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow72 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1718284 : Nat).testBit i.val) :=
  ⟨((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)), inferInstance, ⟨factT4DB4BWB6JWH, factAD2JAKTTKXAO⟩, realises72⟩
-- 0011000000011100010110010000: omega-one-plus-one
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness92 : (¬(Finite (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(Countable (OnePoint TopologyByExample.OmegaOne))) ∧ (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OmegaOne)) ∧ (¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(∀ S : Set (Set (OnePoint TopologyByExample.OmegaOne)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(FrechetUrysohnSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(SequentialSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne)) ∧ (SeqCompactSpace (OnePoint TopologyByExample.OmegaOne)) ∧ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OmegaOne)) ∧ (¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(PerfectlyNormalSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (CompletelyNormalSpace (OnePoint TopologyByExample.OmegaOne)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OmegaOne)) ∧ (ZeroDimensionalSpace (OnePoint TopologyByExample.OmegaOne)) ∧ (¬(ExtremallyDisconnected (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.FSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(PreconnectedSpace (OnePoint TopologyByExample.OmegaOne))) := ⟨factEZX2MB4PGGYV, factCBN6ADZ6IDU4, factLEKF6G35IW7T, factP5HOSEHRKAKJ, factGAC6U45AYHAH, factOBDQG3PBW3GX, factDD45PIVKUR2P, factHSXXWUSJ7WKL, factHMB2O7T7IIU5, factVNYAJGND3PRA, factZURRHSNF35KK, fact2LH7U5PDNGNT, factMGP5QLGHJWZ5, factH33WZEUVHPEE, factNPO35C7KRHRH, factHZ6YPBRZK2WB, factQRW5KGH2BUTU, factMTBWGPBT4Z2B, factCNBA7FKZPPHI, factHEMWJ52YLN37, factZIPIIYJQBRDN, factZLQGQELZOXX5, factUAJXVPVNLZ5N, fact5EG6BHBOUQGK, factSOFVYUDEPZTM, factP5U5YBOY7O7Y, factEF3C7IA4MLBO, factIG7HTTLHB3LV⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises92 : Core.studyRow (OnePoint TopologyByExample.OmegaOne) = (fun i ↦ (10106892 : Nat).testBit i.val) :=
  Core.mk_realises 10106892 (dec_false factEZX2MB4PGGYV) (dec_false factCBN6ADZ6IDU4) (dec_true factLEKF6G35IW7T) (dec_true factP5HOSEHRKAKJ) (dec_false factGAC6U45AYHAH) (dec_false factOBDQG3PBW3GX) (dec_false factDD45PIVKUR2P) (dec_false factHSXXWUSJ7WKL) (dec_false factHMB2O7T7IIU5) (dec_false factVNYAJGND3PRA) (dec_false factZURRHSNF35KK) (dec_true fact2LH7U5PDNGNT) (dec_true factMGP5QLGHJWZ5) (dec_true factH33WZEUVHPEE) (dec_false factNPO35C7KRHRH) (dec_false factHZ6YPBRZK2WB) (dec_false factQRW5KGH2BUTU) (dec_true factMTBWGPBT4Z2B) (dec_false factCNBA7FKZPPHI) (dec_true factHEMWJ52YLN37) (dec_true factZIPIIYJQBRDN) (dec_false factZLQGQELZOXX5) (dec_false factUAJXVPVNLZ5N) (dec_true fact5EG6BHBOUQGK) (dec_false factSOFVYUDEPZTM) (dec_false factP5U5YBOY7O7Y) (dec_false factEF3C7IA4MLBO) (dec_false factIG7HTTLHB3LV)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow92 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10106892 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.OmegaOne), inferInstance, ⟨factAIZ67CZPNW6O, factL544KUHROBJD⟩, realises92⟩
-- 0011000011111100110110000110: fort-uncountable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness124 : (¬(Finite (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(Countable (OnePoint (WithDiscreteTopology ℝ)))) ∧ (Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (OnePoint (WithDiscreteTopology ℝ))) ∧ (¬(TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologicalSpace.SeparableSpace (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(∀ S : Set (Set (OnePoint (WithDiscreteTopology ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ)))) ∧ (FrechetUrysohnSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (SequentialSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CountablyTightSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.RadialSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (SeqCompactSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.ContainsBetaNat (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(PerfectlyNormalSpace (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (CompletelyNormalSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.ScatteredSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (ZeroDimensionalSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (¬(ExtremallyDisconnected (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.FSpace (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.EberleinCompactSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CorsonCompactSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (¬(PreconnectedSpace (OnePoint (WithDiscreteTopology ℝ)))) := ⟨factXGGWA6T72CA5, factSOI2FPG3PAXW, factKCMSIYXW644X, factOUOUR2PIL5A7, factNFOBKWHH7JOP, factAS5EE7FQUA4R, factUAKDCMN7R2NS, factRZJS3TLA354M, factTHM5UX7HV42K, factAYLDFLMK5VDH, factGU5KZCBFTLNH, factQA4ECVQTOUN4, factXGT2H3YXZO2Q, factTDDDXFVUBHIO, factRW7Q33CBEOWE, fact2JEIYKMIGJ3N, factFQXN36DDGMLT, fact4UFAYPPJQZJG, factZRK4S3YKXPAF, factYTBY4PP6J4AK, fact6KNDTE6ONL4G, fact4KUF6CYUWR2M, factEYCV2VCWMOWN, factKMKPKR3N6N4T, factUGW2I5PJCV57, factTP5HOGYCI6LG, factLUJEPORA3BDK, factCWWLT3VMLTAS⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises124 : Core.studyRow (OnePoint (WithDiscreteTopology ℝ)) = (fun i ↦ (102448908 : Nat).testBit i.val) :=
  Core.mk_realises 102448908 (dec_false factXGGWA6T72CA5) (dec_false factSOI2FPG3PAXW) (dec_true factKCMSIYXW644X) (dec_true factOUOUR2PIL5A7) (dec_false factNFOBKWHH7JOP) (dec_false factAS5EE7FQUA4R) (dec_false factUAKDCMN7R2NS) (dec_false factRZJS3TLA354M) (dec_true factTHM5UX7HV42K) (dec_true factAYLDFLMK5VDH) (dec_true factGU5KZCBFTLNH) (dec_true factQA4ECVQTOUN4) (dec_true factXGT2H3YXZO2Q) (dec_true factTDDDXFVUBHIO) (dec_false factRW7Q33CBEOWE) (dec_false fact2JEIYKMIGJ3N) (dec_true factFQXN36DDGMLT) (dec_true fact4UFAYPPJQZJG) (dec_false factZRK4S3YKXPAF) (dec_true factYTBY4PP6J4AK) (dec_true fact6KNDTE6ONL4G) (dec_false fact4KUF6CYUWR2M) (dec_false factEYCV2VCWMOWN) (dec_false factKMKPKR3N6N4T) (dec_false factUGW2I5PJCV57) (dec_true factTP5HOGYCI6LG) (dec_true factLUJEPORA3BDK) (dec_false factCWWLT3VMLTAS)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow124 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (102448908 : Nat).testBit i.val) :=
  ⟨(OnePoint (WithDiscreteTopology ℝ)), inferInstance, ⟨factETN4BRUTGKJX, factQFEUWTQOGMLB⟩, realises124⟩
-- 0011000001101100000000000001: product(cone-lexicographic-square, uniform-cone(franklin-compact))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness135 : (¬(Finite ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(Countable ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (Cardinal.mk ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (SequentialSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (SeqCompactSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))), @OrderTopology ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (PreconnectedSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) := ⟨fact4DSDAMQPOZSV, factPCLT6TLKJ3P6, factJR62QQ72VPPP, factIXNYMYNNBL5A, factBSDUXNGCDHXJ, factAJBTX5F2LG7W, factCEKC4FBCZKTY, fact3QCQBNKS7BXF, factI3XXS7TNSJ57, factSBPDSDNAHU6Z, factHSQINOMR5LHH, factROJP7HKQZDYF, factVURQPVTKLNMJ, fact4PW7ZTSGZUFH, fact52ZNCGC54OBS, factWTFFARGSG43A, factXUNLADX6TFO6, factHJGG5IWQDXZC, factBVZUZ27KUO6V, factQHHC47LRA7M4, factL3PDSHAVC3TR, factV5ZLYKE5YORW, factFGGRAKA4YHNU, factLYZQ3SSYBWNI, fact7VLXMWSCD5PI, factNG6DBKBRUEM7, factQBLOCBKB7YMI, factV27UL6DCXGWO⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises135 : Core.studyRow ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) = (fun i ↦ (134231564 : Nat).testBit i.val) :=
  Core.mk_realises 134231564 (dec_false fact4DSDAMQPOZSV) (dec_false factPCLT6TLKJ3P6) (dec_true factJR62QQ72VPPP) (dec_true factIXNYMYNNBL5A) (dec_false factBSDUXNGCDHXJ) (dec_false factAJBTX5F2LG7W) (dec_false factCEKC4FBCZKTY) (dec_false fact3QCQBNKS7BXF) (dec_false factI3XXS7TNSJ57) (dec_true factSBPDSDNAHU6Z) (dec_true factHSQINOMR5LHH) (dec_false factROJP7HKQZDYF) (dec_true factVURQPVTKLNMJ) (dec_true fact4PW7ZTSGZUFH) (dec_false fact52ZNCGC54OBS) (dec_false factWTFFARGSG43A) (dec_false factXUNLADX6TFO6) (dec_false factHJGG5IWQDXZC) (dec_false factBVZUZ27KUO6V) (dec_false factQHHC47LRA7M4) (dec_false factL3PDSHAVC3TR) (dec_false factV5ZLYKE5YORW) (dec_false factFGGRAKA4YHNU) (dec_false factLYZQ3SSYBWNI) (dec_false fact7VLXMWSCD5PI) (dec_false factNG6DBKBRUEM7) (dec_false factQBLOCBKB7YMI) (dec_true factV27UL6DCXGWO)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow135 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134231564 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))), inferInstance, ⟨factWY6HL6ID3UX5, factW2NCBW3OW5FJ⟩, realises135⟩
-- 0011011001101100000000000001: uniform-cone(franklin-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness136 : (¬(Finite (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(Countable (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) ∧ (∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)), @OrderTopology (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) := ⟨fact4UPKBQ65W2FD, factJE5UCQH2JE6U, factSHALVELSRUZ4, factNGVDKISQNAKT, factR4YDBE6EE6PO, factNCLULK63X46F, factVZHDJHFATLMO, factPZMVKWWERQBY, factZO3GF2UHUARU, fact7WBPHDJGQO5F, factB3IXOSIABCK7, factNTSC3PQGCGPI, factNR7Z5EC22GQ3, fact5DJM3D5XR3TD, fact5BB6ALC62BCC, factLMQYD2R7GBUE, factH7YXX2LHHMGP, factI2SIDCSPANH4, factKLIHSZBZSWYS, factMZ53KALZHC6Y, factQR5FU3FYALN7, factCVVMA42Y7CRL, factNSM3BUMPI6OX, factVOYD23DRSITJ, factJB2IV6ZI2OM2, factNCGUZBWTCFTW, factEFVKUYD3FOUN, fact4SGJ6KZCXWNU⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises136 : Core.studyRow (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (134231660 : Nat).testBit i.val) :=
  Core.mk_realises 134231660 (dec_false fact4UPKBQ65W2FD) (dec_false factJE5UCQH2JE6U) (dec_true factSHALVELSRUZ4) (dec_true factNGVDKISQNAKT) (dec_false factR4YDBE6EE6PO) (dec_true factNCLULK63X46F) (dec_true factVZHDJHFATLMO) (dec_false factPZMVKWWERQBY) (dec_false factZO3GF2UHUARU) (dec_true fact7WBPHDJGQO5F) (dec_true factB3IXOSIABCK7) (dec_false factNTSC3PQGCGPI) (dec_true factNR7Z5EC22GQ3) (dec_true fact5DJM3D5XR3TD) (dec_false fact5BB6ALC62BCC) (dec_false factLMQYD2R7GBUE) (dec_false factH7YXX2LHHMGP) (dec_false factI2SIDCSPANH4) (dec_false factKLIHSZBZSWYS) (dec_false factMZ53KALZHC6Y) (dec_false factQR5FU3FYALN7) (dec_false factCVVMA42Y7CRL) (dec_false factNSM3BUMPI6OX) (dec_false factVOYD23DRSITJ) (dec_false factJB2IV6ZI2OM2) (dec_false factNCGUZBWTCFTW) (dec_false factEFVKUYD3FOUN) (dec_true fact4SGJ6KZCXWNU)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow136 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134231660 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)), inferInstance, ⟨factMSUF6SZBUV4G, factB7LK4DI577NP⟩, realises136⟩
-- 0011000111111100000000000001: cone-lexicographic-square
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness143 : (¬(Finite TopologyByExample.ConeLexicographicSquare)) ∧ (¬(Countable TopologyByExample.ConeLexicographicSquare)) ∧ (Cardinal.mk TopologyByExample.ConeLexicographicSquare ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.ConeLexicographicSquare) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(∀ S : Set (Set TopologyByExample.ConeLexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology TopologyByExample.ConeLexicographicSquare) ∧ (FrechetUrysohnSpace TopologyByExample.ConeLexicographicSquare) ∧ (SequentialSpace TopologyByExample.ConeLexicographicSquare) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.ConeLexicographicSquare) ∧ (TopologyByExample.RadialSpace TopologyByExample.ConeLexicographicSquare) ∧ (SeqCompactSpace TopologyByExample.ConeLexicographicSquare) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConeLexicographicSquare) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.ConeLexicographicSquare)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(ExtremallyDisconnected TopologyByExample.ConeLexicographicSquare)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(∃ o : LinearOrder TopologyByExample.ConeLexicographicSquare, @OrderTopology TopologyByExample.ConeLexicographicSquare _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ConeLexicographicSquare)) ∧ (PreconnectedSpace TopologyByExample.ConeLexicographicSquare) := ⟨fact4SMKAS4N76DK, fact7E6KOXXZYTRN, factNFJEIV4FL3DE, factSTZ2TY3C7PXN, factZVTYKAK4BPUG, fact25L45DGMX2DC, factTO7ACK5Q5NNA, factLEZGJUTPU5RL, factZM5NWOKWOZWT, factO3XMAKSM6N3D, factGX4TWQBOZW6L, factSGH5F4NYQMLA, fact7M4W5W6XZLV4, factNHKZDDXDV2QK, factN4RUU4O7DR23, factG4L2PA3CEEAO, factHR3LNOVQXF4Z, fact6ESMR4ZZB3A4, factY7Y5AQYP67FP, factHE2H2RLJGIHO, factC3HTPCC2CR5R, factPWE6BQWTZ7J6, factVFKEQCOBGJKD, factMM2MMYTDM4FU, factFEJ23636XISQ, fact37H53COEKIZS, factO6UHTDKZZ5RV, fact3B564FDCJYGZ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises143 : Core.studyRow (TopologyByExample.ConeLexicographicSquare) = (fun i ↦ (134233996 : Nat).testBit i.val) :=
  Core.mk_realises 134233996 (dec_false fact4SMKAS4N76DK) (dec_false fact7E6KOXXZYTRN) (dec_true factNFJEIV4FL3DE) (dec_true factSTZ2TY3C7PXN) (dec_false factZVTYKAK4BPUG) (dec_false fact25L45DGMX2DC) (dec_false factTO7ACK5Q5NNA) (dec_true factLEZGJUTPU5RL) (dec_true factZM5NWOKWOZWT) (dec_true factO3XMAKSM6N3D) (dec_true factGX4TWQBOZW6L) (dec_true factSGH5F4NYQMLA) (dec_true fact7M4W5W6XZLV4) (dec_true factNHKZDDXDV2QK) (dec_false factN4RUU4O7DR23) (dec_false factG4L2PA3CEEAO) (dec_false factHR3LNOVQXF4Z) (dec_false fact6ESMR4ZZB3A4) (dec_false factY7Y5AQYP67FP) (dec_false factHE2H2RLJGIHO) (dec_false factC3HTPCC2CR5R) (dec_false factPWE6BQWTZ7J6) (dec_false factVFKEQCOBGJKD) (dec_false factMM2MMYTDM4FU) (dec_false factFEJ23636XISQ) (dec_false fact37H53COEKIZS) (dec_false factO6UHTDKZZ5RV) (dec_true fact3B564FDCJYGZ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow143 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134233996 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ConeLexicographicSquare), inferInstance, ⟨fact6A2IRNCT4F4Q, factSE2LEDIWO5IX⟩, realises143⟩
-- 0011000111111100110000000111: connected-eberlein-comb
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness175 : (¬(Finite TopologyByExample.ConnectedEberleinComb.Space)) ∧ (¬(Countable TopologyByExample.ConnectedEberleinComb.Space)) ∧ (Cardinal.mk TopologyByExample.ConnectedEberleinComb.Space ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.ConnectedEberleinComb.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConnectedEberleinComb.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.ConnectedEberleinComb.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.ConnectedEberleinComb.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology TopologyByExample.ConnectedEberleinComb.Space) ∧ (FrechetUrysohnSpace TopologyByExample.ConnectedEberleinComb.Space) ∧ (SequentialSpace TopologyByExample.ConnectedEberleinComb.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedEberleinComb.Space) ∧ (TopologyByExample.RadialSpace TopologyByExample.ConnectedEberleinComb.Space) ∧ (SeqCompactSpace TopologyByExample.ConnectedEberleinComb.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConnectedEberleinComb.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.ConnectedEberleinComb.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.ConnectedEberleinComb.Space)) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConnectedEberleinComb.Space) ∧ (CompletelyNormalSpace TopologyByExample.ConnectedEberleinComb.Space) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConnectedEberleinComb.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ConnectedEberleinComb.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ConnectedEberleinComb.Space)) ∧ (¬(ExtremallyDisconnected TopologyByExample.ConnectedEberleinComb.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.ConnectedEberleinComb.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.ConnectedEberleinComb.Space, @OrderTopology TopologyByExample.ConnectedEberleinComb.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.ConnectedEberleinComb.Space)) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.ConnectedEberleinComb.Space) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.ConnectedEberleinComb.Space) ∧ (PreconnectedSpace TopologyByExample.ConnectedEberleinComb.Space) := ⟨fact6YMIA35YAZ2H, factQSTRPNFNW3XR, fact7W4YD5POWRSW, factI3ETMZEABZLO, factMHJFBWT5ZXOO, factH5WOEMUOTYMG, factOLIYHP7KYUMK, factT6MDY5IH6X46, fact7HLWDHXHGCHH, factMJWEAD2444WR, factHPCTLTFDNQVB, factT25S3RMNJEMH, fact7Q5US24ZSXOY, fact3J4DPILXR5LT, factYY2626KMTCUC, factXQ7J4CSVJBM5, fact6UDTLPZUTNLE, factVTODWJI2GJ3B, factRP6YJDGTQ3ZU, factVC4OYX5DJDEQ, factIS4CTBDRBM3E, factEVH6WJNYVS4Z, factKBPUHSCB67SA, factYDIKYUTCMZ7Q, factQKPEBJETN7TQ, fact4KH3RKLCHPEU, fact34MEGHSFZEQC, factGZ52VVVUREGB⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises175 : Core.studyRow (TopologyByExample.ConnectedEberleinComb.Space) = (fun i ↦ (235093900 : Nat).testBit i.val) :=
  Core.mk_realises 235093900 (dec_false fact6YMIA35YAZ2H) (dec_false factQSTRPNFNW3XR) (dec_true fact7W4YD5POWRSW) (dec_true factI3ETMZEABZLO) (dec_false factMHJFBWT5ZXOO) (dec_false factH5WOEMUOTYMG) (dec_false factOLIYHP7KYUMK) (dec_true factT6MDY5IH6X46) (dec_true fact7HLWDHXHGCHH) (dec_true factMJWEAD2444WR) (dec_true factHPCTLTFDNQVB) (dec_true factT25S3RMNJEMH) (dec_true fact7Q5US24ZSXOY) (dec_true fact3J4DPILXR5LT) (dec_false factYY2626KMTCUC) (dec_false factXQ7J4CSVJBM5) (dec_true fact6UDTLPZUTNLE) (dec_true factVTODWJI2GJ3B) (dec_false factRP6YJDGTQ3ZU) (dec_false factVC4OYX5DJDEQ) (dec_false factIS4CTBDRBM3E) (dec_false factEVH6WJNYVS4Z) (dec_false factKBPUHSCB67SA) (dec_false factYDIKYUTCMZ7Q) (dec_false factQKPEBJETN7TQ) (dec_true fact4KH3RKLCHPEU) (dec_true fact34MEGHSFZEQC) (dec_true factGZ52VVVUREGB)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow175 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (235093900 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ConnectedEberleinComb.Space), inferInstance, ⟨factM57FXZ6FXGKJ, factYHCFGEKZOSC5⟩, realises175⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
