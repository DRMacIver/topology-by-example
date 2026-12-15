/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.WeakSeparation.WitnessCore
import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.HedgehogCone
import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CoherentFan
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.CrossFan
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DoubleNovak
public import TopologyByExample.Spaces.EitherOr
public import TopologyByExample.Spaces.FanCardinality
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.IndiscretePair
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MisraPart01
public import TopologyByExample.Spaces.MisraPart02
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.MultiFan
public import TopologyByExample.Spaces.NoetherianMAD
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OddEven
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePlusOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OmegaOneTimesSuccessor
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.TsabanDSpace
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BlockPermutations
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CantorBendixsonRank
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactAbelian.ProductChars
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactOrbitExamples
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.CompletelyNormalCoherent
import TopologyByExample.Theorems.ConeIntegers
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
public import TopologyByExample.Theorems.DispersionExamples
public import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.DomainTheorySeedValues
public import TopologyByExample.Theorems.Door
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
import TopologyByExample.Theorems.Effros
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.ExtremallyDisconnectedOrder
import TopologyByExample.Theorems.FamilyMainClosures
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FixedPointProperty
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.FullNormalityTransfers
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
public import TopologyByExample.Theorems.KCSquare
import TopologyByExample.Theorems.KappaDowker.Basic
import TopologyByExample.Theorems.KappaDowker.Cardinals
import TopologyByExample.Theorems.KappaDowker.Normal
import TopologyByExample.Theorems.Lawrence.PressingDown
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LongOrderArcs
import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.MediumCluster1MainClosures
public import TopologyByExample.Theorems.MediumCluster3MainClosures
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.Morita.Balogh.Basic
import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
import TopologyByExample.Theorems.Morita.Balogh.Setup
import TopologyByExample.Theorems.Morita.BingH
import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
import TopologyByExample.Theorems.Morita.MichaelType
public import TopologyByExample.Theorems.MultipleOriginArcs
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
import TopologyByExample.Theorems.OrderCountablyMetacompact
public import TopologyByExample.Theorems.OrderedOrbitCounts
public import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PointGames
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.RearrangementNumber.Riemann
import TopologyByExample.Theorems.RegularOpenAlgebra
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SeparationQuotient
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SeqCompactProduct
import TopologyByExample.Theorems.SequentialInverseLimit
import TopologyByExample.Theorems.SigmaDiscreteBase
import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import TopologyByExample.Theorems.SlitCompletion
import TopologyByExample.Theorems.SmallCardinalityLargeWeight
public import TopologyByExample.Theorems.SmallClasses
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
public import TopologyByExample.Theorems.UltrafilterCardinalities
import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Theorems.WeaklyLindelof
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated shared intermediate witness facts (shard 01).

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
namespace TopologyByExample.Slices.WeakSeparation.Witnesses.Shared01
open TopologyByExample.Slices.WeakSeparation.Witnesses.Core
theorem factRDLYFJWASDVR : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℕ)) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_not_wellFilteredSpace
theorem factG65YQHG2Z7SZ : ¬(TopologyByExample.AnticompactSpace (CofiniteTopology ℕ)) :=
  propLogicHSOW4744KAQM _ _ factRDLYFJWASDVR (fun _ ↦ «conditional_rule.anticompact-implies-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact6HUNH5NNEVKC : TopologicalSpace.NoetherianSpace (CofiniteTopology ℕ) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_noetherianSpace
theorem factBJ47GC5MPJOY : TopologyByExample.CoherentSpace (CofiniteTopology ℕ) :=
  propLogicOVQ5B3QYRHE2 _ _ fact6HUNH5NNEVKC (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (CofiniteTopology ℕ)))
theorem factVBONXKV6KFI6 : CompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem factDOXHY52KHNS6 : PrespectralSpace (CofiniteTopology ℕ) :=
  propLogicOVQ5B3QYRHE2 _ _ fact6HUNH5NNEVKC (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (CofiniteTopology ℕ)))
theorem factOY5T6T3OIK6K : FrechetUrysohnSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.FamilyMainClosures.cofinite_frechetUrysohnSpace))
theorem factXVL5B4YGOJWQ : SequentialSpace (CofiniteTopology ℕ) :=
  propLogic2ONNXVYZFURY _ _ factOY5T6T3OIK6K (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (CofiniteTopology ℕ)))
theorem factBJHHYKRQOXFP : TopologyByExample.CountablyTightSpace (CofiniteTopology ℕ) :=
  propLogicOVQ5B3QYRHE2 _ _ factXVL5B4YGOJWQ (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (CofiniteTopology ℕ)))
theorem fact64ZP2CD6CAZY : CountablyCompactSpace (CofiniteTopology ℕ) :=
  propLogic2ONNXVYZFURY _ _ factVBONXKV6KFI6 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (CofiniteTopology ℕ)))
theorem fact4P6RP6FBJUFD : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h17 : Countable ℕ := inferInstance
  let : Countable ℕ := h17
  (by
    let X := ℕ
    let h_countable := h17
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
theorem factJ476K57ZPHUB : FirstCountableTopology (CofiniteTopology ℕ) :=
  propLogicOVQ5B3QYRHE2 _ _ fact4P6RP6FBJUFD (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact3ML3TVITQTFI : ¬(TopologyByExample.UniqueSequentialLimitsSpace (CofiniteTopology ℕ)) :=
  have h21 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h21
  (by
    let X := ℕ
    let h_infinite := h21
    exact (TopologyByExample.FamilyMainClosures.cofinite_not_uniqueSequentialLimitsSpace))
theorem factAXJBHG4YVC52 : ¬(TopologyByExample.KCSpace (CofiniteTopology ℕ)) :=
  propLogicHSOW4744KAQM _ _ fact3ML3TVITQTFI (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (CofiniteTopology ℕ)))
theorem factFJR63YRR3QDS : ¬(T2Space (CofiniteTopology ℕ)) :=
  have h25 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h25
  (by
    let X := ℕ
    let h_infinite := h25
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem factM463FZZ3YZIS : ¬(TopologyByExample.KCSquare (CofiniteTopology ℕ)) :=
  propLogicZZGHTQPGM6GV _ _ _ factVBONXKV6KFI6 factFJR63YRR3QDS (fun _ _ ↦ «conditional_rule.compact-kc-square-implies-t2» (X := (CofiniteTopology ℕ)))
theorem factNJH7ZYBPV7CA : LocallyCompactSpace (CofiniteTopology ℕ) :=
  propLogic2ONNXVYZFURY _ _ factDOXHY52KHNS6 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact44P2UKX6CT3N : ¬(TopologyByExample.SequentiallyDiscreteSpace (CofiniteTopology ℕ)) :=
  propLogicHSOW4744KAQM _ _ fact3ML3TVITQTFI (fun _ ↦ «conditional_rule.sequentially-discrete-implies-unique-sequential-limits» (X := (CofiniteTopology ℕ)))
theorem fact3VXDTSFHJJO3 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem factKHL7KR6KH3NS : T1Space TopologyByExample.CoherentFan := TopologyByExample.CoherentFan.instT1Space
theorem factAKGXPRAXDWCG : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CoherentFan) := TopologyByExample.CoherentFan.not_uniqueSequentialLimitsSpace
theorem factW2OBOCUGCZ37 : ¬(TopologyByExample.KCSpace TopologyByExample.CoherentFan) :=
  propLogicHSOW4744KAQM _ _ factAKGXPRAXDWCG (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.CoherentFan)))
theorem factLURCMJL3IGL5 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.CoherentFan) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factKHL7KR6KH3NS factW2OBOCUGCZ37 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-space» (X := (TopologyByExample.CoherentFan)))
theorem factDBFPBHBWNY2Z : TopologyByExample.CoherentSpace TopologyByExample.CoherentFan := TopologyByExample.CoherentFan.instCoherentSpace
theorem fact64GUNWZ5QLYI : CompactSpace TopologyByExample.CoherentFan := TopologyByExample.CoherentFan.instCompactSpace
theorem fact47VYQNK55IRU : Countable TopologyByExample.CoherentFan := TopologyByExample.CoherentFan.countable
theorem fact33GVBKEX5DBR : TopologyByExample.HereditarilySeparableSpace TopologyByExample.CoherentFan :=
  propLogic2ONNXVYZFURY _ _ fact47VYQNK55IRU (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.CoherentFan)))
theorem factSO5ZIGTEFCC2 : TopologyByExample.CountablyTightSpace TopologyByExample.CoherentFan :=
  propLogicOVQ5B3QYRHE2 _ _ fact33GVBKEX5DBR (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.CoherentFan)))
theorem factMBCZSGOIIIFH : CountablyCompactSpace TopologyByExample.CoherentFan :=
  propLogic2ONNXVYZFURY _ _ fact64GUNWZ5QLYI (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CoherentFan)))
theorem factPAF2CRPVSRU4 : FirstCountableTopology TopologyByExample.CoherentFan := TopologyByExample.CoherentFan.instFirstCountableTopology
theorem factA7V66IHYQSDG : FrechetUrysohnSpace TopologyByExample.CoherentFan :=
  propLogic2ONNXVYZFURY _ _ factPAF2CRPVSRU4 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.CoherentFan)))
theorem factFSVCNR6TH5C4 : ¬(TopologyByExample.KCSquare TopologyByExample.CoherentFan) :=
  propLogicBTI3WTX5LYSO _ _ factW2OBOCUGCZ37 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.CoherentFan)))
theorem fact7QEVOXDSKFCP : ¬(LocallyCompactSpace TopologyByExample.CoherentFan) := TopologyByExample.CoherentFan.not_locallyCompactSpace
theorem fact42QTYMPYIJMW : SequentialSpace TopologyByExample.CoherentFan :=
  propLogic2ONNXVYZFURY _ _ factA7V66IHYQSDG (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CoherentFan)))
theorem factYC2BHW4DENLD : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CoherentFan) :=
  propLogicHSOW4744KAQM _ _ factAKGXPRAXDWCG (fun _ ↦ «conditional_rule.sequentially-discrete-implies-unique-sequential-limits» (X := (TopologyByExample.CoherentFan)))
theorem factJ3BKGGOMDT6E : ¬(T2Space TopologyByExample.CoherentFan) :=
  propLogicBTI3WTX5LYSO _ _ factW2OBOCUGCZ37 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.CoherentFan)))
theorem factZK7QWEKDPNIF : SigmaCompactSpace TopologyByExample.CrossFan := TopologyByExample.MediumCluster1MainClosures.CrossFan.sigmaCompactSpace
theorem factNBQWWIPIIESY : ¬(∀ S : Set (Set TopologyByExample.CrossFan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.CrossFan.not_ccc
theorem factOHN66PIPHB57 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.CrossFan) :=
  propLogicBTI3WTX5LYSO _ _ factNBQWWIPIIESY (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.CrossFan)))
theorem factBGFBWELIAN3K : ¬(Countable TopologyByExample.CrossFan) :=
  propLogicHSOW4744KAQM _ _ factOHN66PIPHB57 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.CrossFan)))
theorem factPHPIKSXMJFRL : ¬(TopologyByExample.AnticompactSpace TopologyByExample.CrossFan) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factZK7QWEKDPNIF factBGFBWELIAN3K (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (TopologyByExample.CrossFan)))
theorem fact7OKIH5AW7WHO : TopologyByExample.KCSquare TopologyByExample.CrossFan := TopologyByExample.CrossFan.instKCSquare
theorem factRGUYLLXXUIXZ : TopologyByExample.KCSpace TopologyByExample.CrossFan :=
  propLogicOVQ5B3QYRHE2 _ _ fact7OKIH5AW7WHO (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.CrossFan)))
theorem factGZ5Y6SQQPU2G : TopologyByExample.CoherentSpace TopologyByExample.CrossFan :=
  propLogicOVQ5B3QYRHE2 _ _ factRGUYLLXXUIXZ (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.CrossFan)))
theorem factRTFUNHT5CE3P : ¬(CountablyCompactSpace TopologyByExample.CrossFan) := TopologyByExample.CrossFan.not_countablyCompactSpace
theorem factPEZDQN7TWYOS : ¬(CompactSpace TopologyByExample.CrossFan) :=
  propLogicHSOW4744KAQM _ _ factRTFUNHT5CE3P (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CrossFan)))
theorem factBGU3YBAWTDMI : ¬(WeaklyLocallyCompactSpace TopologyByExample.CrossFan) := TopologyByExample.MediumCluster1MainClosures.CrossFan.not_weaklyLocallyCompactSpace
theorem factR2N4QRNIW3J2 : ¬(DiscreteTopology TopologyByExample.CrossFan) :=
  propLogicHSOW4744KAQM _ _ factBGU3YBAWTDMI (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.CrossFan)))
theorem factTQMQKVCTXB7B : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CrossFan :=
  propLogic2ONNXVYZFURY _ _ factRGUYLLXXUIXZ (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.CrossFan)))
theorem factZ2I2K6HPIHNT : ¬(T2Space TopologyByExample.CrossFan) := TopologyByExample.CrossFan.not_t2Space
theorem factJDTWHRIDF4FV : ¬(FirstCountableTopology TopologyByExample.CrossFan) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factTQMQKVCTXB7B factZ2I2K6HPIHNT (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (TopologyByExample.CrossFan)))
theorem factTA6DZEQZKHY6 : FrechetUrysohnSpace TopologyByExample.CrossFan := TopologyByExample.CrossFan.instFrechetUrysohnSpace
theorem factYUMMAAXPQYKM : ¬(LocallyCompactSpace TopologyByExample.CrossFan) :=
  propLogicHSOW4744KAQM _ _ factBGU3YBAWTDMI (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.CrossFan)))
theorem fact63B2PFLPZWFN : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CrossFan) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factTA6DZEQZKHY6 factR2N4QRNIW3J2 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.CrossFan)))
theorem factXSHGWHYU6CNV : T1Space TopologyByExample.CrossFan :=
  propLogicOVQ5B3QYRHE2 _ _ factTQMQKVCTXB7B (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.CrossFan)))
theorem factXOBO2ILNO2ST : TopologyByExample.AdmitsTopologicalGroupStructure ℕ := TopologyByExample.PolishSpaces.nat_admitsTopologicalGroupStructure
theorem factNNUUC6HDAYDH : CompletelyRegularSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factXOBO2ILNO2ST (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℕ)))
theorem fact64RFBAA7DS3F : RegularSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factNNUUC6HDAYDH (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℕ)))
theorem factPS5OQBUTTKFA : TopologyByExample.CoherentSpace ℕ :=
  propLogicOVQ5B3QYRHE2 _ _ fact64RFBAA7DS3F (fun _ ↦ «conditional_rule.regular-implies-coherent» (X := (ℕ)))
