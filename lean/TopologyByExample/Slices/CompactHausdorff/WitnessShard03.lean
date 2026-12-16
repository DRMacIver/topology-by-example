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
import TopologyByExample.Cardinals.Inequalities
import TopologyByExample.Cardinals.StandardCPlus
import TopologyByExample.Cardinals.StandardCubeValues
import TopologyByExample.Cardinals.StandardProducts
import TopologyByExample.Cardinals.StandardStoneValues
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
public import TopologyByExample.Spaces.BucketHandle
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.CompactHausdorffCorsonNonEberlein
import TopologyByExample.Spaces.FranklinRajagopalan
import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.IndecomposableExamples
import TopologyByExample.Spaces.NovakCompleteNormal
import TopologyByExample.Spaces.NovakPair
import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.RigidContinuumCube
import TopologyByExample.Spaces.StoneCechNaturals
import TopologyByExample.Spaces.StoneanPairs
public import TopologyByExample.Spaces.SuslinCantorCone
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
public import TopologyByExample.Theorems.CompactHausdorffBatch3Harvest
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
import TopologyByExample.Theorems.Develop
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
import TopologyByExample.Theorems.DispersionPoint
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
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.IsolatedMore
import TopologyByExample.Theorems.KCSquare
import TopologyByExample.Theorems.KappaDowker.Basic
import TopologyByExample.Theorems.KappaDowker.Cardinals
import TopologyByExample.Theorems.KappaDowker.Normal
import TopologyByExample.Theorems.Lawrence.PressingDown
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.LowerSetTopology
import TopologyByExample.Theorems.MediumCluster5MainClosures
import TopologyByExample.Theorems.MediumCluster9MainClosures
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
import TopologyByExample.Theorems.OrderedOrbitCountsPlus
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
import TopologyByExample.Theorems.UltrafilterCardinalities
public import TopologyByExample.Theorems.UniformCone
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated witness proof shard 03 for explicit study spaces.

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
private noncomputable abbrev spAROKZZLLXSTA := (TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)
private noncomputable abbrev spDLSDH2NYQ63X := (TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)
private noncomputable abbrev spF5DFJE77BT4U := TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)
private noncomputable abbrev spZSSQDJYQB7SS := (ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)
private noncomputable abbrev spM2QXHJ6P33CC := (ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)
private noncomputable abbrev spEDFQELAQ3GUX := (ℕ → Bool) ⊕ (Ultrafilter ℕ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionYRPAVMEHOXME : Nonempty TopologyByExample.BucketHandle.Space := by
  have h2 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  exact h2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionL5C2AOWYQXJT : Nonempty TopologyByExample.CompactFranklinRajagopalan := by
  have h4 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  exact h4
private theorem factYOPJORLJP6N3 : ¬(Finite (spDLSDH2NYQ63X)) :=
  have _h3 : Nonempty TopologyByExample.BucketHandle.Space := conditionYRPAVMEHOXME
  have _h5 : Nonempty TopologyByExample.CompactFranklinRajagopalan := conditionL5C2AOWYQXJT
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factHVK3HWDK7EEW («conditional_rule.product-finite» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factWRFAYDGWCNQ7 : ¬(Countable (spDLSDH2NYQ63X)) :=
  have _h8 : Nonempty TopologyByExample.BucketHandle.Space := conditionYRPAVMEHOXME
  have _h9 : Nonempty TopologyByExample.CompactFranklinRajagopalan := conditionL5C2AOWYQXJT
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factZVL22WAS2YCP («conditional_rule.product-countable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factJ4UVE7Z4E6ML : Cardinal.mk (spDLSDH2NYQ63X) ≤ Cardinal.continuum :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.fact7VAL5Y3C2AM7 Shared00.factHGF65HDQAKS4 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) (h1 := h1) (h2 := h2))
private theorem factN65LDHC7BLAD : TopologyByExample.WeightAtMostContinuum (spDLSDH2NYQ63X) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factY5APFRY7QGDI Shared00.fact3W6LMGO3HFBY (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factEI2BMQK7EXGF : ¬(TopologicalSpace.MetrizableSpace (spDLSDH2NYQ63X)) :=
  have _h16 : Nonempty TopologyByExample.BucketHandle.Space := conditionYRPAVMEHOXME
  have _h17 : Nonempty TopologyByExample.CompactFranklinRajagopalan := conditionL5C2AOWYQXJT
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factSE22TKL353DF («conditional_rule.product-metrizable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact6G6QFAXSAXPX : TopologicalSpace.SeparableSpace (spDLSDH2NYQ63X) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factSPWEUUAAIKAH Shared00.factRHFU2UAJOLJB (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factRVDUM4LPZRX7 : ∀ S : Set (Set (spDLSDH2NYQ63X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogicOVQ5B3QYRHE2 _ _ fact6G6QFAXSAXPX (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (spDLSDH2NYQ63X)))
private theorem factJ352HZKPYVL6 : ¬(FirstCountableTopology (spDLSDH2NYQ63X)) :=
  have _h24 : Nonempty TopologyByExample.BucketHandle.Space := conditionYRPAVMEHOXME
  propLogicFMFBO3QBI4TO _ _ Shared00.fact6NH4QYKVK46R («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factKVP2YQQ4IXDG : ¬(SequentialSpace (spDLSDH2NYQ63X)) :=
  have _h28 : Nonempty TopologyByExample.BucketHandle.Space := conditionYRPAVMEHOXME
  have _h29 : Nonempty TopologyByExample.CompactFranklinRajagopalan := conditionL5C2AOWYQXJT
  propLogicJTINVRQPEKBV _ _ _ Shared00.factQCEI55TO5PZI («conditional_rule.product-sequential-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factFTY5QHE3HXQ7 : ¬(FrechetUrysohnSpace (spDLSDH2NYQ63X)) :=
  propLogicHSOW4744KAQM _ _ factKVP2YQQ4IXDG (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (spDLSDH2NYQ63X)))
private theorem factYTTUFEUB4G4A : ¬(TopologyByExample.CountablyTightSpace (spDLSDH2NYQ63X)) :=
  have _h33 : Nonempty TopologyByExample.BucketHandle.Space := conditionYRPAVMEHOXME
  have _h34 : Nonempty TopologyByExample.CompactFranklinRajagopalan := conditionL5C2AOWYQXJT
  propLogicJTINVRQPEKBV _ _ _ Shared00.factAXD7VYVZPXDE («conditional_rule.product-countable-tightness-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factQYWRUMVVOK2P : ¬(TopologyByExample.RadialSpace (spDLSDH2NYQ63X)) :=
  have _h37 : Nonempty TopologyByExample.BucketHandle.Space := conditionYRPAVMEHOXME
  have _h38 : Nonempty TopologyByExample.CompactFranklinRajagopalan := conditionL5C2AOWYQXJT
  propLogicJTINVRQPEKBV _ _ _ Shared00.factDPNIEKTVHKSV («conditional_rule.product-radial-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factVJZVHGTI5XAR : SeqCompactSpace (spDLSDH2NYQ63X) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.fact4RZFVR5V2TGZ Shared00.factPJENHMDZTZWO (fun _ _ ↦ «conditional_rule.product-sequentially-compact.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact7PWTKO2HJH74 : TopologyByExample.HasNontrivialConvergentSequence (spDLSDH2NYQ63X) :=
  have _h43 : Nonempty TopologyByExample.BucketHandle.Space := conditionYRPAVMEHOXME
  have _h44 : Nonempty TopologyByExample.CompactFranklinRajagopalan := conditionL5C2AOWYQXJT
  propLogicVQRFM6QVM4GF _ _ _ Shared00.factVMIITXTTAOJG («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factO475X5OSVWHE : T2Space (spDLSDH2NYQ63X) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.fact43CIMYUXFNVP Shared00.factEIYDYXU2YZQM (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factL3WAOCEGJKUI : ¬(TopologyByExample.ContainsBetaNat (spDLSDH2NYQ63X)) :=
  propLogicZGL55DEJL2HQ _ _ _ factO475X5OSVWHE factVJZVHGTI5XAR (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (spDLSDH2NYQ63X)))
private theorem factFG6SAFUPLTKR : ¬(PerfectlyNormalSpace (spDLSDH2NYQ63X)) :=
  have _h51 : Nonempty TopologyByExample.BucketHandle.Space := conditionYRPAVMEHOXME
  propLogicFMFBO3QBI4TO _ _ Shared00.factUK6N566DNC6N («conditional_rule.product-perfectly-normal-second-factor» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factK6PQNCBG6OWG : ¬(TopologyByExample.HereditarilyParacompactSpace (spDLSDH2NYQ63X)) :=
  have _h54 : Nonempty TopologyByExample.BucketHandle.Space := conditionYRPAVMEHOXME
  have _h55 : Nonempty TopologyByExample.CompactFranklinRajagopalan := conditionL5C2AOWYQXJT
  propLogicJTINVRQPEKBV _ _ _ Shared00.factBK7SSQ5UMH7F («conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factP4SQVZXYNWGZ : ¬(DiscreteTopology TopologyByExample.BucketHandle.Space) :=
  propLogicHSOW4744KAQM _ _ Shared00.fact6W2JIJCMZYKB (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem factT75N3CDTORE2 : ¬(CompletelyNormalSpace (spDLSDH2NYQ63X)) :=
  propLogic4KF7HVAP6TY3 _ _ _ _ _ _ _ _ _ Shared00.factUK6N566DNC6N Shared00.fact7URDSSAG2TM4 Shared00.fact2PTWVBL4V5AZ factP4SQVZXYNWGZ («conditional_rule.product-first-countable-not-completely-normal» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factONQXKG5HRJ6L : ¬(TopologyByExample.HereditarilySeparableSpace (spDLSDH2NYQ63X)) :=
  have _h62 : Nonempty TopologyByExample.BucketHandle.Space := conditionYRPAVMEHOXME
  have _h63 : Nonempty TopologyByExample.CompactFranklinRajagopalan := conditionL5C2AOWYQXJT
  propLogicJTINVRQPEKBV _ _ _ Shared00.factAAAD4UGH2S7A («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factTFG2JNVFCRYT : ¬(TopologyByExample.ScatteredSpace (spDLSDH2NYQ63X)) :=
  have _h66 : Nonempty TopologyByExample.BucketHandle.Space := conditionYRPAVMEHOXME
  have _h67 : Nonempty TopologyByExample.CompactFranklinRajagopalan := conditionL5C2AOWYQXJT
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factRX3DR46FZQPO («conditional_rule.product-scattered» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factE6LPKIVC4K5N : ¬(ZeroDimensionalSpace (spDLSDH2NYQ63X)) :=
  have _h70 : Nonempty TopologyByExample.BucketHandle.Space := conditionYRPAVMEHOXME
  have _h71 : Nonempty TopologyByExample.CompactFranklinRajagopalan := conditionL5C2AOWYQXJT
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factUKZ4ZSRKKNH4 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factFCXDVSS6TYM5 : ¬(ExtremallyDisconnected (spDLSDH2NYQ63X)) :=
  have _h74 : Nonempty TopologyByExample.CompactFranklinRajagopalan := conditionL5C2AOWYQXJT
  propLogicFMFBO3QBI4TO _ _ Shared00.factK62F5IBDMIPC («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factACI5CM5GN2GH : ¬(TopologyByExample.FSpace (spDLSDH2NYQ63X)) :=
  have _h77 : Nonempty TopologyByExample.BucketHandle.Space := conditionYRPAVMEHOXME
  have _h78 : Nonempty TopologyByExample.CompactFranklinRajagopalan := conditionL5C2AOWYQXJT
  propLogicNACS6WE5I6RT _ _ _ Shared00.fact4TO44WBDH47H («conditional_rule.product-f-space-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact22I6P7NY2KHM : ¬(∃ o : LinearOrder (spDLSDH2NYQ63X), @OrderTopology (spDLSDH2NYQ63X) _ o.toPreorder) :=
  have _h81 : Nonempty TopologyByExample.BucketHandle.Space := conditionYRPAVMEHOXME
  have _h82 : Nonempty TopologyByExample.CompactFranklinRajagopalan := conditionL5C2AOWYQXJT
  propLogicUDR2UYFCEUGC _ _ _ _ _ Shared00.factEBSWG6JQ4BLC Shared00.factRL274OXG3ED2 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact6J23O4LIPQI5 : ¬(TopologyByExample.DyadicSpace (spDLSDH2NYQ63X)) :=
  have _h85 : Nonempty TopologyByExample.BucketHandle.Space := conditionYRPAVMEHOXME
  have _h86 : Nonempty TopologyByExample.CompactFranklinRajagopalan := conditionL5C2AOWYQXJT
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factK7L3XBTEXBQX («conditional_rule.product-dyadic» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact2OIJZWRKC2WO : ¬(TopologyByExample.EberleinCompactSpace (spDLSDH2NYQ63X)) :=
  have _h89 : Nonempty TopologyByExample.BucketHandle.Space := conditionYRPAVMEHOXME
  have _h90 : Nonempty TopologyByExample.CompactFranklinRajagopalan := conditionL5C2AOWYQXJT
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factGA76UEGRBJY6 («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact66J27YVUPWH6 : ¬(TopologyByExample.CorsonCompactSpace (spDLSDH2NYQ63X)) :=
  have _h93 : Nonempty TopologyByExample.BucketHandle.Space := conditionYRPAVMEHOXME
  have _h94 : Nonempty TopologyByExample.CompactFranklinRajagopalan := conditionL5C2AOWYQXJT
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factCKZ3AVH6AB7U («conditional_rule.product-corson-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factUHLZDWRV57MZ : T1Space TopologyByExample.CompactFranklinRajagopalan :=
  propLogicKYWSBY647C7G _ _ Shared00.factP3XD7JAP36L4 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem factFIFVCM6HPC2M : TotallyDisconnectedSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogicVXPYTCAQVOBL _ _ _ Shared00.factIOXQCF5P3DU3 factUHLZDWRV57MZ (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factQOQXZZOVGFUW : ¬(DiscreteTopology TopologyByExample.CompactFranklinRajagopalan) :=
  propLogicAHLBXSEGHYIE _ _ Shared00.factR7NK6W53YBFP («conditional_rule.one-point-compactification-not-discrete» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem factCXWBSH2YAJUQ : ¬(PreconnectedSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factFIFVCM6HPC2M factQOQXZZOVGFUW (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factTLW7S7R2PUPB : ¬(PreconnectedSpace (spDLSDH2NYQ63X)) :=
  have _h105 : Nonempty TopologyByExample.BucketHandle.Space := conditionYRPAVMEHOXME
  have _h106 : Nonempty TopologyByExample.CompactFranklinRajagopalan := conditionL5C2AOWYQXJT
  propLogicFV2LFWBCLOWO _ _ _ factCXWBSH2YAJUQ («conditional_rule.product-connected» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact63YW33KIIO5F : CompactSpace (spDLSDH2NYQ63X) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factEBSWG6JQ4BLC Shared00.factO445VATANYZJ (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2KHXQHFEUXUJ : Nonempty (ℕ → Bool) := by
  have h111 : Nonempty (ℕ → Bool) := inferInstance
  exact h111
private theorem fact4MAFIN6J4Q5I : ¬(Finite (spM2QXHJ6P33CC)) :=
  have _h112 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h113 : Nonempty TopologyByExample.CompactFranklinRajagopalan := conditionL5C2AOWYQXJT
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factZIAOTL3BEJVR («conditional_rule.product-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factCNKCKTLFA4Q3 : ¬(Countable (spM2QXHJ6P33CC)) :=
  have _h116 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h117 : Nonempty TopologyByExample.CompactFranklinRajagopalan := conditionL5C2AOWYQXJT
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factI4CIH7HY653J («conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factX2JV3BCZBKVK : Cardinal.mk (spM2QXHJ6P33CC) ≤ Cardinal.continuum :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factZAWA42PZE7XQ Shared00.factHGF65HDQAKS4 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) (h1 := h1) (h2 := h2))
private theorem factDSVDRIHVMCDY : TopologyByExample.WeightAtMostContinuum (spM2QXHJ6P33CC) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.fact4QQPIY6UIRTA Shared00.fact3W6LMGO3HFBY (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factJN37GZDJEZUO : ¬(TopologicalSpace.MetrizableSpace (spM2QXHJ6P33CC)) :=
  have _h124 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h125 : Nonempty TopologyByExample.CompactFranklinRajagopalan := conditionL5C2AOWYQXJT
  propLogicEORSNBC7IGRK _ _ _ Shared00.factSE22TKL353DF («conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact5OVLG63IAFI2 : TopologicalSpace.SeparableSpace (spM2QXHJ6P33CC) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factK6ZP6FDQYJS2 Shared00.factRHFU2UAJOLJB (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factOIL5RP7LEJIG : ∀ S : Set (Set (spM2QXHJ6P33CC)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogicOVQ5B3QYRHE2 _ _ fact5OVLG63IAFI2 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (spM2QXHJ6P33CC)))
private theorem fact5EIGK6L7QEW5 : ¬(FirstCountableTopology (spM2QXHJ6P33CC)) :=
  have _h132 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicFMFBO3QBI4TO _ _ Shared00.fact6NH4QYKVK46R («conditional_rule.product-first-countable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact446QLTS3V7SE : ¬(SequentialSpace (spM2QXHJ6P33CC)) :=
  have _h136 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h137 : Nonempty TopologyByExample.CompactFranklinRajagopalan := conditionL5C2AOWYQXJT
  propLogicYVBQRYXDBRBZ _ _ _ Shared00.factQCEI55TO5PZI («conditional_rule.product-sequential-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factMHYQFPUQUKKH : ¬(FrechetUrysohnSpace (spM2QXHJ6P33CC)) :=
  propLogicHSOW4744KAQM _ _ fact446QLTS3V7SE (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (spM2QXHJ6P33CC)))
private theorem factASF727YFV3GO : ¬(TopologyByExample.CountablyTightSpace (spM2QXHJ6P33CC)) :=
  have _h141 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h142 : Nonempty TopologyByExample.CompactFranklinRajagopalan := conditionL5C2AOWYQXJT
  propLogicYVBQRYXDBRBZ _ _ _ Shared00.factAXD7VYVZPXDE («conditional_rule.product-countable-tightness-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factISRXT7DNJTZB : ¬(TopologyByExample.RadialSpace (spM2QXHJ6P33CC)) :=
  have _h145 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h146 : Nonempty TopologyByExample.CompactFranklinRajagopalan := conditionL5C2AOWYQXJT
  propLogicYVBQRYXDBRBZ _ _ _ Shared00.factDPNIEKTVHKSV («conditional_rule.product-radial-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factW3EP5TACJIOW : SeqCompactSpace (spM2QXHJ6P33CC) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factFMHGCWFU3HG5 Shared00.factPJENHMDZTZWO (fun _ _ ↦ «conditional_rule.product-sequentially-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factF45VGNI2RZ2D : TopologyByExample.HasNontrivialConvergentSequence (spM2QXHJ6P33CC) :=
  have _h151 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h152 : Nonempty TopologyByExample.CompactFranklinRajagopalan := conditionL5C2AOWYQXJT
  propLogic6MSAPPXFRMD7 _ _ _ Shared00.factGPIYWK2LOKOY («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factDI7XZG2DXGC3 : T2Space (spM2QXHJ6P33CC) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factE6LKLEVN3DST Shared00.factEIYDYXU2YZQM (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factJ5MLUWLQN4YM : ¬(TopologyByExample.ContainsBetaNat (spM2QXHJ6P33CC)) :=
  propLogicZGL55DEJL2HQ _ _ _ factDI7XZG2DXGC3 factW3EP5TACJIOW (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (spM2QXHJ6P33CC)))
private theorem fact5ID4ZO4JSFW2 : ¬(PerfectlyNormalSpace (spM2QXHJ6P33CC)) :=
  have _h159 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicFMFBO3QBI4TO _ _ Shared00.factUK6N566DNC6N («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factI4F5ZJCCKPMW : ¬(TopologyByExample.HereditarilyParacompactSpace (spM2QXHJ6P33CC)) :=
  have _h162 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h163 : Nonempty TopologyByExample.CompactFranklinRajagopalan := conditionL5C2AOWYQXJT
  propLogicYVBQRYXDBRBZ _ _ _ Shared00.factBK7SSQ5UMH7F («conditional_rule.product-hereditarily-paracompact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factTVUYNA3UTQMW : ¬(CompletelyNormalSpace (spM2QXHJ6P33CC)) :=
  propLogicQVZ43UGTFQBG _ _ _ _ _ _ _ _ _ Shared00.factUK6N566DNC6N Shared00.fact5GLI347YJ3VN Shared00.factRNSTAMWE3J3H Shared00.factM6MNJHGZ2VKI («conditional_rule.product-first-countable-not-completely-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact6JOKLY2PQ6E6 : ¬(TopologyByExample.HereditarilySeparableSpace (spM2QXHJ6P33CC)) :=
  have _h168 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h169 : Nonempty TopologyByExample.CompactFranklinRajagopalan := conditionL5C2AOWYQXJT
  propLogicYVBQRYXDBRBZ _ _ _ Shared00.factAAAD4UGH2S7A («conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factH6VA3LC4OPH4 : ¬(TopologyByExample.ScatteredSpace (spM2QXHJ6P33CC)) :=
  have _h172 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h173 : Nonempty TopologyByExample.CompactFranklinRajagopalan := conditionL5C2AOWYQXJT
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factNNXT7O6VL4F6 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factPAL4FIG7ZGPK : ZeroDimensionalSpace (spM2QXHJ6P33CC) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factGEQMZFXENIYF Shared00.factCO7TJSF5MVCX (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factJHJIRFPZIEI4 : ¬(ExtremallyDisconnected (spM2QXHJ6P33CC)) :=
  have _h178 : Nonempty TopologyByExample.CompactFranklinRajagopalan := conditionL5C2AOWYQXJT
  propLogicFMFBO3QBI4TO _ _ Shared00.factYROHH5PF4ZNI («conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factNAFG72QPWCIS : ¬(TopologyByExample.FSpace (spM2QXHJ6P33CC)) :=
  have _h181 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h182 : Nonempty TopologyByExample.CompactFranklinRajagopalan := conditionL5C2AOWYQXJT
  propLogicAQEP42RROULG _ _ _ Shared00.fact6JGW7JXF7SEC («conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factZSA5UATBYV3B : ¬(∃ o : LinearOrder (spM2QXHJ6P33CC), @OrderTopology (spM2QXHJ6P33CC) _ o.toPreorder) :=
  have _h185 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h186 : Nonempty TopologyByExample.CompactFranklinRajagopalan := conditionL5C2AOWYQXJT
  propLogicR6F25WCI4NXW _ _ _ _ _ Shared00.factO445VATANYZJ Shared00.factOETJ272FSCSX («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factQGPFAQ3VQME7 : ¬(TopologyByExample.DyadicSpace (spM2QXHJ6P33CC)) :=
  have _h189 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h190 : Nonempty TopologyByExample.CompactFranklinRajagopalan := conditionL5C2AOWYQXJT
  propLogicEORSNBC7IGRK _ _ _ Shared00.factK7L3XBTEXBQX («conditional_rule.product-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factKZFR5JDHGLIV : ¬(TopologyByExample.EberleinCompactSpace (spM2QXHJ6P33CC)) :=
  have _h193 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h194 : Nonempty TopologyByExample.CompactFranklinRajagopalan := conditionL5C2AOWYQXJT
  propLogicEORSNBC7IGRK _ _ _ Shared00.factGA76UEGRBJY6 («conditional_rule.product-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factMI6LPLLFXC4M : ¬(TopologyByExample.CorsonCompactSpace (spM2QXHJ6P33CC)) :=
  have _h197 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h198 : Nonempty TopologyByExample.CompactFranklinRajagopalan := conditionL5C2AOWYQXJT
  propLogicEORSNBC7IGRK _ _ _ Shared00.factCKZ3AVH6AB7U («conditional_rule.product-corson-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factE3Q2CXBJWMBW : ¬(PreconnectedSpace (spM2QXHJ6P33CC)) :=
  have _h201 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h202 : Nonempty TopologyByExample.CompactFranklinRajagopalan := conditionL5C2AOWYQXJT
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factR65YE3TFKFCS («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factMAJNPZ4HV5RD : CompactSpace (spM2QXHJ6P33CC) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factD66FVHDWD7OV Shared00.factO445VATANYZJ (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factM5S66NZT5OEU : ¬(Finite (spEDFQELAQ3GUX)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factZIAOTL3BEJVR («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem factJRVX6GEBXIQN : ¬(Countable (spEDFQELAQ3GUX)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factI4CIH7HY653J («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem factAIQ727OIR46D : ¬(Cardinal.mk (Ultrafilter ℕ) < Cardinal.continuum) := TopologyByExample.UltrafilterCardinalities.stoneCech_not_less
private theorem fact5UZ57QWPZUBX : ¬(Cardinal.mk (Ultrafilter ℕ) = Cardinal.continuum) := TopologyByExample.UltrafilterCardinalities.stoneCech_not_continuum
private theorem fact2YXUBE4R6AJA : ¬(Cardinal.mk (Ultrafilter ℕ) ≤ Cardinal.continuum) :=
  propLogicNBUBIG26CRZ5 _ _ _ factAIQ727OIR46D fact5UZ57QWPZUBX (fun h1 h2 ↦ «conditional_rule.cardinality-at-most-c-not-less-implies-cardinality-c» (X := (Ultrafilter ℕ)) (h1 := h1) (h2 := h2))
private theorem factNGEID4NDJBJE : ¬(Cardinal.mk (spEDFQELAQ3GUX) ≤ Cardinal.continuum) :=
  propLogicEORSNBC7IGRK _ _ _ fact2YXUBE4R6AJA («conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem factG2LFINIHXWIY : TopologicalSpace.SeparableSpace (Ultrafilter ℕ) := TopologyByExample.StoneCechNaturals.separableSpace
private theorem factTDGYNQBOV3Q7 : T2Space (Ultrafilter ℕ) := inferInstance
private theorem factXWL4VDCORLLL : CompactSpace (Ultrafilter ℕ) := inferInstance
private theorem factMVVSNA5V63LV : WeaklyLocallyCompactSpace (Ultrafilter ℕ) :=
  propLogic2ONNXVYZFURY _ _ factXWL4VDCORLLL (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Ultrafilter ℕ)))
private theorem factMSKRPQGXN6LC : RegularSpace (Ultrafilter ℕ) :=
  propLogicNA4FZDH3CX7X _ _ _ factTDGYNQBOV3Q7 factMVVSNA5V63LV (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (Ultrafilter ℕ)))
private theorem factMDONQQQQEKJ4 : TopologyByExample.WeightAtMostContinuum (Ultrafilter ℕ) :=
  propLogicIRMZMUXRMMDI _ _ _ factG2LFINIHXWIY factMSKRPQGXN6LC (fun _ _ ↦ «conditional_rule.separable-regular-implies-weight-at-most-c» (X := (Ultrafilter ℕ)))
private theorem factENMWEI5644KI : TopologyByExample.WeightAtMostContinuum (spEDFQELAQ3GUX) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact4QQPIY6UIRTA factMDONQQQQEKJ4 («conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact3P76TYV757Q2 : ¬(CompletelyNormalSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_completelyNormalSpace
private theorem factB4IRI3RSFQHY : ¬(PerfectlyNormalSpace (Ultrafilter ℕ)) :=
  propLogicBTI3WTX5LYSO _ _ fact3P76TYV757Q2 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Ultrafilter ℕ)))
private theorem factSIRF2KFWEUER : ¬(TopologicalSpace.MetrizableSpace (Ultrafilter ℕ)) :=
  propLogicHSOW4744KAQM _ _ factB4IRI3RSFQHY (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (Ultrafilter ℕ)))
private theorem factHGLOJXBX6WK5 : ¬(TopologicalSpace.MetrizableSpace (spEDFQELAQ3GUX)) :=
  propLogicEORSNBC7IGRK _ _ _ factSIRF2KFWEUER («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem factWDQ7BLGXFLYH : TopologicalSpace.SeparableSpace (spEDFQELAQ3GUX) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factK6ZP6FDQYJS2 factG2LFINIHXWIY («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem factIG4PIOWRUP35 : ∀ S : Set (Set (ℕ → Bool)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogicOVQ5B3QYRHE2 _ _ Shared00.factK6ZP6FDQYJS2 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (ℕ → Bool)))
private theorem factWXDV4KW6Z5PY : ∀ S : Set (Set (Ultrafilter ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogicOVQ5B3QYRHE2 _ _ factG2LFINIHXWIY (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (Ultrafilter ℕ)))
private theorem fact6CKIS7Z6MDAJ : ∀ S : Set (Set (spEDFQELAQ3GUX)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogicWZFWVUAVDWQS _ _ _ factIG4PIOWRUP35 factWXDV4KW6Z5PY («conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem factX2WFOQR5ELSD : T1Space (Ultrafilter ℕ) :=
  propLogicOVQ5B3QYRHE2 _ _ factTDGYNQBOV3Q7 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Ultrafilter ℕ)))
private theorem factHIL5WOU5KOZK : ¬(FirstCountableTopology (Ultrafilter ℕ)) :=
  propLogicDDLLHAHM7F4X _ _ _ _ factXWL4VDCORLLL factX2WFOQR5ELSD fact2YXUBE4R6AJA (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (Ultrafilter ℕ)))
private theorem factG7NJVXSWSJ5D : ¬(FirstCountableTopology (spEDFQELAQ3GUX)) :=
  propLogicEORSNBC7IGRK _ _ _ factHIL5WOU5KOZK («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem factWGMODQAWHN36 : ¬(TopologyByExample.CountablyTightSpace (Ultrafilter ℕ)) := mt TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.beta_nat_tightness))
private theorem factWFVOYKMJBGJ4 : ¬(SequentialSpace (Ultrafilter ℕ)) :=
  propLogicBTI3WTX5LYSO _ _ factWGMODQAWHN36 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (Ultrafilter ℕ)))
private theorem fact3M5UMUXYE27A : ¬(FrechetUrysohnSpace (Ultrafilter ℕ)) :=
  propLogicHSOW4744KAQM _ _ factWFVOYKMJBGJ4 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (Ultrafilter ℕ)))
private theorem factARUOU5VSKHX7 : ¬(FrechetUrysohnSpace (spEDFQELAQ3GUX)) :=
  propLogicEORSNBC7IGRK _ _ _ fact3M5UMUXYE27A («conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact5DPDJ7PCSMXH : ¬(SequentialSpace (spEDFQELAQ3GUX)) :=
  propLogicEORSNBC7IGRK _ _ _ factWFVOYKMJBGJ4 («conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem factRIOGQSX2INCV : ¬(TopologyByExample.CountablyTightSpace (spEDFQELAQ3GUX)) :=
  propLogicEORSNBC7IGRK _ _ _ factWGMODQAWHN36 («conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem factDTEWA4Z4YROV : ¬(SeqCompactSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_seqCompactSpace
private theorem factCC7BI3EDU46H : ¬(TopologyByExample.RadialSpace (Ultrafilter ℕ)) :=
  propLogicZZGHTQPGM6GV _ _ _ factXWL4VDCORLLL factDTEWA4Z4YROV (fun _ _ ↦ «conditional_rule.compact-radial-implies-sequentially-compact» (X := (Ultrafilter ℕ)))
private theorem factWP5FFI3LKCDZ : ¬(TopologyByExample.RadialSpace (spEDFQELAQ3GUX)) :=
  propLogicEORSNBC7IGRK _ _ _ factCC7BI3EDU46H («conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem factD4MBAUQE5REL : ¬(SeqCompactSpace (spEDFQELAQ3GUX)) :=
  propLogicEORSNBC7IGRK _ _ _ factDTEWA4Z4YROV («conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem factLBX5R3URWWRF : TopologyByExample.HasNontrivialConvergentSequence (spEDFQELAQ3GUX) :=
  propLogic6MSAPPXFRMD7 _ _ _ Shared00.factGPIYWK2LOKOY («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact5VIN3CRV23SN : ExtremallyDisconnected (Ultrafilter ℕ) := TopologyByExample.StoneCechNaturals.extremallyDisconnected
private theorem factHLGQK4BN62LA : TopologyByExample.FSpace (Ultrafilter ℕ) :=
  propLogic2ONNXVYZFURY _ _ fact5VIN3CRV23SN (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (Ultrafilter ℕ)))
private theorem factUUTTXO4FSUGZ : ¬(TopologyByExample.FinitelyManyOrbitsSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.infinite_orbits
private theorem factW26YMEOFYJSX : ¬(Finite (Ultrafilter ℕ)) :=
  propLogicHSOW4744KAQM _ _ factUUTTXO4FSUGZ (fun _ ↦ «conditional_rule.finite-implies-finitely-many-orbits» (X := (Ultrafilter ℕ)))
private theorem factITREWGOGLFLI : TopologyByExample.ContainsBetaNat (Ultrafilter ℕ) :=
  propLogicGNMDZKDMK7SW _ _ _ _ _ factHLGQK4BN62LA factXWL4VDCORLLL factTDGYNQBOV3Q7 factW26YMEOFYJSX (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (Ultrafilter ℕ)) (h4 := h4))
private theorem factJDD2JVJ2FAL5 : TopologyByExample.ContainsBetaNat (spEDFQELAQ3GUX) :=
  propLogic6HVVHUFGWDES _ _ _ factITREWGOGLFLI («conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem factM2MQQZNUN36H : ¬(PerfectlyNormalSpace (spEDFQELAQ3GUX)) :=
  propLogicEORSNBC7IGRK _ _ _ factB4IRI3RSFQHY («conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact7Y4H3B4DNFMZ : ¬(TopologyByExample.HereditarilyParacompactSpace (Ultrafilter ℕ)) :=
  propLogic4UB2S7LKD7V7 _ _ _ factTDGYNQBOV3Q7 fact3P76TYV757Q2 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (Ultrafilter ℕ)))
private theorem factIRV2OADWEOH3 : ¬(TopologyByExample.HereditarilyParacompactSpace (spEDFQELAQ3GUX)) :=
  propLogicEORSNBC7IGRK _ _ _ fact7Y4H3B4DNFMZ («conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact53FTSUKJVFTB : ¬(CompletelyNormalSpace (spEDFQELAQ3GUX)) :=
  propLogicEORSNBC7IGRK _ _ _ fact3P76TYV757Q2 («conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem factJQ43WZ5IRPIY : ¬(TopologyByExample.HereditarilySeparableSpace (Ultrafilter ℕ)) :=
  propLogicBTI3WTX5LYSO _ _ factWGMODQAWHN36 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (Ultrafilter ℕ)))
private theorem fact6TDURB4PSGLO : ¬(TopologyByExample.HereditarilySeparableSpace (spEDFQELAQ3GUX)) :=
  propLogicEORSNBC7IGRK _ _ _ factJQ43WZ5IRPIY («conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem factFRBD7V2LK2CG : ¬(TopologyByExample.ScatteredSpace (spEDFQELAQ3GUX)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factNNXT7O6VL4F6 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem factC3OZ37KJDWTO : TopologyByExample.CompactTests.KOmega false (Ultrafilter ℕ) :=
  propLogic2ONNXVYZFURY _ _ factXWL4VDCORLLL (fun _ ↦ «conditional_rule.compact-implies-k-omega-1-space» (X := (Ultrafilter ℕ)))
private theorem fact2BH6GXJHCAF3 : TopologyByExample.KCSquare (Ultrafilter ℕ) :=
  propLogicOVQ5B3QYRHE2 _ _ factTDGYNQBOV3Q7 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (Ultrafilter ℕ)))
private theorem factBCSOS5C36CUF : TopologyByExample.SemiregularSpace (Ultrafilter ℕ) :=
  propLogicVXPYTCAQVOBL _ _ _ factC3OZ37KJDWTO fact2BH6GXJHCAF3 (fun h1 _ ↦ «conditional_rule.k-omega-1-space-kc-square-implies-semiregular» (X := (Ultrafilter ℕ)) (h1 := h1))
private theorem factHYHUA4U4B753 : ZeroDimensionalSpace (Ultrafilter ℕ) :=
  propLogicVXPYTCAQVOBL _ _ _ fact5VIN3CRV23SN factBCSOS5C36CUF (fun _ _ ↦ «conditional_rule.extremally-disconnected-semiregular-implies-zero-dimensional» (X := (Ultrafilter ℕ)))
private theorem factP66CLX6B7AZK : ZeroDimensionalSpace (spEDFQELAQ3GUX) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factGEQMZFXENIYF factHYHUA4U4B753 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem factFZ4ULE3AV5UW : ¬(ExtremallyDisconnected (spEDFQELAQ3GUX)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factYROHH5PF4ZNI («conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem factV5Y74QJTPRFM : ¬(TopologyByExample.FSpace (spEDFQELAQ3GUX)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact6JGW7JXF7SEC («conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factLFTFPBURCFYV : ¬(∃ o : LinearOrder (Ultrafilter ℕ), @OrderTopology (Ultrafilter ℕ) _ o.toPreorder) := by
  have h298 : (∃ o : LinearOrder (Ultrafilter ℕ), @OrderTopology (Ultrafilter ℕ) _ o.toPreorder) → (CompletelyNormalSpace (Ultrafilter ℕ)) := by
    clear * -
    let X : Type _ := Ultrafilter ℕ
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (Ultrafilter ℕ))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (Ultrafilter ℕ))
  have h297 : ¬(∃ o : LinearOrder (Ultrafilter ℕ), @OrderTopology (Ultrafilter ℕ) _ o.toPreorder) := propLogicBTI3WTX5LYSO (CompletelyNormalSpace (Ultrafilter ℕ)) (∃ o : LinearOrder (Ultrafilter ℕ), @OrderTopology (Ultrafilter ℕ) _ o.toPreorder) fact3P76TYV757Q2 h298
  exact h297
private theorem factKI2GCAL67BTD : ¬(∃ o : LinearOrder (spEDFQELAQ3GUX), @OrderTopology (spEDFQELAQ3GUX) _ o.toPreorder) :=
  propLogicWLSQJ2RNPE6Z _ _ _ _ _ Shared00.factD66FVHDWD7OV factXWL4VDCORLLL factLFTFPBURCFYV («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact5TZXO4HW4DPB : TopologyByExample.SequentiallyDiscreteSpace (Ultrafilter ℕ) :=
  propLogicB6XQEAJICZUX _ _ _ fact5VIN3CRV23SN factTDGYNQBOV3Q7 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (Ultrafilter ℕ)))
private theorem factIMYFAHCTBPKR : ¬(TopologyByExample.HasNontrivialConvergentSequence (Ultrafilter ℕ)) :=
  propLogic27A7SAUGIGCQ _ _ fact5TZXO4HW4DPB (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (Ultrafilter ℕ)))
private theorem factM3U4VAA6AGBN : ¬(TopologyByExample.DyadicSpace (Ultrafilter ℕ)) :=
  propLogicVAIWCZCIORJ4 _ _ _ factW26YMEOFYJSX factIMYFAHCTBPKR (fun _ h2 ↦ «conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (Ultrafilter ℕ)) (h2 := h2))
private theorem factO4KRMHQSHTI5 : ¬(TopologyByExample.DyadicSpace (spEDFQELAQ3GUX)) :=
  propLogicEORSNBC7IGRK _ _ _ factM3U4VAA6AGBN («conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem factIEJWWJIQMUIA : ¬(TopologyByExample.EberleinCompactSpace (Ultrafilter ℕ)) :=
  propLogicYBXLQPAK6EFF _ _ _ factWXDV4KW6Z5PY factSIRF2KFWEUER (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (Ultrafilter ℕ)) (h2 := h2))
private theorem factECCP6542A5E6 : ¬(TopologyByExample.EberleinCompactSpace (spEDFQELAQ3GUX)) :=
  propLogicEORSNBC7IGRK _ _ _ factIEJWWJIQMUIA («conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem factGVHZH6UJIWEJ : ¬(TopologyByExample.CorsonCompactSpace (Ultrafilter ℕ)) :=
  propLogicHSOW4744KAQM _ _ fact3M5UMUXYE27A (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (Ultrafilter ℕ)))
private theorem factGXRGRVFGAPHE : ¬(TopologyByExample.CorsonCompactSpace (spEDFQELAQ3GUX)) :=
  propLogicEORSNBC7IGRK _ _ _ factGVHZH6UJIWEJ («conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionHADPVHYQH7B6 : Nonempty (Ultrafilter ℕ) := by
  have h318 : Nonempty (Ultrafilter ℕ) := inferInstance
  exact h318
private theorem factWPPDRJMMW25W : ¬(PreconnectedSpace (spEDFQELAQ3GUX)) :=
  have _h317 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h319 : Nonempty (Ultrafilter ℕ) := conditionHADPVHYQH7B6
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem factH33XKNGBW62S : CompactSpace (spEDFQELAQ3GUX) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factD66FVHDWD7OV factXWL4VDCORLLL («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem factZ4UXZLZH635K : T2Space (spEDFQELAQ3GUX) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factE6LKLEVN3DST factTDGYNQBOV3Q7 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem factYJGVYMYS7DYE : ¬(Countable (Ultrafilter ℕ)) :=
  propLogicBTI3WTX5LYSO _ _ factAIQ727OIR46D (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (Ultrafilter ℕ)))
private theorem factVAETURBQYAYU : ¬(TopologyByExample.ScatteredSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_scatteredSpace
private theorem fact2VQOMMQNYEN7 : TopologyByExample.HasIsolatedPoint (Ultrafilter ℕ) := TopologyByExample.IsolatedMore.stone
private theorem factWX2Q4DAJW42C : ¬(TopologyByExample.CountableHomeomorphismGroup (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.uncountable_homeo
private theorem factWHE5LET4NALF : ¬(Subsingleton (Ultrafilter ℕ)) :=
  propLogicBTI3WTX5LYSO _ _ factWX2Q4DAJW42C (fun _ ↦ «conditional_rule.subsingleton-implies-countable-homeomorphism-group» (X := (Ultrafilter ℕ)))
private theorem factVPRNO4XC4HOR : ¬(PreconnectedSpace (Ultrafilter ℕ)) :=
  propLogicDJLSPIFNL3YJ _ _ _ _ factX2WFOQR5ELSD fact2VQOMMQNYEN7 factWHE5LET4NALF (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (Ultrafilter ℕ)))
private theorem factF3SOICAEKEC7 : ¬(Finite (spAROKZZLLXSTA)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factHVK3HWDK7EEW («conditional_rule.sum-finite» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factD3Z2NSWKWTZZ : ¬(Countable (spAROKZZLLXSTA)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factZVL22WAS2YCP («conditional_rule.sum-countable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factF2765CPNF4VB : Cardinal.mk (spAROKZZLLXSTA) ≤ Cardinal.continuum :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact7VAL5Y3C2AM7 Shared00.factXQT64KS3H5WM («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factGWA4UBMHAXFC : TopologyByExample.WeightAtMostContinuum (spAROKZZLLXSTA) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factY5APFRY7QGDI Shared00.fact26UEWSXVTFQF («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact6IMHTCCBTZ2X : ¬(TopologicalSpace.MetrizableSpace (spAROKZZLLXSTA)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factDFAVH6T74FZ5 («conditional_rule.sum-metrizable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factXGYTKTFNEP7R : ¬(TopologicalSpace.SeparableSpace (spAROKZZLLXSTA)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factBO75LXCZDR3H («conditional_rule.sum-separable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factREPRRYSDMFCF : ¬(∀ S : Set (Set (spAROKZZLLXSTA)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factPNXELAO5WYXN («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factJUN6EEL5VIOM : ¬(FirstCountableTopology (spAROKZZLLXSTA)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factIFPJB2Z3LQLX («conditional_rule.sum-first-countable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factG3JC5SOMWSN6 : FrechetUrysohnSpace (spAROKZZLLXSTA) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factM3CORGA2OYCR Shared00.factHSIALLMPTG4P («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factDVSU424ZPIOM : SequentialSpace (spAROKZZLLXSTA) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factEE6CP5DRI5OQ Shared00.fact3AT6M5Q4NR7G («conditional_rule.sum-sequential» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factUAQCJMO6Q4Z2 : TopologyByExample.CountablyTightSpace (spAROKZZLLXSTA) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact55WWCSHVCDMI Shared00.fact5WT5PUKGMA66 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factW3KQUFVS6Z42 : TopologyByExample.RadialSpace TopologyByExample.BucketHandle.Space :=
  propLogic2ONNXVYZFURY _ _ Shared00.factM3CORGA2OYCR (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.BucketHandle.Space)))
private theorem factYULETKGPSYKH : TopologyByExample.RadialSpace (spAROKZZLLXSTA) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factW3KQUFVS6Z42 Shared00.factYTY6OKMB6ZAX («conditional_rule.sum-radial» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factKOJ37AAEAW2C : SeqCompactSpace (spAROKZZLLXSTA) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact4RZFVR5V2TGZ Shared00.fact5IGXPOMJMYQC («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factRHSSD4WQAVBJ : TopologyByExample.HasNontrivialConvergentSequence (spAROKZZLLXSTA) :=
  propLogicVQRFM6QVM4GF _ _ _ Shared00.factVMIITXTTAOJG («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact3ICJ3FUBIV2F : HereditarilyLindelofSpace TopologyByExample.BucketHandle.Space :=
  propLogicOVQ5B3QYRHE2 _ _ Shared00.factLVPXP7RK2KSF (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-lindelof» (X := (TopologyByExample.BucketHandle.Space)))
private theorem factJPUT75VVKPVG : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.BucketHandle.Space) :=
  propLogic2LID34P6SCUI _ _ fact3ICJ3FUBIV2F (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-hereditarily-lindelof» (X := (TopologyByExample.BucketHandle.Space)))
private theorem factBJNEWU4RI4JH : ¬(TopologyByExample.ContainsBetaNat (spAROKZZLLXSTA)) :=
  propLogicJZ4QQWTL2QRT _ _ _ factJPUT75VVKPVG Shared00.factWQB4N7NTSDOJ («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factTRNVJFSSOVLN : ¬(PerfectlyNormalSpace (spAROKZZLLXSTA)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factYZ4FTDVUEHOR («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factNNBJP5FX7L5G : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BucketHandle.Space :=
  propLogicOVQ5B3QYRHE2 _ _ Shared00.factNRUA6YPAACKN (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (TopologyByExample.BucketHandle.Space)))
private theorem factJRSIKYYVVYV6 : TopologyByExample.HereditarilyParacompactSpace (spAROKZZLLXSTA) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factNNBJP5FX7L5G Shared00.factEOFKXCTBDSBC («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact4XU3Z7UQH4SE : PerfectlyNormalSpace TopologyByExample.BucketHandle.Space :=
  propLogic2ONNXVYZFURY _ _ Shared00.factNRUA6YPAACKN (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact26FNLXSD4TP5 : CompletelyNormalSpace TopologyByExample.BucketHandle.Space :=
  propLogicOVQ5B3QYRHE2 _ _ fact4XU3Z7UQH4SE (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact2KRJZTJRNCXS : CompletelyNormalSpace (spAROKZZLLXSTA) :=
  propLogicEZ2KJRZJYXM4 _ _ _ fact26FNLXSD4TP5 Shared00.fact3XEHBRR3G7V6 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factSVMDP3MMDQEN : ¬(TopologyByExample.HereditarilySeparableSpace (spAROKZZLLXSTA)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factYV3JXZBOPG4Z («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factIXDL4QSV4NJO : ¬(TopologyByExample.ScatteredSpace (spAROKZZLLXSTA)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factRX3DR46FZQPO («conditional_rule.sum-scattered» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factEP7ORLEJ443X : ¬(ZeroDimensionalSpace (spAROKZZLLXSTA)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factUKZ4ZSRKKNH4 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factZ5IV2TCRYSXL : ¬(ExtremallyDisconnected (spAROKZZLLXSTA)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factK62F5IBDMIPC («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factTS2XGYLBGLTB : ¬(TopologyByExample.FSpace (spAROKZZLLXSTA)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact4TO44WBDH47H («conditional_rule.sum-f-space» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factWVK4ASJN7EBJ : ¬(∃ o : LinearOrder (spAROKZZLLXSTA), @OrderTopology (spAROKZZLLXSTA) _ o.toPreorder) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ Shared00.factEBSWG6JQ4BLC Shared00.factUHX3CKDXZGQT Shared00.factRL274OXG3ED2 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact55HQ546QHD47 : ¬(TopologyByExample.DyadicSpace (spAROKZZLLXSTA)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factO7MMJ35N4TRV («conditional_rule.sum-dyadic» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact7DIPL7COUCJR : ¬(TopologyByExample.EberleinCompactSpace (spAROKZZLLXSTA)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factK7PRFQM6XFGO («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact2MHPHXMASETN : TopologyByExample.EberleinCompactSpace TopologyByExample.BucketHandle.Space :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.factEBSWG6JQ4BLC Shared00.factNRUA6YPAACKN (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-eberlein-compact» (X := (TopologyByExample.BucketHandle.Space)))
private theorem factQLMTQPSX633G : TopologyByExample.CorsonCompactSpace TopologyByExample.BucketHandle.Space :=
  propLogicOVQ5B3QYRHE2 _ _ fact2MHPHXMASETN (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.BucketHandle.Space)))
private theorem factHOL7NMJFOVJE : TopologyByExample.CorsonCompactSpace (spAROKZZLLXSTA) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factQLMTQPSX633G Shared00.factM33S2KCVV6J3 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition5KWHXTKJR46D : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := by
  have h403 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  exact h403
private theorem factWNVIUDBTMR5J : ¬(PreconnectedSpace (spAROKZZLLXSTA)) :=
  have _h402 : Nonempty TopologyByExample.BucketHandle.Space := conditionYRPAVMEHOXME
  have _h404 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition5KWHXTKJR46D
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact3CSR5FV5XDR7 : CompactSpace (spAROKZZLLXSTA) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factEBSWG6JQ4BLC Shared00.factUHX3CKDXZGQT («conditional_rule.sum-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factWZSBSLBLWDX3 : T2Space (spAROKZZLLXSTA) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact43CIMYUXFNVP Shared00.fact35TTTOQQ5CBK («conditional_rule.sum-t2» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factOJKTRYLXLUJC : ¬(Finite (spZSSQDJYQB7SS)) :=
  have _h411 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h412 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition5KWHXTKJR46D
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factZIAOTL3BEJVR («conditional_rule.product-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factPSY4TND7BLMB : ¬(Countable (spZSSQDJYQB7SS)) :=
  have _h415 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h416 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition5KWHXTKJR46D
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factI4CIH7HY653J («conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factIYRJKHCRVZUN : Cardinal.mk (spZSSQDJYQB7SS) ≤ Cardinal.continuum :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factZAWA42PZE7XQ Shared00.factXQT64KS3H5WM (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) (h1 := h1) (h2 := h2))
private theorem factSYYCEBLNPFOZ : TopologyByExample.WeightAtMostContinuum (spZSSQDJYQB7SS) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.fact4QQPIY6UIRTA Shared00.fact26UEWSXVTFQF (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factLRRNKXJZWIWQ : ¬(TopologicalSpace.MetrizableSpace (spZSSQDJYQB7SS)) :=
  have _h423 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h424 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition5KWHXTKJR46D
  propLogicEORSNBC7IGRK _ _ _ Shared00.factDFAVH6T74FZ5 («conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factYQNIKRD2AM5P : ¬(TopologicalSpace.SeparableSpace (spZSSQDJYQB7SS)) :=
  have _h427 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicFMFBO3QBI4TO _ _ Shared00.factBO75LXCZDR3H («conditional_rule.product-separable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factLRTDUQKXKFEK : ¬(∀ S : Set (Set (spZSSQDJYQB7SS)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h430 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicFMFBO3QBI4TO _ _ Shared00.factPNXELAO5WYXN («conditional_rule.product-countable-chain-condition-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factFNZ2EGJA6UR6 : ¬(FirstCountableTopology (spZSSQDJYQB7SS)) :=
  have _h433 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicFMFBO3QBI4TO _ _ Shared00.factIFPJB2Z3LQLX («conditional_rule.product-first-countable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factHRTVXKA3AJGW : TopologyByExample.EberleinCompactSpace Bool :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.factDQORMFDCDOSA Shared00.factGV3FNNNYAAQM (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-eberlein-compact» (X := (Bool)))
private theorem factHIU4YM3B2XH2 : TopologyByExample.CorsonCompactSpace Bool :=
  propLogicOVQ5B3QYRHE2 _ _ factHRTVXKA3AJGW (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (Bool)))
private theorem fact4JYKWYJPG7LA : TopologyByExample.CorsonCompactSpace (ℕ → Bool) :=
  propLogic2ONNXVYZFURY _ _ factHIU4YM3B2XH2 (fun _ ↦ «conditional_rule.countable-power-corson-compact» (X := (Bool)))
private theorem fact4WGLM4AQHLYA : TopologyByExample.CorsonCompactSpace (spZSSQDJYQB7SS) :=
  propLogicZ5QG5UVBVFQI _ _ _ fact4JYKWYJPG7LA Shared00.factM33S2KCVV6J3 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact3LOOIILGKHCK : FrechetUrysohnSpace (spZSSQDJYQB7SS) :=
  propLogic2ONNXVYZFURY _ _ fact4WGLM4AQHLYA (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (spZSSQDJYQB7SS)))
private theorem fact2WEDZGNDM4G5 : SequentialSpace (spZSSQDJYQB7SS) :=
  propLogic4QIHXSWCWTCT _ _ _ _ _ _ _ _ _ Shared00.factD66FVHDWD7OV Shared00.factE6LKLEVN3DST Shared00.factRNSTAMWE3J3H Shared00.fact3AT6M5Q4NR7G («conditional_rule.product-sequential-compact-t2-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factSVLQRFYH7SSD : TopologyByExample.CountablyTightSpace (spZSSQDJYQB7SS) :=
  propLogicRRGHMM7ITHWL _ _ _ _ _ _ _ Shared00.factD66FVHDWD7OV Shared00.factE6LKLEVN3DST Shared00.factUUCO5DOJGJFC Shared00.fact5WT5PUKGMA66 («conditional_rule.product-countable-tightness-compact-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factJBK7FLGKPW36 : TopologyByExample.RadialSpace (spZSSQDJYQB7SS) :=
  propLogic2ONNXVYZFURY _ _ fact3LOOIILGKHCK (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (spZSSQDJYQB7SS)))
private theorem factQ2CKXQ6SV47E : SeqCompactSpace (spZSSQDJYQB7SS) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factFMHGCWFU3HG5 Shared00.fact5IGXPOMJMYQC (fun _ _ ↦ «conditional_rule.product-sequentially-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact4AOWRAJ3RIJD : TopologyByExample.HasNontrivialConvergentSequence (spZSSQDJYQB7SS) :=
  have _h454 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h455 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition5KWHXTKJR46D
  propLogic6MSAPPXFRMD7 _ _ _ Shared00.factGPIYWK2LOKOY («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact3BDPWQCFMIVO : ¬(TopologyByExample.ContainsBetaNat (spZSSQDJYQB7SS)) :=
  propLogic2LID34P6SCUI _ _ factSVLQRFYH7SSD (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (spZSSQDJYQB7SS)))
private theorem fact5UUMKLBQ2JOG : ¬(PerfectlyNormalSpace (spZSSQDJYQB7SS)) :=
  have _h460 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicFMFBO3QBI4TO _ _ Shared00.factYZ4FTDVUEHOR («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factF4KAOLFKC7NG : T2Space (spZSSQDJYQB7SS) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factE6LKLEVN3DST Shared00.fact35TTTOQQ5CBK (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factP5WFFLJMNXQU : ¬(CompletelyNormalSpace (spZSSQDJYQB7SS)) :=
  propLogicQVZ43UGTFQBG _ _ _ _ _ _ _ _ _ Shared00.factYZ4FTDVUEHOR Shared00.fact5GLI347YJ3VN Shared00.factRNSTAMWE3J3H Shared00.factM6MNJHGZ2VKI («conditional_rule.product-first-countable-not-completely-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factOUN5WAXPP6CA : ¬(TopologyByExample.HereditarilyParacompactSpace (spZSSQDJYQB7SS)) :=
  propLogic4UB2S7LKD7V7 _ _ _ factF4KAOLFKC7NG factP5WFFLJMNXQU (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (spZSSQDJYQB7SS)))
private theorem fact45MPQK47OWHV : ¬(TopologyByExample.HereditarilySeparableSpace (spZSSQDJYQB7SS)) :=
  have _h469 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h470 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition5KWHXTKJR46D
  propLogicYVBQRYXDBRBZ _ _ _ Shared00.factYV3JXZBOPG4Z («conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factJLIETG6JSYDH : ¬(TopologyByExample.ScatteredSpace (spZSSQDJYQB7SS)) :=
  have _h473 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h474 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition5KWHXTKJR46D
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factNNXT7O6VL4F6 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factP3RWKBHYMBZ2 : ZeroDimensionalSpace (spZSSQDJYQB7SS) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factGEQMZFXENIYF Shared00.factXUEG7OMK5XSB (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact7D3VKWPTKQZE : ¬(ExtremallyDisconnected (spZSSQDJYQB7SS)) :=
  have _h479 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition5KWHXTKJR46D
  propLogicFMFBO3QBI4TO _ _ Shared00.factYROHH5PF4ZNI («conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact545NGAZC2BXP : ¬(TopologyByExample.FSpace (spZSSQDJYQB7SS)) :=
  have _h482 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h483 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition5KWHXTKJR46D
  propLogicAQEP42RROULG _ _ _ Shared00.fact6JGW7JXF7SEC («conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factRIEYG2E2ZHB6 : ¬(∃ o : LinearOrder (spZSSQDJYQB7SS), @OrderTopology (spZSSQDJYQB7SS) _ o.toPreorder) :=
  have _h486 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h487 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition5KWHXTKJR46D
  propLogicR6F25WCI4NXW _ _ _ _ _ Shared00.factUHX3CKDXZGQT Shared00.factULD36UL2A3DN («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact55HKCYWNDGS2 : ¬(TopologyByExample.DyadicSpace (spZSSQDJYQB7SS)) :=
  have _h490 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h491 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition5KWHXTKJR46D
  propLogicEORSNBC7IGRK _ _ _ Shared00.factO7MMJ35N4TRV («conditional_rule.product-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact5XDF5BPBQ6OA : ¬(TopologyByExample.EberleinCompactSpace (spZSSQDJYQB7SS)) :=
  have _h494 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h495 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition5KWHXTKJR46D
  propLogicEORSNBC7IGRK _ _ _ Shared00.factK7PRFQM6XFGO («conditional_rule.product-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factBBB7KTF4EWDZ : ¬(PreconnectedSpace (spZSSQDJYQB7SS)) :=
  have _h498 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h499 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition5KWHXTKJR46D
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factR65YE3TFKFCS («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factEEIGR4TNJ4GM : CompactSpace (spZSSQDJYQB7SS) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factD66FVHDWD7OV Shared00.factUHX3CKDXZGQT (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factIFD54UPLY4ZX : TopologicalSpace.MetrizableSpace (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ Shared00.factGV3FNNNYAAQM («conditional_rule.countable-power-metrizable» (X := (Bool)))
private theorem factSEXNYPKEYQX6 : PerfectlyNormalSpace (ℕ → Bool) :=
  propLogic2ONNXVYZFURY _ _ factIFD54UPLY4ZX (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → Bool)))
private theorem factX2VNRG3JJ6VV : TopologyByExample.HereditarilyParacompactSpace (ℕ → Bool) :=
  propLogicOVQ5B3QYRHE2 _ _ factIFD54UPLY4ZX (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (ℕ → Bool)))
private theorem factK6MVQF54VKPT : TopologyByExample.HereditarilySeparableSpace (ℕ → Bool) :=
  propLogicOVQ5B3QYRHE2 _ _ Shared00.factBT7MKTLRPNFQ (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (ℕ → Bool)))
private theorem factDCUJ4DFITFDL : TopologyByExample.DyadicSpace Bool :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.factDQORMFDCDOSA Shared00.factGV3FNNNYAAQM (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (Bool)))
private theorem factBNRCMKRLPAQR : TopologyByExample.DyadicSpace (ℕ → Bool) :=
  propLogic2ONNXVYZFURY _ _ factDCUJ4DFITFDL (fun _ ↦ «conditional_rule.countable-power-dyadic» (X := (Bool)))
private theorem factZAKMKN2Y7EEF : TopologyByExample.EberleinCompactSpace (ℕ → Bool) :=
  propLogic2ONNXVYZFURY _ _ factHRTVXKA3AJGW (fun _ ↦ «conditional_rule.countable-power-eberlein-compact» (X := (Bool)))
private theorem factPKASFH5B7AI6 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.ClosedLongRayCPlus.Space) := TopologyByExample.ClosedLongRayCPlus.not_finitelyManyOrbits
private theorem factY4HCZFOHXYQK : ¬(Finite TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogicHSOW4744KAQM _ _ factPKASFH5B7AI6 (fun _ ↦ «conditional_rule.finite-implies-finitely-many-orbits» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem factTKVB3474KBWV : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.ClosedLongRayCPlus.Space) := TopologyByExample.Theorems.MediumCluster9MainClosures.closedLongRayCPlus_not_hasCountableDispersionSet
private theorem fact6E63X3ABQPTG : ¬(Countable TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogicHSOW4744KAQM _ _ factTKVB3474KBWV (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem factCOY2NTGCIADA : ¬(TopologyByExample.Cardinals.density TopologyByExample.ClosedLongRayCPlus.Space ≤ Cardinal.continuum) := not_le_of_gt ((Order.lt_succ _).trans_le (TopologyByExample.Cardinals.Standard.cellularity_closedLongRayCPlus.trans (TopologyByExample.Cardinals.cellularity_le_density _)))
private theorem factKCYJAGOPQI73 : ¬(Cardinal.mk TopologyByExample.ClosedLongRayCPlus.Space ≤ Cardinal.continuum) :=
  propLogicHSOW4744KAQM _ _ factCOY2NTGCIADA (fun h1 ↦ «conditional_rule.cardinality-at-most-c-implies-density-at-most-c» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (h1 := h1))
private theorem fact3Y7PQ3APGHIZ : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedLongRayCPlus.Space) := TopologyByExample.ClosedLongRayCPlus.not_weightAtMostContinuum
private theorem factLWAHEOZ75I4E : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.ClosedLongRayCPlus.Space) := mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Order.lt_succ _)) TopologyByExample.Cardinals.Standard.piCharacter_closedLongRayCPlus))
private theorem factGUCELZQ3RZ4J : ¬(FirstCountableTopology TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogicBTI3WTX5LYSO _ _ factLWAHEOZ75I4E (fun _ ↦ «conditional_rule.first-countable-implies-countable-pi-character» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem factR3BR55YTQOVW : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogicBTI3WTX5LYSO _ _ factGUCELZQ3RZ4J (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact4VMZBQTJMCFK : ¬(∀ S : Set (Set TopologyByExample.ClosedLongRayCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := mt TopologyByExample.Cardinals.cellularity_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Order.lt_succ _)) TopologyByExample.Cardinals.Standard.cellularity_closedLongRayCPlus))
private theorem factL6RG7MVZDKEY : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogicBTI3WTX5LYSO _ _ fact4VMZBQTJMCFK (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem factANHIO4VYNOT6 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ClosedLongRayCPlus.Space) := TopologyByExample.ClosedLongRayCPlus.not_countablyTightSpace
private theorem factG4UPEQ2GYYIP : ¬(SequentialSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogicBTI3WTX5LYSO _ _ factANHIO4VYNOT6 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact5KWJTVXXWSK2 : ¬(FrechetUrysohnSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogicHSOW4744KAQM _ _ factG4UPEQ2GYYIP (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact3GVUONQSED34 : ∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder := TopologyByExample.ClosedLongRayCPlus.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factNOKLBTJUD2ZA : TopologyByExample.RadialSpace TopologyByExample.ClosedLongRayCPlus.Space := by
  first
  | infer_instance
  |
    have h534 : (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) → (TopologyByExample.RadialSpace TopologyByExample.ClosedLongRayCPlus.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.ClosedLongRayCPlus.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace TopologyByExample.ClosedLongRayCPlus.Space)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace TopologyByExample.ClosedLongRayCPlus.Space)
    have h533 : TopologyByExample.RadialSpace TopologyByExample.ClosedLongRayCPlus.Space := propLogic2ONNXVYZFURY (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) (TopologyByExample.RadialSpace TopologyByExample.ClosedLongRayCPlus.Space) fact3GVUONQSED34 h534
    exact h533
private theorem factTBILCVGP7LOL : CompactSpace TopologyByExample.ClosedLongRayCPlus.Space := TopologyByExample.ClosedLongRayCPlus.compactSpace
private theorem factWBPGF3F2TAOK : SeqCompactSpace TopologyByExample.ClosedLongRayCPlus.Space :=
  propLogicVXPYTCAQVOBL _ _ _ factTBILCVGP7LOL factNOKLBTJUD2ZA (fun _ _ ↦ «conditional_rule.compact-radial-implies-sequentially-compact» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem factPUZFILWKOTLB : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ClosedLongRayCPlus.Space := TopologyByExample.ClosedLongRayCPlus.hasNontrivialConvergentSequence
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factTDWLKLGVGP6J : CompletelyNormalSpace TopologyByExample.ClosedLongRayCPlus.Space := by
  first
  | infer_instance
  |
    have h539 : (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.ClosedLongRayCPlus.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.ClosedLongRayCPlus.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.ClosedLongRayCPlus.Space)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.ClosedLongRayCPlus.Space)
    have h538 : CompletelyNormalSpace TopologyByExample.ClosedLongRayCPlus.Space := propLogicOVQ5B3QYRHE2 (CompletelyNormalSpace TopologyByExample.ClosedLongRayCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) fact3GVUONQSED34 h539
    exact h538
private theorem factOSRZQL2KGSGS : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogicMWKKQGY7A2YT _ _ factTDWLKLGVGP6J (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem factSSBZM2RGIOW7 : CountablyCompactSpace TopologyByExample.ClosedLongRayCPlus.Space :=
  propLogic2ONNXVYZFURY _ _ factTBILCVGP7LOL (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem factAOAEMH6V6CFZ : ¬(PerfectlyNormalSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic35ABAMOZBBM3 _ _ _ factSSBZM2RGIOW7 factGUCELZQ3RZ4J (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factGBKU2M3HVXIG : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedLongRayCPlus.Space) := by
  have h546 : (CompactSpace TopologyByExample.ClosedLongRayCPlus.Space) → (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedLongRayCPlus.Space) → (FirstCountableTopology TopologyByExample.ClosedLongRayCPlus.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedLongRayCPlus.Space
    intro h1 h2 h3
    let : CompactSpace TopologyByExample.ClosedLongRayCPlus.Space := h1
    let : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedLongRayCPlus.Space := h3
    first
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := h2) : FirstCountableTopology TopologyByExample.ClosedLongRayCPlus.Space)
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : FirstCountableTopology TopologyByExample.ClosedLongRayCPlus.Space)
  have h545 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedLongRayCPlus.Space) := propLogicJ54KLJ3CLPXU (CompactSpace TopologyByExample.ClosedLongRayCPlus.Space) (FirstCountableTopology TopologyByExample.ClosedLongRayCPlus.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedLongRayCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) factTBILCVGP7LOL fact3GVUONQSED34 factGUCELZQ3RZ4J h546
  exact h545
private theorem factIJU7GGBYFRHQ : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogicBTI3WTX5LYSO _ _ factANHIO4VYNOT6 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem factW6X6FWD3AAI6 : T2Space TopologyByExample.ClosedLongRayCPlus.Space := TopologyByExample.ClosedLongRayCPlus.t2Space
private theorem factUMO6JJUUSF73 : T1Space TopologyByExample.ClosedLongRayCPlus.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factW6X6FWD3AAI6 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem factSE4XMOP3YACR : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) := TopologyByExample.Theorems.MediumCluster9MainClosures.closedLongRayCPlus_not_totallyPathDisconnectedSpace
private theorem factWHU6UD6Z7LXA : ¬(TotallyDisconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogicHSOW4744KAQM _ _ factSE4XMOP3YACR (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem factQG3WRGQUQINO : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogicPO62FX7M2V75 _ _ _ factUMO6JJUUSF73 factWHU6UD6Z7LXA (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem factRSR6YVTF5JVO : PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space := TopologyByExample.ClosedLongRayCPlus.preconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact6GQD7NZDYZ24 : LocallyConnectedSpace TopologyByExample.ClosedLongRayCPlus.Space := by
  first
  | infer_instance
  |
    have h557 : (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) → (PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) → (LocallyConnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.ClosedLongRayCPlus.Space
      intro h1 h2
      let : PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space := h2
      first
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.ClosedLongRayCPlus.Space)
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.ClosedLongRayCPlus.Space)
    have h556 : LocallyConnectedSpace TopologyByExample.ClosedLongRayCPlus.Space := propLogicIRMZMUXRMMDI (PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) fact3GVUONQSED34 factRSR6YVTF5JVO h557
    exact h556
private theorem factHQMZBAG5LFJA : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) := TopologyByExample.Theorems.MediumCluster9MainClosures.closedLongRayCPlus_not_pathPreconnectedSpace
private theorem factJX5GVGO6QP7Y : ¬(LocallyPathConnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogicZZGHTQPGM6GV _ _ _ factRSR6YVTF5JVO factHQMZBAG5LFJA (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem factG7UCXNTT5Z4F : ¬(ZeroDimensionalSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic35ABAMOZBBM3 _ _ _ fact6GQD7NZDYZ24 factJX5GVGO6QP7Y (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem factMJ4E45W54PVU : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogicHSOW4744KAQM _ _ factSE4XMOP3YACR (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact4ZEPARK7UXLI : ¬(ExtremallyDisconnected TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factW6X6FWD3AAI6 factMJ4E45W54PVU (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem factER46OOMIGX7K : TopologyByExample.CompactTests.KOmega false TopologyByExample.ClosedLongRayCPlus.Space :=
  propLogic2ONNXVYZFURY _ _ factTBILCVGP7LOL (fun _ ↦ «conditional_rule.compact-implies-k-omega-1-space» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem factHT2VLD576EBQ : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.ClosedLongRayCPlus.Space :=
  propLogicNA4FZDH3CX7X _ _ _ factER46OOMIGX7K factW6X6FWD3AAI6 (fun h1 _ ↦ «conditional_rule.k-omega-1-space-t2-implies-functionally-hausdorff» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (h1 := h1))
private theorem factQA7OAYDURKFV : ¬(TopologyByExample.FSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogicNXLAYIACK4BU _ _ _ factHT2VLD576EBQ factMJ4E45W54PVU (fun _ _ ↦ «conditional_rule.functionally-hausdorff-f-space-implies-sequentially-discrete» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem factGHSW5ZKEQW3D : ¬(TopologyByExample.DyadicSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogicBTI3WTX5LYSO _ _ fact4VMZBQTJMCFK (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factQXKH7U737264 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedLongRayCPlus.Space) := by
  have h575 : (TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedLongRayCPlus.Space) → (PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) → (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) → (TopologicalSpace.SeparableSpace TopologyByExample.ClosedLongRayCPlus.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedLongRayCPlus.Space
    intro h1 h2 h3
    let : TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedLongRayCPlus.Space := h1
    let : PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space := h2
    first
    | exact («conditional_rule.corson-compact-connected-linearly-orderable-implies-separable» (X := X) (h3 := h3) : TopologicalSpace.SeparableSpace TopologyByExample.ClosedLongRayCPlus.Space)
    | exact («conditional_rule.corson-compact-connected-linearly-orderable-implies-separable» (X := X) (h3 := ⟨inferInstance, h3.choose_spec⟩) : TopologicalSpace.SeparableSpace TopologyByExample.ClosedLongRayCPlus.Space)
  have h574 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedLongRayCPlus.Space) := propLogicEUIY6RMWKTJ3 (PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) (TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedLongRayCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) (TopologicalSpace.SeparableSpace TopologyByExample.ClosedLongRayCPlus.Space) factRSR6YVTF5JVO fact3GVUONQSED34 factL6RG7MVZDKEY h575
  exact h574
private theorem fact3QOXZS4AVNA5 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogicBTI3WTX5LYSO _ _ factQXKH7U737264 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem factKMF4BKW6AT5M : ¬(TopologicalSpace.SeparableSpace TopologyByExample.TychonoffCubeTwoToC.Space) := mt TopologyByExample.Cardinals.density_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one TopologyByExample.Cardinals.Standard.aleph_one_le_logPower) TopologyByExample.Cardinals.Standard.tychonoffCubePower_density.ge))
private theorem factSDIJOW7YZBIM : ¬(SecondCountableTopology TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogicHSOW4744KAQM _ _ factKMF4BKW6AT5M (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact3XPTY27NBSON : ¬(Finite TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogicHSOW4744KAQM _ _ factSDIJOW7YZBIM (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem factXYKJMWWBAHFV : ¬(Countable TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogicHSOW4744KAQM _ _ factKMF4BKW6AT5M (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem factTH2YQIXBUM7I : ¬(Cardinal.mk TopologyByExample.TychonoffCubeTwoToC.Space ≤ 2 ^ Cardinal.continuum) := TopologyByExample.MediumCluster5MainClosures.TychonoffCubeTwoToCClosures.not_mk_le_two_pow_continuum
private theorem fact6OMF5LGSE3X2 : ¬(Cardinal.mk TopologyByExample.TychonoffCubeTwoToC.Space ≤ Cardinal.continuum) :=
  propLogicBTI3WTX5LYSO _ _ factTH2YQIXBUM7I (fun h1 ↦ «conditional_rule.cardinality-at-most-c-implies-cardinality-at-most-2-to-c» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) (h1 := h1))
private theorem factJYFZ5QQ2QEC6 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.TychonoffCubeTwoToC.Space) := TopologyByExample.TychonoffCubeTwoToC.not_weightAtMostContinuum
private theorem factE7E4EQL3V37S : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.TychonoffCubeTwoToC.Space) := mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor _)) TopologyByExample.Cardinals.Standard.tychonoffCubePower_piCharacter))
private theorem factZ2ZQ3UJ4AQP5 : ¬(FirstCountableTopology TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogicBTI3WTX5LYSO _ _ factE7E4EQL3V37S (fun _ ↦ «conditional_rule.first-countable-implies-countable-pi-character» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem factGMBDJPX2MY5M : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogicBTI3WTX5LYSO _ _ factZ2ZQ3UJ4AQP5 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem factGNAZ4AYSVGRJ : TopologyByExample.DyadicSpace TopologyByExample.TychonoffCubeTwoToC.Space := TopologyByExample.TychonoffCubeTwoToC.dyadicSpace
private theorem factDYSK3DOFBFFP : ∀ S : Set (Set TopologyByExample.TychonoffCubeTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogicOVQ5B3QYRHE2 _ _ factGNAZ4AYSVGRJ (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem factGAYT6DFAFD46 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.TychonoffCubeTwoToC.Space) := mt TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor _)) TopologyByExample.Cardinals.Standard.tychonoffCubePower_tightness))
private theorem factSSSWXN3X3QSO : ¬(SequentialSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogicBTI3WTX5LYSO _ _ factGAYT6DFAFD46 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem factYCQVFESQPBLC : ¬(FrechetUrysohnSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogicHSOW4744KAQM _ _ factSSSWXN3X3QSO (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem factM22KPRKFZW2H : TopologyByExample.ContainsBetaNat TopologyByExample.TychonoffCubeTwoToC.Space := TopologyByExample.TychonoffCubeTwoToC.containsBetaNat
private theorem factFW4SZU7A7XLT : ¬(TopologyByExample.RadialSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic5WFBFOOQH3TN _ _ factM22KPRKFZW2H (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-radial» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem factUMRKPCWRKAAP : T2Space TopologyByExample.TychonoffCubeTwoToC.Space :=
  propLogic2ONNXVYZFURY _ _ factGNAZ4AYSVGRJ (fun _ ↦ «conditional_rule.dyadic-implies-t2» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem factIACMIUOZ7AWN : ¬(SeqCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogicAMRZNMI74BUA _ _ _ factM22KPRKFZW2H factUMRKPCWRKAAP (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem factPS3DGZUNA2TL : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.TychonoffCubeTwoToC.Space := TopologyByExample.MediumCluster5MainClosures.TychonoffCubeTwoToCClosures.locallyInjectivelyPathConnectedSpace
private theorem factO3LL5HTGAIW4 : TopologyByExample.Cardinals.density TopologyByExample.TychonoffCubeTwoToC.Space ≤ Cardinal.continuum := TopologyByExample.Cardinals.Standard.tychonoffCubePower_density.le.trans (TopologyByExample.Cardinals.Standard.logPower_le_continuum)
private theorem factO43VIQZBJBVP : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogicPO62FX7M2V75 _ _ _ factO3LL5HTGAIW4 factJYFZ5QQ2QEC6 (fun _ h2 ↦ «conditional_rule.completely-metrizable-density-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) (h2 := h2))
private theorem fact2DYRS6YJD7LD : ¬(DiscreteTopology TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogicBTI3WTX5LYSO _ _ factO43VIQZBJBVP (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem factEDQJC634KDUY : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.TychonoffCubeTwoToC.Space :=
  propLogicX473YDSLEZCU _ _ _ factPS3DGZUNA2TL fact2DYRS6YJD7LD (fun _ h2 ↦ «conditional_rule.locally-arc-connected-not-has-nontrivial-convergent-sequence-implies-discrete» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) (h2 := h2))
private theorem factGQZ2J5IKEMNQ : ¬(CompletelyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic27A7SAUGIGCQ _ _ factM22KPRKFZW2H (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem factSLXMQDPVD6UN : ¬(PerfectlyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogicBTI3WTX5LYSO _ _ factGQZ2J5IKEMNQ (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem factNTAKQKW75GAJ : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic5WFBFOOQH3TN _ _ factM22KPRKFZW2H (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-hereditarily-paracompact» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact5S234HXL2CGX : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogicHSOW4744KAQM _ _ factKMF4BKW6AT5M (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem factBAI6EVZQHTP7 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic5WFBFOOQH3TN _ _ factM22KPRKFZW2H (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-scattered» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem factCM32EU4KAQBZ : LocallyPathConnectedSpace TopologyByExample.TychonoffCubeTwoToC.Space :=
  propLogic2ONNXVYZFURY _ _ factPS3DGZUNA2TL (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact2CC4LGWO5EEU : LocallyConnectedSpace TopologyByExample.TychonoffCubeTwoToC.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factCM32EU4KAQBZ (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem factCF7Q3OTRQ33H : ¬(ZeroDimensionalSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic35ABAMOZBBM3 _ _ _ fact2CC4LGWO5EEU factSLXMQDPVD6UN (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact56HWHUPTSEJV : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.TychonoffCubeTwoToC.Space) := TopologyByExample.MediumCluster5MainClosures.TychonoffCubeTwoToCClosures.not_hasCountableDispersionSet
private theorem fact3MLPSF36MV72 : ¬(TotallyDisconnectedSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogicBTI3WTX5LYSO _ _ fact56HWHUPTSEJV (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem factMKMIDCS3GDB5 : ¬(TotallySeparatedSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogicBTI3WTX5LYSO _ _ fact3MLPSF36MV72 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem factQ36QE6V6LCHL : ¬(ExtremallyDisconnected TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogicPO62FX7M2V75 _ _ _ factUMRKPCWRKAAP factMKMIDCS3GDB5 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem factG2AROJNGUBQI : CompactSpace TopologyByExample.TychonoffCubeTwoToC.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factGNAZ4AYSVGRJ (fun _ ↦ «conditional_rule.dyadic-implies-compact» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact66GSY73OU4XY : TopologyByExample.CompactTests.KOmega false TopologyByExample.TychonoffCubeTwoToC.Space :=
  propLogic2ONNXVYZFURY _ _ factG2AROJNGUBQI (fun _ ↦ «conditional_rule.compact-implies-k-omega-1-space» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem factWFMPIPY7B4RW : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.TychonoffCubeTwoToC.Space :=
  propLogicNA4FZDH3CX7X _ _ _ fact66GSY73OU4XY factUMRKPCWRKAAP (fun h1 _ ↦ «conditional_rule.k-omega-1-space-t2-implies-functionally-hausdorff» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) (h1 := h1))
private theorem factVNQDGFOG7LKZ : TopologyByExample.LocalHomotopy.OpenPathComponents (TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic2ONNXVYZFURY _ _ factCM32EU4KAQBZ (fun _ ↦ «conditional_rule.locally-path-connected-implies-open-path-components» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem factHLZF7TLPCWB7 : ¬(TopologyByExample.Develop.Developable TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogicHSOW4744KAQM _ _ factZ2ZQ3UJ4AQP5 (fun _ ↦ «conditional_rule.developable-implies-first-countable» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem factKJOYL5YA4NNP : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogicHXGCY2TARWSJ _ _ _ factVNQDGFOG7LKZ factHLZF7TLPCWB7 (fun h1 _ ↦ «conditional_rule.open-path-components-sequentially-discrete-implies-developable» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) (h1 := h1))
private theorem fact2VP2SN4JJQBU : ¬(TopologyByExample.FSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogicNXLAYIACK4BU _ _ _ factWFMPIPY7B4RW factKJOYL5YA4NNP (fun _ _ ↦ «conditional_rule.functionally-hausdorff-f-space-implies-sequentially-discrete» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factJAXDVGOZXOGB : ¬(∃ o : LinearOrder TopologyByExample.TychonoffCubeTwoToC.Space, @OrderTopology TopologyByExample.TychonoffCubeTwoToC.Space _ o.toPreorder) := by
  have h644 : (∃ o : LinearOrder TopologyByExample.TychonoffCubeTwoToC.Space, @OrderTopology TopologyByExample.TychonoffCubeTwoToC.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.TychonoffCubeTwoToC.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space)
  have h643 : ¬(∃ o : LinearOrder TopologyByExample.TychonoffCubeTwoToC.Space, @OrderTopology TopologyByExample.TychonoffCubeTwoToC.Space _ o.toPreorder) := propLogicBTI3WTX5LYSO (CompletelyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space) (∃ o : LinearOrder TopologyByExample.TychonoffCubeTwoToC.Space, @OrderTopology TopologyByExample.TychonoffCubeTwoToC.Space _ o.toPreorder) factGQZ2J5IKEMNQ h644
  exact h643
private theorem factZDUW6LVVIV7P : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogicYBXLQPAK6EFF _ _ _ factDYSK3DOFBFFP factGMBDJPX2MY5M (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) (h2 := h2))
private theorem fact7EU6QDU2YEJC : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogicHSOW4744KAQM _ _ factYCQVFESQPBLC (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact36LKRBSXEOFM : PreconnectedSpace TopologyByExample.TychonoffCubeTwoToC.Space := TopologyByExample.TychonoffCubeTwoToC.preconnectedSpace
private theorem factBNMSINCFPVOU : ¬(SecondCountableTopology (spF5DFJE77BT4U)) :=
  propLogicAHLBXSEGHYIE _ _ Shared00.factJFNVS63RNPON («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factWEO2UP6TJL5Q : ¬(Finite (spF5DFJE77BT4U)) :=
  propLogicHSOW4744KAQM _ _ factBNMSINCFPVOU (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (spF5DFJE77BT4U)))
private theorem factD2ETACNGT3OC : ¬(TopologicalSpace.SeparableSpace (spF5DFJE77BT4U)) :=
  propLogicNKU4AAMQSKQG _ _ Shared00.factBO75LXCZDR3H («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact7JOY77SCFIWW : ¬(Countable (spF5DFJE77BT4U)) :=
  propLogicHSOW4744KAQM _ _ factD2ETACNGT3OC (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (spF5DFJE77BT4U)))
private theorem factH5KGVNRXI5SB : Cardinal.mk (spF5DFJE77BT4U) ≤ Cardinal.continuum :=
  propLogic4PMWLDHUWOJX _ _ Shared00.factXQT64KS3H5WM («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factFFB7MMJRNRWA : TopologyByExample.WeightAtMostContinuum (spF5DFJE77BT4U) :=
  propLogic4PMWLDHUWOJX _ _ Shared00.fact26UEWSXVTFQF («conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact425RO3FCPFNW : ¬(TopologicalSpace.MetrizableSpace (spF5DFJE77BT4U)) :=
  propLogicAHLBXSEGHYIE _ _ Shared00.factDFAVH6T74FZ5 («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact3JHGGX4JYQBQ : ¬(∀ S : Set (Set (spF5DFJE77BT4U)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogicNKU4AAMQSKQG _ _ Shared00.factPNXELAO5WYXN («conditional_rule.uniform-cone-countable-chain-condition» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factMNIYP24CMYJ4 : ¬(FirstCountableTopology (spF5DFJE77BT4U)) :=
  propLogicNKU4AAMQSKQG _ _ Shared00.factIFPJB2Z3LQLX («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact2RYF3X4S2F3B : TopologyByExample.CorsonCompactSpace (spF5DFJE77BT4U) :=
  propLogic4PMWLDHUWOJX _ _ Shared00.factM33S2KCVV6J3 («conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factN2XNXK6PHKC4 : FrechetUrysohnSpace (spF5DFJE77BT4U) :=
  propLogic2ONNXVYZFURY _ _ fact2RYF3X4S2F3B (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (spF5DFJE77BT4U)))
private theorem factQWGWAELQ3YIL : SequentialSpace (spF5DFJE77BT4U) :=
  propLogic4PMWLDHUWOJX _ _ Shared00.fact3AT6M5Q4NR7G («conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact37NWLKUSDNOX : TopologyByExample.CountablyTightSpace (spF5DFJE77BT4U) :=
  propLogicKLL6N4T3N4IC _ _ _ _ Shared00.factUHX3CKDXZGQT Shared00.fact35TTTOQQ5CBK Shared00.fact5WT5PUKGMA66 («conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factAU4655RR422M : TopologyByExample.RadialSpace (spF5DFJE77BT4U) :=
  propLogic2ONNXVYZFURY _ _ factN2XNXK6PHKC4 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (spF5DFJE77BT4U)))
private theorem factZDJ6MUXIJI6D : SeqCompactSpace (spF5DFJE77BT4U) :=
  propLogic4PMWLDHUWOJX _ _ Shared00.fact5IGXPOMJMYQC («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact4JUMSIZBZBH2 : TopologyByExample.HasNontrivialConvergentSequence (spF5DFJE77BT4U) :=
  have _h680 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition5KWHXTKJR46D
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factBWMPVYYHIV2M : ¬(TopologyByExample.ContainsBetaNat (spF5DFJE77BT4U)) :=
  propLogicNKU4AAMQSKQG _ _ Shared00.factWQB4N7NTSDOJ («conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factAQVNX2TJUM2Z : ¬(PerfectlyNormalSpace (spF5DFJE77BT4U)) :=
  propLogicNKU4AAMQSKQG _ _ Shared00.factYZ4FTDVUEHOR («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factSZZ7CFOUNLN3 : T2Space (spF5DFJE77BT4U) :=
  propLogic2ONNXVYZFURY _ _ Shared00.fact35TTTOQQ5CBK (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factHW3V25D37QAL : ¬(CompletelyNormalSpace (spF5DFJE77BT4U)) :=
  propLogicFMFBO3QBI4TO _ _ Shared00.factYZ4FTDVUEHOR («conditional_rule.uniform-cone-not-completely-normal» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factJHHZT23O7FEF : ¬(TopologyByExample.HereditarilyParacompactSpace (spF5DFJE77BT4U)) :=
  propLogic4UB2S7LKD7V7 _ _ _ factSZZ7CFOUNLN3 factHW3V25D37QAL (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (spF5DFJE77BT4U)))
private theorem factUPBC2RVY3HBD : ¬(TopologyByExample.HereditarilySeparableSpace (spF5DFJE77BT4U)) :=
  propLogicNKU4AAMQSKQG _ _ Shared00.factYV3JXZBOPG4Z («conditional_rule.uniform-cone-hereditarily-separable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factM3GGVY4ZJ3QW : ¬(TopologyByExample.ScatteredSpace (spF5DFJE77BT4U)) :=
  have _h695 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition5KWHXTKJR46D
  propLogicR6E4PL2BOPDS _ («conditional_rule.uniform-cone-not-scattered» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factIP7OHKO4KL52 : ¬(ZeroDimensionalSpace (spF5DFJE77BT4U)) :=
  have _h698 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition5KWHXTKJR46D
  propLogicR6E4PL2BOPDS _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factXALJHMDWKSMT : ¬(TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogicBTI3WTX5LYSO _ _ Shared00.factIFPJB2Z3LQLX (fun _ ↦ «conditional_rule.sigma-locally-finite-base-implies-first-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factOM2AKJ5GWORB : ¬(LocallyConnectedSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogicT6Q6UI2ZKA6R _ _ _ Shared00.factXUEG7OMK5XSB factXALJHMDWKSMT (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-sigma-locally-finite-base» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factP3HQEB5OKG36 : ¬(LocallyConnectedSpace (spF5DFJE77BT4U)) :=
  propLogicAHLBXSEGHYIE _ _ factOM2AKJ5GWORB («conditional_rule.uniform-cone-locally-connected-reflection» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact7POQM4HBJPYE : ¬(ExtremallyDisconnected (spF5DFJE77BT4U)) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factZDJ6MUXIJI6D factP3HQEB5OKG36 (fun _ _ ↦ «conditional_rule.extremally-disconnected-sequentially-compact-implies-locally-connected» (X := (spF5DFJE77BT4U)))
private theorem factVPVNWVSYZIQ6 : ¬(TopologyByExample.FSpace (spF5DFJE77BT4U)) :=
  have _h709 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition5KWHXTKJR46D
  propLogicR6E4PL2BOPDS _ («conditional_rule.uniform-cone-not-f-space» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factSK2CXOHOYRWN : ¬(∃ o : LinearOrder (spF5DFJE77BT4U), @OrderTopology (spF5DFJE77BT4U) _ o.toPreorder) :=
  propLogicAHLBXSEGHYIE _ _ Shared00.factWEE2DUH4ITTT («conditional_rule.uniform-cone-not-linearly-orderable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact7NFHWCUPQIAI : ¬(TopologyByExample.DyadicSpace (spF5DFJE77BT4U)) :=
  propLogicAHLBXSEGHYIE _ _ Shared00.factO7MMJ35N4TRV («conditional_rule.uniform-cone-dyadic-reflection» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factWKTPUZ2XWX4V : ¬(TopologyByExample.EberleinCompactSpace (spF5DFJE77BT4U)) :=
  propLogicNKU4AAMQSKQG _ _ Shared00.factK7PRFQM6XFGO («conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factMQGJUOCBQJMP : TopologyByExample.PathPreconnectedSpace (spF5DFJE77BT4U) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factFTEXJVY5XWAQ : PreconnectedSpace (spF5DFJE77BT4U) :=
  propLogicOVQ5B3QYRHE2 _ _ factMQGJUOCBQJMP (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (spF5DFJE77BT4U)))
private theorem factVSURT246KX7Z : CompactSpace (spF5DFJE77BT4U) :=
  have _h722 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition5KWHXTKJR46D
  propLogic2ONNXVYZFURY _ _ Shared00.factUHX3CKDXZGQT (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
-- 0011011000001100000000000000: product(bucket-handle, compact-franklin-rajagopalan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness3 : (¬(Finite ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(Countable ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (Cardinal.mk ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan))) ∧ (∀ S : Set (Set ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(SequentialSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (SeqCompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)), @OrderTopology ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) := ⟨factYOPJORLJP6N3, factWRFAYDGWCNQ7, factJ4UVE7Z4E6ML, factN65LDHC7BLAD, factEI2BMQK7EXGF, fact6G6QFAXSAXPX, factRVDUM4LPZRX7, factJ352HZKPYVL6, factFTY5QHE3HXQ7, factKVP2YQQ4IXDG, factYTTUFEUB4G4A, factQYWRUMVVOK2P, factVJZVHGTI5XAR, fact7PWTKO2HJH74, factL3WAOCEGJKUI, factFG6SAFUPLTKR, factK6PQNCBG6OWG, factT75N3CDTORE2, factONQXKG5HRJ6L, factTFG2JNVFCRYT, factE6LPKIVC4K5N, factFCXDVSS6TYM5, factACI5CM5GN2GH, fact22I6P7NY2KHM, fact6J23O4LIPQI5, fact2OIJZWRKC2WO, fact66J27YVUPWH6, factTLW7S7R2PUPB⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises3 : Core.studyRow ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)) = (fun i ↦ (12396 : Nat).testBit i.val) :=
  Core.mk_realises 12396 (dec_false factYOPJORLJP6N3) (dec_false factWRFAYDGWCNQ7) (dec_true factJ4UVE7Z4E6ML) (dec_true factN65LDHC7BLAD) (dec_false factEI2BMQK7EXGF) (dec_true fact6G6QFAXSAXPX) (dec_true factRVDUM4LPZRX7) (dec_false factJ352HZKPYVL6) (dec_false factFTY5QHE3HXQ7) (dec_false factKVP2YQQ4IXDG) (dec_false factYTTUFEUB4G4A) (dec_false factQYWRUMVVOK2P) (dec_true factVJZVHGTI5XAR) (dec_true fact7PWTKO2HJH74) (dec_false factL3WAOCEGJKUI) (dec_false factFG6SAFUPLTKR) (dec_false factK6PQNCBG6OWG) (dec_false factT75N3CDTORE2) (dec_false factONQXKG5HRJ6L) (dec_false factTFG2JNVFCRYT) (dec_false factE6LPKIVC4K5N) (dec_false factFCXDVSS6TYM5) (dec_false factACI5CM5GN2GH) (dec_false fact22I6P7NY2KHM) (dec_false fact6J23O4LIPQI5) (dec_false fact2OIJZWRKC2WO) (dec_false fact66J27YVUPWH6) (dec_false factTLW7S7R2PUPB)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow3 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (12396 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)), inferInstance, ⟨fact63YW33KIIO5F, factO475X5OSVWHE⟩, realises3⟩
-- 0011011000001100000010000000: product(cantor-set, compact-franklin-rajagopalan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness32 : (¬(Finite ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(Countable ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (Cardinal.mk ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan))) ∧ (∀ S : Set (Set ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(SequentialSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.RadialSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (SeqCompactSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) := ⟨fact4MAFIN6J4Q5I, factCNKCKTLFA4Q3, factX2JV3BCZBKVK, factDSVDRIHVMCDY, factJN37GZDJEZUO, fact5OVLG63IAFI2, factOIL5RP7LEJIG, fact5EIGK6L7QEW5, factMHYQFPUQUKKH, fact446QLTS3V7SE, factASF727YFV3GO, factISRXT7DNJTZB, factW3EP5TACJIOW, factF45VGNI2RZ2D, factJ5MLUWLQN4YM, fact5ID4ZO4JSFW2, factI4F5ZJCCKPMW, factTVUYNA3UTQMW, fact6JOKLY2PQ6E6, factH6VA3LC4OPH4, factPAL4FIG7ZGPK, factJHJIRFPZIEI4, factNAFG72QPWCIS, factZSA5UATBYV3B, factQGPFAQ3VQME7, factKZFR5JDHGLIV, factMI6LPLLFXC4M, factE3Q2CXBJWMBW⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises32 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)) = (fun i ↦ (1060972 : Nat).testBit i.val) :=
  Core.mk_realises 1060972 (dec_false fact4MAFIN6J4Q5I) (dec_false factCNKCKTLFA4Q3) (dec_true factX2JV3BCZBKVK) (dec_true factDSVDRIHVMCDY) (dec_false factJN37GZDJEZUO) (dec_true fact5OVLG63IAFI2) (dec_true factOIL5RP7LEJIG) (dec_false fact5EIGK6L7QEW5) (dec_false factMHYQFPUQUKKH) (dec_false fact446QLTS3V7SE) (dec_false factASF727YFV3GO) (dec_false factISRXT7DNJTZB) (dec_true factW3EP5TACJIOW) (dec_true factF45VGNI2RZ2D) (dec_false factJ5MLUWLQN4YM) (dec_false fact5ID4ZO4JSFW2) (dec_false factI4F5ZJCCKPMW) (dec_false factTVUYNA3UTQMW) (dec_false fact6JOKLY2PQ6E6) (dec_false factH6VA3LC4OPH4) (dec_true factPAL4FIG7ZGPK) (dec_false factJHJIRFPZIEI4) (dec_false factNAFG72QPWCIS) (dec_false factZSA5UATBYV3B) (dec_false factQGPFAQ3VQME7) (dec_false factKZFR5JDHGLIV) (dec_false factMI6LPLLFXC4M) (dec_false factE3Q2CXBJWMBW)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow32 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1060972 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)), inferInstance, ⟨factMAJNPZ4HV5RD, factDI7XZG2DXGC3⟩, realises32⟩
-- 0001011000000110000010000000: sum(cantor-set, stone-cech-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness52 : (¬(Finite ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(Cardinal.mk ((ℕ → Bool) ⊕ (Ultrafilter ℕ)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ (Ultrafilter ℕ))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ))) ∧ (∀ S : Set (Set ((ℕ → Bool) ⊕ (Ultrafilter ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(SequentialSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(SeqCompactSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ (Ultrafilter ℕ))) ∧ (TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ (Ultrafilter ℕ))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (Ultrafilter ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (Ultrafilter ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) := ⟨factM5S66NZT5OEU, factJRVX6GEBXIQN, factNGEID4NDJBJE, factENMWEI5644KI, factHGLOJXBX6WK5, factWDQ7BLGXFLYH, fact6CKIS7Z6MDAJ, factG7NJVXSWSJ5D, factARUOU5VSKHX7, fact5DPDJ7PCSMXH, factRIOGQSX2INCV, factWP5FFI3LKCDZ, factD4MBAUQE5REL, factLBX5R3URWWRF, factJDD2JVJ2FAL5, factM2MQQZNUN36H, factIRV2OADWEOH3, fact53FTSUKJVFTB, fact6TDURB4PSGLO, factFRBD7V2LK2CG, factP66CLX6B7AZK, factFZ4ULE3AV5UW, factV5Y74QJTPRFM, factKI2GCAL67BTD, factO4KRMHQSHTI5, factECCP6542A5E6, factGXRGRVFGAPHE, factWPPDRJMMW25W⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises52 : Core.studyRow ((ℕ → Bool) ⊕ (Ultrafilter ℕ)) = (fun i ↦ (1073256 : Nat).testBit i.val) :=
  Core.mk_realises 1073256 (dec_false factM5S66NZT5OEU) (dec_false factJRVX6GEBXIQN) (dec_false factNGEID4NDJBJE) (dec_true factENMWEI5644KI) (dec_false factHGLOJXBX6WK5) (dec_true factWDQ7BLGXFLYH) (dec_true fact6CKIS7Z6MDAJ) (dec_false factG7NJVXSWSJ5D) (dec_false factARUOU5VSKHX7) (dec_false fact5DPDJ7PCSMXH) (dec_false factRIOGQSX2INCV) (dec_false factWP5FFI3LKCDZ) (dec_false factD4MBAUQE5REL) (dec_true factLBX5R3URWWRF) (dec_true factJDD2JVJ2FAL5) (dec_false factM2MQQZNUN36H) (dec_false factIRV2OADWEOH3) (dec_false fact53FTSUKJVFTB) (dec_false fact6TDURB4PSGLO) (dec_false factFRBD7V2LK2CG) (dec_true factP66CLX6B7AZK) (dec_false factFZ4ULE3AV5UW) (dec_false factV5Y74QJTPRFM) (dec_false factKI2GCAL67BTD) (dec_false factO4KRMHQSHTI5) (dec_false factECCP6542A5E6) (dec_false factGXRGRVFGAPHE) (dec_false factWPPDRJMMW25W)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow52 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1073256 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (Ultrafilter ℕ)), inferInstance, ⟨factH33XKNGBW62S, factZ4UXZLZH635K⟩, realises52⟩
-- 0001011000000010000011100000: stone-cech-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness80 : (¬(Finite (Ultrafilter ℕ))) ∧ (¬(Countable (Ultrafilter ℕ))) ∧ (¬(Cardinal.mk (Ultrafilter ℕ) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum (Ultrafilter ℕ)) ∧ (¬(TopologicalSpace.MetrizableSpace (Ultrafilter ℕ))) ∧ (TopologicalSpace.SeparableSpace (Ultrafilter ℕ)) ∧ (∀ S : Set (Set (Ultrafilter ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology (Ultrafilter ℕ))) ∧ (¬(FrechetUrysohnSpace (Ultrafilter ℕ))) ∧ (¬(SequentialSpace (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.CountablyTightSpace (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.RadialSpace (Ultrafilter ℕ))) ∧ (¬(SeqCompactSpace (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence (Ultrafilter ℕ))) ∧ (TopologyByExample.ContainsBetaNat (Ultrafilter ℕ)) ∧ (¬(PerfectlyNormalSpace (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (Ultrafilter ℕ))) ∧ (¬(CompletelyNormalSpace (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.ScatteredSpace (Ultrafilter ℕ))) ∧ (ZeroDimensionalSpace (Ultrafilter ℕ)) ∧ (ExtremallyDisconnected (Ultrafilter ℕ)) ∧ (TopologyByExample.FSpace (Ultrafilter ℕ)) ∧ (¬(∃ o : LinearOrder (Ultrafilter ℕ), @OrderTopology (Ultrafilter ℕ) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.EberleinCompactSpace (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.CorsonCompactSpace (Ultrafilter ℕ))) ∧ (¬(PreconnectedSpace (Ultrafilter ℕ))) := ⟨factW26YMEOFYJSX, factYJGVYMYS7DYE, fact2YXUBE4R6AJA, factMDONQQQQEKJ4, factSIRF2KFWEUER, factG2LFINIHXWIY, factWXDV4KW6Z5PY, factHIL5WOU5KOZK, fact3M5UMUXYE27A, factWFVOYKMJBGJ4, factWGMODQAWHN36, factCC7BI3EDU46H, factDTEWA4Z4YROV, factIMYFAHCTBPKR, factITREWGOGLFLI, factB4IRI3RSFQHY, fact7Y4H3B4DNFMZ, fact3P76TYV757Q2, factJQ43WZ5IRPIY, factVAETURBQYAYU, factHYHUA4U4B753, fact5VIN3CRV23SN, factHLGQK4BN62LA, factLFTFPBURCFYV, factM3U4VAA6AGBN, factIEJWWJIQMUIA, factGVHZH6UJIWEJ, factVPRNO4XC4HOR⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises80 : Core.studyRow (Ultrafilter ℕ) = (fun i ↦ (7356520 : Nat).testBit i.val) :=
  Core.mk_realises 7356520 (dec_false factW26YMEOFYJSX) (dec_false factYJGVYMYS7DYE) (dec_false fact2YXUBE4R6AJA) (dec_true factMDONQQQQEKJ4) (dec_false factSIRF2KFWEUER) (dec_true factG2LFINIHXWIY) (dec_true factWXDV4KW6Z5PY) (dec_false factHIL5WOU5KOZK) (dec_false fact3M5UMUXYE27A) (dec_false factWFVOYKMJBGJ4) (dec_false factWGMODQAWHN36) (dec_false factCC7BI3EDU46H) (dec_false factDTEWA4Z4YROV) (dec_false factIMYFAHCTBPKR) (dec_true factITREWGOGLFLI) (dec_false factB4IRI3RSFQHY) (dec_false fact7Y4H3B4DNFMZ) (dec_false fact3P76TYV757Q2) (dec_false factJQ43WZ5IRPIY) (dec_false factVAETURBQYAYU) (dec_true factHYHUA4U4B753) (dec_true fact5VIN3CRV23SN) (dec_true factHLGQK4BN62LA) (dec_false factLFTFPBURCFYV) (dec_false factM3U4VAA6AGBN) (dec_false factIEJWWJIQMUIA) (dec_false factGVHZH6UJIWEJ) (dec_false factVPRNO4XC4HOR)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow80 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7356520 : Nat).testBit i.val) :=
  ⟨(Ultrafilter ℕ), inferInstance, ⟨factXWL4VDCORLLL, factTDGYNQBOV3Q7⟩, realises80⟩
-- 0011000011111100110000000010: sum(bucket-handle, todorcevic-corson-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness101 : (¬(Finite ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(Countable ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (Cardinal.mk ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SequentialSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SeqCompactSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (CompletelyNormalSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)), @OrderTopology ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(PreconnectedSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) := ⟨factF3SOICAEKEC7, factD3Z2NSWKWTZZ, factF2765CPNF4VB, factGWA4UBMHAXFC, fact6IMHTCCBTZ2X, factXGYTKTFNEP7R, factREPRRYSDMFCF, factJUN6EEL5VIOM, factG3JC5SOMWSN6, factDVSU424ZPIOM, factUAQCJMO6Q4Z2, factYULETKGPSYKH, factKOJ37AAEAW2C, factRHSSD4WQAVBJ, factBJNEWU4RI4JH, factTRNVJFSSOVLN, factJRSIKYYVVYV6, fact2KRJZTJRNCXS, factSVMDP3MMDQEN, factIXDL4QSV4NJO, factEP7ORLEJ443X, factZ5IV2TCRYSXL, factTS2XGYLBGLTB, factWVK4ASJN7EBJ, fact55HQ546QHD47, fact7DIPL7COUCJR, factHOL7NMJFOVJE, factWNVIUDBTMR5J⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises101 : Core.studyRow ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) = (fun i ↦ (67321612 : Nat).testBit i.val) :=
  Core.mk_realises 67321612 (dec_false factF3SOICAEKEC7) (dec_false factD3Z2NSWKWTZZ) (dec_true factF2765CPNF4VB) (dec_true factGWA4UBMHAXFC) (dec_false fact6IMHTCCBTZ2X) (dec_false factXGYTKTFNEP7R) (dec_false factREPRRYSDMFCF) (dec_false factJUN6EEL5VIOM) (dec_true factG3JC5SOMWSN6) (dec_true factDVSU424ZPIOM) (dec_true factUAQCJMO6Q4Z2) (dec_true factYULETKGPSYKH) (dec_true factKOJ37AAEAW2C) (dec_true factRHSSD4WQAVBJ) (dec_false factBJNEWU4RI4JH) (dec_false factTRNVJFSSOVLN) (dec_true factJRSIKYYVVYV6) (dec_true fact2KRJZTJRNCXS) (dec_false factSVMDP3MMDQEN) (dec_false factIXDL4QSV4NJO) (dec_false factEP7ORLEJ443X) (dec_false factZ5IV2TCRYSXL) (dec_false factTS2XGYLBGLTB) (dec_false factWVK4ASJN7EBJ) (dec_false fact55HQ546QHD47) (dec_false fact7DIPL7COUCJR) (dec_true factHOL7NMJFOVJE) (dec_false factWNVIUDBTMR5J)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow101 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (67321612 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)), inferInstance, ⟨fact3CSR5FV5XDR7, factWZSBSLBLWDX3⟩, realises101⟩
-- 0011000011111100000010000010: product(cantor-set, todorcevic-corson-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness104 : (¬(Finite ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(Countable ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (Cardinal.mk ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (FrechetUrysohnSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SequentialSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SeqCompactSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) := ⟨factOJKTRYLXLUJC, factPSY4TND7BLMB, factIYRJKHCRVZUN, factSYYCEBLNPFOZ, factLRRNKXJZWIWQ, factYQNIKRD2AM5P, factLRTDUQKXKFEK, factFNZ2EGJA6UR6, fact3LOOIILGKHCK, fact2WEDZGNDM4G5, factSVLQRFYH7SSD, factJBK7FLGKPW36, factQ2CKXQ6SV47E, fact4AOWRAJ3RIJD, fact3BDPWQCFMIVO, fact5UUMKLBQ2JOG, factOUN5WAXPP6CA, factP5WFFLJMNXQU, fact45MPQK47OWHV, factJLIETG6JSYDH, factP3RWKBHYMBZ2, fact7D3VKWPTKQZE, fact545NGAZC2BXP, factRIEYG2E2ZHB6, fact55HKCYWNDGS2, fact5XDF5BPBQ6OA, fact4WGLM4AQHLYA, factBBB7KTF4EWDZ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises104 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)) = (fun i ↦ (68173580 : Nat).testBit i.val) :=
  Core.mk_realises 68173580 (dec_false factOJKTRYLXLUJC) (dec_false factPSY4TND7BLMB) (dec_true factIYRJKHCRVZUN) (dec_true factSYYCEBLNPFOZ) (dec_false factLRRNKXJZWIWQ) (dec_false factYQNIKRD2AM5P) (dec_false factLRTDUQKXKFEK) (dec_false factFNZ2EGJA6UR6) (dec_true fact3LOOIILGKHCK) (dec_true fact2WEDZGNDM4G5) (dec_true factSVLQRFYH7SSD) (dec_true factJBK7FLGKPW36) (dec_true factQ2CKXQ6SV47E) (dec_true fact4AOWRAJ3RIJD) (dec_false fact3BDPWQCFMIVO) (dec_false fact5UUMKLBQ2JOG) (dec_false factOUN5WAXPP6CA) (dec_false factP5WFFLJMNXQU) (dec_false fact45MPQK47OWHV) (dec_false factJLIETG6JSYDH) (dec_true factP3RWKBHYMBZ2) (dec_false fact7D3VKWPTKQZE) (dec_false fact545NGAZC2BXP) (dec_false factRIEYG2E2ZHB6) (dec_false fact55HKCYWNDGS2) (dec_false fact5XDF5BPBQ6OA) (dec_true fact4WGLM4AQHLYA) (dec_false factBBB7KTF4EWDZ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow104 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (68173580 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)), inferInstance, ⟨factEEIGR4TNJ4GM, factF4KAOLFKC7NG⟩, realises104⟩
-- 0011000011111100110010000010: todorcevic-corson-compact
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness107 : (¬(Finite TopologyByExample.TodorcevicCorsonCompact.Space)) ∧ (¬(Countable TopologyByExample.TodorcevicCorsonCompact.Space)) ∧ (Cardinal.mk TopologyByExample.TodorcevicCorsonCompact.Space ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.TodorcevicCorsonCompact.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicCorsonCompact.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.TodorcevicCorsonCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space)) ∧ (FrechetUrysohnSpace TopologyByExample.TodorcevicCorsonCompact.Space) ∧ (SequentialSpace TopologyByExample.TodorcevicCorsonCompact.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.TodorcevicCorsonCompact.Space) ∧ (TopologyByExample.RadialSpace TopologyByExample.TodorcevicCorsonCompact.Space) ∧ (SeqCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.TodorcevicCorsonCompact.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.TodorcevicCorsonCompact.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.TodorcevicCorsonCompact.Space)) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) ∧ (CompletelyNormalSpace TopologyByExample.TodorcevicCorsonCompact.Space) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.TodorcevicCorsonCompact.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.TodorcevicCorsonCompact.Space) ∧ (¬(ExtremallyDisconnected TopologyByExample.TodorcevicCorsonCompact.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.TodorcevicCorsonCompact.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.TodorcevicCorsonCompact.Space, @OrderTopology TopologyByExample.TodorcevicCorsonCompact.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.TodorcevicCorsonCompact.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space)) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) ∧ (¬(PreconnectedSpace TopologyByExample.TodorcevicCorsonCompact.Space)) := ⟨Shared00.factWEE2DUH4ITTT, Shared00.factJFYLOFJCH2RW, Shared00.factXQT64KS3H5WM, Shared00.fact26UEWSXVTFQF, Shared00.factDFAVH6T74FZ5, Shared00.factBO75LXCZDR3H, Shared00.factPNXELAO5WYXN, Shared00.factIFPJB2Z3LQLX, Shared00.factHSIALLMPTG4P, Shared00.fact3AT6M5Q4NR7G, Shared00.fact5WT5PUKGMA66, Shared00.factYTY6OKMB6ZAX, Shared00.fact5IGXPOMJMYQC, Shared00.factTOZJBMCKTLDH, Shared00.factWQB4N7NTSDOJ, Shared00.factYZ4FTDVUEHOR, Shared00.factEOFKXCTBDSBC, Shared00.fact3XEHBRR3G7V6, Shared00.factYV3JXZBOPG4Z, Shared00.factG42R7KV5B3VX, Shared00.factXUEG7OMK5XSB, Shared00.factL2FLUMEBM2TB, Shared00.factJGNAH6463LB3, Shared00.factULD36UL2A3DN, Shared00.factO7MMJ35N4TRV, Shared00.factK7PRFQM6XFGO, Shared00.factM33S2KCVV6J3, Shared00.factCNDEEBMXWIKN⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises107 : Core.studyRow (TopologyByExample.TodorcevicCorsonCompact.Space) = (fun i ↦ (68370188 : Nat).testBit i.val) :=
  Core.mk_realises 68370188 (dec_false Shared00.factWEE2DUH4ITTT) (dec_false Shared00.factJFYLOFJCH2RW) (dec_true Shared00.factXQT64KS3H5WM) (dec_true Shared00.fact26UEWSXVTFQF) (dec_false Shared00.factDFAVH6T74FZ5) (dec_false Shared00.factBO75LXCZDR3H) (dec_false Shared00.factPNXELAO5WYXN) (dec_false Shared00.factIFPJB2Z3LQLX) (dec_true Shared00.factHSIALLMPTG4P) (dec_true Shared00.fact3AT6M5Q4NR7G) (dec_true Shared00.fact5WT5PUKGMA66) (dec_true Shared00.factYTY6OKMB6ZAX) (dec_true Shared00.fact5IGXPOMJMYQC) (dec_true Shared00.factTOZJBMCKTLDH) (dec_false Shared00.factWQB4N7NTSDOJ) (dec_false Shared00.factYZ4FTDVUEHOR) (dec_true Shared00.factEOFKXCTBDSBC) (dec_true Shared00.fact3XEHBRR3G7V6) (dec_false Shared00.factYV3JXZBOPG4Z) (dec_false Shared00.factG42R7KV5B3VX) (dec_true Shared00.factXUEG7OMK5XSB) (dec_false Shared00.factL2FLUMEBM2TB) (dec_false Shared00.factJGNAH6463LB3) (dec_false Shared00.factULD36UL2A3DN) (dec_false Shared00.factO7MMJ35N4TRV) (dec_false Shared00.factK7PRFQM6XFGO) (dec_true Shared00.factM33S2KCVV6J3) (dec_false Shared00.factCNDEEBMXWIKN)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow107 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (68370188 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.TodorcevicCorsonCompact.Space), inferInstance, ⟨Shared00.factUHX3CKDXZGQT, Shared00.fact35TTTOQQ5CBK⟩, realises107⟩
-- 0011111111111101111010011110: cantor-set
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness127 : (¬(Finite (ℕ → Bool))) ∧ (¬(Countable (ℕ → Bool))) ∧ (Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (ℕ → Bool)) ∧ (TopologicalSpace.MetrizableSpace (ℕ → Bool)) ∧ (TopologicalSpace.SeparableSpace (ℕ → Bool)) ∧ (∀ S : Set (Set (ℕ → Bool)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology (ℕ → Bool)) ∧ (FrechetUrysohnSpace (ℕ → Bool)) ∧ (SequentialSpace (ℕ → Bool)) ∧ (TopologyByExample.CountablyTightSpace (ℕ → Bool)) ∧ (TopologyByExample.RadialSpace (ℕ → Bool)) ∧ (SeqCompactSpace (ℕ → Bool)) ∧ (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) ∧ (¬(TopologyByExample.ContainsBetaNat (ℕ → Bool))) ∧ (PerfectlyNormalSpace (ℕ → Bool)) ∧ (TopologyByExample.HereditarilyParacompactSpace (ℕ → Bool)) ∧ (CompletelyNormalSpace (ℕ → Bool)) ∧ (TopologyByExample.HereditarilySeparableSpace (ℕ → Bool)) ∧ (¬(TopologyByExample.ScatteredSpace (ℕ → Bool))) ∧ (ZeroDimensionalSpace (ℕ → Bool)) ∧ (¬(ExtremallyDisconnected (ℕ → Bool))) ∧ (¬(TopologyByExample.FSpace (ℕ → Bool))) ∧ (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) ∧ (TopologyByExample.DyadicSpace (ℕ → Bool)) ∧ (TopologyByExample.EberleinCompactSpace (ℕ → Bool)) ∧ (TopologyByExample.CorsonCompactSpace (ℕ → Bool)) ∧ (¬(PreconnectedSpace (ℕ → Bool))) := ⟨Shared00.factZIAOTL3BEJVR, Shared00.factI4CIH7HY653J, Shared00.factZAWA42PZE7XQ, Shared00.fact4QQPIY6UIRTA, factIFD54UPLY4ZX, Shared00.factK6ZP6FDQYJS2, factIG4PIOWRUP35, Shared00.factRNSTAMWE3J3H, Shared00.factRVTVRTLUXKZB, Shared00.factXCM3CNSFADM4, Shared00.factUUCO5DOJGJFC, Shared00.factGHDVPNCEIFKI, Shared00.factFMHGCWFU3HG5, Shared00.factGPIYWK2LOKOY, Shared00.factEREFWQ6V76DC, factSEXNYPKEYQX6, factX2VNRG3JJ6VV, Shared00.factKSLWHEGVZ7VW, factK6MVQF54VKPT, Shared00.factNNXT7O6VL4F6, Shared00.factGEQMZFXENIYF, Shared00.factYROHH5PF4ZNI, Shared00.fact6JGW7JXF7SEC, Shared00.fact5RWTF7NYENFW, factBNRCMKRLPAQR, factZAKMKN2Y7EEF, fact4JYKWYJPG7LA, Shared00.factR65YE3TFKFCS⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises127 : Core.studyRow (ℕ → Bool) = (fun i ↦ (127385596 : Nat).testBit i.val) :=
  Core.mk_realises 127385596 (dec_false Shared00.factZIAOTL3BEJVR) (dec_false Shared00.factI4CIH7HY653J) (dec_true Shared00.factZAWA42PZE7XQ) (dec_true Shared00.fact4QQPIY6UIRTA) (dec_true factIFD54UPLY4ZX) (dec_true Shared00.factK6ZP6FDQYJS2) (dec_true factIG4PIOWRUP35) (dec_true Shared00.factRNSTAMWE3J3H) (dec_true Shared00.factRVTVRTLUXKZB) (dec_true Shared00.factXCM3CNSFADM4) (dec_true Shared00.factUUCO5DOJGJFC) (dec_true Shared00.factGHDVPNCEIFKI) (dec_true Shared00.factFMHGCWFU3HG5) (dec_true Shared00.factGPIYWK2LOKOY) (dec_false Shared00.factEREFWQ6V76DC) (dec_true factSEXNYPKEYQX6) (dec_true factX2VNRG3JJ6VV) (dec_true Shared00.factKSLWHEGVZ7VW) (dec_true factK6MVQF54VKPT) (dec_false Shared00.factNNXT7O6VL4F6) (dec_true Shared00.factGEQMZFXENIYF) (dec_false Shared00.factYROHH5PF4ZNI) (dec_false Shared00.fact6JGW7JXF7SEC) (dec_true Shared00.fact5RWTF7NYENFW) (dec_true factBNRCMKRLPAQR) (dec_true factZAKMKN2Y7EEF) (dec_true fact4JYKWYJPG7LA) (dec_false Shared00.factR65YE3TFKFCS)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow127 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (127385596 : Nat).testBit i.val) :=
  ⟨(ℕ → Bool), inferInstance, ⟨Shared00.factD66FVHDWD7OV, Shared00.factE6LKLEVN3DST⟩, realises127⟩
-- 0000000000011100010000010001: closed-long-ray-c-plus
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness161 : (¬(Finite TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (¬(Countable TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (¬(Cardinal.mk TopologyByExample.ClosedLongRayCPlus.Space ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.ClosedLongRayCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (¬(SequentialSpace TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (TopologyByExample.RadialSpace TopologyByExample.ClosedLongRayCPlus.Space) ∧ (SeqCompactSpace TopologyByExample.ClosedLongRayCPlus.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ClosedLongRayCPlus.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (CompletelyNormalSpace TopologyByExample.ClosedLongRayCPlus.Space) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (¬(ExtremallyDisconnected TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) := ⟨factY4HCZFOHXYQK, fact6E63X3ABQPTG, factKCYJAGOPQI73, fact3Y7PQ3APGHIZ, factR3BR55YTQOVW, factL6RG7MVZDKEY, fact4VMZBQTJMCFK, factGUCELZQ3RZ4J, fact5KWJTVXXWSK2, factG4UPEQ2GYYIP, factANHIO4VYNOT6, factNOKLBTJUD2ZA, factWBPGF3F2TAOK, factPUZFILWKOTLB, factOSRZQL2KGSGS, factAOAEMH6V6CFZ, factGBKU2M3HVXIG, factTDWLKLGVGP6J, factIJU7GGBYFRHQ, factQG3WRGQUQINO, factG7UCXNTT5Z4F, fact4ZEPARK7UXLI, factQA7OAYDURKFV, fact3GVUONQSED34, factGHSW5ZKEQW3D, fact3QOXZS4AVNA5, factQXKH7U737264, factRSR6YVTF5JVO⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises161 : Core.studyRow (TopologyByExample.ClosedLongRayCPlus.Space) = (fun i ↦ (142751744 : Nat).testBit i.val) :=
  Core.mk_realises 142751744 (dec_false factY4HCZFOHXYQK) (dec_false fact6E63X3ABQPTG) (dec_false factKCYJAGOPQI73) (dec_false fact3Y7PQ3APGHIZ) (dec_false factR3BR55YTQOVW) (dec_false factL6RG7MVZDKEY) (dec_false fact4VMZBQTJMCFK) (dec_false factGUCELZQ3RZ4J) (dec_false fact5KWJTVXXWSK2) (dec_false factG4UPEQ2GYYIP) (dec_false factANHIO4VYNOT6) (dec_true factNOKLBTJUD2ZA) (dec_true factWBPGF3F2TAOK) (dec_true factPUZFILWKOTLB) (dec_false factOSRZQL2KGSGS) (dec_false factAOAEMH6V6CFZ) (dec_false factGBKU2M3HVXIG) (dec_true factTDWLKLGVGP6J) (dec_false factIJU7GGBYFRHQ) (dec_false factQG3WRGQUQINO) (dec_false factG7UCXNTT5Z4F) (dec_false fact4ZEPARK7UXLI) (dec_false factQA7OAYDURKFV) (dec_true fact3GVUONQSED34) (dec_false factGHSW5ZKEQW3D) (dec_false fact3QOXZS4AVNA5) (dec_false factQXKH7U737264) (dec_true factRSR6YVTF5JVO)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow161 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (142751744 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedLongRayCPlus.Space), inferInstance, ⟨factTBILCVGP7LOL, factW6X6FWD3AAI6⟩, realises161⟩
-- 0000001000000110000000001001: tychonoff-cube-two-to-c
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness165 : (¬(Finite TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(Countable TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(Cardinal.mk TopologyByExample.TychonoffCubeTwoToC.Space ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (∀ S : Set (Set TopologyByExample.TychonoffCubeTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(SequentialSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(SeqCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.TychonoffCubeTwoToC.Space) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.TychonoffCubeTwoToC.Space) ∧ (¬(PerfectlyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(ExtremallyDisconnected TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.TychonoffCubeTwoToC.Space, @OrderTopology TopologyByExample.TychonoffCubeTwoToC.Space _ o.toPreorder)) ∧ (TopologyByExample.DyadicSpace TopologyByExample.TychonoffCubeTwoToC.Space) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (PreconnectedSpace TopologyByExample.TychonoffCubeTwoToC.Space) := ⟨fact3XPTY27NBSON, factXYKJMWWBAHFV, fact6OMF5LGSE3X2, factJYFZ5QQ2QEC6, factGMBDJPX2MY5M, factKMF4BKW6AT5M, factDYSK3DOFBFFP, factZ2ZQ3UJ4AQP5, factYCQVFESQPBLC, factSSSWXN3X3QSO, factGAYT6DFAFD46, factFW4SZU7A7XLT, factIACMIUOZ7AWN, factEDQJC634KDUY, factM22KPRKFZW2H, factSLXMQDPVD6UN, factNTAKQKW75GAJ, factGQZ2J5IKEMNQ, fact5S234HXL2CGX, factBAI6EVZQHTP7, factCF7Q3OTRQ33H, factQ36QE6V6LCHL, fact2VP2SN4JJQBU, factJAXDVGOZXOGB, factGNAZ4AYSVGRJ, factZDUW6LVVIV7P, fact7EU6QDU2YEJC, fact36LKRBSXEOFM⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises165 : Core.studyRow (TopologyByExample.TychonoffCubeTwoToC.Space) = (fun i ↦ (151019584 : Nat).testBit i.val) :=
  Core.mk_realises 151019584 (dec_false fact3XPTY27NBSON) (dec_false factXYKJMWWBAHFV) (dec_false fact6OMF5LGSE3X2) (dec_false factJYFZ5QQ2QEC6) (dec_false factGMBDJPX2MY5M) (dec_false factKMF4BKW6AT5M) (dec_true factDYSK3DOFBFFP) (dec_false factZ2ZQ3UJ4AQP5) (dec_false factYCQVFESQPBLC) (dec_false factSSSWXN3X3QSO) (dec_false factGAYT6DFAFD46) (dec_false factFW4SZU7A7XLT) (dec_false factIACMIUOZ7AWN) (dec_true factEDQJC634KDUY) (dec_true factM22KPRKFZW2H) (dec_false factSLXMQDPVD6UN) (dec_false factNTAKQKW75GAJ) (dec_false factGQZ2J5IKEMNQ) (dec_false fact5S234HXL2CGX) (dec_false factBAI6EVZQHTP7) (dec_false factCF7Q3OTRQ33H) (dec_false factQ36QE6V6LCHL) (dec_false fact2VP2SN4JJQBU) (dec_false factJAXDVGOZXOGB) (dec_true factGNAZ4AYSVGRJ) (dec_false factZDUW6LVVIV7P) (dec_false fact7EU6QDU2YEJC) (dec_true fact36LKRBSXEOFM)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow165 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (151019584 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.TychonoffCubeTwoToC.Space), inferInstance, ⟨factG2AROJNGUBQI, factUMRKPCWRKAAP⟩, realises165⟩
-- 0011000011111100000000000011: uniform-cone(todorcevic-corson-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness168 : (¬(Finite (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(Countable (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)), @OrderTopology (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space))) := ⟨factWEO2UP6TJL5Q, fact7JOY77SCFIWW, factH5KGVNRXI5SB, factFFB7MMJRNRWA, fact425RO3FCPFNW, factD2ETACNGT3OC, fact3JHGGX4JYQBQ, factMNIYP24CMYJ4, factN2XNXK6PHKC4, factQWGWAELQ3YIL, fact37NWLKUSDNOX, factAU4655RR422M, factZDJ6MUXIJI6D, fact4JUMSIZBZBH2, factBWMPVYYHIV2M, factAQVNX2TJUM2Z, factJHHZT23O7FEF, factHW3V25D37QAL, factUPBC2RVY3HBD, factM3GGVY4ZJ3QW, factIP7OHKO4KL52, fact7POQM4HBJPYE, factVPVNWVSYZIQ6, factSK2CXOHOYRWN, fact7NFHWCUPQIAI, factWKTPUZ2XWX4V, fact2RYF3X4S2F3B, factFTEXJVY5XWAQ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises168 : Core.studyRow (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)) = (fun i ↦ (201342732 : Nat).testBit i.val) :=
  Core.mk_realises 201342732 (dec_false factWEO2UP6TJL5Q) (dec_false fact7JOY77SCFIWW) (dec_true factH5KGVNRXI5SB) (dec_true factFFB7MMJRNRWA) (dec_false fact425RO3FCPFNW) (dec_false factD2ETACNGT3OC) (dec_false fact3JHGGX4JYQBQ) (dec_false factMNIYP24CMYJ4) (dec_true factN2XNXK6PHKC4) (dec_true factQWGWAELQ3YIL) (dec_true fact37NWLKUSDNOX) (dec_true factAU4655RR422M) (dec_true factZDJ6MUXIJI6D) (dec_true fact4JUMSIZBZBH2) (dec_false factBWMPVYYHIV2M) (dec_false factAQVNX2TJUM2Z) (dec_false factJHHZT23O7FEF) (dec_false factHW3V25D37QAL) (dec_false factUPBC2RVY3HBD) (dec_false factM3GGVY4ZJ3QW) (dec_false factIP7OHKO4KL52) (dec_false fact7POQM4HBJPYE) (dec_false factVPVNWVSYZIQ6) (dec_false factSK2CXOHOYRWN) (dec_false fact7NFHWCUPQIAI) (dec_false factWKTPUZ2XWX4V) (dec_true fact2RYF3X4S2F3B) (dec_true factFTEXJVY5XWAQ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow168 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (201342732 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)), inferInstance, ⟨factVSURT246KX7Z, factSZZ7CFOUNLN3⟩, realises168⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
