/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.CompactHausdorff.WitnessCore
import TopologyByExample.Slices.CompactHausdorff.WitnessShared01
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
public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Spaces.AlexandroffSquare
public import TopologyByExample.Spaces.CompactHausdorffBatch6ZfcEdF
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
import TopologyByExample.Spaces.LongSpaceCardinalities
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCube
public import TopologyByExample.Spaces.RigidContinuumCube
public import TopologyByExample.Spaces.StoneCechRemainder
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BlockPermutations
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CardinalityOnlyMainClosures
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactAbelian.ProductChars
import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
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
public import TopologyByExample.Theorems.UniformCone
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated witness proof shard 09 for explicit study spaces.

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
private noncomputable abbrev spNC56FOKHYAV4 := TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)
private noncomputable abbrev spNJ6L7BDQNKTF := TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)
private noncomputable abbrev sp3JRBSDDHRCST := (TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)
private noncomputable abbrev spDQC2GEG55HYO := (TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)
private noncomputable abbrev spFNP2ABAISHX6 := TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)
private noncomputable abbrev sp3FO5F5VUSGME := (TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)
private noncomputable abbrev spWRD2JUP7WBRR := (TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)
private noncomputable abbrev spD2RF22KCW3X2 := OnePoint TopologyByExample.OpenLongRay
private theorem factXLSMPYQMU7K4 : ¬(Finite (sp3FO5F5VUSGME)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factJZCPSUPY3D7S («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := (spD2RF22KCW3X2)))
private theorem factSF7JRMNXYBR5 : ¬(Countable (sp3FO5F5VUSGME)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factRMK44LP7DE5L («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := (spD2RF22KCW3X2)))
private theorem factGHCOJZIUTWUK : Cardinal.mk TopologyByExample.OpenLongRay = Cardinal.continuum := TopologyByExample.LongSpaceCardinalities.openLongRay
private theorem factTWWG4FOA6SLZ : Cardinal.mk TopologyByExample.OpenLongRay ≤ Cardinal.continuum :=
  propLogicOVQ5B3QYRHE2 _ _ factGHCOJZIUTWUK (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.OpenLongRay)) (h1 := h1))
private theorem factDOBQMO75FMUT : Cardinal.mk (spD2RF22KCW3X2) ≤ Cardinal.continuum :=
  propLogicKYWSBY647C7G _ _ factTWWG4FOA6SLZ («conditional_rule.one-point-compactification-cardinality-at-most-c» (X := (TopologyByExample.OpenLongRay)))
private theorem factMEUJXJZSO23T : Cardinal.mk (sp3FO5F5VUSGME) ≤ Cardinal.continuum :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factEMGS4N55NZXA factDOBQMO75FMUT («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.Helly.Space)) (Y := (spD2RF22KCW3X2)))
private theorem factEJVZPR2PBN2B : TopologyByExample.WeightAtMostContinuum (spD2RF22KCW3X2) := TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.weight_longCircle.trans Cardinal.aleph_one_le_continuum)
private theorem factITG4L6DVLBND : TopologyByExample.WeightAtMostContinuum (sp3FO5F5VUSGME) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factB7Q2SONAZNSJ factEJVZPR2PBN2B («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.Helly.Space)) (Y := (spD2RF22KCW3X2)))
private theorem factZSJOKIAICPIE : ¬(TopologicalSpace.MetrizableSpace (sp3FO5F5VUSGME)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact65CBKLQEFMP6 («conditional_rule.sum-metrizable» (X := (TopologyByExample.Helly.Space)) (Y := (spD2RF22KCW3X2)))
private theorem factNRZQOQJ42MJB : ¬(∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OpenLongRay.not_countableChainCondition
private theorem fact4YRMU56EA6V5 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay) :=
  propLogicBTI3WTX5LYSO _ _ factNRZQOQJ42MJB (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)))
private theorem fact6PS73B5LFXIS : ¬(TopologicalSpace.SeparableSpace (spD2RF22KCW3X2)) :=
  propLogic65OWCPMFE6TS _ _ fact4YRMU56EA6V5 («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.OpenLongRay)))
private theorem factDC5JG53IVOXU : ¬(TopologicalSpace.SeparableSpace (sp3FO5F5VUSGME)) :=
  propLogicEORSNBC7IGRK _ _ _ fact6PS73B5LFXIS («conditional_rule.sum-separable» (X := (TopologyByExample.Helly.Space)) (Y := (spD2RF22KCW3X2)))
private theorem factPOETG7NC6QTN : ¬(∀ S : Set (Set (spD2RF22KCW3X2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic65OWCPMFE6TS _ _ factNRZQOQJ42MJB («conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)))
private theorem factUSMA3NOR3M3P : ¬(∀ S : Set (Set (sp3FO5F5VUSGME)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogicEORSNBC7IGRK _ _ _ factPOETG7NC6QTN («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.Helly.Space)) (Y := (spD2RF22KCW3X2)))
private theorem factDIAN5KLJY6EM : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factHRVL7DIBQ5TE : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h29 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h28 : T2Space TopologyByExample.OpenLongRay := propLogic2ONNXVYZFURY (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) factDIAN5KLJY6EM h29
    exact h28
private theorem factUNCEYRTH5C7K : T1Space TopologyByExample.OpenLongRay :=
  propLogicOVQ5B3QYRHE2 _ _ factHRVL7DIBQ5TE (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
private theorem factQ74HLNCGXS6H : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instCountablyParacompactSpace
private theorem factAGN26JBZK2DK : ¬(ParacompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_paracompactSpace
private theorem factTR3I34IEQ3RQ : ¬(LindelofSpace TopologyByExample.OpenLongRay) :=
  propLogicYBXLQPAK6EFF _ _ _ factQ74HLNCGXS6H factAGN26JBZK2DK (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.OpenLongRay)))
private theorem factNHUPBJ6KSZDK : ¬(FirstCountableTopology (spD2RF22KCW3X2)) :=
  propLogicTEVUGE4BC52B _ _ _ factUNCEYRTH5C7K factTR3I34IEQ3RQ («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem factEJB4L5PLM7ZI : ¬(FirstCountableTopology (sp3FO5F5VUSGME)) :=
  propLogicEORSNBC7IGRK _ _ _ factNHUPBJ6KSZDK («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (spD2RF22KCW3X2)))
private theorem factE763N4FKNJ4K : ¬(SequentialSpace (spD2RF22KCW3X2)) := TopologyByExample.LongCircle.not_sequentialSpace
private theorem factPKUXGHPLNBNU : ¬(FrechetUrysohnSpace (spD2RF22KCW3X2)) :=
  propLogicHSOW4744KAQM _ _ factE763N4FKNJ4K (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (spD2RF22KCW3X2)))
private theorem factHNP4FAHWVB7L : ¬(FrechetUrysohnSpace (sp3FO5F5VUSGME)) :=
  propLogicEORSNBC7IGRK _ _ _ factPKUXGHPLNBNU («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Helly.Space)) (Y := (spD2RF22KCW3X2)))
private theorem fact53TB4NYJ2RTS : ¬(SequentialSpace (sp3FO5F5VUSGME)) :=
  propLogicEORSNBC7IGRK _ _ _ factE763N4FKNJ4K («conditional_rule.sum-sequential» (X := (TopologyByExample.Helly.Space)) (Y := (spD2RF22KCW3X2)))
private theorem factU3GB6ULNG6PR : ¬(TopologyByExample.CountablyTightSpace (spD2RF22KCW3X2)) := TopologyByExample.CompactHausdorff.longCircle_not_countablyTight
private theorem fact6354GH7JJFRE : ¬(TopologyByExample.CountablyTightSpace (sp3FO5F5VUSGME)) :=
  propLogicEORSNBC7IGRK _ _ _ factU3GB6ULNG6PR («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Helly.Space)) (Y := (spD2RF22KCW3X2)))
private theorem factXDSGXKHRDHY7 : TopologyByExample.RadialSpace (spD2RF22KCW3X2) := TopologyByExample.CompactHausdorff.longCircle_radial
private theorem factISCUMVVOFKHV : TopologyByExample.RadialSpace (sp3FO5F5VUSGME) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact3QMZTUJTHBIP factXDSGXKHRDHY7 («conditional_rule.sum-radial» (X := (TopologyByExample.Helly.Space)) (Y := (spD2RF22KCW3X2)))
private theorem factDKR2ACZWJNJ2 : FirstCountableTopology TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instFirstCountableTopology
private theorem factO4I6DT6P2TF2 : SeqCompactSpace (spD2RF22KCW3X2) :=
  propLogicDA662PRTXB2T _ _ factDKR2ACZWJNJ2 («conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem factYWKPY2H2WF6Z : SeqCompactSpace (sp3FO5F5VUSGME) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factVYGS5PGUWMYV factO4I6DT6P2TF2 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.Helly.Space)) (Y := (spD2RF22KCW3X2)))
private theorem factJFYKFVQYSYXJ : TopologyByExample.HasNontrivialConvergentSequence (sp3FO5F5VUSGME) :=
  propLogic6MSAPPXFRMD7 _ _ _ Shared01.factWUNE4IIRDDG3 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.Helly.Space)) (Y := (spD2RF22KCW3X2)))
private theorem factTH4KO2XCZMLJ : ¬(TopologyByExample.ContainsBetaNat (spD2RF22KCW3X2)) :=
  propLogic2LID34P6SCUI _ _ factXDSGXKHRDHY7 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-radial» (X := (spD2RF22KCW3X2)))
private theorem factU2NQ6K6ZC4LM : ¬(TopologyByExample.ContainsBetaNat (sp3FO5F5VUSGME)) :=
  propLogicSDYYPOFVIXUN _ _ _ Shared01.factQVCHBRIFVZHN factTH4KO2XCZMLJ («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.Helly.Space)) (Y := (spD2RF22KCW3X2)))
private theorem factCUYWMMRSESAT : ¬(PerfectlyNormalSpace (sp3FO5F5VUSGME)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factNLV2U3WPK5HJ («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.Helly.Space)) (Y := (spD2RF22KCW3X2)))
private theorem factL7XXMFPL4F2J : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3FO5F5VUSGME)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact3LUOAQLE76T3 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.Helly.Space)) (Y := (spD2RF22KCW3X2)))
private theorem factHC5U4NIEVBQN : ¬(CompletelyNormalSpace (sp3FO5F5VUSGME)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factK7EQZ7JVTK5G («conditional_rule.sum-completely-normal» (X := (TopologyByExample.Helly.Space)) (Y := (spD2RF22KCW3X2)))
private theorem factJL3GBS6A6YOH : ¬(TopologyByExample.HereditarilySeparableSpace (sp3FO5F5VUSGME)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact4DGTQ2BEY3LT («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.Helly.Space)) (Y := (spD2RF22KCW3X2)))
private theorem factEJPOSGC22SAQ : ¬(TopologyByExample.ScatteredSpace (sp3FO5F5VUSGME)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factKFBHHXQGKG22 («conditional_rule.sum-scattered» (X := (TopologyByExample.Helly.Space)) (Y := (spD2RF22KCW3X2)))
private theorem factOGHDMKSDJG24 : ¬(ZeroDimensionalSpace (sp3FO5F5VUSGME)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factIHLEG57BBU3F («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (spD2RF22KCW3X2)))
private theorem factGIJXDM5ICMIC : ¬(ExtremallyDisconnected (sp3FO5F5VUSGME)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact5RDMA5SGTLY2 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.Helly.Space)) (Y := (spD2RF22KCW3X2)))
private theorem factLWSDMLVQXZKO : ¬(TopologyByExample.FSpace (sp3FO5F5VUSGME)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factKHRMCBE752CR («conditional_rule.sum-f-space» (X := (TopologyByExample.Helly.Space)) (Y := (spD2RF22KCW3X2)))
private theorem fact7YDBE7P2X2UL : CompactSpace (spD2RF22KCW3X2) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem factCYVGGE2T5ZLO : ¬(∃ o : LinearOrder (sp3FO5F5VUSGME), @OrderTopology (sp3FO5F5VUSGME) _ o.toPreorder) :=
  propLogic2ZOTYS5NKFXK _ _ _ _ _ Shared01.fact3IBJFTWI3RUR fact7YDBE7P2X2UL Shared01.factGPLGFUPIBT24 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.Helly.Space)) (Y := (spD2RF22KCW3X2)))
private theorem fact6UOYEIARX7KX : ¬(TopologyByExample.DyadicSpace (sp3FO5F5VUSGME)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factGFBWPIXXCZBY («conditional_rule.sum-dyadic» (X := (TopologyByExample.Helly.Space)) (Y := (spD2RF22KCW3X2)))
private theorem factKJP6UZCMA3BZ : ¬(TopologyByExample.EberleinCompactSpace (sp3FO5F5VUSGME)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factIEKGLHO7YNQF («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.Helly.Space)) (Y := (spD2RF22KCW3X2)))
private theorem fact72IDTQDQBODT : ¬(TopologyByExample.CorsonCompactSpace (sp3FO5F5VUSGME)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factUWHX45Y3O24W («conditional_rule.sum-corson-compact» (X := (TopologyByExample.Helly.Space)) (Y := (spD2RF22KCW3X2)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionMUVINPMIHQEM : Nonempty TopologyByExample.Helly.Space := by
  have h82 : Nonempty TopologyByExample.Helly.Space := inferInstance
  exact h82
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2N6CL2QKITK5 : Nonempty (spD2RF22KCW3X2) := by
  have h84 : Nonempty (spD2RF22KCW3X2) := inferInstance
  exact h84
private theorem factXCZDA2OMWRTI : ¬(PreconnectedSpace (sp3FO5F5VUSGME)) :=
  have _h83 : Nonempty TopologyByExample.Helly.Space := conditionMUVINPMIHQEM
  have _h85 : Nonempty (spD2RF22KCW3X2) := condition2N6CL2QKITK5
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.Helly.Space)) (Y := (spD2RF22KCW3X2)))
private theorem factUKWRQDLDZ5D3 : CompactSpace (sp3FO5F5VUSGME) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact3IBJFTWI3RUR fact7YDBE7P2X2UL («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := (spD2RF22KCW3X2)))
private theorem factSSSCJYWGMKME : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
private theorem factCPTUS6S7DHNH : T2Space (spD2RF22KCW3X2) :=
  propLogicEKXBWKHCEO2D _ _ _ factHRVL7DIBQ5TE factSSSCJYWGMKME («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OpenLongRay)))