theorem factRSWT63ZE73VV : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact4Z7JRZS7IMMT : ¬(Finite ℕ) :=
  have h85 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h85
  (by
    let X := ℕ
    let h_infinite := h85
    exact (Infinite.not_finite))
theorem factVFGF4EY7LHEF : ¬(CompactSpace ℕ) :=
  propLogicNXLAYIACK4BU _ _ _ factRSWT63ZE73VV fact4Z7JRZS7IMMT (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem factHOXYCXMPGV2K : Countable ℕ :=
  have h88 : Countable ℕ := inferInstance
  let : Countable ℕ := h88
  (by
    let X := ℕ
    let h_countable := h88
    exact (inferInstance))
theorem factAXLUVNBQBBT5 : LindelofSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factHOXYCXMPGV2K (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (ℕ)))
theorem factYNZJ2RJSQ7MD : ¬(CountablyCompactSpace ℕ) :=
  propLogic7P4VMALEVM6E _ _ _ factAXLUVNBQBBT5 factVFGF4EY7LHEF (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (ℕ)))
theorem factBT6N3LDMDCVD : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem factQKYQHGSQS6WJ : SecondCountableTopology ℕ :=
  propLogic2ONNXVYZFURY _ _ factBT6N3LDMDCVD (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem factFIEZQVDKPCEK : FirstCountableTopology ℕ :=
  propLogicOVQ5B3QYRHE2 _ _ factQKYQHGSQS6WJ (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℕ)))
theorem factQUSCBL7LVETD : TopologyByExample.LocallyInjectivelyPathConnectedSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factRSWT63ZE73VV (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (ℕ)))
theorem fact276S4DMEXZMQ : LocallyConnectedSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factRSWT63ZE73VV (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem factD6VHW4RVWGLK : LocallyCompactSpace ℕ :=
  propLogicILAKSUV5ZV37 _ _ _ fact276S4DMEXZMQ factBT6N3LDMDCVD (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (ℕ)))
theorem fact2XHWSS6LAT5I : LocallyPathConnectedSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factQUSCBL7LVETD (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (ℕ)))
theorem factWZDX46OM3B3B : TopologyByExample.LocalHomotopy.OpenPathComponents (ℕ) :=
  propLogic2ONNXVYZFURY _ _ fact2XHWSS6LAT5I (fun _ ↦ «conditional_rule.locally-path-connected-implies-open-path-components» (X := (ℕ)))
theorem factJY2G4VY62ZXB : TopologyByExample.ScatteredSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factRSWT63ZE73VV (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem factBDRKDOJASCVW : ZeroDimensionalSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factRSWT63ZE73VV (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact653MRF5ZY6ZJ : T0Space ℕ :=
  propLogic2ONNXVYZFURY _ _ factJY2G4VY62ZXB (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem factELKY6ICUKC7W : TotallySeparatedSpace ℕ :=
  propLogicILAKSUV5ZV37 _ _ _ factBDRKDOJASCVW fact653MRF5ZY6ZJ (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem factIR7DZ34OXLAK : TopologyByExample.ScottTopologySpace ℕ :=
  propLogicB6XQEAJICZUX _ _ _ factWZDX46OM3B3B factELKY6ICUKC7W (fun h1 _ ↦ «conditional_rule.open-path-components-totally-separated-implies-scott» (X := (ℕ)) (h1 := h1))
theorem factBXZOLCVQPEGA : TopologyByExample.AnticompactSpace TopologyByExample.DoubleNovak.Space := TopologyByExample.DoubleNovak.anticompactSpace
theorem factRSZ3PSVCYPRG : TopologyByExample.CoherentSpace TopologyByExample.DoubleNovak.Space :=
  propLogic2ONNXVYZFURY _ _ factBXZOLCVQPEGA (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.DoubleNovak.Space)))
theorem factGHJ35AVB2T26 : T1Space TopologyByExample.DoubleNovak.Space := TopologyByExample.DoubleNovak.t1Space
theorem factUZUPQGS4L77P : TopologyByExample.KCSquare TopologyByExample.DoubleNovak.Space :=
  propLogicILAKSUV5ZV37 _ _ _ factGHJ35AVB2T26 factBXZOLCVQPEGA (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-square» (X := (TopologyByExample.DoubleNovak.Space)))
theorem factAUNEO7H5X6DT : ¬(T2Space TopologyByExample.DoubleNovak.Space) := TopologyByExample.DoubleNovak.not_t2Space
theorem factDIJYPGFYCIOQ : ¬(CompactSpace TopologyByExample.DoubleNovak.Space) :=
  propLogicPO62FX7M2V75 _ _ _ factUZUPQGS4L77P factAUNEO7H5X6DT (fun _ _ ↦ «conditional_rule.compact-kc-square-implies-t2» (X := (TopologyByExample.DoubleNovak.Space)))
theorem factEXZYSPJ6T2TG : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.DoubleNovak.Space) := TopologyByExample.DoubleNovak.not_countablyTightSpace
theorem factE47HW5CI64XI : ¬(SequentialSpace TopologyByExample.DoubleNovak.Space) :=
  propLogicBTI3WTX5LYSO _ _ factEXZYSPJ6T2TG (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.DoubleNovak.Space)))
theorem fact27EM4EJ52ASY : ¬(FrechetUrysohnSpace TopologyByExample.DoubleNovak.Space) :=
  propLogicHSOW4744KAQM _ _ factE47HW5CI64XI (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.DoubleNovak.Space)))
theorem factP526IPBTSXMQ : ¬(FirstCountableTopology TopologyByExample.DoubleNovak.Space) :=
  propLogicHSOW4744KAQM _ _ fact27EM4EJ52ASY (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.DoubleNovak.Space)))
theorem factNL3GGITARWCD : TopologyByExample.KCSpace TopologyByExample.DoubleNovak.Space :=
  propLogicB6XQEAJICZUX _ _ _ factBXZOLCVQPEGA factGHJ35AVB2T26 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-space» (X := (TopologyByExample.DoubleNovak.Space)))
theorem factREOX7IKOXJH3 : TopologyByExample.WellFilteredSpace TopologyByExample.DoubleNovak.Space :=
  propLogic2ONNXVYZFURY _ _ factBXZOLCVQPEGA (fun _ ↦ «conditional_rule.anticompact-implies-well-filtered» (X := (TopologyByExample.DoubleNovak.Space)))
theorem factFFLK5HHDBS4O : ¬(LocallyCompactSpace TopologyByExample.DoubleNovak.Space) :=
  propLogic6HZANLTP7APJ _ _ _ _ _ factGHJ35AVB2T26 factREOX7IKOXJH3 factRSZ3PSVCYPRG factAUNEO7H5X6DT (fun _ _ _ _ ↦ «conditional_rule.t1-well-filtered-coherent-locally-compact-implies-t2» (X := (TopologyByExample.DoubleNovak.Space)))
theorem factNCJO5O2CU4US : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DoubleNovak.Space :=
  propLogicB6XQEAJICZUX _ _ _ factBXZOLCVQPEGA factGHJ35AVB2T26 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.DoubleNovak.Space)))
theorem factPIQO4636ZW4P : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.DoubleNovak.Space :=
  propLogic2ONNXVYZFURY _ _ factNL3GGITARWCD (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.DoubleNovak.Space)))
theorem factMRGJWBC45D5O : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem factJSBGQF45HAZ6 : SigmaCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2ONNXVYZFURY _ _ factMRGJWBC45D5O (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem factOUNDMQSGEZZB : ¬(Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  have h145 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h145
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h145
    exact (not_countable))
theorem factBNF3JMB5BOTS : ¬(TopologyByExample.AnticompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factJSBGQF45HAZ6 factOUNDMQSGEZZB (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem factZNUEUXGT7P3M : ¬(TopologyByExample.AnticompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogicLPSBYM6D73SM _ _ _ factBNF3JMB5BOTS («conditional_rule.sum-anticompact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem factFH7UPCXXE4IB : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := TopologyByExample.DomainTheorySeedValues.eitherOr_coherentSpace
theorem fact5IWEQYX7BZJ7 : Finite Bool :=
  have h151 : Finite Bool := inferInstance
  let : Finite Bool := h151
  (by
    let X := Bool
    let h_finite := h151
    exact (inferInstance))
theorem factDQORMFDCDOSA : CompactSpace Bool :=
  propLogicOVQ5B3QYRHE2 _ _ fact5IWEQYX7BZJ7 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem factCWQN66X35RGP : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic4VMYNYUZUSO5 _ _ _ factMRGJWBC45D5O factDQORMFDCDOSA («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem factPXPO3DXUVYN7 : AlexandrovDiscrete (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem factG7FXEVAEKDH4 : FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2ONNXVYZFURY _ _ factPXPO3DXUVYN7 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem factVVKY466BORV7 : FrechetUrysohnSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2ONNXVYZFURY _ _ factG7FXEVAEKDH4 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem factACYFRL2FQWXT : SequentialSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2ONNXVYZFURY _ _ factVVKY466BORV7 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem factEPPX6XKDR4HU : TopologyByExample.CountablyTightSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogicOVQ5B3QYRHE2 _ _ factACYFRL2FQWXT (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact7MBE5QM3AHDX : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem factMQXG2BPADBHX : TopologyByExample.CWComplexSpace Bool :=
  propLogicOVQ5B3QYRHE2 _ _ fact7MBE5QM3AHDX (fun _ ↦ «conditional_rule.discrete-implies-cw-complex» (X := (Bool)))
theorem factAOF6QT7SNXS6 : SequentialSpace Bool :=
  propLogic2ONNXVYZFURY _ _ factMQXG2BPADBHX (fun _ ↦ «conditional_rule.cw-complex-implies-sequential» (X := (Bool)))
theorem factV5B3WBALOVH7 : TopologyByExample.CountablyTightSpace Bool :=
  propLogicOVQ5B3QYRHE2 _ _ factAOF6QT7SNXS6 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (Bool)))
theorem fact4MXIWDIUEE4V : TopologyByExample.CountablyTightSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic4VMYNYUZUSO5 _ _ _ factEPPX6XKDR4HU factV5B3WBALOVH7 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem factUN7KWH5ZKX4C : CountablyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2ONNXVYZFURY _ _ factMRGJWBC45D5O (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact4DDW7XSJ2FJN : CountablyCompactSpace Bool :=
  propLogic2ONNXVYZFURY _ _ factDQORMFDCDOSA (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Bool)))
theorem fact5BE3QQSJYVQQ : CountablyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic4VMYNYUZUSO5 _ _ _ factUN7KWH5ZKX4C fact4DDW7XSJ2FJN («conditional_rule.sum-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem factKHB5YXSYESBB : TopologyByExample.BSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2ONNXVYZFURY _ _ factPXPO3DXUVYN7 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem factV3T5MJ2B6EEB : PrespectralSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2ONNXVYZFURY _ _ factKHB5YXSYESBB (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem factZPWJHLIODKBR : TopologyByExample.FixedPointProperty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.OpenExtension.fixedPointProperty))
theorem factDVIQFRYLBBPB : PreconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogicOVQ5B3QYRHE2 _ _ factZPWJHLIODKBR (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem factRGHPRULUKBQZ : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) := TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_not_noetherianSpace
theorem fact5ISUPKXLX2DH : ¬(IndiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogicHSOW4744KAQM _ _ factRGHPRULUKBQZ (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact4ATFUJOWE7MW : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic35ABAMOZBBM3 _ _ _ factDVIQFRYLBBPB fact5ISUPKXLX2DH (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem factHFOLYX6PXSIF : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogicYBXLQPAK6EFF _ _ _ factV3T5MJ2B6EEB fact4ATFUJOWE7MW (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem factURANLNUFDOJQ : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogicLPSBYM6D73SM _ _ _ factHFOLYX6PXSIF («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact5DJWZLU455TW : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  have h198 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h198
  have h199 : Nontrivial (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h198
    exact (TopologyByExample.nontrivial_of_uncountable X))
  let : Nontrivial (WithDiscreteTopology ℝ) := h199
  have h200 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h198
    let h_nontrivial := h199
    exact (inferInstance))
  let : Nonempty (WithDiscreteTopology ℝ) := h200
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h198
    let h_nontrivial := h199
    let h_nonempty := h200
    exact (inferInstance))
theorem fact4LP54FY4YGVE : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2ONNXVYZFURY _ _ fact5DJWZLU455TW (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem factK4LAMM77I6I6 : ¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogicECFLC7Y7R4XN _ _ _ _ _ factMRGJWBC45D5O fact4LP54FY4YGVE factG7FXEVAEKDH4 factOUNDMQSGEZZB (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem factBSQGNYY7XBAN : ¬(TopologyByExample.KCSquare (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogicZZGHTQPGM6GV _ _ _ factMRGJWBC45D5O factK4LAMM77I6I6 (fun _ _ ↦ «conditional_rule.compact-kc-square-implies-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem factKAZ5PXFJ76WG : ¬(TopologyByExample.KCSquare (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogicLPSBYM6D73SM _ _ _ factBSQGNYY7XBAN («conditional_rule.sum-kc-square» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem factNMCKAAZNX6YO : LocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2ONNXVYZFURY _ _ factPXPO3DXUVYN7 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem factGPNRJDCK5KFE : AlexandrovDiscrete Bool :=
  propLogicOVQ5B3QYRHE2 _ _ fact5IWEQYX7BZJ7 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Bool)))
theorem factVMBVCLNHS643 : LocallyCompactSpace Bool :=
  propLogic2ONNXVYZFURY _ _ factGPNRJDCK5KFE (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Bool)))
theorem factBZMFL7VBRMKF : LocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic4VMYNYUZUSO5 _ _ _ factNMCKAAZNX6YO factVMBVCLNHS643 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem factFZPCOER6U6BD : TopologyByExample.UltraconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem factIUAK4XPLF6VH : SeqCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogicB6XQEAJICZUX _ _ _ factMRGJWBC45D5O factFZPCOER6U6BD (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem factFSUTALD47L2Y : ¬(Finite (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogicBTI3WTX5LYSO _ _ factOUNDMQSGEZZB (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem factFMK7E64LQT6K : ¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factIUAK4XPLF6VH factFSUTALD47L2Y (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem factMJ55B2HGRV27 : ¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogicLPSBYM6D73SM _ _ _ factFMK7E64LQT6K («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem factW6ZHWGC7QQYW : ¬(DiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic5WFBFOOQH3TN _ _ fact5DJWZLU455TW (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem factZNHBCYACZYT5 : ¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic35ABAMOZBBM3 _ _ _ factPXPO3DXUVYN7 factW6ZHWGC7QQYW (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem factBHNYYG5N7UCP : ¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogicLPSBYM6D73SM _ _ _ factZNHBCYACZYT5 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem factQU4HUOPJXPIE : ¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogicLPSBYM6D73SM _ _ _ factK4LAMM77I6I6 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem factYGDQBM64QDZG : ¬(TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogicBTI3WTX5LYSO _ _ factZNHBCYACZYT5 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact64ZEVVSTLOJK : ¬(TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogicLPSBYM6D73SM _ _ _ factYGDQBM64QDZG («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem factUALHLJXZ5F6V : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem factXPUREMU64WBM : SecondCountableTopology Bool :=
  propLogic2ONNXVYZFURY _ _ factUALHLJXZ5F6V (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem factFTT4A2X52POO : FirstCountableTopology Bool :=
  propLogicOVQ5B3QYRHE2 _ _ factXPUREMU64WBM (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem factRV5FZAXZ52YJ : FrechetUrysohnSpace Bool :=
  propLogic2ONNXVYZFURY _ _ factFTT4A2X52POO (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (Bool)))
theorem factI7OFAYUYKGHR : TopologyByExample.AlmostDiscreteSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.HomeoGroups.fortTwoToC_almostDiscrete
theorem factD2LAZ6SLI7FY : TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.eberleinCompactSpace
theorem factC2LD6EID6CN2 : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factD2LAZ6SLI7FY (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact4WJLSJXGPYTC : CompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factC2LD6EID6CN2 (fun _ ↦ «conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact6DWMH6SKLV7F : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) := TopologyByExample.FortTwoToC.not_weightAtMostContinuum
theorem factCE5UAIGJQ7HE : ¬(SecondCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogicHSOW4744KAQM _ _ fact6DWMH6SKLV7F (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
theorem factFQKAQDVCYZC7 : ¬(Finite TopologyByExample.FortTwoToC.Space) :=
  propLogicHSOW4744KAQM _ _ factCE5UAIGJQ7HE (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem factRZ5MTFH6UWSC : ¬(TopologyByExample.AnticompactSpace TopologyByExample.FortTwoToC.Space) :=
  propLogicPO62FX7M2V75 _ _ _ fact4WJLSJXGPYTC factFQKAQDVCYZC7 (fun _ _ ↦ «conditional_rule.anticompact-compact-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)))
theorem factPQHVF2AGLFBD : CompletelyNormalSpace TopologyByExample.FortTwoToC.Space :=
  propLogic2ONNXVYZFURY _ _ factI7OFAYUYKGHR (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)))
theorem factRUUOG2ZQSKRU : TopologyByExample.CoherentSpace TopologyByExample.FortTwoToC.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factPQHVF2AGLFBD (fun _ ↦ «conditional_rule.completely-normal-implies-coherent» (X := (TopologyByExample.FortTwoToC.Space)))
theorem factNRZYQBNQK2RM : TopologyByExample.EmbedsInWGroup TopologyByExample.FortTwoToC.Space :=
  propLogic2ONNXVYZFURY _ _ factC2LD6EID6CN2 (fun _ ↦ «conditional_rule.corson-compact-implies-embeds-in-w-group» (X := (TopologyByExample.FortTwoToC.Space)))
theorem factQRUZS5FI42NA : CompletelyRegularSpace TopologyByExample.FortTwoToC.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factNRZYQBNQK2RM (fun _ ↦ «conditional_rule.embeds-in-w-group-implies-completely-regular» (X := (TopologyByExample.FortTwoToC.Space)))
theorem factWH6HOEJ2V4Q6 : ¬(Countable TopologyByExample.FortTwoToC.Space) :=
  propLogicHSOW4744KAQM _ _ fact6DWMH6SKLV7F (fun _ ↦ «conditional_rule.countable-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact2F43EBUMJVVB : FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space :=
  propLogic2ONNXVYZFURY _ _ factC2LD6EID6CN2 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)))
theorem factDCC4QNC222MC : SequentialSpace TopologyByExample.FortTwoToC.Space :=
  propLogic2ONNXVYZFURY _ _ fact2F43EBUMJVVB (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.FortTwoToC.Space)))
theorem factB5EROFDRKRVN : TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factDCC4QNC222MC (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)))
theorem factUNHH6USWRCSQ : CountablyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic2ONNXVYZFURY _ _ fact4WJLSJXGPYTC (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem factY44TPLLBPOZS : ¬(DiscreteTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic5WFBFOOQH3TN _ _ factI7OFAYUYKGHR (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (TopologyByExample.FortTwoToC.Space)))
theorem factCYRCHJDVSCFT : T2Space TopologyByExample.FortTwoToC.Space :=
  propLogic2ONNXVYZFURY _ _ factC2LD6EID6CN2 (fun _ ↦ «conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.FortTwoToC.Space)))
theorem factJNCWB67SN4MT : TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.scatteredSpace
theorem factDTVAOUG7MAUL : ¬(FirstCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogicEMO6OAIAHIKJ _ _ _ _ _ fact4WJLSJXGPYTC factCYRCHJDVSCFT factJNCWB67SN4MT factWH6HOEJ2V4Q6 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem factABUYPPR4VQML : TopologyByExample.KCSpace TopologyByExample.FortTwoToC.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factCYRCHJDVSCFT (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact6W7KAJ5CYZNV : TopologyByExample.KCSquare TopologyByExample.FortTwoToC.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factCYRCHJDVSCFT (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (TopologyByExample.FortTwoToC.Space)))
theorem factSPKUAOH62IQ3 : RegularSpace TopologyByExample.FortTwoToC.Space :=
  propLogic2ONNXVYZFURY _ _ factQRUZS5FI42NA (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.FortTwoToC.Space)))
theorem factTUEXU5YDRMZY : WeaklyLocallyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic2ONNXVYZFURY _ _ fact4WJLSJXGPYTC (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem factATETZAZUYSY6 : LocallyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogicNA4FZDH3CX7X _ _ _ factSPKUAOH62IQ3 factTUEXU5YDRMZY (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact44XH3O3ZOPJ4 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ fact2F43EBUMJVVB factY44TPLLBPOZS (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.FortTwoToC.Space)))
theorem factFQRKGSYNHZJO : T1Space TopologyByExample.FortTwoToC.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factCYRCHJDVSCFT (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FortTwoToC.Space)))
theorem factMJG6TEXBS6CD : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.FortTwoToC.Space :=
  propLogic2ONNXVYZFURY _ _ factABUYPPR4VQML (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.FortTwoToC.Space)))
theorem factRC3FUE2NFOHG : CompactSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.compactSpace
theorem factQ2PSBNNKKGWI : SigmaCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic2ONNXVYZFURY _ _ factRC3FUE2NFOHG (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem factAEOQW4B4QPH7 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_hereditarilySeparableSpace
theorem fact7REO7X5VBPRO : ¬(Countable TopologyByExample.FranklinCompact.Space) :=
  propLogicHSOW4744KAQM _ _ factAEOQW4B4QPH7 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.FranklinCompact.Space)))
theorem factHAZ44ZT2Z2NG : ¬(TopologyByExample.AnticompactSpace TopologyByExample.FranklinCompact.Space) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factQ2PSBNNKKGWI fact7REO7X5VBPRO (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (TopologyByExample.FranklinCompact.Space)))
theorem factBXZE7NGBNAYX : T2Space TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.t2Space
theorem factKUKCSCERBFJS : TopologyByExample.KCSpace TopologyByExample.FranklinCompact.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factBXZE7NGBNAYX (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.FranklinCompact.Space)))
theorem factQWKCPFDIPXQP : TopologyByExample.CoherentSpace TopologyByExample.FranklinCompact.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factKUKCSCERBFJS (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.FranklinCompact.Space)))
theorem factVLPGSHHQMWD3 : SequentialSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.sequentialSpace
theorem factTEJQOTZ3D6ZQ : TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factVLPGSHHQMWD3 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact7MVMRALPLNRM : CountablyCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic2ONNXVYZFURY _ _ factRC3FUE2NFOHG (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem factTNUGHZRTCVX6 : ¬(TopologyByExample.DyadicSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_dyadicSpace
theorem factRYLFTEEO3W5O : ¬(Finite TopologyByExample.FranklinCompact.Space) :=
  propLogic4UB2S7LKD7V7 _ _ _ factBXZE7NGBNAYX factTNUGHZRTCVX6 (fun _ _ ↦ «conditional_rule.finite-t2-implies-dyadic» (X := (TopologyByExample.FranklinCompact.Space)))
theorem factNYM7LZU4CV6S : ¬(FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_frechetUrysohnSpace
theorem factEIF6WO4HPCG6 : ¬(FirstCountableTopology TopologyByExample.FranklinCompact.Space) :=
  propLogicHSOW4744KAQM _ _ factNYM7LZU4CV6S (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)))
theorem factSTALECPAC5S5 : TopologyByExample.KCSquare TopologyByExample.FranklinCompact.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factBXZE7NGBNAYX (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (TopologyByExample.FranklinCompact.Space)))
theorem factLC7RDTSE3FWF : WeaklyLocallyCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic2ONNXVYZFURY _ _ factRC3FUE2NFOHG (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem factHSQZJWMFY3TS : RegularSpace TopologyByExample.FranklinCompact.Space :=
  propLogicNA4FZDH3CX7X _ _ _ factBXZE7NGBNAYX factLC7RDTSE3FWF (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FranklinCompact.Space)))
theorem factRMX5KNSY5QWS : LocallyCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogicNA4FZDH3CX7X _ _ _ factHSQZJWMFY3TS factLC7RDTSE3FWF (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem factUWOM2CZDALP3 : TopologyByExample.ScatteredSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.scatteredSpace
theorem factRA7XJQW73JG6 : SeqCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogicVXPYTCAQVOBL _ _ _ factRC3FUE2NFOHG factUWOM2CZDALP3 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem factITQXECPRCPI5 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factRA7XJQW73JG6 factRYLFTEEO3W5O (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact7GPQMHMZ2FWU : T1Space TopologyByExample.FranklinCompact.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factBXZE7NGBNAYX (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact2IYCFLSKQY3X : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.FranklinCompact.Space :=
  propLogic2ONNXVYZFURY _ _ factKUKCSCERBFJS (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.FranklinCompact.Space)))
theorem factPG3ZXG4WNWDW : IndiscreteTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem factYQMVM2L3FGV5 : Finite (TopologicalSpace.Opens (WithTopology Bool ⊤)) :=
  propLogicOVQ5B3QYRHE2 _ _ factPG3ZXG4WNWDW (fun _ ↦ «conditional_rule.indiscrete-implies-finitely-many-open-sets» (X := (WithTopology Bool ⊤)))
theorem factQOQZITBR2K57 : AlexandrovDiscrete (WithTopology Bool ⊤) :=
  propLogicOVQ5B3QYRHE2 _ _ factYQMVM2L3FGV5 (fun h1 ↦ «conditional_rule.finitely-many-open-sets-implies-alexandrov» (X := (WithTopology Bool ⊤)) (h1 := h1))
theorem fact7ZPYWRBO3O65 : Countable (WithTopology Bool ⊤) := inferInstance
theorem factGWYDRVQFV4XW : ¬(Subsingleton (WithTopology Bool ⊤)) :=
  have h331 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h331
  (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h331
    exact (not_subsingleton X))
theorem factZ2Z4UDIYFF3A : ¬(TopologyByExample.InjectivelyPathConnectedSpace (WithTopology Bool ⊤)) :=
  propLogicNXLAYIACK4BU _ _ _ fact7ZPYWRBO3O65 factGWYDRVQFV4XW (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem factRQFGPQYVMOHX : TopologyByExample.HasDispersionPoint (WithTopology Bool ⊤) := TopologyByExample.DispersionExamples.indiscrete_pair_dispersion
theorem fact46PGOCFSARTJ : TopologyByExample.BiconnectedSpace (WithTopology Bool ⊤) :=
  propLogicOVQ5B3QYRHE2 _ _ factRQFGPQYVMOHX (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (WithTopology Bool ⊤)))
theorem factYAKHD3O6Y4ON : CompactSpace (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem factDKTPOFOVOVIS : ¬(DiscreteTopology (WithTopology Bool ⊤)) :=
  propLogicPO62FX7M2V75 _ _ _ factPG3ZXG4WNWDW factGWYDRVQFV4XW (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem factKCJH4DMAGQGF : ¬(T0Space (WithTopology Bool ⊤)) :=
  propLogic35ABAMOZBBM3 _ _ _ factPG3ZXG4WNWDW factGWYDRVQFV4XW (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem factJ3AP5W254AIC : Finite (WithTopology Bool ⊤) :=
  propLogicM2RSJAKNBKPA _ _ _ fact46PGOCFSARTJ factKCJH4DMAGQGF (fun _ h2 ↦ «conditional_rule.biconnected-not-t0-implies-finite» (X := (WithTopology Bool ⊤)) (h2 := h2))
theorem factUWBGGNRMGTLZ : SecondCountableTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem factQP4B2MYYVVIQ : FirstCountableTopology (WithTopology Bool ⊤) :=
  propLogicOVQ5B3QYRHE2 _ _ factUWBGGNRMGTLZ (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (WithTopology Bool ⊤)))
theorem factSAH5LEWGYR3K : ¬(T1Space (WithTopology Bool ⊤)) :=
  propLogicBTI3WTX5LYSO _ _ factKCJH4DMAGQGF (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact5YV6SULIHT5J : ¬(TopologyByExample.UniqueSequentialLimitsSpace (WithTopology Bool ⊤)) :=
  propLogicBTI3WTX5LYSO _ _ factSAH5LEWGYR3K (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (WithTopology Bool ⊤)))
theorem factRANPWI2JA3R3 : ¬(TopologyByExample.KCSpace (WithTopology Bool ⊤)) :=
  propLogicHSOW4744KAQM _ _ fact5YV6SULIHT5J (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (WithTopology Bool ⊤)))
theorem factU7F6GJE6BOPP : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic2ONNXVYZFURY _ _ factPG3ZXG4WNWDW (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology Bool ⊤)))
theorem factOVDU2AATGVRE : ¬(T2Space (WithTopology Bool ⊤)) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factU7F6GJE6BOPP factZ2Z4UDIYFF3A (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem factXFJJY3DYJ6XP : ¬(TopologyByExample.KCSquare (WithTopology Bool ⊤)) :=
  propLogicZZGHTQPGM6GV _ _ _ factYAKHD3O6Y4ON factOVDU2AATGVRE (fun _ _ ↦ «conditional_rule.compact-kc-square-implies-t2» (X := (WithTopology Bool ⊤)))
theorem factJH3OBYMPVWPH : LocallyCompactSpace (WithTopology Bool ⊤) :=
  propLogic2ONNXVYZFURY _ _ factQOQZITBR2K57 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (WithTopology Bool ⊤)))
theorem factBJR7HKO5YGIG : LocallyPathConnectedSpace (WithTopology Bool ⊤) :=
  propLogic2ONNXVYZFURY _ _ factPG3ZXG4WNWDW (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem factASQC6AUVKPC3 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factBJR7HKO5YGIG factDKTPOFOVOVIS (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem factWGKSDANLMGOW : TopologyByExample.InjectivelyPathConnectedSpace (OnePoint TopologyByExample.OpenLongRay) := TopologyByExample.LongCircle.injectivelyPathConnectedSpace
theorem factI4UP2RVT34DS : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
theorem factDN735ZKS3CKJ : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogicHSOW4744KAQM _ _ factI4UP2RVT34DS (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
theorem factQ6OUKQNVO2C2 : ¬(DiscreteTopology (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicAHLBXSEGHYIE _ _ factDN735ZKS3CKJ («conditional_rule.one-point-compactification-not-discrete» (X := (TopologyByExample.OpenLongRay)))
theorem factLOYU2WM7R5RR : ¬(TopologyByExample.AnticompactSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicPO62FX7M2V75 _ _ _ factWGKSDANLMGOW factQ6OUKQNVO2C2 (fun _ _ ↦ «conditional_rule.anticompact-arc-connected-implies-discrete» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factDIAN5KLJY6EM : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factHRVL7DIBQ5TE : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h371 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h370 : T2Space TopologyByExample.OpenLongRay := propLogic2ONNXVYZFURY (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) factDIAN5KLJY6EM h371
    exact h370
theorem factIYMLB3YAZGSF : TopologyByExample.CoherentSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogicOIS37JTDJG7Z _ _ _ _ _ _ _ _ _ _ factHRVL7DIBQ5TE («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
theorem fact7YDBE7P2X2UL : CompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OpenLongRay)))
theorem factDFBC6VVNNVOY : TopologyByExample.KCSpace TopologyByExample.OpenLongRay :=
  propLogicOVQ5B3QYRHE2 _ _ factHRVL7DIBQ5TE (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.OpenLongRay)))
theorem factRUQ65EJIT5I4 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
theorem factXDMCQXA3HQ2V : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogicOVQ5B3QYRHE2 _ _ factRUQ65EJIT5I4 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factVUTYBJBPS52V : LocallyCompactSpace TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h382 : (PreconnectedSpace TopologyByExample.OpenLongRay) → (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (LocallyCompactSpace TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1 h2
      let : PreconnectedSpace TopologyByExample.OpenLongRay := h1
      first
      | exact («conditional_rule.connected-linearly-orderable-implies-locally-compact» (X := X) (h2 := h2) : LocallyCompactSpace TopologyByExample.OpenLongRay)
      | exact («conditional_rule.connected-linearly-orderable-implies-locally-compact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : LocallyCompactSpace TopologyByExample.OpenLongRay)
    have h379 : LocallyCompactSpace TopologyByExample.OpenLongRay := propLogicVXPYTCAQVOBL (PreconnectedSpace TopologyByExample.OpenLongRay) (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (LocallyCompactSpace TopologyByExample.OpenLongRay) factXDMCQXA3HQ2V factDIAN5KLJY6EM h382
    exact h379
theorem factK4F2RDOU36IF : TopologyByExample.CoreCompactSpace TopologyByExample.OpenLongRay :=
  propLogicOVQ5B3QYRHE2 _ _ factVUTYBJBPS52V (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.OpenLongRay)))
theorem factL2UOZD3NXTJB : TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic7WQE6H76QIW7 _ _ _ _ factDFBC6VVNNVOY factK4F2RDOU36IF («conditional_rule.one-point-compactification-core-compact» (X := (TopologyByExample.OpenLongRay)))
theorem factU3GB6ULNG6PR : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OpenLongRay)) := TopologyByExample.CompactHausdorff.longCircle_not_countablyTight
theorem factNBFTPUHCT7ZT : CountablyCompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic2ONNXVYZFURY _ _ fact7YDBE7P2X2UL (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factUNCEYRTH5C7K : T1Space TopologyByExample.OpenLongRay :=
  propLogicOVQ5B3QYRHE2 _ _ factHRVL7DIBQ5TE (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
theorem factQ74HLNCGXS6H : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instCountablyParacompactSpace
theorem factAGN26JBZK2DK : ¬(ParacompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_paracompactSpace
theorem factTR3I34IEQ3RQ : ¬(LindelofSpace TopologyByExample.OpenLongRay) :=
  propLogicYBXLQPAK6EFF _ _ _ factQ74HLNCGXS6H factAGN26JBZK2DK (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.OpenLongRay)))
theorem factNHUPBJ6KSZDK : ¬(FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicTEVUGE4BC52B _ _ _ factUNCEYRTH5C7K factTR3I34IEQ3RQ («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OpenLongRay)))
theorem factE763N4FKNJ4K : ¬(SequentialSpace (OnePoint TopologyByExample.OpenLongRay)) := TopologyByExample.LongCircle.not_sequentialSpace
theorem factPKUXGHPLNBNU : ¬(FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicHSOW4744KAQM _ _ factE763N4FKNJ4K (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact7CV2SSZQKW5S : TopologyByExample.SoberSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic6EVPMKMUMNJM _ _ _ _ _ _ _ _ _ _ factHRVL7DIBQ5TE («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
theorem factHLU6RL7CL7DB : LocallyCompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogicILAKSUV5ZV37 _ _ _ fact7CV2SSZQKW5S factL2UOZD3NXTJB (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact4A7QBJ32HIBO : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.locallyInjectivelyPathConnectedSpace
theorem factTEW3QIPVD6BB : LocallyPathConnectedSpace TopologyByExample.OpenLongRay :=
  propLogic2ONNXVYZFURY _ _ fact4A7QBJ32HIBO (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.OpenLongRay)))
theorem factYJTS7GXPZ5QV : ¬(TopologyByExample.FullyT4Space TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_fullyT4Space
theorem factZ7TANQX5OKYJ : ¬(DiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogicHSOW4744KAQM _ _ factYJTS7GXPZ5QV (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.OpenLongRay)))
theorem fact75TM4G2OGXFC : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OpenLongRay) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factTEW3QIPVD6BB factZ7TANQX5OKYJ (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.OpenLongRay)))
theorem factZ2KESDUWGBIH : ¬(TopologyByExample.TotallyPathDisconnectedSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic65OWCPMFE6TS _ _ fact75TM4G2OGXFC («conditional_rule.one-point-compactification-totally-path-disconnected» (X := (TopologyByExample.OpenLongRay)))
theorem factQ7GP24CUQXQL : ¬(TopologyByExample.SequentiallyDiscreteSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicHSOW4744KAQM _ _ factZ2KESDUWGBIH (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factD64NVSAAUUNU : T1Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogicKYWSBY647C7G _ _ factUNCEYRTH5C7K («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.OpenLongRay)))
theorem fact3SJ6XSWWM6IA : SeqCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instSeqCompactSpace
theorem factJQVBATZEF2AA : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
theorem factTBLMNH7WPGHU : ¬(Finite TopologyByExample.LongRay) :=
  propLogicBTI3WTX5LYSO _ _ factJQVBATZEF2AA (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.LongRay)))
theorem factAIFIQNAC3BXP : ¬(TopologyByExample.AnticompactSpace TopologyByExample.LongRay) :=
  propLogicT6Q6UI2ZKA6R _ _ _ fact3SJ6XSWWM6IA factTBLMNH7WPGHU (fun _ _ ↦ «conditional_rule.anticompact-sequentially-compact-implies-finite» (X := (TopologyByExample.LongRay)))
theorem factDVFQL6HYMVEY : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factT3ADRE6ICM3C : CompletelyNormalSpace TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h417 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongRay)
    have h416 : CompletelyNormalSpace TopologyByExample.LongRay := propLogicOVQ5B3QYRHE2 (CompletelyNormalSpace TopologyByExample.LongRay) (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) factDVFQL6HYMVEY h417
    exact h416
theorem factYEZA6BJT2KIO : TopologyByExample.CoherentSpace TopologyByExample.LongRay :=
  propLogicOVQ5B3QYRHE2 _ _ factT3ADRE6ICM3C (fun _ ↦ «conditional_rule.completely-normal-implies-coherent» (X := (TopologyByExample.LongRay)))
theorem fact6KEQ3QSRHBQB : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instPathPreconnectedSpace
theorem factCZTIVE3B7QKK : PreconnectedSpace TopologyByExample.LongRay :=
  propLogicOVQ5B3QYRHE2 _ _ fact6KEQ3QSRHBQB (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongRay)))