private theorem factOGTBGK5O5OFX : T2Space (sp3FO5F5VUSGME) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factCD4GP2WXJEGX factCPTUS6S7DHNH («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := (spD2RF22KCW3X2)))
private theorem fact5RQP6RMGLGGQ : ¬(Finite (spWRD2JUP7WBRR)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factOHPRJDA7YIRE («conditional_rule.sum-finite» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem factW67BNJI6BEY5 : ¬(Countable (spWRD2JUP7WBRR)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factXJDGACULZMVI («conditional_rule.sum-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem factXLYJLOGGEKJ7 : ¬(Cardinal.mk (spWRD2JUP7WBRR) ≤ Cardinal.continuum) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact2HO7HLY4YHD5 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem factDF5X5OUCA6KO : TopologyByExample.WeightAtMostContinuum (spWRD2JUP7WBRR) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact7AN7E5FVROZP Shared01.factB7Q2SONAZNSJ («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem factCIEEVQALS6EI : ¬(TopologicalSpace.MetrizableSpace (spWRD2JUP7WBRR)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factKYGK5RDDCL2C («conditional_rule.sum-metrizable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem factVC7XR7USH376 : TopologicalSpace.SeparableSpace (spWRD2JUP7WBRR) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factJDOIUXKPDRIO Shared01.factSSZ5MT6TJ7TC («conditional_rule.sum-separable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem factCXDMXTGW3JZK : ∀ S : Set (Set (spWRD2JUP7WBRR)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factCR7FAA3VKYFN Shared01.factER6KDFUKZQIX («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem factZBQWDBPBRQAT : ¬(FirstCountableTopology (spWRD2JUP7WBRR)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factE32VTQX4CQDC («conditional_rule.sum-first-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem factUAQ4YGJLSD7E : ¬(FrechetUrysohnSpace (spWRD2JUP7WBRR)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact36KRYYJTUCPN («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem factWDJNDBX5BGSR : ¬(SequentialSpace (spWRD2JUP7WBRR)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factS6ABBSYRORPS («conditional_rule.sum-sequential» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact4XR4Y6FN3Q7B : ¬(TopologyByExample.CountablyTightSpace (spWRD2JUP7WBRR)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factEHPASVSTPCOC («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact2BOEEITRKFVA : ¬(TopologyByExample.RadialSpace (spWRD2JUP7WBRR)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact6OKYGISUKMIL («conditional_rule.sum-radial» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem factVR2AUADKSTRS : ¬(SeqCompactSpace (spWRD2JUP7WBRR)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factW4YYHW3DIBXH («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact23XWAQCU33YV : TopologyByExample.HasNontrivialConvergentSequence (spWRD2JUP7WBRR) :=
  propLogicVQRFM6QVM4GF _ _ _ Shared01.factWY4UQR5BWIAG («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact7KUBOEBM5C3B : TopologyByExample.ContainsBetaNat (spWRD2JUP7WBRR) :=
  propLogicVQRFM6QVM4GF _ _ _ Shared01.factBFKT7AJ4ANJR («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem factJX24REZHCP7C : ¬(PerfectlyNormalSpace (spWRD2JUP7WBRR)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact2HKYZ53EGEC6 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem factLHCGFKR3OBC2 : ¬(TopologyByExample.HereditarilyParacompactSpace (spWRD2JUP7WBRR)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factIU2LDTKF4KUE («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem factI3P3Z4IPZP4Z : ¬(CompletelyNormalSpace (spWRD2JUP7WBRR)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factB4MSE6J7AVFC («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem factKK3X4Q75PAZQ : ¬(TopologyByExample.HereditarilySeparableSpace (spWRD2JUP7WBRR)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factLQXZBE3EB473 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact42J44L7U2EGV : ¬(TopologyByExample.ScatteredSpace (spWRD2JUP7WBRR)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact2RLT4PHHV6CK («conditional_rule.sum-scattered» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem factFMDRLX5DRJLL : ¬(ZeroDimensionalSpace (spWRD2JUP7WBRR)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factDJKT3LRN2HKN («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem factY7QUDDAATOFW : ¬(ExtremallyDisconnected (spWRD2JUP7WBRR)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factMLJIFNBXEYDZ («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem factIMBUOJMF4UYV : ¬(TopologyByExample.FSpace (spWRD2JUP7WBRR)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factMBYB7BLQAXG5 («conditional_rule.sum-f-space» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem factRO4NK25AIUZX : ¬(∃ o : LinearOrder (spWRD2JUP7WBRR), @OrderTopology (spWRD2JUP7WBRR) _ o.toPreorder) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ Shared01.factFOH5VJXEUVIA Shared01.fact3IBJFTWI3RUR Shared01.factHK5TIWP6YFNR («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem factX4QVR7PTPFAC : ¬(TopologyByExample.DyadicSpace (spWRD2JUP7WBRR)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factGFBWPIXXCZBY («conditional_rule.sum-dyadic» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem factUKZER2LGAHZQ : ¬(TopologyByExample.EberleinCompactSpace (spWRD2JUP7WBRR)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factFE22QDB5OKHF («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact7PNT7HLCNPVN : ¬(TopologyByExample.CorsonCompactSpace (spWRD2JUP7WBRR)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factC32RDM2CHI6R («conditional_rule.sum-corson-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionUNXNLW4PTKIB : Nonempty TopologyByExample.ContinuumCube := by
  have h148 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  exact h148
private theorem factFKLAT7RYANZT : ¬(PreconnectedSpace (spWRD2JUP7WBRR)) :=
  have _h149 : Nonempty TopologyByExample.ContinuumCube := conditionUNXNLW4PTKIB
  have _h150 : Nonempty TopologyByExample.Helly.Space := conditionMUVINPMIHQEM
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem factDEV7JLSPUUVI : CompactSpace (spWRD2JUP7WBRR) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factFOH5VJXEUVIA Shared01.fact3IBJFTWI3RUR («conditional_rule.sum-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem factZ6R3SLVXQUBG : T2Space (spWRD2JUP7WBRR) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factFAWZ44ORGYQK Shared01.factCD4GP2WXJEGX («conditional_rule.sum-t2» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem factBJTTW6TFWGPK : ¬(Finite (spDQC2GEG55HYO)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact3CE6M4MMPAFG («conditional_rule.sum-finite» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem factBD7WJ5D44OYS : ¬(Countable (spDQC2GEG55HYO)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factD7QUAD73OWKW («conditional_rule.sum-countable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem factYRKKG6A4YJBW : ¬(Cardinal.mk (spDQC2GEG55HYO) ≤ Cardinal.continuum) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factBAMQ2XO5ER4W («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem factIDKHYM6AD6CL : CompletelyRegularSpace TopologyByExample.BetaNatIdentifiedPair.Space :=
  propLogicOVQ5B3QYRHE2 _ _ Shared01.factIBHINF43JPSX (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem factCXPMW4UHEHND : RegularSpace TopologyByExample.BetaNatIdentifiedPair.Space :=
  propLogic2ONNXVYZFURY _ _ factIDKHYM6AD6CL (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem factOAHO6OSBJ56A : TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaNatIdentifiedPair.Space :=
  propLogicIRMZMUXRMMDI _ _ _ Shared01.fact33455CIW4SBV factCXPMW4UHEHND (fun _ _ ↦ «conditional_rule.separable-regular-implies-weight-at-most-c» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem factDEMFQDSXUO4R : TopologyByExample.WeightAtMostContinuum (spDQC2GEG55HYO) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factOAHO6OSBJ56A Shared01.factY5QPUHW3FPHS («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem factSH6O7P2RWKZB : ¬(TopologicalSpace.MetrizableSpace (spDQC2GEG55HYO)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factB2NZ7ORCGMRI («conditional_rule.sum-metrizable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem factDNBLLBBCSFC2 : ¬(TopologicalSpace.SeparableSpace (spDQC2GEG55HYO)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factWRY7X774W73U («conditional_rule.sum-separable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem factXF6KZIJG6BRV : ¬(∀ S : Set (Set (spDQC2GEG55HYO)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factZLAKA3WRIOOA («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact7L454PS5XG5N : ¬(FirstCountableTopology (spDQC2GEG55HYO)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factENIQA4ZVMHKO («conditional_rule.sum-first-countable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem factG3W254NAJRXQ : ¬(FrechetUrysohnSpace (spDQC2GEG55HYO)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factTEWNLTYGZT6S («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem factXV2YPZ7OSCDW : ¬(SequentialSpace (spDQC2GEG55HYO)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factY3XHL4YY2AIQ («conditional_rule.sum-sequential» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem factIFL4SP2UJKEW : ¬(TopologyByExample.CountablyTightSpace (spDQC2GEG55HYO)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factQ7H3CQQNAACT («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem factMWPVWMNDZACQ : ¬(TopologyByExample.RadialSpace (spDQC2GEG55HYO)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact5BRSFUA2NHEN («conditional_rule.sum-radial» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem factQTHIUZEC65AD : ¬(SeqCompactSpace (spDQC2GEG55HYO)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factX7TCQBDTIWNS («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem factCK54MN4LZNTT : ¬(TopologyByExample.HasNontrivialConvergentSequence (spDQC2GEG55HYO)) :=
  propLogicJZ4QQWTL2QRT _ _ _ Shared01.fact4XXTBPXU3VPN Shared01.factSPAVVV7HNBWW («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem factZBSZIOK6DFNA : TopologyByExample.ContainsBetaNat (spDQC2GEG55HYO) :=
  propLogicVQRFM6QVM4GF _ _ _ Shared01.factOJAJUNFMVFHD («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem factJ7CK6WLLEGJD : ¬(PerfectlyNormalSpace (spDQC2GEG55HYO)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factGMTL7KC43W6P («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem factU3BO3PD3VWU6 : ¬(TopologyByExample.HereditarilyParacompactSpace (spDQC2GEG55HYO)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact7MNS5FRTBD63 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem factHDF6XG6QGD45 : ¬(CompletelyNormalSpace (spDQC2GEG55HYO)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact3GRTISVV4AZD («conditional_rule.sum-completely-normal» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem factOL6GW6MUZ5HN : ¬(TopologyByExample.HereditarilySeparableSpace (spDQC2GEG55HYO)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factTDRBNWLGCOLS («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem factKH7XG5MDN2UK : ¬(TopologyByExample.ScatteredSpace (spDQC2GEG55HYO)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact75MDZNUD2WJT («conditional_rule.sum-scattered» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact66AV4SAU3XND : ZeroDimensionalSpace (spDQC2GEG55HYO) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factIBHINF43JPSX Shared01.factGVXWMFT5DXRW («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem factUBFB4Y4HBSZ6 : ¬(ExtremallyDisconnected (spDQC2GEG55HYO)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factNOUEDAWUNIOE («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact62WOTZF7ADQI : ¬(TopologyByExample.FSpace (spDQC2GEG55HYO)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact3OII5DAZIVAR («conditional_rule.sum-f-space» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem factNLGB2JKIBNHY : ¬(∃ o : LinearOrder (spDQC2GEG55HYO), @OrderTopology (spDQC2GEG55HYO) _ o.toPreorder) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ Shared01.factM7BUSHEF6DDP Shared01.factWHTSTPQ6AL3B Shared01.factNT6KIWTQVDKC («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem factWH7I4DHGXFH4 : ¬(TopologyByExample.DyadicSpace (spDQC2GEG55HYO)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factVWIFJT76DP4D («conditional_rule.sum-dyadic» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem factHEI5CZEPZ6KJ : ¬(TopologyByExample.EberleinCompactSpace (spDQC2GEG55HYO)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factBYHPA7PYVZQI («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem factDFV6WLBZMD2V : ¬(TopologyByExample.CorsonCompactSpace (spDQC2GEG55HYO)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factNW37YO6KWKOF («conditional_rule.sum-corson-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionWAZTCQP5FTE2 : Nonempty TopologyByExample.BetaNatIdentifiedPair.Space := by
  have h217 : Nonempty TopologyByExample.BetaNatIdentifiedPair.Space := TopologyByExample.BetaNatIdentifiedPair.nonempty_space
  exact h217
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionB63TZD3M3RVH : Nonempty TopologyByExample.StoneCechRemainder := by
  have h219 : Nonempty TopologyByExample.StoneCechRemainder := inferInstance
  exact h219
private theorem factQ4F4F3PGJH7O : ¬(PreconnectedSpace (spDQC2GEG55HYO)) :=
  have _h218 : Nonempty TopologyByExample.BetaNatIdentifiedPair.Space := conditionWAZTCQP5FTE2
  have _h220 : Nonempty TopologyByExample.StoneCechRemainder := conditionB63TZD3M3RVH
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem factYPSKGX2IO2CO : CompactSpace (spDQC2GEG55HYO) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factM7BUSHEF6DDP Shared01.factWHTSTPQ6AL3B («conditional_rule.sum-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem factLJELADYR3CWT : T2Space (spDQC2GEG55HYO) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact36FBSPNMDF4R Shared01.factE7TZOPU76QGH («conditional_rule.sum-t2» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact63IPTVWJLVYB : ¬(Finite (sp3JRBSDDHRCST)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact3CE6M4MMPAFG («conditional_rule.sum-finite» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem factCFIHHXH5QDHS : ¬(Countable (sp3JRBSDDHRCST)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factD7QUAD73OWKW («conditional_rule.sum-countable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem factFZRIYU4MO5BH : ¬(Cardinal.mk (sp3JRBSDDHRCST) ≤ Cardinal.continuum) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factBAMQ2XO5ER4W («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem factATGXRIBXORNA : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.MeasureAlgebraTwoToC.Space) := TopologyByExample.MeasureAlgebraTwoToC.not_weightAtMostContinuum
private theorem fact552U2XODTZGX : ¬(TopologyByExample.WeightAtMostContinuum (sp3JRBSDDHRCST)) :=
  propLogicFV2LFWBCLOWO _ _ _ factATGXRIBXORNA («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem factL5T4M4IWBL7C : ¬(TopologicalSpace.MetrizableSpace (sp3JRBSDDHRCST)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factB2NZ7ORCGMRI («conditional_rule.sum-metrizable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem factQYK57OLJ5DWI : ¬(TopologicalSpace.SeparableSpace TopologyByExample.MeasureAlgebraTwoToC.Space) := TopologyByExample.MeasureAlgebraTwoToC.not_separableSpace
private theorem factGAHKOK4YXN5F : ¬(TopologicalSpace.SeparableSpace (sp3JRBSDDHRCST)) :=
  propLogicFV2LFWBCLOWO _ _ _ factQYK57OLJ5DWI («conditional_rule.sum-separable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem factBL37HZAJN3WS : ∀ S : Set (Set TopologyByExample.MeasureAlgebraTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := TopologyByExample.MeasureAlgebraTwoToC.countableChainCondition
private theorem fact3VSZYG2ABVQY : ∀ S : Set (Set (sp3JRBSDDHRCST)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factCQLZPRKDMRNG factBL37HZAJN3WS («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem factDSCMVBM6PGEO : ¬(FirstCountableTopology (sp3JRBSDDHRCST)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factENIQA4ZVMHKO («conditional_rule.sum-first-countable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem factZTJ6CPKNBEG5 : ¬(FrechetUrysohnSpace (sp3JRBSDDHRCST)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factTEWNLTYGZT6S («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem factDDKK5SLQ43ZX : ¬(SequentialSpace (sp3JRBSDDHRCST)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factY3XHL4YY2AIQ («conditional_rule.sum-sequential» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem factSQGDCM4PN5TQ : ¬(TopologyByExample.CountablyTightSpace (sp3JRBSDDHRCST)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factQ7H3CQQNAACT («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact63FQDYFGS2J6 : ¬(TopologyByExample.RadialSpace (sp3JRBSDDHRCST)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact5BRSFUA2NHEN («conditional_rule.sum-radial» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem factUPYFL3XYT7UP : ¬(SeqCompactSpace (sp3JRBSDDHRCST)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factX7TCQBDTIWNS («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem factX2M3DFPTYRXF : ExtremallyDisconnected TopologyByExample.MeasureAlgebraTwoToC.Space := TopologyByExample.MeasureAlgebraTwoToC.extremallyDisconnected
private theorem factMS67YG365F26 : T2Space TopologyByExample.MeasureAlgebraTwoToC.Space := TopologyByExample.MeasureAlgebraTwoToC.t2Space
private theorem fact45KCRNM6IEGW : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.MeasureAlgebraTwoToC.Space :=
  propLogicB6XQEAJICZUX _ _ _ factX2M3DFPTYRXF factMS67YG365F26 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact3JKHFIN7GAJF : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic27A7SAUGIGCQ _ _ fact45KCRNM6IEGW (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact2V4X27OWWWSV : ¬(TopologyByExample.HasNontrivialConvergentSequence (sp3JRBSDDHRCST)) :=
  propLogicJZ4QQWTL2QRT _ _ _ Shared01.fact4XXTBPXU3VPN fact3JKHFIN7GAJF («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem factX7B6SY7D36G6 : TopologyByExample.ContainsBetaNat (sp3JRBSDDHRCST) :=
  propLogicVQRFM6QVM4GF _ _ _ Shared01.factOJAJUNFMVFHD («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem factV7P6EZS6RSUF : ¬(PerfectlyNormalSpace (sp3JRBSDDHRCST)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factGMTL7KC43W6P («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem factTPHUCHSBGAWY : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3JRBSDDHRCST)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact7MNS5FRTBD63 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem factE5L7GKINVL44 : ¬(CompletelyNormalSpace (sp3JRBSDDHRCST)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact3GRTISVV4AZD («conditional_rule.sum-completely-normal» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem factJCHUIBSDJDXB : ¬(TopologyByExample.HereditarilySeparableSpace (sp3JRBSDDHRCST)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factTDRBNWLGCOLS («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem factJMXC27IRD4YD : ¬(TopologyByExample.ScatteredSpace (sp3JRBSDDHRCST)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact75MDZNUD2WJT («conditional_rule.sum-scattered» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem factOBVZ3DVLWNZL : CompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space := TopologyByExample.MeasureAlgebraTwoToC.compactSpace
private theorem fact37VPURKKQ62R : TopologyByExample.CompactTests.KOmega false TopologyByExample.MeasureAlgebraTwoToC.Space :=
  propLogic2ONNXVYZFURY _ _ factOBVZ3DVLWNZL (fun _ ↦ «conditional_rule.compact-implies-k-omega-1-space» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact62ZUKUYTVPUV : TopologyByExample.KCSquare TopologyByExample.MeasureAlgebraTwoToC.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factMS67YG365F26 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem factRSNIWMU3NYHR : TopologyByExample.SemiregularSpace TopologyByExample.MeasureAlgebraTwoToC.Space :=
  propLogicVXPYTCAQVOBL _ _ _ fact37VPURKKQ62R fact62ZUKUYTVPUV (fun h1 _ ↦ «conditional_rule.k-omega-1-space-kc-square-implies-semiregular» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) (h1 := h1))
private theorem factMZIIVWEHILFF : ZeroDimensionalSpace TopologyByExample.MeasureAlgebraTwoToC.Space :=
  propLogicVXPYTCAQVOBL _ _ _ factX2M3DFPTYRXF factRSNIWMU3NYHR (fun _ _ ↦ «conditional_rule.extremally-disconnected-semiregular-implies-zero-dimensional» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact4AQILXRH7ZPJ : ZeroDimensionalSpace (sp3JRBSDDHRCST) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factIBHINF43JPSX factMZIIVWEHILFF («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem factYP5HARKX2KTV : ¬(ExtremallyDisconnected (sp3JRBSDDHRCST)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factNOUEDAWUNIOE («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem factLRT4CZA7ST3Z : ¬(TopologyByExample.FSpace (sp3JRBSDDHRCST)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact3OII5DAZIVAR («conditional_rule.sum-f-space» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem factOZKRDVSLGGK7 : ¬(∃ o : LinearOrder (sp3JRBSDDHRCST), @OrderTopology (sp3JRBSDDHRCST) _ o.toPreorder) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ Shared01.factM7BUSHEF6DDP factOBVZ3DVLWNZL Shared01.factNT6KIWTQVDKC («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact7TFDVVSFIETC : ¬(TopologyByExample.DyadicSpace (sp3JRBSDDHRCST)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factVWIFJT76DP4D («conditional_rule.sum-dyadic» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact7IEPPJ6OZ7S3 : ¬(TopologyByExample.EberleinCompactSpace (sp3JRBSDDHRCST)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factBYHPA7PYVZQI («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem factCZ3F2WBUGVHE : ¬(TopologyByExample.CorsonCompactSpace (sp3JRBSDDHRCST)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factNW37YO6KWKOF («conditional_rule.sum-corson-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionYMCI5FJEA65Y : Nonempty TopologyByExample.MeasureAlgebraTwoToC.Space := by
  have h294 : Nonempty TopologyByExample.MeasureAlgebraTwoToC.Space := TopologyByExample.MeasureAlgebraTwoToC.nonempty
  exact h294
private theorem fact4Z4VZLMP5Q2M : ¬(PreconnectedSpace (sp3JRBSDDHRCST)) :=
  have _h293 : Nonempty TopologyByExample.BetaNatIdentifiedPair.Space := conditionWAZTCQP5FTE2
  have _h295 : Nonempty TopologyByExample.MeasureAlgebraTwoToC.Space := conditionYMCI5FJEA65Y
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem factIP4CD6BUHIJG : CompactSpace (sp3JRBSDDHRCST) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factM7BUSHEF6DDP factOBVZ3DVLWNZL («conditional_rule.sum-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem factB5P2MM6FA6DC : T2Space (sp3JRBSDDHRCST) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact36FBSPNMDF4R factMS67YG365F26 («conditional_rule.sum-t2» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem factSDOSLHRQROHP : ¬(IndiscreteTopology TopologyByExample.StoneCechRemainder) :=
  propLogicHSOW4744KAQM _ _ Shared01.fact5NBAPGMBOVZT (fun _ ↦ «conditional_rule.indiscrete-implies-sequentially-compact» (X := (TopologyByExample.StoneCechRemainder)))
private theorem factFXAB4KM4LRXF : ¬(PreconnectedSpace TopologyByExample.StoneCechRemainder) :=
  propLogicT6Q6UI2ZKA6R _ _ _ Shared01.factGVXWMFT5DXRW factSDOSLHRQROHP (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.StoneCechRemainder)))
private theorem fact4FQ5BALIHTIG : ¬(Finite TopologyByExample.MeasureAlgebraTwoToC.Space) := TopologyByExample.MeasureAlgebraTwoToC.not_finite
private theorem factAEMGDH2IMVIX : ¬(Countable TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogicHSOW4744KAQM _ _ factQYK57OLJ5DWI (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem factG5ZZTJVNEIDC : ¬(Cardinal.mk TopologyByExample.MeasureAlgebraTwoToC.Space ≤ 2 ^ Cardinal.continuum) := TopologyByExample.CardinalityOnlyMainClosures.measureAlgebraTwoToC_not_cardinalityAtMostTwoToC
private theorem factHRK24PLJL73N : ¬(Cardinal.mk TopologyByExample.MeasureAlgebraTwoToC.Space ≤ Cardinal.continuum) :=
  propLogicBTI3WTX5LYSO _ _ factG5ZZTJVNEIDC (fun h1 ↦ «conditional_rule.cardinality-at-most-c-implies-cardinality-at-most-2-to-c» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) (h1 := h1))
private theorem factQJMUBC5CERK2 : CountablyCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space :=
  propLogic2ONNXVYZFURY _ _ factOBVZ3DVLWNZL (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact4IIBAULPXS4I : ¬(PerfectlyNormalSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogicZZGHTQPGM6GV _ _ _ factQJMUBC5CERK2 factATGXRIBXORNA (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-weight-at-most-c» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem factCMNE3R3E46T2 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogicHSOW4744KAQM _ _ fact4IIBAULPXS4I (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem factAEWVFSTSCHVT : T1Space TopologyByExample.MeasureAlgebraTwoToC.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factMS67YG365F26 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem factLTEOFYFI33CW : ¬(FirstCountableTopology TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogicDDLLHAHM7F4X _ _ _ _ factOBVZ3DVLWNZL factAEWVFSTSCHVT factHRK24PLJL73N (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem factSEAPLL4ICMDK : ¬(DiscreteTopology TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogicYBXLQPAK6EFF _ _ _ factOBVZ3DVLWNZL fact4FQ5BALIHTIG (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem factCR5CFOUUCDOR : ¬(FrechetUrysohnSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic7P4VMALEVM6E _ _ _ fact45KCRNM6IEGW factSEAPLL4ICMDK (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem factY7IGX4JHQP4L : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogicHKHN2HIVS2UO _ _ _ _ _ factOBVZ3DVLWNZL factMS67YG365F26 factBL37HZAJN3WS factATGXRIBXORNA (fun _ _ _ h4 ↦ «conditional_rule.compact-t2-countably-tight-ccc-implies-weight-at-most-c» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) (h4 := h4))
private theorem factNMBMBJSOKTQQ : ¬(SequentialSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogicBTI3WTX5LYSO _ _ factY7IGX4JHQP4L (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem factBWC4AFCQW3OP : ¬(SeqCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogicHKHN2HIVS2UO _ _ _ _ _ factOBVZ3DVLWNZL factMS67YG365F26 factBL37HZAJN3WS factATGXRIBXORNA (fun _ _ _ h4 ↦ «conditional_rule.compact-t2-sequentially-compact-ccc-implies-weight-at-most-c» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) (h4 := h4))
private theorem factMVTCPYBO3LEU : ¬(TopologyByExample.RadialSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogicZZGHTQPGM6GV _ _ _ factOBVZ3DVLWNZL factBWC4AFCQW3OP (fun _ _ ↦ «conditional_rule.compact-radial-implies-sequentially-compact» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem factNIJFWAVALS3K : TopologyByExample.ContainsBetaNat TopologyByExample.MeasureAlgebraTwoToC.Space :=
  propLogicX6PLR5SH6FP3 _ _ _ _ _ factOBVZ3DVLWNZL factMS67YG365F26 factBL37HZAJN3WS factATGXRIBXORNA (fun _ _ h3 h4 ↦ «conditional_rule.compact-t2-ccc-not-contains-beta-nat-implies-weight-at-most-c» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) (h3 := h3) (h4 := h4))
private theorem factNGLSLCG4CXDT : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic5WFBFOOQH3TN _ _ factNIJFWAVALS3K (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-hereditarily-paracompact» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem factU4J3DXA33KAK : ¬(CompletelyNormalSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic27A7SAUGIGCQ _ _ factNIJFWAVALS3K (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact3CMLLOOEVAIY : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogicHSOW4744KAQM _ _ factQYK57OLJ5DWI (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem factZW5FEUZEXMVY : ¬(TopologyByExample.ScatteredSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogicYBXLQPAK6EFF _ _ _ factBL37HZAJN3WS factQYK57OLJ5DWI (fun _ h2 ↦ «conditional_rule.scattered-ccc-implies-separable» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) (h2 := h2))
private theorem factVHQ5L2BNI6FF : TopologyByExample.FSpace TopologyByExample.MeasureAlgebraTwoToC.Space :=
  propLogic2ONNXVYZFURY _ _ factX2M3DFPTYRXF (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factTL7TGPRRA3PP : ¬(∃ o : LinearOrder TopologyByExample.MeasureAlgebraTwoToC.Space, @OrderTopology TopologyByExample.MeasureAlgebraTwoToC.Space _ o.toPreorder) := by
  have h344 : (∃ o : LinearOrder TopologyByExample.MeasureAlgebraTwoToC.Space, @OrderTopology TopologyByExample.MeasureAlgebraTwoToC.Space _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space) → (SeqCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.MeasureAlgebraTwoToC.Space
    intro h1 h2
    let : CountablyCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space)
    | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space)
  have h343 : ¬(∃ o : LinearOrder TopologyByExample.MeasureAlgebraTwoToC.Space, @OrderTopology TopologyByExample.MeasureAlgebraTwoToC.Space _ o.toPreorder) := propLogicYBXLQPAK6EFF (CountablyCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space) (∃ o : LinearOrder TopologyByExample.MeasureAlgebraTwoToC.Space, @OrderTopology TopologyByExample.MeasureAlgebraTwoToC.Space _ o.toPreorder) (SeqCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space) factQJMUBC5CERK2 factBWC4AFCQW3OP h344
  exact h343
private theorem factIWQOKYVEOBR2 : ¬(TopologyByExample.DyadicSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogicVAIWCZCIORJ4 _ _ _ fact4FQ5BALIHTIG fact3JKHFIN7GAJF (fun _ h2 ↦ «conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) (h2 := h2))
private theorem factVTDIZKGZUAPH : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogicYBXLQPAK6EFF _ _ _ factBL37HZAJN3WS factCMNE3R3E46T2 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) (h2 := h2))
private theorem factBP6AC46LRQSN : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogicHSOW4744KAQM _ _ factCR5CFOUUCDOR (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem factPHSDCL7TB2HE : TotallySeparatedSpace TopologyByExample.MeasureAlgebraTwoToC.Space :=
  propLogicVXPYTCAQVOBL _ _ _ factX2M3DFPTYRXF factMS67YG365F26 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem factQRK4CJ6FZVEN : TotallyDisconnectedSpace TopologyByExample.MeasureAlgebraTwoToC.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factPHSDCL7TB2HE (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem factYE2FEJBHAZ6M : ¬(PreconnectedSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factQRK4CJ6FZVEN factSEAPLL4ICMDK (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem factS2IKXOGZE7N4 : TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space :=
  have _h360 : Nonempty TopologyByExample.Helly.Space := conditionMUVINPMIHQEM
  propLogicOVQ5B3QYRHE2 _ _ Shared01.factJDXJ3TEIZWEV (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.Helly.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionTMWPOO24U676 : Nonempty TopologyByExample.OpenLongRay := by
  have h364 : Nonempty TopologyByExample.OpenLongRay := inferInstance
  exact h364
private theorem factCQ32UEHTP5IS : TopologyByExample.HasClosedPoint TopologyByExample.OpenLongRay :=
  have _h365 : Nonempty TopologyByExample.OpenLongRay := conditionTMWPOO24U676
  propLogicOVQ5B3QYRHE2 _ _ factUNCEYRTH5C7K (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.OpenLongRay)))
private theorem fact4OMAANSW3OAS : TopologyByExample.HasClosedPoint (spD2RF22KCW3X2) :=
  propLogicQM2ZADIZB74N _ _ factCQ32UEHTP5IS («conditional_rule.one-point-compactification-has-closed-point» (X := (TopologyByExample.OpenLongRay)))
private theorem factKIVVQVPCVQXV : ¬(SecondCountableTopology (spNC56FOKHYAV4)) :=
  propLogicAWYAJSLNZPFD _ _ _ _ _ factS2IKXOGZE7N4 fact4OMAANSW3OAS Shared01.factDU54PNYRSXMA («conditional_rule.wedge-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := (spD2RF22KCW3X2)))
private theorem fact3IADRK2352DK : ¬(Finite (spNC56FOKHYAV4)) :=
  propLogicHSOW4744KAQM _ _ factKIVVQVPCVQXV (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (spNC56FOKHYAV4)))
private theorem factYPJK742ZRN4Q : ¬(Countable (spNC56FOKHYAV4)) :=
  propLogicGBQ5FYZVU3G2 _ _ _ _ _ factS2IKXOGZE7N4 fact4OMAANSW3OAS Shared01.factRMK44LP7DE5L («conditional_rule.wedge-countable» (X := (TopologyByExample.Helly.Space)) (Y := (spD2RF22KCW3X2)))
private theorem fact3QY56BN2T7RK : Cardinal.mk (spNC56FOKHYAV4) ≤ Cardinal.continuum :=
  propLogic46PKNTAQLXCM _ _ _ _ _ factS2IKXOGZE7N4 fact4OMAANSW3OAS Shared01.factEMGS4N55NZXA factDOBQMO75FMUT («conditional_rule.wedge-cardinality-at-most-c» (X := (TopologyByExample.Helly.Space)) (Y := (spD2RF22KCW3X2)))
private theorem factKMUEMTN4OPGU : TopologyByExample.WeightAtMostContinuum (spNC56FOKHYAV4) :=
  propLogicWCOUL6QGTS24 _ _ _ _ _ factS2IKXOGZE7N4 fact4OMAANSW3OAS Shared01.factB7Q2SONAZNSJ factEJVZPR2PBN2B («conditional_rule.wedge-weight-at-most-c» (X := (TopologyByExample.Helly.Space)) (Y := (spD2RF22KCW3X2)))
private theorem factDLYWZ2KJGPI7 : ¬(TopologicalSpace.MetrizableSpace (spNC56FOKHYAV4)) :=
  propLogicAWYAJSLNZPFD _ _ _ _ _ factS2IKXOGZE7N4 fact4OMAANSW3OAS Shared01.fact65CBKLQEFMP6 («conditional_rule.wedge-metrizable» (X := (TopologyByExample.Helly.Space)) (Y := (spD2RF22KCW3X2)))
private theorem factU7AAFNBO6UDT : ¬(TopologicalSpace.SeparableSpace (spNC56FOKHYAV4)) :=
  propLogicDQWBWCXTILRU _ _ _ _ _ factS2IKXOGZE7N4 fact4OMAANSW3OAS fact6PS73B5LFXIS («conditional_rule.wedge-separable» (X := (TopologyByExample.Helly.Space)) (Y := (spD2RF22KCW3X2)))
private theorem factXSPIZFIHV34O : ¬(∀ S : Set (Set (spNC56FOKHYAV4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic6FZYLLB2UDBC _ _ _ _ _ factS2IKXOGZE7N4 fact4OMAANSW3OAS factPOETG7NC6QTN («conditional_rule.wedge-countable-chain-condition» (X := (TopologyByExample.Helly.Space)) (Y := (spD2RF22KCW3X2)))
private theorem factEF27PJD63674 : ¬(FirstCountableTopology (spNC56FOKHYAV4)) :=
  propLogic6FZYLLB2UDBC _ _ _ _ _ factS2IKXOGZE7N4 fact4OMAANSW3OAS factNHUPBJ6KSZDK («conditional_rule.wedge-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (spD2RF22KCW3X2)))
private theorem factKU6PWI4OA3SS : ¬(FrechetUrysohnSpace (spNC56FOKHYAV4)) :=
  propLogic6FZYLLB2UDBC _ _ _ _ _ factS2IKXOGZE7N4 fact4OMAANSW3OAS factPKUXGHPLNBNU («conditional_rule.wedge-frechet-urysohn» (X := (TopologyByExample.Helly.Space)) (Y := (spD2RF22KCW3X2)))
private theorem factETMZ3UWU7ER4 : ¬(SequentialSpace (spNC56FOKHYAV4)) :=
  propLogicDQWBWCXTILRU _ _ _ _ _ factS2IKXOGZE7N4 fact4OMAANSW3OAS factE763N4FKNJ4K («conditional_rule.wedge-sequential» (X := (TopologyByExample.Helly.Space)) (Y := (spD2RF22KCW3X2)))
private theorem factWQFSBHHVS7KA : ¬(TopologyByExample.CountablyTightSpace (spNC56FOKHYAV4)) :=
  propLogic6FZYLLB2UDBC _ _ _ _ _ factS2IKXOGZE7N4 fact4OMAANSW3OAS factU3GB6ULNG6PR («conditional_rule.wedge-countable-tightness» (X := (TopologyByExample.Helly.Space)) (Y := (spD2RF22KCW3X2)))
private theorem factALMP2J5OMMDF : TopologyByExample.RadialSpace (spNC56FOKHYAV4) :=
  propLogicWCOUL6QGTS24 _ _ _ _ _ factS2IKXOGZE7N4 fact4OMAANSW3OAS Shared01.fact3QMZTUJTHBIP factXDSGXKHRDHY7 («conditional_rule.wedge-radial» (X := (TopologyByExample.Helly.Space)) (Y := (spD2RF22KCW3X2)))
private theorem fact7PXHAU6V27BZ : SeqCompactSpace (spNC56FOKHYAV4) :=
  propLogicWCOUL6QGTS24 _ _ _ _ _ factS2IKXOGZE7N4 fact4OMAANSW3OAS Shared01.factVYGS5PGUWMYV factO4I6DT6P2TF2 («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.Helly.Space)) (Y := (spD2RF22KCW3X2)))
private theorem fact43BYPBDRA2YS : TopologyByExample.HasNontrivialConvergentSequence (spNC56FOKHYAV4) :=
  propLogicOTCWKXC46ZIQ _ _ _ _ _ factS2IKXOGZE7N4 fact4OMAANSW3OAS Shared01.factWUNE4IIRDDG3 («conditional_rule.wedge-has-nontrivial-convergent-sequence» (X := (TopologyByExample.Helly.Space)) (Y := (spD2RF22KCW3X2)))
private theorem factFYE3UGTJMLCB : ¬(TopologyByExample.ContainsBetaNat (spNC56FOKHYAV4)) :=
  propLogicD4BHRVL5I6VR _ _ _ _ _ factS2IKXOGZE7N4 fact4OMAANSW3OAS Shared01.factQVCHBRIFVZHN factTH4KO2XCZMLJ («conditional_rule.wedge-contains-beta-nat» (X := (TopologyByExample.Helly.Space)) (Y := (spD2RF22KCW3X2)))
private theorem factSIB7SHA6JNMS : ¬(PerfectlyNormalSpace (spNC56FOKHYAV4)) :=
  propLogicAWYAJSLNZPFD _ _ _ _ _ factS2IKXOGZE7N4 fact4OMAANSW3OAS Shared01.factNLV2U3WPK5HJ («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.Helly.Space)) (Y := (spD2RF22KCW3X2)))
private theorem factMRBAYJE2LPNR : ¬(TopologyByExample.HereditarilyParacompactSpace (spNC56FOKHYAV4)) :=
  propLogicAWYAJSLNZPFD _ _ _ _ _ factS2IKXOGZE7N4 fact4OMAANSW3OAS Shared01.fact3LUOAQLE76T3 («conditional_rule.wedge-hereditarily-paracompact» (X := (TopologyByExample.Helly.Space)) (Y := (spD2RF22KCW3X2)))
private theorem factHSMRCHQ6NUZN : ¬(CompletelyNormalSpace (spNC56FOKHYAV4)) :=
  propLogicGBQ5FYZVU3G2 _ _ _ _ _ factS2IKXOGZE7N4 fact4OMAANSW3OAS Shared01.factK7EQZ7JVTK5G («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.Helly.Space)) (Y := (spD2RF22KCW3X2)))
private theorem factUAQFKPGR43MW : ¬(TopologyByExample.HereditarilySeparableSpace (spNC56FOKHYAV4)) :=
  propLogicAWYAJSLNZPFD _ _ _ _ _ factS2IKXOGZE7N4 fact4OMAANSW3OAS Shared01.fact4DGTQ2BEY3LT («conditional_rule.wedge-hereditarily-separable» (X := (TopologyByExample.Helly.Space)) (Y := (spD2RF22KCW3X2)))
private theorem factWZW2JGD6IYAH : ¬(TopologyByExample.ScatteredSpace (spNC56FOKHYAV4)) :=
  propLogicAWYAJSLNZPFD _ _ _ _ _ factS2IKXOGZE7N4 fact4OMAANSW3OAS Shared01.factKFBHHXQGKG22 («conditional_rule.wedge-scattered» (X := (TopologyByExample.Helly.Space)) (Y := (spD2RF22KCW3X2)))
private theorem factLHDYOJTDD3HQ : ¬(ZeroDimensionalSpace (spNC56FOKHYAV4)) :=
  propLogicAWYAJSLNZPFD _ _ _ _ _ factS2IKXOGZE7N4 fact4OMAANSW3OAS Shared01.factIHLEG57BBU3F («conditional_rule.wedge-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (spD2RF22KCW3X2)))
private theorem factOMYX7PB64UEE : T2Space (spNC56FOKHYAV4) :=
  propLogicWCOUL6QGTS24 _ _ _ _ _ factS2IKXOGZE7N4 fact4OMAANSW3OAS Shared01.factCD4GP2WXJEGX factCPTUS6S7DHNH («conditional_rule.wedge-t2» (X := (TopologyByExample.Helly.Space)) (Y := (spD2RF22KCW3X2)))
private theorem factJ4YXWAEQLOLY : ¬(TotallySeparatedSpace (spNC56FOKHYAV4)) :=
  propLogicAWYAJSLNZPFD _ _ _ _ _ factS2IKXOGZE7N4 fact4OMAANSW3OAS Shared01.fact52YTN6KII44T («conditional_rule.wedge-totally-separated» (X := (TopologyByExample.Helly.Space)) (Y := (spD2RF22KCW3X2)))
private theorem factHKBEGD7HCWXI : ¬(ExtremallyDisconnected (spNC56FOKHYAV4)) :=
  propLogicPO62FX7M2V75 _ _ _ factOMYX7PB64UEE factJ4YXWAEQLOLY (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (spNC56FOKHYAV4)))
private theorem fact45LI4LY2PU72 : ¬(TopologyByExample.FSpace (spNC56FOKHYAV4)) :=
  propLogicHABJMQKQFIHE _ _ _ _ _ factS2IKXOGZE7N4 fact4OMAANSW3OAS Shared01.factKHRMCBE752CR («conditional_rule.wedge-f-space-reflection» (X := (TopologyByExample.Helly.Space)) (Y := (spD2RF22KCW3X2)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factGZ67ZFKBPCQJ : ¬(∃ o : LinearOrder (spNC56FOKHYAV4), @OrderTopology (spNC56FOKHYAV4) _ o.toPreorder) := by
  have h419 : (∃ o : LinearOrder (spNC56FOKHYAV4), @OrderTopology (spNC56FOKHYAV4) _ o.toPreorder) → (CompletelyNormalSpace (spNC56FOKHYAV4)) := by
    clear * -
    let X : Type _ := spNC56FOKHYAV4
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (spNC56FOKHYAV4))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (spNC56FOKHYAV4))
  have h418 : ¬(∃ o : LinearOrder (spNC56FOKHYAV4), @OrderTopology (spNC56FOKHYAV4) _ o.toPreorder) := propLogicBTI3WTX5LYSO (CompletelyNormalSpace (spNC56FOKHYAV4)) (∃ o : LinearOrder (spNC56FOKHYAV4), @OrderTopology (spNC56FOKHYAV4) _ o.toPreorder) factHSMRCHQ6NUZN h419
  exact h418
private theorem fact4KRUWMKYEE7A : ¬(TopologyByExample.DyadicSpace (spNC56FOKHYAV4)) :=
  propLogicBTI3WTX5LYSO _ _ factXSPIZFIHV34O (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (spNC56FOKHYAV4)))
private theorem factXNGKPQSHVMDI : ¬(TopologyByExample.EberleinCompactSpace (spNC56FOKHYAV4)) :=
  propLogicGBQ5FYZVU3G2 _ _ _ _ _ factS2IKXOGZE7N4 fact4OMAANSW3OAS Shared01.factIEKGLHO7YNQF («conditional_rule.wedge-eberlein-compact» (X := (TopologyByExample.Helly.Space)) (Y := (spD2RF22KCW3X2)))
private theorem factYPPYPLCLNXXT : ¬(TopologyByExample.CorsonCompactSpace (spNC56FOKHYAV4)) :=
  propLogicGBQ5FYZVU3G2 _ _ _ _ _ factS2IKXOGZE7N4 fact4OMAANSW3OAS Shared01.factUWHX45Y3O24W («conditional_rule.wedge-corson-compact» (X := (TopologyByExample.Helly.Space)) (Y := (spD2RF22KCW3X2)))
private theorem factI4UP2RVT34DS : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
private theorem factDN735ZKS3CKJ : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogicHSOW4744KAQM _ _ factI4UP2RVT34DS (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem factRUQ65EJIT5I4 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
private theorem factXDMCQXA3HQ2V : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogicOVQ5B3QYRHE2 _ _ factRUQ65EJIT5I4 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)))
private theorem fact2IA6JFPZ7FDZ : PreconnectedSpace (spD2RF22KCW3X2) :=
  propLogicCKJA4JJI635J _ _ _ factDN735ZKS3CKJ factXDMCQXA3HQ2V («conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.OpenLongRay)))
private theorem factBSIFQ2YVHTZV : PreconnectedSpace (spNC56FOKHYAV4) :=
  propLogic46PKNTAQLXCM _ _ _ _ _ factS2IKXOGZE7N4 fact4OMAANSW3OAS Shared01.fact6IRTXPYGLMN7 fact2IA6JFPZ7FDZ («conditional_rule.wedge-connected» (X := (TopologyByExample.Helly.Space)) (Y := (spD2RF22KCW3X2)))
private theorem factDM72HZALUCUY : CompactSpace (spNC56FOKHYAV4) :=
  propLogic46PKNTAQLXCM _ _ _ _ _ factS2IKXOGZE7N4 fact4OMAANSW3OAS Shared01.fact3IBJFTWI3RUR fact7YDBE7P2X2UL («conditional_rule.wedge-compact» (X := (TopologyByExample.Helly.Space)) (Y := (spD2RF22KCW3X2)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionUWRW5NWSTCKU : Nonempty TopologyByExample.AlexandroffSquare := by
  have h439 : Nonempty TopologyByExample.AlexandroffSquare := inferInstance
  exact h439
private theorem fact4FPXWG7XRR4O : TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare :=
  have _h440 : Nonempty TopologyByExample.AlexandroffSquare := conditionUWRW5NWSTCKU
  propLogicOVQ5B3QYRHE2 _ _ Shared01.factZQX6IDYA3CIK (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.AlexandroffSquare)))
private theorem factNC4R75XTXYBT : ¬(SecondCountableTopology (spNJ6L7BDQNKTF)) :=
  propLogicCOMKXTUXAOLK _ _ _ _ _ fact4FPXWG7XRR4O factS2IKXOGZE7N4 Shared01.factDQ3ODNGGHPG7 («conditional_rule.wedge-second-countable» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem factMWHBCBENUQPL : ¬(Finite (spNJ6L7BDQNKTF)) :=
  propLogicHSOW4744KAQM _ _ factNC4R75XTXYBT (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (spNJ6L7BDQNKTF)))
private theorem fact4MLD6OHTD7L3 : ¬(Countable (spNJ6L7BDQNKTF)) :=
  propLogic756L63QYE452 _ _ _ _ _ fact4FPXWG7XRR4O factS2IKXOGZE7N4 Shared01.fact3J3WBB5FV576 («conditional_rule.wedge-countable» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem factEYB6N54KXLBJ : Cardinal.mk (spNJ6L7BDQNKTF) ≤ Cardinal.continuum :=
  propLogic6QYYBAVIYYYO _ _ _ _ _ fact4FPXWG7XRR4O factS2IKXOGZE7N4 Shared01.factEWCMZ7W3NYDV Shared01.factEMGS4N55NZXA («conditional_rule.wedge-cardinality-at-most-c» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem factHKF3AMYDPU7V : TopologyByExample.WeightAtMostContinuum (spNJ6L7BDQNKTF) :=
  propLogic6VE3T535C3BS _ _ _ _ _ fact4FPXWG7XRR4O factS2IKXOGZE7N4 Shared01.factMNOKCKFFB3NS Shared01.factB7Q2SONAZNSJ («conditional_rule.wedge-weight-at-most-c» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem factOAEXJZLM2Q65 : ¬(TopologicalSpace.MetrizableSpace (spNJ6L7BDQNKTF)) :=
  propLogicCOMKXTUXAOLK _ _ _ _ _ fact4FPXWG7XRR4O factS2IKXOGZE7N4 Shared01.factIVQHR6TJ2TEY («conditional_rule.wedge-metrizable» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem factJCKHWFP3HVID : ¬(TopologicalSpace.SeparableSpace (spNJ6L7BDQNKTF)) :=
  propLogicCOMKXTUXAOLK _ _ _ _ _ fact4FPXWG7XRR4O factS2IKXOGZE7N4 Shared01.factPPHTEE5VIXSR («conditional_rule.wedge-separable» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact5X3IYIOBQ4Q4 : ¬(∀ S : Set (Set (spNJ6L7BDQNKTF)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic756L63QYE452 _ _ _ _ _ fact4FPXWG7XRR4O factS2IKXOGZE7N4 Shared01.factUX2ETHJ7NYSX («conditional_rule.wedge-countable-chain-condition» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact736XXLQASHWX : ¬(FirstCountableTopology (spNJ6L7BDQNKTF)) :=
  propLogic756L63QYE452 _ _ _ _ _ fact4FPXWG7XRR4O factS2IKXOGZE7N4 Shared01.factALWHARIXWMZN («conditional_rule.wedge-first-countable» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact7EJQDDE4IM2R : FrechetUrysohnSpace (spNJ6L7BDQNKTF) :=
  propLogic6QYYBAVIYYYO _ _ _ _ _ fact4FPXWG7XRR4O factS2IKXOGZE7N4 Shared01.fact2BPWZXOFLPLL Shared01.factJ6JPJ3RSHJNV («conditional_rule.wedge-frechet-urysohn» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem factX664F6IALE2U : SequentialSpace (spNJ6L7BDQNKTF) :=
  propLogic6VE3T535C3BS _ _ _ _ _ fact4FPXWG7XRR4O factS2IKXOGZE7N4 Shared01.factJJNK7CLPF6B3 Shared01.factP4NTPMIEM6TP («conditional_rule.wedge-sequential» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem factZNWC4J5Z4UOB : TopologyByExample.CountablyTightSpace (spNJ6L7BDQNKTF) :=
  propLogic6QYYBAVIYYYO _ _ _ _ _ fact4FPXWG7XRR4O factS2IKXOGZE7N4 Shared01.factGEFAVG6FBZHR Shared01.factI725FCJH3NVG («conditional_rule.wedge-countable-tightness» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem factHXSLZLPQ3VVZ : TopologyByExample.RadialSpace (spNJ6L7BDQNKTF) :=
  propLogic6VE3T535C3BS _ _ _ _ _ fact4FPXWG7XRR4O factS2IKXOGZE7N4 Shared01.factUV4ANKHM5FVD Shared01.fact3QMZTUJTHBIP («conditional_rule.wedge-radial» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem factD7HXN5SJCFQF : SeqCompactSpace (spNJ6L7BDQNKTF) :=
  propLogic6VE3T535C3BS _ _ _ _ _ fact4FPXWG7XRR4O factS2IKXOGZE7N4 Shared01.fact4QIM27B2EO2E Shared01.factVYGS5PGUWMYV («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem factHZ6N2ZHPWLLZ : TopologyByExample.HasNontrivialConvergentSequence (spNJ6L7BDQNKTF) :=
  propLogicPVT3DUK26CFV _ _ _ _ _ fact4FPXWG7XRR4O factS2IKXOGZE7N4 Shared01.factYMZMCC7GCRIO («conditional_rule.wedge-has-nontrivial-convergent-sequence» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem factGAC4BITRKODQ : ¬(TopologyByExample.ContainsBetaNat (spNJ6L7BDQNKTF)) :=
  propLogicKRCK3BGM3QIF _ _ _ _ _ fact4FPXWG7XRR4O factS2IKXOGZE7N4 Shared01.fact6MBT7K2KFH3G Shared01.factQVCHBRIFVZHN («conditional_rule.wedge-contains-beta-nat» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact4U6GOXOBB6YT : ¬(PerfectlyNormalSpace (spNJ6L7BDQNKTF)) :=
  propLogicCOMKXTUXAOLK _ _ _ _ _ fact4FPXWG7XRR4O factS2IKXOGZE7N4 Shared01.factA2QEQBUWDNCX («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem factTOWGSJQMJWNE : ¬(TopologyByExample.HereditarilyParacompactSpace (spNJ6L7BDQNKTF)) :=
  propLogicCOMKXTUXAOLK _ _ _ _ _ fact4FPXWG7XRR4O factS2IKXOGZE7N4 Shared01.factLUJRQX5JUUFF («conditional_rule.wedge-hereditarily-paracompact» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem factOTOCH232LSNI : ¬(CompletelyNormalSpace (spNJ6L7BDQNKTF)) :=
  propLogic756L63QYE452 _ _ _ _ _ fact4FPXWG7XRR4O factS2IKXOGZE7N4 Shared01.factXF4ZGH2DA7LT («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem factEFNGTCTDCV73 : ¬(TopologyByExample.HereditarilySeparableSpace (spNJ6L7BDQNKTF)) :=
  propLogicCOMKXTUXAOLK _ _ _ _ _ fact4FPXWG7XRR4O factS2IKXOGZE7N4 Shared01.fact4K6OHSZU25KL («conditional_rule.wedge-hereditarily-separable» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem factAWSADBCY4YXQ : ¬(TopologyByExample.ScatteredSpace (spNJ6L7BDQNKTF)) :=
  propLogicCOMKXTUXAOLK _ _ _ _ _ fact4FPXWG7XRR4O factS2IKXOGZE7N4 Shared01.factFSHEHO4ZJESH («conditional_rule.wedge-scattered» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact33VPUO7IGI5C : ¬(ZeroDimensionalSpace (spNJ6L7BDQNKTF)) :=
  propLogicCOMKXTUXAOLK _ _ _ _ _ fact4FPXWG7XRR4O factS2IKXOGZE7N4 Shared01.fact36D2E5ILO3RR («conditional_rule.wedge-zero-dimensional» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem factBTFT7RJMECZB : T2Space (spNJ6L7BDQNKTF) :=
  propLogic6VE3T535C3BS _ _ _ _ _ fact4FPXWG7XRR4O factS2IKXOGZE7N4 Shared01.factSVU3IUWO4PRK Shared01.factCD4GP2WXJEGX («conditional_rule.wedge-t2» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact6DLIFLSIVKD6 : ¬(TotallySeparatedSpace (spNJ6L7BDQNKTF)) :=
  propLogicCOMKXTUXAOLK _ _ _ _ _ fact4FPXWG7XRR4O factS2IKXOGZE7N4 Shared01.factTMZH3H2Q7M4L («conditional_rule.wedge-totally-separated» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact67C7LSNZLMID : ¬(ExtremallyDisconnected (spNJ6L7BDQNKTF)) :=
  propLogicPO62FX7M2V75 _ _ _ factBTFT7RJMECZB fact6DLIFLSIVKD6 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (spNJ6L7BDQNKTF)))
private theorem factPSIXV5ZGCX5O : ¬(TopologyByExample.FSpace (spNJ6L7BDQNKTF)) :=
  propLogicFYEGRD2A3PUP _ _ _ _ _ fact4FPXWG7XRR4O factS2IKXOGZE7N4 Shared01.factMWAYUFYM7ND5 («conditional_rule.wedge-f-space-reflection» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factYGGUDNCHYP25 : ¬(∃ o : LinearOrder (spNJ6L7BDQNKTF), @OrderTopology (spNJ6L7BDQNKTF) _ o.toPreorder) := by
  have h493 : (∃ o : LinearOrder (spNJ6L7BDQNKTF), @OrderTopology (spNJ6L7BDQNKTF) _ o.toPreorder) → (CompletelyNormalSpace (spNJ6L7BDQNKTF)) := by
    clear * -
    let X : Type _ := spNJ6L7BDQNKTF
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (spNJ6L7BDQNKTF))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (spNJ6L7BDQNKTF))
  have h492 : ¬(∃ o : LinearOrder (spNJ6L7BDQNKTF), @OrderTopology (spNJ6L7BDQNKTF) _ o.toPreorder) := propLogicBTI3WTX5LYSO (CompletelyNormalSpace (spNJ6L7BDQNKTF)) (∃ o : LinearOrder (spNJ6L7BDQNKTF), @OrderTopology (spNJ6L7BDQNKTF) _ o.toPreorder) factOTOCH232LSNI h493
  exact h492
private theorem factNS3DANYJYLHP : ¬(TopologyByExample.DyadicSpace (spNJ6L7BDQNKTF)) :=
  propLogicBTI3WTX5LYSO _ _ fact5X3IYIOBQ4Q4 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (spNJ6L7BDQNKTF)))
private theorem factY4J2CZPLMAI7 : ¬(TopologyByExample.EberleinCompactSpace (spNJ6L7BDQNKTF)) :=
  propLogicP5P7ALPFNFJU _ _ _ _ _ fact4FPXWG7XRR4O factS2IKXOGZE7N4 Shared01.factIEKGLHO7YNQF («conditional_rule.wedge-eberlein-compact» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem factVJKYVOZBK26A : ¬(TopologyByExample.CorsonCompactSpace (spNJ6L7BDQNKTF)) :=
  propLogicP5P7ALPFNFJU _ _ _ _ _ fact4FPXWG7XRR4O factS2IKXOGZE7N4 Shared01.factUWHX45Y3O24W («conditional_rule.wedge-corson-compact» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem factXJYS6GHPHNVF : PreconnectedSpace (spNJ6L7BDQNKTF) :=
  propLogic6QYYBAVIYYYO _ _ _ _ _ fact4FPXWG7XRR4O factS2IKXOGZE7N4 Shared01.factWNPUHJW43KAM Shared01.fact6IRTXPYGLMN7 («conditional_rule.wedge-connected» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem factT5RSDNEBSHBB : CompactSpace (spNJ6L7BDQNKTF) :=
  propLogic6QYYBAVIYYYO _ _ _ _ _ fact4FPXWG7XRR4O factS2IKXOGZE7N4 Shared01.factZZVARKLDOYBJ Shared01.fact3IBJFTWI3RUR («conditional_rule.wedge-compact» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem factARMO4QMYUXVM : ¬(SecondCountableTopology TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogicHSOW4744KAQM _ _ factQYK57OLJ5DWI (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem factZM22T5LQRGY4 : ¬(SecondCountableTopology (spFNP2ABAISHX6)) :=
  propLogicAHLBXSEGHYIE _ _ factARMO4QMYUXVM («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem factSZV5SU3XKKLA : ¬(Finite (spFNP2ABAISHX6)) :=
  propLogicHSOW4744KAQM _ _ factZM22T5LQRGY4 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (spFNP2ABAISHX6)))
private theorem factYQ3HTIO6ZR5J : ¬(TopologicalSpace.SeparableSpace (spFNP2ABAISHX6)) :=
  propLogicNKU4AAMQSKQG _ _ factQYK57OLJ5DWI («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact74WUDHNSGUEK : ¬(Countable (spFNP2ABAISHX6)) :=
  propLogicHSOW4744KAQM _ _ factYQ3HTIO6ZR5J (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (spFNP2ABAISHX6)))
private theorem factHITZBAQ66GOD : ¬(Cardinal.mk (spFNP2ABAISHX6) ≤ Cardinal.continuum) :=
  propLogicNKU4AAMQSKQG _ _ factHRK24PLJL73N («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem factFE7FV2V2L3YH : ¬(TopologyByExample.WeightAtMostContinuum (spFNP2ABAISHX6)) :=
  propLogicNKU4AAMQSKQG _ _ factATGXRIBXORNA («conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem factFY2PSDYM57HH : ¬(TopologicalSpace.MetrizableSpace (spFNP2ABAISHX6)) :=
  propLogicAHLBXSEGHYIE _ _ factCMNE3R3E46T2 («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact7SILV7ZPHTPJ : ∀ S : Set (Set (spFNP2ABAISHX6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic4PMWLDHUWOJX _ _ factBL37HZAJN3WS («conditional_rule.uniform-cone-countable-chain-condition» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact4O5VPWM7KDGM : ¬(FirstCountableTopology (spFNP2ABAISHX6)) :=
  propLogicNKU4AAMQSKQG _ _ factLTEOFYFI33CW («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem factESDW7CH4NPNM : ¬(FrechetUrysohnSpace (spFNP2ABAISHX6)) :=
  propLogicAHLBXSEGHYIE _ _ factCR5CFOUUCDOR («conditional_rule.uniform-cone-frechet-urysohn-reflection» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem factFFIRF6GKXDLM : ¬(SequentialSpace (spFNP2ABAISHX6)) :=
  propLogicNKU4AAMQSKQG _ _ factNMBMBJSOKTQQ («conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem factWNDZQCYOGNJZ : ¬(TopologyByExample.CountablyTightSpace (spFNP2ABAISHX6)) :=
  propLogicAHLBXSEGHYIE _ _ factY7IGX4JHQP4L («conditional_rule.uniform-cone-countable-tightness-reflection» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem factC2Q47HUUHQTP : ¬(TopologyByExample.RadialSpace (spFNP2ABAISHX6)) :=
  propLogicAHLBXSEGHYIE _ _ factY7IGX4JHQP4L («conditional_rule.uniform-cone-not-radial-non-countably-tight» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem factWDF6B7WFJYN6 : ¬(SeqCompactSpace (spFNP2ABAISHX6)) :=
  propLogicNKU4AAMQSKQG _ _ factBWC4AFCQW3OP («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem factA2D7XEXNHM7J : TopologyByExample.HasNontrivialConvergentSequence (spFNP2ABAISHX6) :=
  have _h535 : Nonempty TopologyByExample.MeasureAlgebraTwoToC.Space := conditionYMCI5FJEA65Y
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem factSUJEEPESYTGC : TopologyByExample.ContainsBetaNat (spFNP2ABAISHX6) :=
  propLogic4PMWLDHUWOJX _ _ factNIJFWAVALS3K («conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact63YOXNVIO32J : ¬(PerfectlyNormalSpace (spFNP2ABAISHX6)) :=
  propLogicNKU4AAMQSKQG _ _ fact4IIBAULPXS4I («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact3TIDPLLXXKQ5 : T2Space (spFNP2ABAISHX6) :=
  propLogic2ONNXVYZFURY _ _ factMS67YG365F26 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem factSYXXMKX6UHUO : ¬(CompletelyNormalSpace (spFNP2ABAISHX6)) :=
  propLogicAHLBXSEGHYIE _ _ factU4J3DXA33KAK («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact46TSIZFEY23P : ¬(TopologyByExample.HereditarilyParacompactSpace (spFNP2ABAISHX6)) :=
  propLogic4UB2S7LKD7V7 _ _ _ fact3TIDPLLXXKQ5 factSYXXMKX6UHUO (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (spFNP2ABAISHX6)))
private theorem factLGL3YL43JN65 : ¬(TopologyByExample.HereditarilySeparableSpace (spFNP2ABAISHX6)) :=
  propLogicNKU4AAMQSKQG _ _ fact3CMLLOOEVAIY («conditional_rule.uniform-cone-hereditarily-separable» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem factPJNEOAPAVRFX : ¬(TopologyByExample.ScatteredSpace (spFNP2ABAISHX6)) :=
  have _h550 : Nonempty TopologyByExample.MeasureAlgebraTwoToC.Space := conditionYMCI5FJEA65Y
  propLogicR6E4PL2BOPDS _ («conditional_rule.uniform-cone-not-scattered» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem factXRUCM4OINFAG : ¬(ZeroDimensionalSpace (spFNP2ABAISHX6)) :=
  have _h553 : Nonempty TopologyByExample.MeasureAlgebraTwoToC.Space := conditionYMCI5FJEA65Y
  propLogicR6E4PL2BOPDS _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem factWD4A6BYNB4PQ : ¬(TopologyByExample.FSpace (spFNP2ABAISHX6)) :=
  have _h557 : Nonempty TopologyByExample.MeasureAlgebraTwoToC.Space := conditionYMCI5FJEA65Y
  propLogicR6E4PL2BOPDS _ («conditional_rule.uniform-cone-not-f-space» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem factG55OW37C66A7 : ¬(ExtremallyDisconnected (spFNP2ABAISHX6)) :=
  propLogicHSOW4744KAQM _ _ factWD4A6BYNB4PQ (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (spFNP2ABAISHX6)))
private theorem factQ3AERBTUFNV3 : ¬(∃ o : LinearOrder (spFNP2ABAISHX6), @OrderTopology (spFNP2ABAISHX6) _ o.toPreorder) :=
  propLogicAHLBXSEGHYIE _ _ fact4FQ5BALIHTIG («conditional_rule.uniform-cone-not-linearly-orderable» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem factQ7SNKD3JFCT7 : ¬(TopologyByExample.DyadicSpace (spFNP2ABAISHX6)) :=
  propLogicAHLBXSEGHYIE _ _ factIWQOKYVEOBR2 («conditional_rule.uniform-cone-dyadic-reflection» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem factB5GMSS7WP5H3 : ¬(TopologyByExample.EberleinCompactSpace (spFNP2ABAISHX6)) :=
  propLogicNKU4AAMQSKQG _ _ factVTDIZKGZUAPH («conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem factHWNMKSSU3RH4 : ¬(TopologyByExample.CorsonCompactSpace (spFNP2ABAISHX6)) :=
  propLogicNKU4AAMQSKQG _ _ factBP6AC46LRQSN («conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem factNHB32WDTQAAN : TopologyByExample.PathPreconnectedSpace (spFNP2ABAISHX6) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem factMY2V75MKM37W : PreconnectedSpace (spFNP2ABAISHX6) :=
  propLogicOVQ5B3QYRHE2 _ _ factNHB32WDTQAAN (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (spFNP2ABAISHX6)))
private theorem factLX7QDVAXYWZU : CompactSpace (spFNP2ABAISHX6) :=
  have _h573 : Nonempty TopologyByExample.MeasureAlgebraTwoToC.Space := conditionYMCI5FJEA65Y
  propLogic2ONNXVYZFURY _ _ factOBVZ3DVLWNZL (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem factE4ZKSKJ2R5MV : ¬(Finite TopologyByExample.OpenLongRay) :=
  propLogicBTI3WTX5LYSO _ _ factDN735ZKS3CKJ (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem factP6RAGWMXTBQS : ¬(Finite (spD2RF22KCW3X2)) :=
  propLogic65OWCPMFE6TS _ _ factE4ZKSKJ2R5MV («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.OpenLongRay)))
private theorem factIOXPBW44UDLG : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OpenLongRay) := TopologyByExample.Theorems.DispersionSetOnlyMainClosures.openLongRay_not_hasCountableDispersionSet
private theorem factRF3TNQLFR7JJ : ¬(Countable TopologyByExample.OpenLongRay) :=
  propLogicHSOW4744KAQM _ _ factIOXPBW44UDLG (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.OpenLongRay)))
private theorem factG7B3FT3CVSXA : ¬(Countable (spD2RF22KCW3X2)) :=
  propLogic65OWCPMFE6TS _ _ factRF3TNQLFR7JJ («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem factURYUGZEBB5WS : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
private theorem factYQVTORCW4FSN : ¬(PerfectlyNormalSpace (spD2RF22KCW3X2)) :=
  propLogicFMFBO3QBI4TO _ _ factURYUGZEBB5WS («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
private theorem factPDWYEUSX6EWY : ¬(TopologicalSpace.MetrizableSpace (spD2RF22KCW3X2)) :=
  propLogicHSOW4744KAQM _ _ factYQVTORCW4FSN (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (spD2RF22KCW3X2)))
private theorem fact4A7QBJ32HIBO : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.locallyInjectivelyPathConnectedSpace
private theorem factYJTS7GXPZ5QV : ¬(TopologyByExample.FullyT4Space TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_fullyT4Space
private theorem factZ7TANQX5OKYJ : ¬(DiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogicHSOW4744KAQM _ _ factYJTS7GXPZ5QV (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.OpenLongRay)))
private theorem factW5KZ77LLSZYO : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OpenLongRay :=
  propLogicX473YDSLEZCU _ _ _ fact4A7QBJ32HIBO factZ7TANQX5OKYJ (fun _ h2 ↦ «conditional_rule.locally-arc-connected-not-has-nontrivial-convergent-sequence-implies-discrete» (X := (TopologyByExample.OpenLongRay)) (h2 := h2))
private theorem factWDAW5AZ4A3Z5 : TopologyByExample.HasNontrivialConvergentSequence (spD2RF22KCW3X2) :=
  propLogicOVQ5B3QYRHE2 _ _ factW5KZ77LLSZYO (fun _ ↦ «conditional_rule.one-point-compactification-has-nontrivial-convergent-sequence» (X := (TopologyByExample.OpenLongRay)))
private theorem fact6ROQQOQTFA5G : ¬(TopologyByExample.HereditarilyParacompactSpace (spD2RF22KCW3X2)) :=
  propLogicFMFBO3QBI4TO _ _ factAGN26JBZK2DK («conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.OpenLongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factVK35K63J6UJA : CompletelyNormalSpace TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h597 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
    have h596 : CompletelyNormalSpace TopologyByExample.OpenLongRay := propLogicOVQ5B3QYRHE2 (CompletelyNormalSpace TopologyByExample.OpenLongRay) (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) factDIAN5KLJY6EM h597
    exact h596
private theorem factO6TREBAM5TBR : CompletelyNormalSpace (spD2RF22KCW3X2) :=
  propLogicZ5XGN2NQFVB3 _ _ _ _ factVK35K63J6UJA factHRVL7DIBQ5TE factSSSCJYWGMKME («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.OpenLongRay)))
private theorem factV6NYXRVUQKNY : ¬(TopologyByExample.HereditarilySeparableSpace (spD2RF22KCW3X2)) :=
  propLogicBTI3WTX5LYSO _ _ factU3GB6ULNG6PR (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (spD2RF22KCW3X2)))
private theorem fact5E43MLIYQYXN : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OpenLongRay) :=
  propLogicHXGCY2TARWSJ _ _ _ fact4A7QBJ32HIBO factZ7TANQX5OKYJ (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.OpenLongRay)))
private theorem fact3R4ABHCNG7DK : ¬(TopologyByExample.ScatteredSpace (spD2RF22KCW3X2)) :=
  propLogic65OWCPMFE6TS _ _ fact5E43MLIYQYXN («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.OpenLongRay)))
private theorem factRVRQDH2K3QAJ : TopologyByExample.LocalModels.Charts TopologyByExample.OpenLongRay ℝ := TopologyByExample.LocalModels.open_long_ray
private theorem factIJN7UX2PLAVK : LocallyConnectedSpace TopologyByExample.OpenLongRay :=
  propLogicOVQ5B3QYRHE2 _ _ factRVRQDH2K3QAJ (fun h1 ↦ «conditional_rule.locally-one-euclidean-implies-locally-connected» (X := (TopologyByExample.OpenLongRay)) (h1 := h1))
private theorem factUZWS5SXWW4B2 : ¬(ZeroDimensionalSpace TopologyByExample.OpenLongRay) :=
  propLogic35ABAMOZBBM3 _ _ _ factIJN7UX2PLAVK factURYUGZEBB5WS (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
private theorem factAVLZFL4I7HBP : ¬(ZeroDimensionalSpace (spD2RF22KCW3X2)) :=
  propLogicFMFBO3QBI4TO _ _ factUZWS5SXWW4B2 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.OpenLongRay)))
private theorem factYXZMYRT43TGZ : ¬(PreirreducibleSpace TopologyByExample.OpenLongRay) :=
  propLogicBTI3WTX5LYSO _ _ factNRZQOQJ42MJB (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)))
private theorem fact4RK3CVFTGHOY : ¬(ExtremallyDisconnected TopologyByExample.OpenLongRay) :=
  propLogicYBXLQPAK6EFF _ _ _ factXDMCQXA3HQ2V factYXZMYRT43TGZ (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.OpenLongRay)))
private theorem factTUUA5MYCGGOL : ¬(ExtremallyDisconnected (spD2RF22KCW3X2)) :=
  propLogicFMFBO3QBI4TO _ _ fact4RK3CVFTGHOY («conditional_rule.one-point-compactification-extremally-disconnected» (X := (TopologyByExample.OpenLongRay)))
private theorem factHC6YSM6DSQLD : CompletelyRegularSpace (spD2RF22KCW3X2) :=
  propLogicXNMFIWURJSDA _ _ _ _ factHRVL7DIBQ5TE factSSSCJYWGMKME («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.OpenLongRay)))
private theorem factN4CRSZGGZA2B : ¬(TopologyByExample.FSpace (spD2RF22KCW3X2)) :=
  propLogicXQ3FXTAH5SJH _ _ _ _ factHC6YSM6DSQLD factCPTUS6S7DHNH factWDAW5AZ4A3Z5 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (spD2RF22KCW3X2)))
private theorem factWGKSDANLMGOW : TopologyByExample.InjectivelyPathConnectedSpace (spD2RF22KCW3X2) := TopologyByExample.LongCircle.injectivelyPathConnectedSpace
private theorem factJJAHMHBDU2H3 : TopologyByExample.PathPreconnectedSpace (spD2RF22KCW3X2) :=
  propLogic2ONNXVYZFURY _ _ factWGKSDANLMGOW (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (spD2RF22KCW3X2)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact5LRWF6WIVF7E : ¬(∃ o : LinearOrder (spD2RF22KCW3X2), @OrderTopology (spD2RF22KCW3X2) _ o.toPreorder) := by
  have h624 : (TopologyByExample.PathPreconnectedSpace (spD2RF22KCW3X2)) → (∃ o : LinearOrder (spD2RF22KCW3X2), @OrderTopology (spD2RF22KCW3X2) _ o.toPreorder) → (FirstCountableTopology (spD2RF22KCW3X2)) := by
    clear * -
    let X : Type _ := spD2RF22KCW3X2
    intro h1 h2
    let : TopologyByExample.PathPreconnectedSpace (spD2RF22KCW3X2) := h1
    first
    | exact («conditional_rule.path-connected-linearly-orderable-implies-first-countable» (X := X) (h2 := h2) : FirstCountableTopology (spD2RF22KCW3X2))
    | exact («conditional_rule.path-connected-linearly-orderable-implies-first-countable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : FirstCountableTopology (spD2RF22KCW3X2))
  have h621 : ¬(∃ o : LinearOrder (spD2RF22KCW3X2), @OrderTopology (spD2RF22KCW3X2) _ o.toPreorder) := propLogic7P4VMALEVM6E (FirstCountableTopology (spD2RF22KCW3X2)) (∃ o : LinearOrder (spD2RF22KCW3X2), @OrderTopology (spD2RF22KCW3X2) _ o.toPreorder) (TopologyByExample.PathPreconnectedSpace (spD2RF22KCW3X2)) factJJAHMHBDU2H3 factNHUPBJ6KSZDK h624
  exact h621
private theorem factAAVZ4IJTZDN6 : ¬(TopologyByExample.DyadicSpace (spD2RF22KCW3X2)) :=
  propLogicBTI3WTX5LYSO _ _ factPOETG7NC6QTN (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (spD2RF22KCW3X2)))
private theorem factAEOJF3IBA4IY : ¬(TopologyByExample.CorsonCompactSpace (spD2RF22KCW3X2)) :=
  propLogicHSOW4744KAQM _ _ factPKUXGHPLNBNU (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (spD2RF22KCW3X2)))
private theorem factVGOGFFIAGV65 : ¬(TopologyByExample.EberleinCompactSpace (spD2RF22KCW3X2)) :=
  propLogicBTI3WTX5LYSO _ _ factAEOJF3IBA4IY (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (spD2RF22KCW3X2)))
-- 0011000000011100000000000000: sum(helly-space, long-circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness9 : (¬(Finite ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (Cardinal.mk ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(SequentialSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (SeqCompactSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)), @OrderTopology ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) := ⟨factXLSMPYQMU7K4, factSF7JRMNXYBR5, factMEUJXJZSO23T, factITG4L6DVLBND, factZSJOKIAICPIE, factDC5JG53IVOXU, factUSMA3NOR3M3P, factEJB4L5PLM7ZI, factHNP4FAHWVB7L, fact53TB4NYJ2RTS, fact6354GH7JJFRE, factISCUMVVOFKHV, factYWKPY2H2WF6Z, factJFYKFVQYSYXJ, factU2NQ6K6ZC4LM, factCUYWMMRSESAT, factL7XXMFPL4F2J, factHC5U4NIEVBQN, factJL3GBS6A6YOH, factEJPOSGC22SAQ, factOGHDMKSDJG24, factGIJXDM5ICMIC, factLWSDMLVQXZKO, factCYVGGE2T5ZLO, fact6UOYEIARX7KX, factKJP6UZCMA3BZ, fact72IDTQDQBODT, factXCZDA2OMWRTI⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises9 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)) = (fun i ↦ (14348 : Nat).testBit i.val) :=
  Core.mk_realises 14348 (dec_false factXLSMPYQMU7K4) (dec_false factSF7JRMNXYBR5) (dec_true factMEUJXJZSO23T) (dec_true factITG4L6DVLBND) (dec_false factZSJOKIAICPIE) (dec_false factDC5JG53IVOXU) (dec_false factUSMA3NOR3M3P) (dec_false factEJB4L5PLM7ZI) (dec_false factHNP4FAHWVB7L) (dec_false fact53TB4NYJ2RTS) (dec_false fact6354GH7JJFRE) (dec_true factISCUMVVOFKHV) (dec_true factYWKPY2H2WF6Z) (dec_true factJFYKFVQYSYXJ) (dec_false factU2NQ6K6ZC4LM) (dec_false factCUYWMMRSESAT) (dec_false factL7XXMFPL4F2J) (dec_false factHC5U4NIEVBQN) (dec_false factJL3GBS6A6YOH) (dec_false factEJPOSGC22SAQ) (dec_false factOGHDMKSDJG24) (dec_false factGIJXDM5ICMIC) (dec_false factLWSDMLVQXZKO) (dec_false factCYVGGE2T5ZLO) (dec_false fact6UOYEIARX7KX) (dec_false factKJP6UZCMA3BZ) (dec_false fact72IDTQDQBODT) (dec_false factXCZDA2OMWRTI)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow9 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (14348 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)), inferInstance, ⟨factUKWRQDLDZ5D3, factOGTBGK5O5OFX⟩, realises9⟩
-- 0001011000000110000000000000: sum(continuum-cube, helly-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness21 : (¬(Finite ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(Countable ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space))) ∧ (∀ S : Set (Set ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)), @OrderTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) := ⟨fact5RQP6RMGLGGQ, factW67BNJI6BEY5, factXLYJLOGGEKJ7, factDF5X5OUCA6KO, factCIEEVQALS6EI, factVC7XR7USH376, factCXDMXTGW3JZK, factZBQWDBPBRQAT, factUAQ4YGJLSD7E, factWDJNDBX5BGSR, fact4XR4Y6FN3Q7B, fact2BOEEITRKFVA, factVR2AUADKSTRS, fact23XWAQCU33YV, fact7KUBOEBM5C3B, factJX24REZHCP7C, factLHCGFKR3OBC2, factI3P3Z4IPZP4Z, factKK3X4Q75PAZQ, fact42J44L7U2EGV, factFMDRLX5DRJLL, factY7QUDDAATOFW, factIMBUOJMF4UYV, factRO4NK25AIUZX, factX4QVR7PTPFAC, factUKZER2LGAHZQ, fact7PNT7HLCNPVN, factFKLAT7RYANZT⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises21 : Core.studyRow ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)) = (fun i ↦ (24680 : Nat).testBit i.val) :=
  Core.mk_realises 24680 (dec_false fact5RQP6RMGLGGQ) (dec_false factW67BNJI6BEY5) (dec_false factXLYJLOGGEKJ7) (dec_true factDF5X5OUCA6KO) (dec_false factCIEEVQALS6EI) (dec_true factVC7XR7USH376) (dec_true factCXDMXTGW3JZK) (dec_false factZBQWDBPBRQAT) (dec_false factUAQ4YGJLSD7E) (dec_false factWDJNDBX5BGSR) (dec_false fact4XR4Y6FN3Q7B) (dec_false fact2BOEEITRKFVA) (dec_false factVR2AUADKSTRS) (dec_true fact23XWAQCU33YV) (dec_true fact7KUBOEBM5C3B) (dec_false factJX24REZHCP7C) (dec_false factLHCGFKR3OBC2) (dec_false factI3P3Z4IPZP4Z) (dec_false factKK3X4Q75PAZQ) (dec_false fact42J44L7U2EGV) (dec_false factFMDRLX5DRJLL) (dec_false factY7QUDDAATOFW) (dec_false factIMBUOJMF4UYV) (dec_false factRO4NK25AIUZX) (dec_false factX4QVR7PTPFAC) (dec_false factUKZER2LGAHZQ) (dec_false fact7PNT7HLCNPVN) (dec_false factFKLAT7RYANZT)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow21 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (24680 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)), inferInstance, ⟨factDEV7JLSPUUVI, factZ6R3SLVXQUBG⟩, realises21⟩
-- 0001000000000010000010000000: sum(beta-nat-identified-pair, stone-cech-remainder)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness44 : (¬(Finite ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(Countable ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(Cardinal.mk ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(SequentialSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)), @OrderTopology ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) := ⟨factBJTTW6TFWGPK, factBD7WJ5D44OYS, factYRKKG6A4YJBW, factDEMFQDSXUO4R, factSH6O7P2RWKZB, factDNBLLBBCSFC2, factXF6KZIJG6BRV, fact7L454PS5XG5N, factG3W254NAJRXQ, factXV2YPZ7OSCDW, factIFL4SP2UJKEW, factMWPVWMNDZACQ, factQTHIUZEC65AD, factCK54MN4LZNTT, factZBSZIOK6DFNA, factJ7CK6WLLEGJD, factU3BO3PD3VWU6, factHDF6XG6QGD45, factOL6GW6MUZ5HN, factKH7XG5MDN2UK, fact66AV4SAU3XND, factUBFB4Y4HBSZ6, fact62WOTZF7ADQI, factNLGB2JKIBNHY, factWH7I4DHGXFH4, factHEI5CZEPZ6KJ, factDFV6WLBZMD2V, factQ4F4F3PGJH7O⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises44 : Core.studyRow ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)) = (fun i ↦ (1064968 : Nat).testBit i.val) :=
  Core.mk_realises 1064968 (dec_false factBJTTW6TFWGPK) (dec_false factBD7WJ5D44OYS) (dec_false factYRKKG6A4YJBW) (dec_true factDEMFQDSXUO4R) (dec_false factSH6O7P2RWKZB) (dec_false factDNBLLBBCSFC2) (dec_false factXF6KZIJG6BRV) (dec_false fact7L454PS5XG5N) (dec_false factG3W254NAJRXQ) (dec_false factXV2YPZ7OSCDW) (dec_false factIFL4SP2UJKEW) (dec_false factMWPVWMNDZACQ) (dec_false factQTHIUZEC65AD) (dec_false factCK54MN4LZNTT) (dec_true factZBSZIOK6DFNA) (dec_false factJ7CK6WLLEGJD) (dec_false factU3BO3PD3VWU6) (dec_false factHDF6XG6QGD45) (dec_false factOL6GW6MUZ5HN) (dec_false factKH7XG5MDN2UK) (dec_true fact66AV4SAU3XND) (dec_false factUBFB4Y4HBSZ6) (dec_false fact62WOTZF7ADQI) (dec_false factNLGB2JKIBNHY) (dec_false factWH7I4DHGXFH4) (dec_false factHEI5CZEPZ6KJ) (dec_false factDFV6WLBZMD2V) (dec_false factQ4F4F3PGJH7O)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow44 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1064968 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)), inferInstance, ⟨factYPSKGX2IO2CO, factLJELADYR3CWT⟩, realises44⟩
-- 0000001000000010000010000000: sum(beta-nat-identified-pair, measure-algebra-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness45 : (¬(Finite ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(Countable ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (∀ S : Set (Set ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)), @OrderTopology ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) := ⟨fact63IPTVWJLVYB, factCFIHHXH5QDHS, factFZRIYU4MO5BH, fact552U2XODTZGX, factL5T4M4IWBL7C, factGAHKOK4YXN5F, fact3VSZYG2ABVQY, factDSCMVBM6PGEO, factZTJ6CPKNBEG5, factDDKK5SLQ43ZX, factSQGDCM4PN5TQ, fact63FQDYFGS2J6, factUPYFL3XYT7UP, fact2V4X27OWWWSV, factX7B6SY7D36G6, factV7P6EZS6RSUF, factTPHUCHSBGAWY, factE5L7GKINVL44, factJCHUIBSDJDXB, factJMXC27IRD4YD, fact4AQILXRH7ZPJ, factYP5HARKX2KTV, factLRT4CZA7ST3Z, factOZKRDVSLGGK7, fact7TFDVVSFIETC, fact7IEPPJ6OZ7S3, factCZ3F2WBUGVHE, fact4Z4VZLMP5Q2M⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises45 : Core.studyRow ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)) = (fun i ↦ (1065024 : Nat).testBit i.val) :=
  Core.mk_realises 1065024 (dec_false fact63IPTVWJLVYB) (dec_false factCFIHHXH5QDHS) (dec_false factFZRIYU4MO5BH) (dec_false fact552U2XODTZGX) (dec_false factL5T4M4IWBL7C) (dec_false factGAHKOK4YXN5F) (dec_true fact3VSZYG2ABVQY) (dec_false factDSCMVBM6PGEO) (dec_false factZTJ6CPKNBEG5) (dec_false factDDKK5SLQ43ZX) (dec_false factSQGDCM4PN5TQ) (dec_false fact63FQDYFGS2J6) (dec_false factUPYFL3XYT7UP) (dec_false fact2V4X27OWWWSV) (dec_true factX7B6SY7D36G6) (dec_false factV7P6EZS6RSUF) (dec_false factTPHUCHSBGAWY) (dec_false factE5L7GKINVL44) (dec_false factJCHUIBSDJDXB) (dec_false factJMXC27IRD4YD) (dec_true fact4AQILXRH7ZPJ) (dec_false factYP5HARKX2KTV) (dec_false factLRT4CZA7ST3Z) (dec_false factOZKRDVSLGGK7) (dec_false fact7TFDVVSFIETC) (dec_false fact7IEPPJ6OZ7S3) (dec_false factCZ3F2WBUGVHE) (dec_false fact4Z4VZLMP5Q2M)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow45 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1065024 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)), inferInstance, ⟨factIP4CD6BUHIJG, factB5P2MM6FA6DC⟩, realises45⟩
-- 0001000000000010000010100000: stone-cech-remainder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness76 : (¬(Finite TopologyByExample.StoneCechRemainder)) ∧ (¬(Countable TopologyByExample.StoneCechRemainder)) ∧ (¬(Cardinal.mk TopologyByExample.StoneCechRemainder ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechRemainder) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(∀ S : Set (Set TopologyByExample.StoneCechRemainder), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.StoneCechRemainder)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(SequentialSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(SeqCompactSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechRemainder)) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechRemainder) ∧ (¬(PerfectlyNormalSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(CompletelyNormalSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.StoneCechRemainder)) ∧ (ZeroDimensionalSpace TopologyByExample.StoneCechRemainder) ∧ (¬(ExtremallyDisconnected TopologyByExample.StoneCechRemainder)) ∧ (TopologyByExample.FSpace TopologyByExample.StoneCechRemainder) ∧ (¬(∃ o : LinearOrder TopologyByExample.StoneCechRemainder, @OrderTopology TopologyByExample.StoneCechRemainder _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(PreconnectedSpace TopologyByExample.StoneCechRemainder)) := ⟨Shared01.factSQ7BYM5GABHT, Shared01.factYD5XS5FNIGSB, Shared01.factNEEIDRK6JTZ5, Shared01.factY5QPUHW3FPHS, Shared01.factJE5PNBF2CGDG, Shared01.factWRY7X774W73U, Shared01.factZLAKA3WRIOOA, Shared01.factI6ZDLDJRLTOP, Shared01.factCUHUVP2JVB72, Shared01.factLQKDN5QCC7VF, Shared01.fact3KCZQ3TIGQJ5, Shared01.factZNAFD7IJFPEZ, Shared01.fact5NBAPGMBOVZT, Shared01.factSPAVVV7HNBWW, Shared01.fact5JUQDDUW7JQI, Shared01.factXDZXKELHYUXS, Shared01.factIH5FC42KACV7, Shared01.factIYC6CCBFHYWP, Shared01.factM3DZ4VUKNFQU, Shared01.fact4PBJJBY7DJ6M, Shared01.factGVXWMFT5DXRW, Shared01.factRLRITYPCVDB4, Shared01.factQ77VRNGZ6ED6, Shared01.fact4H3SGKEVUZP6, Shared01.factI4OTRX477V4I, Shared01.factZXG7HEQBMWXX, Shared01.fact5NQK2Y6GMVFM, factFXAB4KM4LRXF⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises76 : Core.studyRow (TopologyByExample.StoneCechRemainder) = (fun i ↦ (5259272 : Nat).testBit i.val) :=
  Core.mk_realises 5259272 (dec_false Shared01.factSQ7BYM5GABHT) (dec_false Shared01.factYD5XS5FNIGSB) (dec_false Shared01.factNEEIDRK6JTZ5) (dec_true Shared01.factY5QPUHW3FPHS) (dec_false Shared01.factJE5PNBF2CGDG) (dec_false Shared01.factWRY7X774W73U) (dec_false Shared01.factZLAKA3WRIOOA) (dec_false Shared01.factI6ZDLDJRLTOP) (dec_false Shared01.factCUHUVP2JVB72) (dec_false Shared01.factLQKDN5QCC7VF) (dec_false Shared01.fact3KCZQ3TIGQJ5) (dec_false Shared01.factZNAFD7IJFPEZ) (dec_false Shared01.fact5NBAPGMBOVZT) (dec_false Shared01.factSPAVVV7HNBWW) (dec_true Shared01.fact5JUQDDUW7JQI) (dec_false Shared01.factXDZXKELHYUXS) (dec_false Shared01.factIH5FC42KACV7) (dec_false Shared01.factIYC6CCBFHYWP) (dec_false Shared01.factM3DZ4VUKNFQU) (dec_false Shared01.fact4PBJJBY7DJ6M) (dec_true Shared01.factGVXWMFT5DXRW) (dec_false Shared01.factRLRITYPCVDB4) (dec_true Shared01.factQ77VRNGZ6ED6) (dec_false Shared01.fact4H3SGKEVUZP6) (dec_false Shared01.factI4OTRX477V4I) (dec_false Shared01.factZXG7HEQBMWXX) (dec_false Shared01.fact5NQK2Y6GMVFM) (dec_false factFXAB4KM4LRXF)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow76 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5259272 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.StoneCechRemainder), inferInstance, ⟨Shared01.factWHTSTPQ6AL3B, Shared01.factE7TZOPU76QGH⟩, realises76⟩
-- 0000001000000010000011100000: measure-algebra-two-to-c
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness78 : (¬(Finite TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(Countable TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(Cardinal.mk TopologyByExample.MeasureAlgebraTwoToC.Space ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (∀ S : Set (Set TopologyByExample.MeasureAlgebraTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(SequentialSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(SeqCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.MeasureAlgebraTwoToC.Space) ∧ (¬(PerfectlyNormalSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.MeasureAlgebraTwoToC.Space) ∧ (ExtremallyDisconnected TopologyByExample.MeasureAlgebraTwoToC.Space) ∧ (TopologyByExample.FSpace TopologyByExample.MeasureAlgebraTwoToC.Space) ∧ (¬(∃ o : LinearOrder TopologyByExample.MeasureAlgebraTwoToC.Space, @OrderTopology TopologyByExample.MeasureAlgebraTwoToC.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(PreconnectedSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) := ⟨fact4FQ5BALIHTIG, factAEMGDH2IMVIX, factHRK24PLJL73N, factATGXRIBXORNA, factCMNE3R3E46T2, factQYK57OLJ5DWI, factBL37HZAJN3WS, factLTEOFYFI33CW, factCR5CFOUUCDOR, factNMBMBJSOKTQQ, factY7IGX4JHQP4L, factMVTCPYBO3LEU, factBWC4AFCQW3OP, fact3JKHFIN7GAJF, factNIJFWAVALS3K, fact4IIBAULPXS4I, factNGLSLCG4CXDT, factU4J3DXA33KAK, fact3CMLLOOEVAIY, factZW5FEUZEXMVY, factMZIIVWEHILFF, factX2M3DFPTYRXF, factVHQ5L2BNI6FF, factTL7TGPRRA3PP, factIWQOKYVEOBR2, factVTDIZKGZUAPH, factBP6AC46LRQSN, factYE2FEJBHAZ6M⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises78 : Core.studyRow (TopologyByExample.MeasureAlgebraTwoToC.Space) = (fun i ↦ (7356480 : Nat).testBit i.val) :=
  Core.mk_realises 7356480 (dec_false fact4FQ5BALIHTIG) (dec_false factAEMGDH2IMVIX) (dec_false factHRK24PLJL73N) (dec_false factATGXRIBXORNA) (dec_false factCMNE3R3E46T2) (dec_false factQYK57OLJ5DWI) (dec_true factBL37HZAJN3WS) (dec_false factLTEOFYFI33CW) (dec_false factCR5CFOUUCDOR) (dec_false factNMBMBJSOKTQQ) (dec_false factY7IGX4JHQP4L) (dec_false factMVTCPYBO3LEU) (dec_false factBWC4AFCQW3OP) (dec_false fact3JKHFIN7GAJF) (dec_true factNIJFWAVALS3K) (dec_false fact4IIBAULPXS4I) (dec_false factNGLSLCG4CXDT) (dec_false factU4J3DXA33KAK) (dec_false fact3CMLLOOEVAIY) (dec_false factZW5FEUZEXMVY) (dec_true factMZIIVWEHILFF) (dec_true factX2M3DFPTYRXF) (dec_true factVHQ5L2BNI6FF) (dec_false factTL7TGPRRA3PP) (dec_false factIWQOKYVEOBR2) (dec_false factVTDIZKGZUAPH) (dec_false factBP6AC46LRQSN) (dec_false factYE2FEJBHAZ6M)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow78 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7356480 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.MeasureAlgebraTwoToC.Space), inferInstance, ⟨factOBVZ3DVLWNZL, factMS67YG365F26⟩, realises78⟩
-- 0011000000011100000000000001: wedge(helly-space, long-circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness139 : (¬(Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay))) ∧ (SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay))) := ⟨fact3IADRK2352DK, factYPJK742ZRN4Q, fact3QY56BN2T7RK, factKMUEMTN4OPGU, factDLYWZ2KJGPI7, factU7AAFNBO6UDT, factXSPIZFIHV34O, factEF27PJD63674, factKU6PWI4OA3SS, factETMZ3UWU7ER4, factWQFSBHHVS7KA, factALMP2J5OMMDF, fact7PXHAU6V27BZ, fact43BYPBDRA2YS, factFYE3UGTJMLCB, factSIB7SHA6JNMS, factMRBAYJE2LPNR, factHSMRCHQ6NUZN, factUAQFKPGR43MW, factWZW2JGD6IYAH, factLHDYOJTDD3HQ, factHKBEGD7HCWXI, fact45LI4LY2PU72, factGZ67ZFKBPCQJ, fact4KRUWMKYEE7A, factXNGKPQSHVMDI, factYPPYPLCLNXXT, factBSIFQ2YVHTZV⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises139 : Core.studyRow (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)) = (fun i ↦ (134232076 : Nat).testBit i.val) :=
  Core.mk_realises 134232076 (dec_false fact3IADRK2352DK) (dec_false factYPJK742ZRN4Q) (dec_true fact3QY56BN2T7RK) (dec_true factKMUEMTN4OPGU) (dec_false factDLYWZ2KJGPI7) (dec_false factU7AAFNBO6UDT) (dec_false factXSPIZFIHV34O) (dec_false factEF27PJD63674) (dec_false factKU6PWI4OA3SS) (dec_false factETMZ3UWU7ER4) (dec_false factWQFSBHHVS7KA) (dec_true factALMP2J5OMMDF) (dec_true fact7PXHAU6V27BZ) (dec_true fact43BYPBDRA2YS) (dec_false factFYE3UGTJMLCB) (dec_false factSIB7SHA6JNMS) (dec_false factMRBAYJE2LPNR) (dec_false factHSMRCHQ6NUZN) (dec_false factUAQFKPGR43MW) (dec_false factWZW2JGD6IYAH) (dec_false factLHDYOJTDD3HQ) (dec_false factHKBEGD7HCWXI) (dec_false fact45LI4LY2PU72) (dec_false factGZ67ZFKBPCQJ) (dec_false fact4KRUWMKYEE7A) (dec_false factXNGKPQSHVMDI) (dec_false factYPPYPLCLNXXT) (dec_true factBSIFQ2YVHTZV)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow139 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134232076 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)), inferInstance, ⟨factDM72HZALUCUY, factOMYX7PB64UEE⟩, realises139⟩
-- 0011000011111100000000000001: wedge(alexandroff-square, helly-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness141 : (¬(Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)))) ∧ (¬(Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)))) ∧ (Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)))) ∧ (FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space))) ∧ (SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space))) ∧ (SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space))) := ⟨factMWHBCBENUQPL, fact4MLD6OHTD7L3, factEYB6N54KXLBJ, factHKF3AMYDPU7V, factOAEXJZLM2Q65, factJCKHWFP3HVID, fact5X3IYIOBQ4Q4, fact736XXLQASHWX, fact7EJQDDE4IM2R, factX664F6IALE2U, factZNWC4J5Z4UOB, factHXSLZLPQ3VVZ, factD7HXN5SJCFQF, factHZ6N2ZHPWLLZ, factGAC4BITRKODQ, fact4U6GOXOBB6YT, factTOWGSJQMJWNE, factOTOCH232LSNI, factEFNGTCTDCV73, factAWSADBCY4YXQ, fact33VPUO7IGI5C, fact67C7LSNZLMID, factPSIXV5ZGCX5O, factYGGUDNCHYP25, factNS3DANYJYLHP, factY4J2CZPLMAI7, factVJKYVOZBK26A, factXJYS6GHPHNVF⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises141 : Core.studyRow (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)) = (fun i ↦ (134233868 : Nat).testBit i.val) :=
  Core.mk_realises 134233868 (dec_false factMWHBCBENUQPL) (dec_false fact4MLD6OHTD7L3) (dec_true factEYB6N54KXLBJ) (dec_true factHKF3AMYDPU7V) (dec_false factOAEXJZLM2Q65) (dec_false factJCKHWFP3HVID) (dec_false fact5X3IYIOBQ4Q4) (dec_false fact736XXLQASHWX) (dec_true fact7EJQDDE4IM2R) (dec_true factX664F6IALE2U) (dec_true factZNWC4J5Z4UOB) (dec_true factHXSLZLPQ3VVZ) (dec_true factD7HXN5SJCFQF) (dec_true factHZ6N2ZHPWLLZ) (dec_false factGAC4BITRKODQ) (dec_false fact4U6GOXOBB6YT) (dec_false factTOWGSJQMJWNE) (dec_false factOTOCH232LSNI) (dec_false factEFNGTCTDCV73) (dec_false factAWSADBCY4YXQ) (dec_false fact33VPUO7IGI5C) (dec_false fact67C7LSNZLMID) (dec_false factPSIXV5ZGCX5O) (dec_false factYGGUDNCHYP25) (dec_false factNS3DANYJYLHP) (dec_false factY4J2CZPLMAI7) (dec_false factVJKYVOZBK26A) (dec_true factXJYS6GHPHNVF)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow141 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134233868 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)), inferInstance, ⟨factT5RSDNEBSHBB, factBTFT7RJMECZB⟩, realises141⟩
-- 0000001000000110000000000001: uniform-cone(measure-algebra-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness149 : (¬(Finite (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(Countable (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space))) ∧ (TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)), @OrderTopology (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space))) := ⟨factSZV5SU3XKKLA, fact74WUDHNSGUEK, factHITZBAQ66GOD, factFE7FV2V2L3YH, factFY2PSDYM57HH, factYQ3HTIO6ZR5J, fact7SILV7ZPHTPJ, fact4O5VPWM7KDGM, factESDW7CH4NPNM, factFFIRF6GKXDLM, factWNDZQCYOGNJZ, factC2Q47HUUHQTP, factWDF6B7WFJYN6, factA2D7XEXNHM7J, factSUJEEPESYTGC, fact63YOXNVIO32J, fact46TSIZFEY23P, factSYXXMKX6UHUO, factLGL3YL43JN65, factPJNEOAPAVRFX, factXRUCM4OINFAG, factG55OW37C66A7, factWD4A6BYNB4PQ, factQ3AERBTUFNV3, factQ7SNKD3JFCT7, factB5GMSS7WP5H3, factHWNMKSSU3RH4, factMY2V75MKM37W⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises149 : Core.studyRow (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)) = (fun i ↦ (134242368 : Nat).testBit i.val) :=
  Core.mk_realises 134242368 (dec_false factSZV5SU3XKKLA) (dec_false fact74WUDHNSGUEK) (dec_false factHITZBAQ66GOD) (dec_false factFE7FV2V2L3YH) (dec_false factFY2PSDYM57HH) (dec_false factYQ3HTIO6ZR5J) (dec_true fact7SILV7ZPHTPJ) (dec_false fact4O5VPWM7KDGM) (dec_false factESDW7CH4NPNM) (dec_false factFFIRF6GKXDLM) (dec_false factWNDZQCYOGNJZ) (dec_false factC2Q47HUUHQTP) (dec_false factWDF6B7WFJYN6) (dec_true factA2D7XEXNHM7J) (dec_true factSUJEEPESYTGC) (dec_false fact63YOXNVIO32J) (dec_false fact46TSIZFEY23P) (dec_false factSYXXMKX6UHUO) (dec_false factLGL3YL43JN65) (dec_false factPJNEOAPAVRFX) (dec_false factXRUCM4OINFAG) (dec_false factG55OW37C66A7) (dec_false factWD4A6BYNB4PQ) (dec_false factQ3AERBTUFNV3) (dec_false factQ7SNKD3JFCT7) (dec_false factB5GMSS7WP5H3) (dec_false factHWNMKSSU3RH4) (dec_true factMY2V75MKM37W)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow149 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134242368 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)), inferInstance, ⟨factLX7QDVAXYWZU, fact3TIDPLLXXKQ5⟩, realises149⟩
-- 0011000000011100010000000001: long-circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness154 : (¬(Finite (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(Countable (OnePoint TopologyByExample.OpenLongRay))) ∧ (Cardinal.mk (OnePoint TopologyByExample.OpenLongRay) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(∀ S : Set (Set (OnePoint TopologyByExample.OpenLongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(SequentialSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.RadialSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (SeqCompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(PerfectlyNormalSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(ExtremallyDisconnected (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.FSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(∃ o : LinearOrder (OnePoint TopologyByExample.OpenLongRay), @OrderTopology (OnePoint TopologyByExample.OpenLongRay) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (PreconnectedSpace (OnePoint TopologyByExample.OpenLongRay)) := ⟨factP6RAGWMXTBQS, factG7B3FT3CVSXA, factDOBQMO75FMUT, factEJVZPR2PBN2B, factPDWYEUSX6EWY, fact6PS73B5LFXIS, factPOETG7NC6QTN, factNHUPBJ6KSZDK, factPKUXGHPLNBNU, factE763N4FKNJ4K, factU3GB6ULNG6PR, factXDSGXKHRDHY7, factO4I6DT6P2TF2, factWDAW5AZ4A3Z5, factTH4KO2XCZMLJ, factYQVTORCW4FSN, fact6ROQQOQTFA5G, factO6TREBAM5TBR, factV6NYXRVUQKNY, fact3R4ABHCNG7DK, factAVLZFL4I7HBP, factTUUA5MYCGGOL, factN4CRSZGGZA2B, fact5LRWF6WIVF7E, factAAVZ4IJTZDN6, factVGOGFFIAGV65, factAEOJF3IBA4IY, fact2IA6JFPZ7FDZ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises154 : Core.studyRow (OnePoint TopologyByExample.OpenLongRay) = (fun i ↦ (134363148 : Nat).testBit i.val) :=
  Core.mk_realises 134363148 (dec_false factP6RAGWMXTBQS) (dec_false factG7B3FT3CVSXA) (dec_true factDOBQMO75FMUT) (dec_true factEJVZPR2PBN2B) (dec_false factPDWYEUSX6EWY) (dec_false fact6PS73B5LFXIS) (dec_false factPOETG7NC6QTN) (dec_false factNHUPBJ6KSZDK) (dec_false factPKUXGHPLNBNU) (dec_false factE763N4FKNJ4K) (dec_false factU3GB6ULNG6PR) (dec_true factXDSGXKHRDHY7) (dec_true factO4I6DT6P2TF2) (dec_true factWDAW5AZ4A3Z5) (dec_false factTH4KO2XCZMLJ) (dec_false factYQVTORCW4FSN) (dec_false fact6ROQQOQTFA5G) (dec_true factO6TREBAM5TBR) (dec_false factV6NYXRVUQKNY) (dec_false fact3R4ABHCNG7DK) (dec_false factAVLZFL4I7HBP) (dec_false factTUUA5MYCGGOL) (dec_false factN4CRSZGGZA2B) (dec_false fact5LRWF6WIVF7E) (dec_false factAAVZ4IJTZDN6) (dec_false factVGOGFFIAGV65) (dec_false factAEOJF3IBA4IY) (dec_true fact2IA6JFPZ7FDZ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow154 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134363148 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.OpenLongRay), inferInstance, ⟨fact7YDBE7P2X2UL, factCPTUS6S7DHNH⟩, realises154⟩
-- 0001011000000110000000001001: continuum-cube
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness166 : (¬(Finite TopologyByExample.ContinuumCube)) ∧ (¬(Countable TopologyByExample.ContinuumCube)) ∧ (¬(Cardinal.mk TopologyByExample.ContinuumCube ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.ContinuumCube) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.ContinuumCube)) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.ContinuumCube) ∧ (∀ S : Set (Set TopologyByExample.ContinuumCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology TopologyByExample.ContinuumCube)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.ContinuumCube)) ∧ (¬(SequentialSpace TopologyByExample.ContinuumCube)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.ContinuumCube)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.ContinuumCube)) ∧ (¬(SeqCompactSpace TopologyByExample.ContinuumCube)) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ContinuumCube) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.ContinuumCube) ∧ (¬(PerfectlyNormalSpace TopologyByExample.ContinuumCube)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ContinuumCube)) ∧ (¬(CompletelyNormalSpace TopologyByExample.ContinuumCube)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ContinuumCube)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ContinuumCube)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ContinuumCube)) ∧ (¬(ExtremallyDisconnected TopologyByExample.ContinuumCube)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.ContinuumCube)) ∧ (¬(∃ o : LinearOrder TopologyByExample.ContinuumCube, @OrderTopology TopologyByExample.ContinuumCube _ o.toPreorder)) ∧ (TopologyByExample.DyadicSpace TopologyByExample.ContinuumCube) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ContinuumCube)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ContinuumCube)) ∧ (PreconnectedSpace TopologyByExample.ContinuumCube) := ⟨Shared01.factOHPRJDA7YIRE, Shared01.factXJDGACULZMVI, Shared01.fact2HO7HLY4YHD5, Shared01.fact7AN7E5FVROZP, Shared01.factKYGK5RDDCL2C, Shared01.factJDOIUXKPDRIO, Shared01.factCR7FAA3VKYFN, Shared01.factE32VTQX4CQDC, Shared01.fact36KRYYJTUCPN, Shared01.factS6ABBSYRORPS, Shared01.factEHPASVSTPCOC, Shared01.fact6OKYGISUKMIL, Shared01.factW4YYHW3DIBXH, Shared01.factWY4UQR5BWIAG, Shared01.factBFKT7AJ4ANJR, Shared01.fact2HKYZ53EGEC6, Shared01.factIU2LDTKF4KUE, Shared01.factB4MSE6J7AVFC, Shared01.factLQXZBE3EB473, Shared01.fact2RLT4PHHV6CK, Shared01.factDJKT3LRN2HKN, Shared01.factMLJIFNBXEYDZ, Shared01.factMBYB7BLQAXG5, Shared01.factHK5TIWP6YFNR, Shared01.factGKJEL4QTUVVQ, Shared01.factFE22QDB5OKHF, Shared01.factC32RDM2CHI6R, Shared01.factJ4KGQ6XFB6NR⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises166 : Core.studyRow (TopologyByExample.ContinuumCube) = (fun i ↦ (151019624 : Nat).testBit i.val) :=
  Core.mk_realises 151019624 (dec_false Shared01.factOHPRJDA7YIRE) (dec_false Shared01.factXJDGACULZMVI) (dec_false Shared01.fact2HO7HLY4YHD5) (dec_true Shared01.fact7AN7E5FVROZP) (dec_false Shared01.factKYGK5RDDCL2C) (dec_true Shared01.factJDOIUXKPDRIO) (dec_true Shared01.factCR7FAA3VKYFN) (dec_false Shared01.factE32VTQX4CQDC) (dec_false Shared01.fact36KRYYJTUCPN) (dec_false Shared01.factS6ABBSYRORPS) (dec_false Shared01.factEHPASVSTPCOC) (dec_false Shared01.fact6OKYGISUKMIL) (dec_false Shared01.factW4YYHW3DIBXH) (dec_true Shared01.factWY4UQR5BWIAG) (dec_true Shared01.factBFKT7AJ4ANJR) (dec_false Shared01.fact2HKYZ53EGEC6) (dec_false Shared01.factIU2LDTKF4KUE) (dec_false Shared01.factB4MSE6J7AVFC) (dec_false Shared01.factLQXZBE3EB473) (dec_false Shared01.fact2RLT4PHHV6CK) (dec_false Shared01.factDJKT3LRN2HKN) (dec_false Shared01.factMLJIFNBXEYDZ) (dec_false Shared01.factMBYB7BLQAXG5) (dec_false Shared01.factHK5TIWP6YFNR) (dec_true Shared01.factGKJEL4QTUVVQ) (dec_false Shared01.factFE22QDB5OKHF) (dec_false Shared01.factC32RDM2CHI6R) (dec_true Shared01.factJ4KGQ6XFB6NR)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow166 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (151019624 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ContinuumCube), inferInstance, ⟨Shared01.factFOH5VJXEUVIA, Shared01.factFAWZ44ORGYQK⟩, realises166⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