theorem fact2ML4HJ65INST : FirstCountableTopology TopologyByExample.LongRay := TopologyByExample.LongRay.instFirstCountableTopology
theorem factOFX6BM46PN5P : FrechetUrysohnSpace TopologyByExample.LongRay :=
  propLogic2ONNXVYZFURY _ _ fact2ML4HJ65INST (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.LongRay)))
theorem factYFQYRULYNLNE : SequentialSpace TopologyByExample.LongRay :=
  propLogic2ONNXVYZFURY _ _ factOFX6BM46PN5P (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.LongRay)))
theorem factFUCKOBNC3I65 : TopologyByExample.CountablyTightSpace TopologyByExample.LongRay :=
  propLogicOVQ5B3QYRHE2 _ _ factYFQYRULYNLNE (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.LongRay)))
theorem factV57I7D3BVCGR : CountablyCompactSpace TopologyByExample.LongRay :=
  propLogicOVQ5B3QYRHE2 _ _ fact3SJ6XSWWM6IA (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factJ2FL5GYVFVZF : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h431 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h430 : T2Space TopologyByExample.LongRay := propLogic2ONNXVYZFURY (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) factDVFQL6HYMVEY h431
    exact h430
theorem fact6L4W33OSCQNR : TopologyByExample.KCSpace TopologyByExample.LongRay :=
  propLogicOVQ5B3QYRHE2 _ _ factJ2FL5GYVFVZF (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.LongRay)))
theorem factUWCMYJVNFZRN : TopologyByExample.KCSquare TopologyByExample.LongRay :=
  propLogicOVQ5B3QYRHE2 _ _ factJ2FL5GYVFVZF (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (TopologyByExample.LongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factAMM3WOYIQXUO : LocallyCompactSpace TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h436 : (PreconnectedSpace TopologyByExample.LongRay) → (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (LocallyCompactSpace TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1 h2
      let : PreconnectedSpace TopologyByExample.LongRay := h1
      first
      | exact («conditional_rule.connected-linearly-orderable-implies-locally-compact» (X := X) (h2 := h2) : LocallyCompactSpace TopologyByExample.LongRay)
      | exact («conditional_rule.connected-linearly-orderable-implies-locally-compact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : LocallyCompactSpace TopologyByExample.LongRay)
    have h435 : LocallyCompactSpace TopologyByExample.LongRay := propLogicVXPYTCAQVOBL (PreconnectedSpace TopologyByExample.LongRay) (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (LocallyCompactSpace TopologyByExample.LongRay) factCZTIVE3B7QKK factDVFQL6HYMVEY h436
    exact h435
theorem factIREOCIXPX6NF : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LongRay) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ fact3SJ6XSWWM6IA factTBLMNH7WPGHU (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.LongRay)))
theorem factU54EA26I3X4O : T1Space TopologyByExample.LongRay :=
  propLogicOVQ5B3QYRHE2 _ _ factJ2FL5GYVFVZF (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
theorem factSPENSDOJV2B5 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.LongRay :=
  propLogic2ONNXVYZFURY _ _ fact6L4W33OSCQNR (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.LongRay)))
theorem factK2ZAVYZX2ZNH : T2Space TopologyByExample.MisraE0 := inferInstance
theorem factVK3MIINR3FXC : TopologyByExample.KCSpace TopologyByExample.MisraE0 :=
  propLogicOVQ5B3QYRHE2 _ _ factK2ZAVYZX2ZNH (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.MisraE0)))
theorem factVHXH2DADU2UA : TopologyByExample.CoherentSpace TopologyByExample.MisraE0 :=
  propLogicOVQ5B3QYRHE2 _ _ factVK3MIINR3FXC (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.MisraE0)))
theorem factFGLCU23ZVHX6 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.MisraE0) := TopologyByExample.MisraE0.not_countablyParacompactSpace
theorem factOWQSMVHRJSY4 : ¬(CountablyCompactSpace TopologyByExample.MisraE0) :=
  propLogicHSOW4744KAQM _ _ factFGLCU23ZVHX6 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.MisraE0)))
theorem factB3NRUSPI5VWI : ¬(CompactSpace TopologyByExample.MisraE0) :=
  propLogicHSOW4744KAQM _ _ factOWQSMVHRJSY4 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.MisraE0)))
theorem factH62Z5X4K22PA : TopologyByExample.KCSquare TopologyByExample.MisraE0 :=
  propLogicOVQ5B3QYRHE2 _ _ factK2ZAVYZX2ZNH (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (TopologyByExample.MisraE0)))
theorem factRKOEWL2CUFCR : TopologyByExample.ScatteredSpace TopologyByExample.MisraE0 := inferInstance
theorem factI2UPJAW7WTKR : T0Space TopologyByExample.MisraE0 :=
  propLogic2ONNXVYZFURY _ _ factRKOEWL2CUFCR (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.MisraE0)))
theorem fact3RSHP3GTWZVP : ¬(T25Space TopologyByExample.MisraE0) := TopologyByExample.MisraE0.not_t25Space
theorem factKH7XJNAEATAC : ¬(RegularSpace TopologyByExample.MisraE0) :=
  propLogicNXLAYIACK4BU _ _ _ factI2UPJAW7WTKR fact3RSHP3GTWZVP (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.MisraE0)))
theorem factEPCPNCWPBCWS : ¬(WeaklyLocallyCompactSpace TopologyByExample.MisraE0) :=
  propLogicHXGCY2TARWSJ _ _ _ factK2ZAVYZX2ZNH factKH7XJNAEATAC (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.MisraE0)))
theorem factR2S2EH7QEQIL : ¬(LocallyCompactSpace TopologyByExample.MisraE0) :=
  propLogicHSOW4744KAQM _ _ factEPCPNCWPBCWS (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.MisraE0)))
theorem factPFYMA7LE35VW : TopologyByExample.PSpace TopologyByExample.MisraE0 := inferInstance
theorem factKCYQ4WTUEYT4 : T1Space TopologyByExample.MisraE0 :=
  propLogicOVQ5B3QYRHE2 _ _ factK2ZAVYZX2ZNH (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MisraE0)))
theorem factTTBLEUH3HN7G : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.MisraE0 :=
  propLogicB6XQEAJICZUX _ _ _ factPFYMA7LE35VW factKCYQ4WTUEYT4 (fun _ _ ↦ «conditional_rule.p-space-sequentially-discrete» (X := (TopologyByExample.MisraE0)))
theorem factAEYMOCXPFME2 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.MisraE0 :=
  propLogic2ONNXVYZFURY _ _ factVK3MIINR3FXC (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.MisraE0)))
theorem factXAM3DCKAGOBR : ¬(TopologyByExample.CoherentSpace TopologyByExample.MultiFan) := TopologyByExample.MultiFan.not_coherentSpace
theorem factOWOE3XQ2IAJK : ¬(TopologyByExample.AnticompactSpace TopologyByExample.MultiFan) :=
  propLogicHSOW4744KAQM _ _ factXAM3DCKAGOBR (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.MultiFan)))
theorem factF2BCYRGBHY5T : CompactSpace TopologyByExample.MultiFan := TopologyByExample.MultiFan.instCompactSpace
theorem fact3JWE63GR2GYD : Countable TopologyByExample.MultiFan := TopologyByExample.MultiFan.countable
theorem fact2TOESBMTZHXN : TopologyByExample.HereditarilySeparableSpace TopologyByExample.MultiFan :=
  propLogic2ONNXVYZFURY _ _ fact3JWE63GR2GYD (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.MultiFan)))
theorem factYOASZGDLHPCT : TopologyByExample.CountablyTightSpace TopologyByExample.MultiFan :=
  propLogicOVQ5B3QYRHE2 _ _ fact2TOESBMTZHXN (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.MultiFan)))
theorem factRL2Z4GLIPFLY : CountablyCompactSpace TopologyByExample.MultiFan :=
  propLogic2ONNXVYZFURY _ _ factF2BCYRGBHY5T (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.MultiFan)))
theorem factI4E6IIJ7ZKE5 : FirstCountableTopology TopologyByExample.MultiFan := TopologyByExample.MultiFan.instFirstCountableTopology
theorem factQHV3JTA7YOXH : FrechetUrysohnSpace TopologyByExample.MultiFan :=
  propLogic2ONNXVYZFURY _ _ factI4E6IIJ7ZKE5 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.MultiFan)))
theorem factGXM6VI47M3TB : ¬(TopologyByExample.KCSpace TopologyByExample.MultiFan) :=
  propLogicBTI3WTX5LYSO _ _ factXAM3DCKAGOBR (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.MultiFan)))
theorem factHCRUBPPGOAH5 : ¬(TopologyByExample.KCSquare TopologyByExample.MultiFan) :=
  propLogicBTI3WTX5LYSO _ _ factGXM6VI47M3TB (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.MultiFan)))
theorem factQZVQ47GSFBXK : ¬(LocallyCompactSpace TopologyByExample.MultiFan) := TopologyByExample.MultiFan.not_locallyCompactSpace
theorem factOAQSWAKX754B : TopologyByExample.ScatteredSpace TopologyByExample.MultiFan := TopologyByExample.MediumCluster3MainClosures.multiFan_scatteredSpace
theorem fact3YFKN7UNXUZF : SequentialSpace TopologyByExample.MultiFan :=
  propLogic2ONNXVYZFURY _ _ factQHV3JTA7YOXH (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.MultiFan)))
theorem factHFP3JZQ3GJ4B : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.MultiFan) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factOAQSWAKX754B factOWOE3XQ2IAJK (fun _ _ ↦ «conditional_rule.sequentially-discrete-scattered-implies-anticompact» (X := (TopologyByExample.MultiFan)))
theorem factAYXJTH4IA6D4 : T1Space TopologyByExample.MultiFan := TopologyByExample.MultiFan.instT1Space
theorem factZJBGAOZGXVTN : ¬(T2Space TopologyByExample.MultiFan) :=
  propLogicBTI3WTX5LYSO _ _ factGXM6VI47M3TB (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.MultiFan)))
theorem factUO5JGNIRVP74 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.MultiFan) :=
  propLogic35ABAMOZBBM3 _ _ _ factI4E6IIJ7ZKE5 factZJBGAOZGXVTN (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (TopologyByExample.MultiFan)))
theorem factTUBW6C6GHV7H : TopologicalSpace.NoetherianSpace TopologyByExample.NoetherianMAD.Space := TopologyByExample.NoetherianMAD.noetherianSpace
theorem fact23B6WOW5W3JH : TopologyByExample.CoherentSpace TopologyByExample.NoetherianMAD.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factTUBW6C6GHV7H (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem factM6I5SVIYE4CE : CompactSpace TopologyByExample.NoetherianMAD.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factTUBW6C6GHV7H (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem factOO2NQASEZXTQ : PrespectralSpace TopologyByExample.NoetherianMAD.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factTUBW6C6GHV7H (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem factBZJSLFKDJAVM : Countable TopologyByExample.NoetherianMAD.Space := TopologyByExample.NoetherianMAD.countable
theorem factIFU6EGBP6SHN : TopologyByExample.HereditarilySeparableSpace TopologyByExample.NoetherianMAD.Space :=
  propLogic2ONNXVYZFURY _ _ factBZJSLFKDJAVM (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem factVM3IHNA7RER4 : TopologyByExample.CountablyTightSpace TopologyByExample.NoetherianMAD.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factIFU6EGBP6SHN (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem factJNUMWS4ACYTZ : CountablyCompactSpace TopologyByExample.NoetherianMAD.Space :=
  propLogic2ONNXVYZFURY _ _ factM6I5SVIYE4CE (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem factZ3JRNHWQW4BB : ¬(SequentialSpace TopologyByExample.NoetherianMAD.Space) := TopologyByExample.NoetherianMAD.not_sequentialSpace
theorem factEC6AXT7B3WQ5 : ¬(FrechetUrysohnSpace TopologyByExample.NoetherianMAD.Space) :=
  propLogicHSOW4744KAQM _ _ factZ3JRNHWQW4BB (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem factI2LCBSDFCM6W : ¬(FirstCountableTopology TopologyByExample.NoetherianMAD.Space) :=
  propLogicHSOW4744KAQM _ _ factEC6AXT7B3WQ5 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem factVBDBNNSAJO4U : LocallyCompactSpace TopologyByExample.NoetherianMAD.Space :=
  propLogic2ONNXVYZFURY _ _ factOO2NQASEZXTQ (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem fact6Z42ATX3NRRR : T1Space TopologyByExample.NoetherianMAD.Space := TopologyByExample.NoetherianMAD.t1Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionA2PR2OKYK3HD : Nonempty ℕ := by
  have h509 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h509
  have h508 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h509
    exact (inferInstance))
  exact h508
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionF637V35DXUHK : Nonempty (WithTopology Bool ⊤) := by
  have h512 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h512
  have h511 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h512
    exact (inferInstance))
  exact h511
theorem factGMATBEDAX3GM : TopologyByExample.CoherentSpace (ℕ × WithTopology Bool ⊤) :=
  have _h510 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h513 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicNZCYJMNKL4VZ _ _ _ _ _ factPS5OQBUTTKFA factJ3AP5W254AIC («conditional_rule.product-coherent-transfers» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem factUMWJP3BC2PW6 : ¬(CompactSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h516 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h517 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicLPSBYM6D73SM _ _ _ factVFGF4EY7LHEF («conditional_rule.product-compact» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact2PO27C7UJHG3 : Countable (ℕ × WithTopology Bool ⊤) := inferInstance
theorem factQDPCZTQTYJAX : TopologyByExample.HereditarilySeparableSpace (ℕ × WithTopology Bool ⊤) :=
  propLogic2ONNXVYZFURY _ _ fact2PO27C7UJHG3 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (ℕ × WithTopology Bool ⊤)))
theorem factS74JABCRE3RR : TopologyByExample.CountablyTightSpace (ℕ × WithTopology Bool ⊤) :=
  propLogicOVQ5B3QYRHE2 _ _ factQDPCZTQTYJAX (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (ℕ × WithTopology Bool ⊤)))
theorem factGL4EX5AGHYFY : ¬(CountablyCompactSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h524 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicAHLBXSEGHYIE _ _ factYNZJ2RJSQ7MD («conditional_rule.product-countably-compact-first-factor» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem factPQSDEJCIF27N : FirstCountableTopology (ℕ × WithTopology Bool ⊤) :=
  propLogicIRMZMUXRMMDI _ _ _ factFIEZQVDKPCEK factQP4B2MYYVVIQ (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem factOIIZ77WWAGSE : FrechetUrysohnSpace (ℕ × WithTopology Bool ⊤) :=
  propLogic2ONNXVYZFURY _ _ factPQSDEJCIF27N (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (ℕ × WithTopology Bool ⊤)))
theorem fact5SYPHLUR7BIO : ¬(TopologyByExample.KCSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h531 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h532 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicOPB6HJ3EFHA4 _ _ _ factRANPWI2JA3R3 («conditional_rule.product-kc-space-factors» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact5KASPFVMCWP5 : ¬(TopologyByExample.KCSquare (ℕ × WithTopology Bool ⊤)) :=
  have _h535 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h536 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogic7WTFSRG6QWBW _ _ _ factXFJJY3DYJ6XP («conditional_rule.product-kc-square» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem factD7Y4STOSGZM5 : LocallyCompactSpace (ℕ × WithTopology Bool ⊤) :=
  propLogicIRMZMUXRMMDI _ _ _ factD6VHW4RVWGLK factJH3OBYMPVWPH (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact3NF4ZBAYYLBI : TopologyByExample.ScottTopologySpace (ℕ × WithTopology Bool ⊤) :=
  have _h541 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h542 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicY3TJ2CSFXRAQ _ _ _ _ _ factIR7DZ34OXLAK factJ3AP5W254AIC («conditional_rule.product-scott-transfers» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem factRZ6D2UPSSEI6 : SequentialSpace (ℕ × WithTopology Bool ⊤) :=
  propLogicVXPYTCAQVOBL _ _ _ fact2PO27C7UJHG3 fact3NF4ZBAYYLBI (fun _ _ ↦ «conditional_rule.countable-scott-implies-sequential» (X := (ℕ × WithTopology Bool ⊤)))
theorem factH4ZCT2WFQTW7 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h548 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h549 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogic7WTFSRG6QWBW _ _ _ factASQC6AUVKPC3 («conditional_rule.product-totally-path-disconnected» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem factOMSP3MZ5Z6RI : ¬(TopologyByExample.SequentiallyDiscreteSpace (ℕ × WithTopology Bool ⊤)) :=
  propLogicHSOW4744KAQM _ _ factH4ZCT2WFQTW7 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (ℕ × WithTopology Bool ⊤)))
theorem factGZMDAKJ2SFR7 : ¬(T1Space (ℕ × WithTopology Bool ⊤)) :=
  have _h553 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h554 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogic7WTFSRG6QWBW _ _ _ factSAH5LEWGYR3K («conditional_rule.product-t1» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem factLIX4SJUFHPHB : ¬(T2Space (ℕ × WithTopology Bool ⊤)) :=
  have _h557 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h558 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogic7WTFSRG6QWBW _ _ _ factOVDU2AATGVRE («conditional_rule.product-t2» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem factSCMXR2PX2JVO : ¬(TopologyByExample.UniqueSequentialLimitsSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h561 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h562 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogic7WTFSRG6QWBW _ _ _ fact5YV6SULIHT5J («conditional_rule.product-unique-sequential-limits» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem factGSBMQ3UJGMFN : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factGH3LC7OEYI4T : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h567 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h566 : T2Space TopologyByExample.OmegaOne := propLogic2ONNXVYZFURY (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) factGSBMQ3UJGMFN h567
    exact h566
theorem factTRFS4PSNK5OC : T1Space TopologyByExample.OmegaOne :=
  propLogicOVQ5B3QYRHE2 _ _ factGH3LC7OEYI4T (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)))
theorem factPFVCTJAWE3TN : FirstCountableTopology TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instFirstCountableTopology
theorem factYZBFWDCTUUWD : FrechetUrysohnSpace TopologyByExample.OmegaOne :=
  propLogic2ONNXVYZFURY _ _ factPFVCTJAWE3TN (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.OmegaOne)))
theorem factNC2T23T56SVA : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_finiteRank
theorem factL26MC52ZZ6NR : ¬(DiscreteTopology TopologyByExample.OmegaOne) :=
  propLogicHSOW4744KAQM _ _ factNC2T23T56SVA (fun _ ↦ «conditional_rule.discrete-implies-finite-cantor-bendixson-rank» (X := (TopologyByExample.OmegaOne)))
theorem factTEMCBTUMLK3V : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OmegaOne) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factYZBFWDCTUUWD factL26MC52ZZ6NR (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.OmegaOne)))
theorem factL6UKNMGI5V2P : ¬(TopologyByExample.AnticompactSpace TopologyByExample.OmegaOne) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factTRFS4PSNK5OC factTEMCBTUMLK3V (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factLZ62H76HFQFD : CompletelyNormalSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h578 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OmegaOne)
    have h577 : CompletelyNormalSpace TopologyByExample.OmegaOne := propLogicOVQ5B3QYRHE2 (CompletelyNormalSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) factGSBMQ3UJGMFN h578
    exact h577
theorem fact6K26B2NAWL3K : TopologyByExample.CoherentSpace TopologyByExample.OmegaOne :=
  propLogicOVQ5B3QYRHE2 _ _ factLZ62H76HFQFD (fun _ ↦ «conditional_rule.completely-normal-implies-coherent» (X := (TopologyByExample.OmegaOne)))
theorem factFFB4FLLUSQ2K : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
theorem fact2SYIIM7GHO6C : TopologyByExample.EmbedsInWGroup TopologyByExample.OmegaOne := TopologyByExample.PointGames.omegaOne.2
theorem factRCR7TN7KAGII : CompletelyRegularSpace TopologyByExample.OmegaOne :=
  propLogicOVQ5B3QYRHE2 _ _ fact2SYIIM7GHO6C (fun _ ↦ «conditional_rule.embeds-in-w-group-implies-completely-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact6ISFOM6UJPYQ : RegularSpace TopologyByExample.OmegaOne :=
  propLogic2ONNXVYZFURY _ _ factRCR7TN7KAGII (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.OmegaOne)))
theorem factBTKGR7VPDLO2 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
theorem factO2WBQ3CKJSPA : LocallyCompactSpace TopologyByExample.OmegaOne :=
  propLogicNA4FZDH3CX7X _ _ _ fact6ISFOM6UJPYQ factBTKGR7VPDLO2 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.OmegaOne)))
theorem factPAAJQWDLLI5H : TopologyByExample.CoreCompactSpace TopologyByExample.OmegaOne :=
  propLogicOVQ5B3QYRHE2 _ _ factO2WBQ3CKJSPA (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.OmegaOne)))
theorem factEEOSIAQJCCDB : SequentialSpace TopologyByExample.OmegaOne :=
  propLogic2ONNXVYZFURY _ _ factYZBFWDCTUUWD (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.OmegaOne)))
theorem factJDTXXR74LZ4W : TopologyByExample.CountablyTightSpace TopologyByExample.OmegaOne :=
  propLogicOVQ5B3QYRHE2 _ _ factEEOSIAQJCCDB (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.OmegaOne)))
theorem factNO77NSTZ6KHM : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
theorem factAVAMQJU6MMT3 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogicOVQ5B3QYRHE2 _ _ factNO77NSTZ6KHM (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1))
theorem fact7D4Q7BEJ37P5 : TopologyByExample.KCSpace TopologyByExample.OmegaOne :=
  propLogicOVQ5B3QYRHE2 _ _ factGH3LC7OEYI4T (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.OmegaOne)))
theorem factLPBO46ZYOS3Y : TopologyByExample.KCSquare TopologyByExample.OmegaOne :=
  propLogicOVQ5B3QYRHE2 _ _ factGH3LC7OEYI4T (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (TopologyByExample.OmegaOne)))
theorem factNQTXWWFPNQLI : ¬(TopologyByExample.WeaklyLindelofSpace TopologyByExample.OmegaOne) := TopologyByExample.WeaklyLindelofSpace.not_of_bounded TopologyByExample.OmegaOne.bddAbove_of_countable
theorem factHINXEOS2MYFW : ¬(LindelofSpace TopologyByExample.OmegaOne) :=
  propLogicHSOW4744KAQM _ _ factNQTXWWFPNQLI (fun _ ↦ «conditional_rule.lindelof-implies-weakly-lindelof» (X := (TopologyByExample.OmegaOne)))
theorem factXBTHZGKA47CI : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factKCHSALLC62W3 : SeqCompactSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h601 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.OmegaOne) → (SeqCompactSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.OmegaOne := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.OmegaOne)
    have h600 : SeqCompactSpace TopologyByExample.OmegaOne := propLogicIRMZMUXRMMDI (CountablyCompactSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (SeqCompactSpace TopologyByExample.OmegaOne) factGSBMQ3UJGMFN factAVAMQJU6MMT3 h601
    exact h600
theorem fact44PR63VOSBHR : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.OmegaOne :=
  propLogic2ONNXVYZFURY _ _ fact7D4Q7BEJ37P5 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.OmegaOne)))
theorem factU3NLG4FL45GI : TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) :=
  propLogicKYWSBY647C7G _ _ fact6K26B2NAWL3K («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.OmegaOne)))
theorem fact7DEGA3BRQ3NN : ¬(CompactSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) :=
  propLogic65OWCPMFE6TS _ _ factFFB4FLLUSQ2K («conditional_rule.closed-extension-compact» (X := (TopologyByExample.OmegaOne)))
theorem factOQB4GJUDLABA : TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) :=
  propLogicKYWSBY647C7G _ _ factJDTXXR74LZ4W («conditional_rule.closed-extension-countable-tightness» (X := (TopologyByExample.OmegaOne)))
theorem factRSHESHJG2S35 : CountablyCompactSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) :=
  propLogicKYWSBY647C7G _ _ factAVAMQJU6MMT3 («conditional_rule.closed-extension-countably-compact» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionCXVJ5ZM27YQC : Nonempty TopologyByExample.OmegaOne := by
  have h613 : Nonempty TopologyByExample.OmegaOne := inferInstance
  exact h613
theorem factTMNDRSSQHIMN : ¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) :=
  have _h614 : Nonempty TopologyByExample.OmegaOne := conditionCXVJ5ZM27YQC
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.OmegaOne)))
theorem fact3E6TB4AAGXST : ¬(TopologyByExample.KCSquare (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) :=
  propLogicBTI3WTX5LYSO _ _ factTMNDRSSQHIMN (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
theorem fact3MYQSE7MGCP2 : LocallyCompactSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) :=
  propLogicKYWSBY647C7G _ _ factO2WBQ3CKJSPA («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.OmegaOne)))
theorem factI2FH2C232DET : SequentialSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) :=
  propLogicQM2ZADIZB74N _ _ factEEOSIAQJCCDB («conditional_rule.closed-extension-sequential» (X := (TopologyByExample.OmegaOne)))
theorem factDO5G524BZ4VD : ¬(T1Space (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) :=
  have _h623 : Nonempty TopologyByExample.OmegaOne := conditionCXVJ5ZM27YQC
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.OmegaOne)))
theorem factUNAOKARXPV7A : ¬(T2Space (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) :=
  have _h626 : Nonempty TopologyByExample.OmegaOne := conditionCXVJ5ZM27YQC
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.OmegaOne)))
theorem factIKS5MV7HVZDO : ¬(TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) :=
  propLogicBTI3WTX5LYSO _ _ factDO5G524BZ4VD (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
theorem factAIZ67CZPNW6O : CompactSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OmegaOne)))
theorem factI63XLKH2G2TY : TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic7WQE6H76QIW7 _ _ _ _ fact7D4Q7BEJ37P5 factPAAJQWDLLI5H («conditional_rule.one-point-compactification-core-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact5EG6BHBOUQGK : ∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder := TopologyByExample.OmegaOnePlusOne.linearlyOrderable
theorem factHSXXWUSJ7WKL : ¬(FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) :=
  propLogicTEVUGE4BC52B _ _ _ factTRFS4PSNK5OC factHINXEOS2MYFW («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factZURRHSNF35KK : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) := by
  have h637 : (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) → (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) → (FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) := by
    clear * -
    let X : Type _ := OnePoint TopologyByExample.OmegaOne
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne) := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology (OnePoint TopologyByExample.OmegaOne))
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology (OnePoint TopologyByExample.OmegaOne))
  have h634 : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) := propLogicNDFIW4KYMVYV (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) (FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) fact5EG6BHBOUQGK factHSXXWUSJ7WKL h637
  exact h634
theorem factZDQWJICDUQLS : TopologyByExample.SoberSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic6EVPMKMUMNJM _ _ _ _ _ _ _ _ _ _ factGH3LC7OEYI4T («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OmegaOne)))
theorem factJPV5QGV2KK3S : LocallyCompactSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogicILAKSUV5ZV37 _ _ _ factZDQWJICDUQLS factI63XLKH2G2TY (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (OnePoint TopologyByExample.OmegaOne)))
theorem factHEMWJ52YLN37 : TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogicKYWSBY647C7G _ _ factXBTHZGKA47CI («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.OmegaOne)))
theorem factVNYAJGND3PRA : ¬(SequentialSpace (OnePoint TopologyByExample.OmegaOne)) := TopologyByExample.OmegaOnePlusOne.not_sequentialSpace
theorem factFIGXICZ7TWYD : T1Space (OnePoint TopologyByExample.OmegaOne) :=
  propLogicKYWSBY647C7G _ _ factTRFS4PSNK5OC («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionEX3QEYE4NTSQ : Nontrivial TopologyByExample.OmegaOne := by
  have h648 : Nontrivial TopologyByExample.OmegaOne := inferInstance
  exact h648
theorem factGKTP4QDCOAAG : TopologyByExample.HasNontrivialConvergentSequence (ℕ → TopologyByExample.OmegaOne) :=
  have _h649 : Nontrivial TopologyByExample.OmegaOne := conditionEX3QEYE4NTSQ
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.countable-power-has-nontrivial-convergent-sequence» (X := (TopologyByExample.OmegaOne)))
theorem fact76FILLIHNAJM : ¬(TopologyByExample.AnticompactSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic2LID34P6SCUI _ _ factGKTP4QDCOAAG (fun _ ↦ «conditional_rule.anticompact-implies-no-injective-convergent-sequence» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem factVJ2BJG7WR5IH : RegularSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic4PMWLDHUWOJX _ _ fact6ISFOM6UJPYQ («conditional_rule.countable-power-regular» (X := (TopologyByExample.OmegaOne)))
theorem factEPF6EVEXYCKX : TopologyByExample.CoherentSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogicOVQ5B3QYRHE2 _ _ factVJ2BJG7WR5IH (fun _ ↦ «conditional_rule.regular-implies-coherent» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem factWJ64T4VAYIWW : ¬(CompactSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogicNKU4AAMQSKQG _ _ factFFB4FLLUSQ2K («conditional_rule.countable-power-compact» (X := (TopologyByExample.OmegaOne)))
theorem factC6NCEH3RY3P6 : FirstCountableTopology (ℕ → TopologyByExample.OmegaOne) :=
  propLogic4PMWLDHUWOJX _ _ factPFVCTJAWE3TN («conditional_rule.countable-power-first-countable» (X := (TopologyByExample.OmegaOne)))
theorem factZCNBX3WFZOTG : FrechetUrysohnSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic2ONNXVYZFURY _ _ factC6NCEH3RY3P6 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem factN6UXOI5CCHBL : SequentialSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic2ONNXVYZFURY _ _ factZCNBX3WFZOTG (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem factYWXRQ3DTHEYC : TopologyByExample.CountablyTightSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogicOVQ5B3QYRHE2 _ _ factN6UXOI5CCHBL (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem factXEOBJ4QAOBNU : SeqCompactSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic4PMWLDHUWOJX _ _ factKCHSALLC62W3 («conditional_rule.countable-power-sequentially-compact» (X := (TopologyByExample.OmegaOne)))
theorem factCETBAPTNVU2N : CountablyCompactSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogicOVQ5B3QYRHE2 _ _ factXEOBJ4QAOBNU (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact7QRV72SBPSBS : TopologyByExample.KCSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogicEPFZJR3ZG3VE _ _ factLPBO46ZYOS3Y («conditional_rule.countable-power-kc-space» (X := (TopologyByExample.OmegaOne)))
theorem factNNHJFA5T7V2T : TopologyByExample.KCSquare (ℕ → TopologyByExample.OmegaOne) :=
  propLogic4PMWLDHUWOJX _ _ factLPBO46ZYOS3Y («conditional_rule.countable-power-kc-square» (X := (TopologyByExample.OmegaOne)))
theorem factTBLA5VKRCGBM : ¬(LocallyCompactSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogicT2NUDEUJ2DD7 _ _ _ factFFB4FLLUSQ2K («conditional_rule.countable-power-locally-compact» (X := (TopologyByExample.OmegaOne)))
theorem factXI34CAZQAFIG : T1Space (ℕ → TopologyByExample.OmegaOne) :=
  propLogic4PMWLDHUWOJX _ _ factTRFS4PSNK5OC («conditional_rule.countable-power-t1» (X := (TopologyByExample.OmegaOne)))
theorem fact3CRXJBS6UE5D : T2Space (ℕ → TopologyByExample.OmegaOne) :=
  propLogic4PMWLDHUWOJX _ _ factGH3LC7OEYI4T («conditional_rule.countable-power-t2» (X := (TopologyByExample.OmegaOne)))
theorem fact4YKVIIKZKCVQ : TopologyByExample.UniqueSequentialLimitsSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic4PMWLDHUWOJX _ _ fact44PR63VOSBHR («conditional_rule.countable-power-unique-sequential-limits» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionQ4554BANPSWP : Nonempty (OnePoint TopologyByExample.OmegaOne) := by
  have h684 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  exact h684
theorem factVT2VOVEA4UHB : ¬(TopologyByExample.AnticompactSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) :=
  have _h683 : Nonempty TopologyByExample.OmegaOne := conditionCXVJ5ZM27YQC
  have _h685 : Nonempty (OnePoint TopologyByExample.OmegaOne) := conditionQ4554BANPSWP
  propLogicLPSBYM6D73SM _ _ _ factL6UKNMGI5V2P («conditional_rule.product-anticompact» (X := (TopologyByExample.OmegaOne)) (Y := (OnePoint TopologyByExample.OmegaOne)))
theorem factJ4J5KBNPIA3G : ¬(CompactSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) :=
  have _h688 : Nonempty TopologyByExample.OmegaOne := conditionCXVJ5ZM27YQC
  have _h689 : Nonempty (OnePoint TopologyByExample.OmegaOne) := conditionQ4554BANPSWP
  propLogicLPSBYM6D73SM _ _ _ factFFB4FLLUSQ2K («conditional_rule.product-compact» (X := (TopologyByExample.OmegaOne)) (Y := (OnePoint TopologyByExample.OmegaOne)))
theorem fact33XHREVDMBLX : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) :=
  have _h692 : Nonempty TopologyByExample.OmegaOne := conditionCXVJ5ZM27YQC
  have _h693 : Nonempty (OnePoint TopologyByExample.OmegaOne) := conditionQ4554BANPSWP
  propLogicOPB6HJ3EFHA4 _ _ _ factZURRHSNF35KK («conditional_rule.product-countable-tightness-factors» (X := (TopologyByExample.OmegaOne)) (Y := (OnePoint TopologyByExample.OmegaOne)))
theorem factFBRTJFUGWGVU : CountablyCompactSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne) :=
  propLogic3IB6Y4VOEJAJ _ _ _ _ _ factAVAMQJU6MMT3 factAIZ67CZPNW6O («conditional_rule.product-countably-compact-compact-factor» (X := (TopologyByExample.OmegaOne)) (Y := (OnePoint TopologyByExample.OmegaOne)))
theorem factJYDIGXIAGAR4 : ¬(FirstCountableTopology (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) :=
  have _h698 : Nonempty TopologyByExample.OmegaOne := conditionCXVJ5ZM27YQC
  propLogicAHLBXSEGHYIE _ _ factHSXXWUSJ7WKL («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.OmegaOne)) (Y := (OnePoint TopologyByExample.OmegaOne)))
theorem factHJMBS5KAF5LJ : ¬(SequentialSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) :=
  have _h702 : Nonempty TopologyByExample.OmegaOne := conditionCXVJ5ZM27YQC
  have _h703 : Nonempty (OnePoint TopologyByExample.OmegaOne) := conditionQ4554BANPSWP
  propLogicOPB6HJ3EFHA4 _ _ _ factVNYAJGND3PRA («conditional_rule.product-sequential-factors» (X := (TopologyByExample.OmegaOne)) (Y := (OnePoint TopologyByExample.OmegaOne)))
theorem fact6LDPBQEH53CI : ¬(FrechetUrysohnSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) :=
  propLogicHSOW4744KAQM _ _ factHJMBS5KAF5LJ (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
theorem factQYRRPR7UHC2P : LocallyCompactSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne) :=
  propLogicIRMZMUXRMMDI _ _ _ factO2WBQ3CKJSPA factJPV5QGV2KK3S (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (OnePoint TopologyByExample.OmegaOne)))
theorem factG7R5KKOS4RDO : TopologyByExample.ScatteredSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne) :=
  propLogicIRMZMUXRMMDI _ _ _ factXBTHZGKA47CI factHEMWJ52YLN37 (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (TopologyByExample.OmegaOne)) (Y := (OnePoint TopologyByExample.OmegaOne)))
theorem factQLOCQ6I3WDA2 : ¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factG7R5KKOS4RDO factVT2VOVEA4UHB (fun _ _ ↦ «conditional_rule.sequentially-discrete-scattered-implies-anticompact» (X := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
theorem fact7CDBCKZSSRDB : T1Space (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne) :=
  propLogicIRMZMUXRMMDI _ _ _ factTRFS4PSNK5OC factFIGXICZ7TWYD (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.OmegaOne)) (Y := (OnePoint TopologyByExample.OmegaOne)))
theorem factQDIPPLT22LOQ : AlexandrovDiscrete TopologyByExample.PosetTwoZeros := inferInstance
theorem factPE7SUTDVBPIZ : ¬(TopologyByExample.CoherentSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_coherentSpace
theorem fact3K2VOVEFKPXC : ¬(TopologyByExample.AnticompactSpace TopologyByExample.PosetTwoZeros) :=
  propLogicHSOW4744KAQM _ _ factPE7SUTDVBPIZ (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem factSTKBW3L34PXW : TopologyByExample.ArtinianSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.artinian
theorem factENO5UV6IIRBU : CompactSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.compactSpace
theorem factORNNO4K6LVBB : Countable TopologyByExample.PosetTwoZeros := inferInstance
theorem factA2SX5OFHUZF5 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.PosetTwoZeros :=
  propLogic2ONNXVYZFURY _ _ factORNNO4K6LVBB (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.PosetTwoZeros)))
theorem factRC7ERQAHPBDI : TopologyByExample.CountablyTightSpace TopologyByExample.PosetTwoZeros :=
  propLogicOVQ5B3QYRHE2 _ _ factA2SX5OFHUZF5 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.PosetTwoZeros)))
theorem factLZ4QVRZFXXHZ : CountablyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic2ONNXVYZFURY _ _ factENO5UV6IIRBU (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact4YI5YFGDNS54 : ¬(Finite TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_finite
theorem factDSXGKAI6K7DA : FirstCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic2ONNXVYZFURY _ _ factQDIPPLT22LOQ (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact6GYLFOLZOLHY : FrechetUrysohnSpace TopologyByExample.PosetTwoZeros :=
  propLogic2ONNXVYZFURY _ _ factDSXGKAI6K7DA (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.PosetTwoZeros)))
theorem factG5IHLEE3MM67 : ¬(TopologyByExample.KCSpace TopologyByExample.PosetTwoZeros) :=
  propLogicBTI3WTX5LYSO _ _ factPE7SUTDVBPIZ (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem factTR74UBOZDQAB : ¬(TopologyByExample.KCSquare TopologyByExample.PosetTwoZeros) :=
  propLogicBTI3WTX5LYSO _ _ factG5IHLEE3MM67 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact7WYZTZZPIAH3 : LocallyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic2ONNXVYZFURY _ _ factQDIPPLT22LOQ (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem factJ6EHVTCYPADI : TopologyByExample.ScatteredSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.scatteredSpace
theorem fact5AAX7NDZRMMR : SequentialSpace TopologyByExample.PosetTwoZeros :=
  propLogic2ONNXVYZFURY _ _ fact6GYLFOLZOLHY (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.PosetTwoZeros)))
theorem factIISUDW4G635Y : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.PosetTwoZeros) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factJ6EHVTCYPADI fact3K2VOVEFKPXC (fun _ _ ↦ «conditional_rule.sequentially-discrete-scattered-implies-anticompact» (X := (TopologyByExample.PosetTwoZeros)))
theorem factMB3WB5KQLTY5 : ¬(T1Space TopologyByExample.PosetTwoZeros) :=
  propLogic35ABAMOZBBM3 _ _ _ factSTKBW3L34PXW fact4YI5YFGDNS54 (fun _ _ ↦ «conditional_rule.artinian-t1-implies-finite» (X := (TopologyByExample.PosetTwoZeros)))
theorem factVW6BVQPANVWH : ¬(T2Space TopologyByExample.PosetTwoZeros) :=
  propLogicBTI3WTX5LYSO _ _ factMB3WB5KQLTY5 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.PosetTwoZeros)))
theorem factOEUR6C4ODNLZ : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.PosetTwoZeros) :=
  propLogicBTI3WTX5LYSO _ _ factMB3WB5KQLTY5 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact4H27NW7CKQTJ : TopologicalSpace.MetrizableSpace ℚ := inferInstance
theorem factT6D7IK4PPD22 : RegularSpace ℚ :=
  propLogic2ONNXVYZFURY _ _ fact4H27NW7CKQTJ (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (ℚ)))
theorem factQNFSVPDS6ZDY : TopologyByExample.CoherentSpace ℚ :=
  propLogicOVQ5B3QYRHE2 _ _ factT6D7IK4PPD22 (fun _ ↦ «conditional_rule.regular-implies-coherent» (X := (ℚ)))
theorem factPTULVT4EMLJ2 : Countable ℚ := inferInstance
theorem fact3SHZ44G3W7GZ : TopologyByExample.HereditarilySeparableSpace ℚ :=
  propLogic2ONNXVYZFURY _ _ factPTULVT4EMLJ2 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (ℚ)))
theorem fact7CZJLJNDK3XZ : TopologyByExample.CountablyTightSpace ℚ :=
  propLogicOVQ5B3QYRHE2 _ _ fact3SHZ44G3W7GZ (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (ℚ)))
theorem factHV5EBVTKVIGZ : FirstCountableTopology ℚ :=
  propLogicOVQ5B3QYRHE2 _ _ fact4H27NW7CKQTJ (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (ℚ)))
theorem factJSR36EZ2ZN2O : FrechetUrysohnSpace ℚ :=
  propLogic2ONNXVYZFURY _ _ factHV5EBVTKVIGZ (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (ℚ)))
theorem factRVAMTTVJRMPG : ¬(WeaklyLocallyCompactSpace ℚ) := TopologyByExample.Rationals.not_weaklyLocallyCompactSpace
theorem factLHNDMJ4TZGKV : ¬(LocallyCompactSpace ℚ) :=
  propLogicHSOW4744KAQM _ _ factRVAMTTVJRMPG (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℚ)))
theorem factGCPBXZX7FQMY : SequentialSpace ℚ :=
  propLogic2ONNXVYZFURY _ _ factJSR36EZ2ZN2O (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (ℚ)))
theorem factBZHZXLG5ONO6 : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ℚ) :=
  propLogicKYWSBY647C7G _ _ factQNFSVPDS6ZDY («conditional_rule.open-extension-coherent» (X := (ℚ)))
theorem fact3AKF6VV4SQW2 : CompactSpace (TopologyByExample.OpenExtension ℚ) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-compact» (X := (ℚ)))
theorem factUL7J5MHL2LYJ : TopologyByExample.CountablyTightSpace (TopologyByExample.OpenExtension ℚ) :=
  propLogicKYWSBY647C7G _ _ fact7CZJLJNDK3XZ («conditional_rule.open-extension-countable-tightness» (X := (ℚ)))
theorem factLJCHQ4WH2O5D : CountablyCompactSpace (TopologyByExample.OpenExtension ℚ) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-countably-compact» (X := (ℚ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionAP6WOTVCTF3J : Nonempty ℚ := by
  have h767 : Nonempty ℚ := inferInstance
  exact h767
theorem fact7X3UKPWBN5RN : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ℚ)) :=
  have _h768 : Nonempty ℚ := conditionAP6WOTVCTF3J
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-kc-space» (X := (ℚ)))
theorem factRH2KT6O5PERX : ¬(TopologyByExample.KCSquare (TopologyByExample.OpenExtension ℚ)) :=
  propLogicBTI3WTX5LYSO _ _ fact7X3UKPWBN5RN (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.OpenExtension ℚ)))
theorem factZXTDE25HGRB7 : ¬(LocallyCompactSpace (TopologyByExample.OpenExtension ℚ)) :=
  propLogic65OWCPMFE6TS _ _ factLHNDMJ4TZGKV («conditional_rule.open-extension-locally-compact» (X := (ℚ)))
theorem factT54QNG6F2YCT : SequentialSpace (TopologyByExample.OpenExtension ℚ) :=
  propLogicKYWSBY647C7G _ _ factGCPBXZX7FQMY («conditional_rule.open-extension-sequential» (X := (ℚ)))
theorem factKYXBGPYB3NBG : ¬(T1Space (TopologyByExample.OpenExtension ℚ)) :=
  have _h777 : Nonempty ℚ := conditionAP6WOTVCTF3J
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-t1» (X := (ℚ)))
theorem factGYVFI67YXR6J : ¬(T2Space (TopologyByExample.OpenExtension ℚ)) :=
  have _h780 : Nonempty ℚ := conditionAP6WOTVCTF3J
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-t2» (X := (ℚ)))
theorem factTZPFJCIMJONY : ¬(TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.OpenExtension ℚ)) :=
  propLogicBTI3WTX5LYSO _ _ factKYXBGPYB3NBG (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.OpenExtension ℚ)))
theorem factXWL4VDCORLLL : CompactSpace (Ultrafilter ℕ) := inferInstance
theorem factGUNGVOBZD4ER : SigmaCompactSpace (Ultrafilter ℕ) :=
  propLogic2ONNXVYZFURY _ _ factXWL4VDCORLLL (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Ultrafilter ℕ)))
theorem factAIQ727OIR46D : ¬(Cardinal.mk (Ultrafilter ℕ) < Cardinal.continuum) := TopologyByExample.UltrafilterCardinalities.stoneCech_not_less
theorem factYJGVYMYS7DYE : ¬(Countable (Ultrafilter ℕ)) :=
  propLogicBTI3WTX5LYSO _ _ factAIQ727OIR46D (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (Ultrafilter ℕ)))
theorem factCPQ72SXFAZY2 : ¬(TopologyByExample.AnticompactSpace (Ultrafilter ℕ)) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factGUNGVOBZD4ER factYJGVYMYS7DYE (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (Ultrafilter ℕ)))
theorem fact5UZ57QWPZUBX : ¬(Cardinal.mk (Ultrafilter ℕ) = Cardinal.continuum) := TopologyByExample.UltrafilterCardinalities.stoneCech_not_continuum
theorem fact2YXUBE4R6AJA : ¬(Cardinal.mk (Ultrafilter ℕ) ≤ Cardinal.continuum) :=
  propLogicNBUBIG26CRZ5 _ _ _ factAIQ727OIR46D fact5UZ57QWPZUBX (fun h1 h2 ↦ «conditional_rule.cardinality-at-most-c-not-less-implies-cardinality-c» (X := (Ultrafilter ℕ)) (h1 := h1) (h2 := h2))
theorem factTDGYNQBOV3Q7 : T2Space (Ultrafilter ℕ) := inferInstance
theorem fact57GCC743HJQ2 : TopologyByExample.KCSpace (Ultrafilter ℕ) :=
  propLogicOVQ5B3QYRHE2 _ _ factTDGYNQBOV3Q7 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (Ultrafilter ℕ)))
theorem fact625UULXUUVFE : TopologyByExample.CoherentSpace (Ultrafilter ℕ) :=
  propLogicOVQ5B3QYRHE2 _ _ fact57GCC743HJQ2 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (Ultrafilter ℕ)))
theorem fact5VIN3CRV23SN : ExtremallyDisconnected (Ultrafilter ℕ) := TopologyByExample.StoneCechNaturals.extremallyDisconnected
theorem factHLGQK4BN62LA : TopologyByExample.FSpace (Ultrafilter ℕ) :=
  propLogic2ONNXVYZFURY _ _ fact5VIN3CRV23SN (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (Ultrafilter ℕ)))
theorem factW26YMEOFYJSX : ¬(Finite (Ultrafilter ℕ)) :=
  propLogicBTI3WTX5LYSO _ _ factYJGVYMYS7DYE (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Ultrafilter ℕ)))
theorem factITREWGOGLFLI : TopologyByExample.ContainsBetaNat (Ultrafilter ℕ) :=
  propLogicGNMDZKDMK7SW _ _ _ _ _ factHLGQK4BN62LA factXWL4VDCORLLL factTDGYNQBOV3Q7 factW26YMEOFYJSX (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (Ultrafilter ℕ)) (h4 := h4))
theorem factWGMODQAWHN36 : ¬(TopologyByExample.CountablyTightSpace (Ultrafilter ℕ)) :=
  propLogic5WFBFOOQH3TN _ _ factITREWGOGLFLI (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (Ultrafilter ℕ)))
theorem factEAO6A2T7Y3OF : CountablyCompactSpace (Ultrafilter ℕ) :=
  propLogic2ONNXVYZFURY _ _ factXWL4VDCORLLL (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Ultrafilter ℕ)))
theorem factVAETURBQYAYU : ¬(TopologyByExample.ScatteredSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_scatteredSpace
theorem factIFNFRNNUX6ZM : ¬(DiscreteTopology (Ultrafilter ℕ)) :=
  propLogicHSOW4744KAQM _ _ factVAETURBQYAYU (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Ultrafilter ℕ)))
theorem factX2WFOQR5ELSD : T1Space (Ultrafilter ℕ) :=
  propLogicOVQ5B3QYRHE2 _ _ factTDGYNQBOV3Q7 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Ultrafilter ℕ)))
theorem factHIL5WOU5KOZK : ¬(FirstCountableTopology (Ultrafilter ℕ)) :=
  propLogicDDLLHAHM7F4X _ _ _ _ factXWL4VDCORLLL factX2WFOQR5ELSD fact2YXUBE4R6AJA (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (Ultrafilter ℕ)))
theorem fact5TZXO4HW4DPB : TopologyByExample.SequentiallyDiscreteSpace (Ultrafilter ℕ) :=
  propLogicB6XQEAJICZUX _ _ _ fact5VIN3CRV23SN factTDGYNQBOV3Q7 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (Ultrafilter ℕ)))
theorem fact3M5UMUXYE27A : ¬(FrechetUrysohnSpace (Ultrafilter ℕ)) :=
  propLogic7P4VMALEVM6E _ _ _ fact5TZXO4HW4DPB factIFNFRNNUX6ZM (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (Ultrafilter ℕ)))
theorem fact2BH6GXJHCAF3 : TopologyByExample.KCSquare (Ultrafilter ℕ) :=
  propLogicOVQ5B3QYRHE2 _ _ factTDGYNQBOV3Q7 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (Ultrafilter ℕ)))
theorem factMVVSNA5V63LV : WeaklyLocallyCompactSpace (Ultrafilter ℕ) :=
  propLogic2ONNXVYZFURY _ _ factXWL4VDCORLLL (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Ultrafilter ℕ)))
theorem factMSKRPQGXN6LC : RegularSpace (Ultrafilter ℕ) :=
  propLogicNA4FZDH3CX7X _ _ _ factTDGYNQBOV3Q7 factMVVSNA5V63LV (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (Ultrafilter ℕ)))
theorem factK2OB2TUCKQN7 : LocallyCompactSpace (Ultrafilter ℕ) :=
  propLogicNA4FZDH3CX7X _ _ _ factMSKRPQGXN6LC factMVVSNA5V63LV (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (Ultrafilter ℕ)))
theorem factDTEWA4Z4YROV : ¬(SeqCompactSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_seqCompactSpace
theorem factWFVOYKMJBGJ4 : ¬(SequentialSpace (Ultrafilter ℕ)) :=
  propLogicYBXLQPAK6EFF _ _ _ factEAO6A2T7Y3OF factDTEWA4Z4YROV (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (Ultrafilter ℕ)))
theorem factPZ7GMFCQFJTM : TopologyByExample.UniqueSequentialLimitsSpace (Ultrafilter ℕ) :=
  propLogic2ONNXVYZFURY _ _ fact57GCC743HJQ2 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (Ultrafilter ℕ)))
theorem factRHHB35TI3ICM : TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) :=
  propLogicWZFWVUAVDWQS _ _ _ factYEZA6BJT2KIO factBJ47GC5MPJOY («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem factBR25R5OFU6NR : ¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) :=
  propLogic6LDRQV7FJAA5 _ _ _ factJQVBATZEF2AA («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem factFUVVYXIL3RNC : TopologyByExample.CountablyTightSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) :=
  propLogicWZFWVUAVDWQS _ _ _ factFUCKOBNC3I65 factBJHHYKRQOXFP («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem factQWPGVENSVXXN : CountablyCompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) :=
  propLogicWZFWVUAVDWQS _ _ _ factV57I7D3BVCGR fact64ZP2CD6CAZY («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem factPSVK5QSK3LJM : ¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) :=
  propLogicEORSNBC7IGRK _ _ _ factAXJBHG4YVC52 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem factVVBTSXAOKWOL : ¬(TopologyByExample.KCSquare ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) :=
  propLogicEORSNBC7IGRK _ _ _ factM463FZZ3YZIS («conditional_rule.sum-kc-square» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem factR3G5VQ2HY4ES : LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) :=
  propLogicWZFWVUAVDWQS _ _ _ factAMM3WOYIQXUO factNJH7ZYBPV7CA («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem factWEXRBXDRQQ7M : SequentialSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) :=
  propLogicWZFWVUAVDWQS _ _ _ factYFQYRULYNLNE factXVL5B4YGOJWQ («conditional_rule.sum-sequential» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact2LC337DV4JBQ : T1Space ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) :=
  propLogicWZFWVUAVDWQS _ _ _ factU54EA26I3X4O fact3VXDTSFHJJO3 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem factXADZFMRSBHYK : ¬(T2Space ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) :=
  propLogicEORSNBC7IGRK _ _ _ factFJR63YRR3QDS («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem factJEIEXDF5JTI4 : ¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) :=
  propLogicEORSNBC7IGRK _ _ _ fact3ML3TVITQTFI («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact24VM4XZZPYN3 : ¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic6LDRQV7FJAA5 _ _ _ factJQVBATZEF2AA («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem factI7FIDMT444HN : TopologyByExample.CountablyTightSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogicWZFWVUAVDWQS _ _ _ factFUCKOBNC3I65 factTEJQOTZ3D6ZQ («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem factQWBIQ2B5Y4JR : CountablyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogicWZFWVUAVDWQS _ _ _ factV57I7D3BVCGR fact7MVMRALPLNRM («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem factBUMCQDEEN52C : ¬(FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogicEORSNBC7IGRK _ _ _ factEIF6WO4HPCG6 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem factF6DRYS6QGCEC : ¬(FrechetUrysohnSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogicEORSNBC7IGRK _ _ _ factNYM7LZU4CV6S («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem factEGOYR7WJHS5M : LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogicWZFWVUAVDWQS _ _ _ factAMM3WOYIQXUO factRMX5KNSY5QWS («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem factX2VNFOGDU7WW : SequentialSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogicWZFWVUAVDWQS _ _ _ factYFQYRULYNLNE factVLPGSHHQMWD3 («conditional_rule.sum-sequential» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem factBBUS6ANOJ632 : T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogicWZFWVUAVDWQS _ _ _ factU54EA26I3X4O fact7GPQMHMZ2FWU («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact4QIEXKODIWHE : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogicFV2LFWBCLOWO _ _ _ factPE7SUTDVBPIZ («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem factLWZQLGOHYUFS : ¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic6X4LPGK4BAIJ _ _ _ factJQVBATZEF2AA («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem factR5D4CXZP3HJK : TopologyByExample.CountablyTightSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factFUCKOBNC3I65 factRC7ERQAHPBDI («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem factZUXQMYIA7EDK : CountablyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factV57I7D3BVCGR factLZ4QVRZFXXHZ («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem factT6PYBNIZBI72 : FrechetUrysohnSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factOFX6BM46PN5P fact6GYLFOLZOLHY («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact3GBZ62KDRX3P : ¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogicFV2LFWBCLOWO _ _ _ factG5IHLEE3MM67 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem factVI3BIUCNNBX3 : ¬(TopologyByExample.KCSquare ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogicFV2LFWBCLOWO _ _ _ factTR74UBOZDQAB («conditional_rule.sum-kc-square» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem factRVQ4HQIU3CWW : LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factAMM3WOYIQXUO fact7WYZTZZPIAH3 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact66VIUS5OAGHO : SequentialSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factYFQYRULYNLNE fact5AAX7NDZRMMR («conditional_rule.sum-sequential» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem factWZ53MWNUXZSQ : ¬(T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogicFV2LFWBCLOWO _ _ _ factMB3WB5KQLTY5 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem factG2U632ZDFXMF : ¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogicFV2LFWBCLOWO _ _ _ factVW6BVQPANVWH («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem factSC3JAXL6DBWS : ¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogicFV2LFWBCLOWO _ _ _ factOEUR6C4ODNLZ («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact7DIWDRK3OCSP : ¬(TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.Telophase) := TopologyByExample.Telophase.not_injectivelyPathConnectedSpace
theorem factVQ5GIDJ6W5ZE : ¬(TopologyByExample.CoherentSpace TopologyByExample.Telophase) := TopologyByExample.DomainTheorySeedValues.telophase_not_coherentSpace
theorem factUF4TNMEGZRYT : CompactSpace TopologyByExample.Telophase := TopologyByExample.Telophase.compactSpace
theorem factAPZA6JVM3FJ3 : SecondCountableTopology TopologyByExample.Telophase := TopologyByExample.Telophase.secondCountableTopology
theorem factPWHKA6YJO7QD : TopologyByExample.HereditarilySeparableSpace TopologyByExample.Telophase :=
  propLogicOVQ5B3QYRHE2 _ _ factAPZA6JVM3FJ3 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.Telophase)))
theorem fact4S7L3SVLW4L3 : TopologyByExample.CountablyTightSpace TopologyByExample.Telophase :=
  propLogicOVQ5B3QYRHE2 _ _ factPWHKA6YJO7QD (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.Telophase)))
theorem factWDB7CVTS5JNY : CountablyCompactSpace TopologyByExample.Telophase :=
  propLogic2ONNXVYZFURY _ _ factUF4TNMEGZRYT (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Telophase)))
theorem factRUZVTXBWQGZR : FirstCountableTopology TopologyByExample.Telophase :=
  propLogicOVQ5B3QYRHE2 _ _ factAPZA6JVM3FJ3 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Telophase)))
theorem factPNHK3FYS57ZE : FrechetUrysohnSpace TopologyByExample.Telophase :=
  propLogic2ONNXVYZFURY _ _ factRUZVTXBWQGZR (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Telophase)))
theorem factAEWOEGVFGEJU : ¬(TopologyByExample.KCSpace TopologyByExample.Telophase) :=
  propLogicBTI3WTX5LYSO _ _ factVQ5GIDJ6W5ZE (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.Telophase)))
theorem factAD2KJKMTTW7M : ¬(TopologyByExample.KCSquare TopologyByExample.Telophase) :=
  propLogicBTI3WTX5LYSO _ _ factAEWOEGVFGEJU (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.Telophase)))
theorem factGHN4NQ6N4QCF : LocallyCompactSpace TopologyByExample.Telophase := TopologyByExample.DomainTheorySeedValues.telophase_locallyCompactSpace
theorem factAWDY676TP3JI : TopologyByExample.PathPreconnectedSpace TopologyByExample.Telophase := TopologyByExample.Telophase.pathPreconnectedSpace
theorem fact3HTB7IGT3E5M : SequentialSpace TopologyByExample.Telophase :=
  propLogic2ONNXVYZFURY _ _ factPNHK3FYS57ZE (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Telophase)))
theorem fact7Q57PEG23H5F : T1Space TopologyByExample.Telophase := TopologyByExample.Telophase.t1Space
theorem fact6SWG2XJ63KZB : ¬(T2Space TopologyByExample.Telophase) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factAWDY676TP3JI fact7DIWDRK3OCSP (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.Telophase)))
theorem factKC6URO7TTYPP : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.Telophase) :=
  propLogic35ABAMOZBBM3 _ _ _ factRUZVTXBWQGZR fact6SWG2XJ63KZB (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (TopologyByExample.Telophase)))
theorem factM4NBCUOM4VKY : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.ThomasPlank) := TopologyByExample.ThomasPlank.not_countablyParacompactSpace
theorem factFGHRWP7KGHAL : ¬(CountablyCompactSpace TopologyByExample.ThomasPlank) :=
  propLogicHSOW4744KAQM _ _ factM4NBCUOM4VKY (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ThomasPlank)))
theorem factOCXCUL4UMFUA : ¬(CompactSpace TopologyByExample.ThomasPlank) :=
  propLogicHSOW4744KAQM _ _ factFGHRWP7KGHAL (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ThomasPlank)))
theorem fact2Q2TP76QXKLA : TopologyByExample.EmbedsInWGroup TopologyByExample.ThomasPlank := TopologyByExample.PointGames.thomas
theorem factRROHBRIAKM4W : CompletelyRegularSpace TopologyByExample.ThomasPlank :=
  propLogicOVQ5B3QYRHE2 _ _ fact2Q2TP76QXKLA (fun _ ↦ «conditional_rule.embeds-in-w-group-implies-completely-regular» (X := (TopologyByExample.ThomasPlank)))
theorem factTOWZTXYV4FJK : FrechetUrysohnSpace TopologyByExample.ThomasPlank := TopologyByExample.ThomasPlank.frechetUrysohnSpace
theorem factD7AODYR7TJ6E : SequentialSpace TopologyByExample.ThomasPlank :=
  propLogic2ONNXVYZFURY _ _ factTOWZTXYV4FJK (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ThomasPlank)))
theorem fact52IPF6EIVBW3 : TopologyByExample.CountablyTightSpace TopologyByExample.ThomasPlank :=
  propLogicOVQ5B3QYRHE2 _ _ factD7AODYR7TJ6E (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.ThomasPlank)))
theorem fact6GGYV7OHGJFK : ¬(FirstCountableTopology TopologyByExample.ThomasPlank) := TopologyByExample.ThomasPlank.not_firstCountableTopology
theorem factCUNXPQOJBMVZ : RegularSpace TopologyByExample.ThomasPlank :=
  propLogic2ONNXVYZFURY _ _ factRROHBRIAKM4W (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ThomasPlank)))
theorem fact2MCJYAU6X46K : WeaklyLocallyCompactSpace TopologyByExample.ThomasPlank := TopologyByExample.ThomasPlank.weaklyLocallyCompactSpace
theorem factRGADNQGNXAYJ : LocallyCompactSpace TopologyByExample.ThomasPlank :=
  propLogicNA4FZDH3CX7X _ _ _ factCUNXPQOJBMVZ fact2MCJYAU6X46K (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.ThomasPlank)))
theorem factATVQNEF7ZH2X : TotallySeparatedSpace TopologyByExample.ThomasPlank := TopologyByExample.ThomasPlank.totallySeparatedSpace
theorem factLKZPJWI7YIKM : T2Space TopologyByExample.ThomasPlank :=
  propLogicOVQ5B3QYRHE2 _ _ factATVQNEF7ZH2X (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.ThomasPlank)))
theorem factPYHMC7DFFWMN : T1Space TopologyByExample.ThomasPlank :=
  propLogicOVQ5B3QYRHE2 _ _ factLKZPJWI7YIKM (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ThomasPlank)))
end TopologyByExample.Slices.WeakSeparation.Witnesses.Shared01
