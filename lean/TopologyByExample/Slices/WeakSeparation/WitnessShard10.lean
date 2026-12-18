/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
import Mathlib.Topology.Homeomorph.TransferInstance
public import TopologyByExample.Slices.WeakSeparation.WitnessCore
import TopologyByExample.Slices.WeakSeparation.WitnessShared01
import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.Cardinals.Bases
import TopologyByExample.Cardinals.Basic
import TopologyByExample.Cardinals.StandardStoneSplit
import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CocountableRefinement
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
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CoCompact
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CollapsedSpine
public import TopologyByExample.Spaces.CrossFan
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DoubleNovak
public import TopologyByExample.Spaces.DoubleUltrafilter
public import TopologyByExample.Spaces.MisraPart01
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.OddEven
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.PuncturedFedorchuk
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.ThomasPlank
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
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.CompletelyNormalCoherent
import TopologyByExample.Theorems.ConeIntegers
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Theorems.Door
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
import TopologyByExample.Theorems.GDeltaProperties
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.HomeomorphInvariance
import TopologyByExample.Theorems.HomeomorphismGroupBoost
import TopologyByExample.Theorems.HomeomorphismGroupExamples2
import TopologyByExample.Theorems.HomeomorphismGroupProperties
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
import TopologyByExample.Theorems.LowerSetTopology
import TopologyByExample.Theorems.MediumCluster8MainClosures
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
import TopologyByExample.Theorems.PolishSpacesExamples
import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.RearrangementNumber.Riemann
import TopologyByExample.Theorems.Refinements
import TopologyByExample.Theorems.RegularOpenAlgebra
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SeparationQuotient
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SeqCompactProduct
import TopologyByExample.Theorems.SequentialInverseLimit
import TopologyByExample.Theorems.SigmaDiscreteBase
import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import TopologyByExample.Theorems.SizeTwoGapResolutions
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
import TopologyByExample.Theorems.TargetSpaceClosures
import TopologyByExample.Theorems.TwinPoints
import TopologyByExample.Theorems.UltraconnectedMetacompact
import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated witness proof shard 10 for explicit study spaces.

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
namespace TopologyByExample.Slices.WeakSeparation.Witnesses
open TopologyByExample.Slices.WeakSeparation.Witnesses.Core
private noncomputable abbrev spNHORRD5HA4W3 := (TopologyByExample.MisraE0) ⊕ (TopologyByExample.CollapsedSpine.Compactification)
private noncomputable abbrev sp7ALY4O5RK7E7 := (TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space)
private noncomputable abbrev spNJY2NW2EBO34 := (TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleUltrafilter.Space)
private noncomputable abbrev spYMBQ5QKMTXQJ := (TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoWeakPPointDeletion)
private noncomputable abbrev spEKZRAID34M34 := (ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.DoubleUltrafilter.Space)
private noncomputable abbrev spB2ROJNMUYJTV := (TopologyByExample.MisraE0) ⊕ (TopologyByExample.CoWeakPPointDeletion)
private noncomputable abbrev spDHHJ35JNC3IP := (WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)
private noncomputable abbrev spDMBWIGR5GAZS := (TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleNovak.Space)
private noncomputable abbrev spCZUPRA3U3I7J := (WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)
private noncomputable abbrev sp7YPLHGQOQHDZ := (ℝ × ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)
private noncomputable abbrev sp7EF4QGBWQNDY := (WithDiscreteTopology ℝ) ⊕ (Ultrafilter ℕ)
private noncomputable abbrev spF7PAIEFFWAVZ := TopologyByExample.OpenExtension ℚ
private theorem fact3LJ3RSHI72HO : ¬(T1Space (spEKZRAID34M34)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factGZMDAKJ2SFR7 («conditional_rule.sum-t1» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact6WVII55ZQAYB : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spEKZRAID34M34)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factSCMXR2PX2JVO («conditional_rule.sum-unique-sequential-limits» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factQIVOUWLSPEUP : ¬(TopologyByExample.CoherentSpace TopologyByExample.DoubleUltrafilter.Space) := TopologyByExample.DoubleUltrafilter.not_coherentSpace
private theorem factHNUVQXJBPR6U : ¬(TopologyByExample.KCSpace TopologyByExample.DoubleUltrafilter.Space) :=
  propLogicBTI3WTX5LYSO _ _ factQIVOUWLSPEUP (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factMIYXW2MME5BR : ¬(TopologyByExample.KCSpace (spEKZRAID34M34)) :=
  propLogicEORSNBC7IGRK _ _ _ factHNUVQXJBPR6U («conditional_rule.sum-kc-space» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factMU3Z75X3HN4G : ¬(TopologyByExample.KCSquare TopologyByExample.DoubleUltrafilter.Space) :=
  propLogicBTI3WTX5LYSO _ _ factHNUVQXJBPR6U (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factAGIB65KDDBYY : ¬(TopologyByExample.KCSquare (spEKZRAID34M34)) :=
  propLogicEORSNBC7IGRK _ _ _ factMU3Z75X3HN4G («conditional_rule.sum-kc-square» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factKNYI5WKVRBRH : ¬(T2Space TopologyByExample.DoubleUltrafilter.Space) :=
  propLogicBTI3WTX5LYSO _ _ factHNUVQXJBPR6U (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factJ7WIUOQZBPUB : ¬(T2Space (spEKZRAID34M34)) :=
  propLogicEORSNBC7IGRK _ _ _ factKNYI5WKVRBRH («conditional_rule.sum-t2» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factJ3PQ2FPA7YVL : ¬(CompactSpace (spEKZRAID34M34)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factUMWJP3BC2PW6 («conditional_rule.sum-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factKZA5RBUWNJ73 : ¬(CountablyCompactSpace (spEKZRAID34M34)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factGL4EX5AGHYFY («conditional_rule.sum-countably-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factQJJWJDAJZCJ2 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.DoubleUltrafilter.Space) :=
  propLogicHSOW4744KAQM _ _ factQIVOUWLSPEUP (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact5AYNV7A6ORP2 : ¬(TopologyByExample.AnticompactSpace (spEKZRAID34M34)) :=
  propLogicEORSNBC7IGRK _ _ _ factQJJWJDAJZCJ2 («conditional_rule.sum-anticompact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factUE36E6TTKEI2 : LocallyCompactSpace TopologyByExample.DoubleUltrafilter.Space := TopologyByExample.DoubleUltrafilter.locallyCompactSpace
private theorem factQU2B3WR34X7K : LocallyCompactSpace (spEKZRAID34M34) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factD7Y4STOSGZM5 factUE36E6TTKEI2 («conditional_rule.sum-locally-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factDGAHCA4VPQNC : ¬(TopologyByExample.CoherentSpace (spEKZRAID34M34)) :=
  propLogicEORSNBC7IGRK _ _ _ factQIVOUWLSPEUP («conditional_rule.sum-coherent» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factON5SYXJG4UJH : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.DoubleUltrafilter.Space) := mt TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.doubleUltra_tightness))
private theorem factL57FTUEJIG7I : ¬(SequentialSpace TopologyByExample.DoubleUltrafilter.Space) :=
  propLogicBTI3WTX5LYSO _ _ factON5SYXJG4UJH (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factB5HONIVP4M3X : ¬(SequentialSpace (spEKZRAID34M34)) :=
  propLogicEORSNBC7IGRK _ _ _ factL57FTUEJIG7I («conditional_rule.sum-sequential» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact4CQQHNNNQVZH : ¬(FrechetUrysohnSpace TopologyByExample.DoubleUltrafilter.Space) :=
  propLogicHSOW4744KAQM _ _ factL57FTUEJIG7I (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact7FLF6XJ4H7CR : ¬(FrechetUrysohnSpace (spEKZRAID34M34)) :=
  propLogicEORSNBC7IGRK _ _ _ fact4CQQHNNNQVZH («conditional_rule.sum-frechet-urysohn» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factH4NWBPCWMPAW : T1Space TopologyByExample.DoubleUltrafilter.Space := TopologyByExample.DoubleUltrafilter.t1Space
private theorem fact756WXJ6FXYVI : ¬(∀ x : TopologyByExample.DoubleUltrafilter.Space, IsGδ ({x} : Set TopologyByExample.DoubleUltrafilter.Space)) := fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.doubleUltra_pseudocharacter)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
private theorem factZU3Q6LKW7JMS : ¬(FirstCountableTopology TopologyByExample.DoubleUltrafilter.Space) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factH4NWBPCWMPAW fact756WXJ6FXYVI (fun _ _ ↦ «conditional_rule.first-countable-t1-implies-gdelta-points» (X := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factKEONBABSBG66 : ¬(FirstCountableTopology (spEKZRAID34M34)) :=
  propLogicEORSNBC7IGRK _ _ _ factZU3Q6LKW7JMS («conditional_rule.sum-first-countable» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factHKSMAL2WCZNO : ¬(TopologyByExample.SequentiallyDiscreteSpace (spEKZRAID34M34)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factOMSP3MZ5Z6RI («conditional_rule.sum-sequentially-discrete» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factQ2MPUJWVX73E : ¬(TopologyByExample.CountablyTightSpace (spEKZRAID34M34)) :=
  propLogicEORSNBC7IGRK _ _ _ factON5SYXJG4UJH («conditional_rule.sum-countable-tightness» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factMRH5ZYG2GP5W : ¬(TopologyByExample.CompactOpenHomeoGroup ℚ) := TopologyByExample.HomeoGroups.rat_not_compactOpenHomeoGroup
private theorem factFZLFXRBMOZVK : ¬(Finite ℚ) :=
  propLogicBTI3WTX5LYSO _ _ factMRH5ZYG2GP5W (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (ℚ)))
private theorem factPPA7Q463OKXJ : ¬(Finite (spF7PAIEFFWAVZ)) :=
  propLogic65OWCPMFE6TS _ _ factFZLFXRBMOZVK («conditional_rule.open-extension-finite» (X := (ℚ)))
private theorem fact35E4VJ4NVKY2 : ¬(TopologyByExample.AnticompactSpace (spF7PAIEFFWAVZ)) :=
  propLogicPO62FX7M2V75 _ _ _ Shared01.fact3AKF6VV4SQW2 factPPA7Q463OKXJ (fun _ _ ↦ «conditional_rule.anticompact-compact-implies-finite» (X := (spF7PAIEFFWAVZ)))
private theorem factEQBZZMULVG7M : FrechetUrysohnSpace (spF7PAIEFFWAVZ) :=
  propLogicOVQ5B3QYRHE2 _ _ Shared01.factJSR36EZ2ZN2O (fun _ ↦ «conditional_rule.open-extension-frechet-urysohn» (X := (ℚ)))
private theorem factNMPTWF53JF3B : FirstCountableTopology (spF7PAIEFFWAVZ) :=
  propLogicKYWSBY647C7G _ _ Shared01.factHV5EBVTKVIGZ («conditional_rule.open-extension-first-countable» (X := (ℚ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionAP6WOTVCTF3J : Nonempty ℚ := by
  have h56 : Nonempty ℚ := inferInstance
  exact h56
private theorem factABFYN5AZQCH7 : ¬(TopologyByExample.SequentiallyDiscreteSpace (spF7PAIEFFWAVZ)) :=
  have _h57 : Nonempty ℚ := conditionAP6WOTVCTF3J
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-sequentially-discrete» (X := (ℚ)))
private theorem factOKVCPTR6TKF5 : T1Space (sp7ALY4O5RK7E7) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factXSHGWHYU6CNV factH4NWBPCWMPAW («conditional_rule.sum-t1» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factLGJZ64WWUPCK : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DoubleUltrafilter.Space := TopologyByExample.DoubleUltrafilter.sequentiallyDiscreteSpace
private theorem factHYMQSL4GJM5F : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.DoubleUltrafilter.Space :=
  propLogic2ONNXVYZFURY _ _ factLGJZ64WWUPCK (fun _ ↦ «conditional_rule.sequentially-discrete-implies-unique-sequential-limits» (X := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factHMVYY2XANRMY : TopologyByExample.UniqueSequentialLimitsSpace (sp7ALY4O5RK7E7) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factTQMQKVCTXB7B factHYMQSL4GJM5F («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factOK22POVIO52P : ¬(TopologyByExample.KCSpace (sp7ALY4O5RK7E7)) :=
  propLogicFV2LFWBCLOWO _ _ _ factHNUVQXJBPR6U («conditional_rule.sum-kc-space» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact4LB2YQMZSU3Z : ¬(TopologyByExample.KCSquare (sp7ALY4O5RK7E7)) :=
  propLogicFV2LFWBCLOWO _ _ _ factMU3Z75X3HN4G («conditional_rule.sum-kc-square» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factZZOIQMF6ETQK : ¬(T2Space (sp7ALY4O5RK7E7)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factZ2I2K6HPIHNT («conditional_rule.sum-t2» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factQKSBK6RXIQYC : ¬(CompactSpace (sp7ALY4O5RK7E7)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factPEZDQN7TWYOS («conditional_rule.sum-compact» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact6YLEFGA3SXI5 : ¬(CountablyCompactSpace (sp7ALY4O5RK7E7)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factRTFUNHT5CE3P («conditional_rule.sum-countably-compact» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factIZ676U6N6SRC : ¬(TopologyByExample.AnticompactSpace (sp7ALY4O5RK7E7)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factPHPIKSXMJFRL («conditional_rule.sum-anticompact» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factUFJJE6INS5GB : ¬(LocallyCompactSpace (sp7ALY4O5RK7E7)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factYUMMAAXPQYKM («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factD3YGVKUMN7VM : ¬(TopologyByExample.CoherentSpace (sp7ALY4O5RK7E7)) :=
  propLogicFV2LFWBCLOWO _ _ _ factQIVOUWLSPEUP («conditional_rule.sum-coherent» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factABKHKN64ATNY : ¬(SequentialSpace (sp7ALY4O5RK7E7)) :=
  propLogicFV2LFWBCLOWO _ _ _ factL57FTUEJIG7I («conditional_rule.sum-sequential» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factVLPWDAH3Y64U : ¬(FrechetUrysohnSpace (sp7ALY4O5RK7E7)) :=
  propLogicFV2LFWBCLOWO _ _ _ fact4CQQHNNNQVZH («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact6VEBK2N6LY7C : ¬(FirstCountableTopology (sp7ALY4O5RK7E7)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factJDTWHRIDF4FV («conditional_rule.sum-first-countable» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact5NVTOEUKKDUS : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp7ALY4O5RK7E7)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact63B2PFLPZWFN («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factHK6BNICQTMIR : ¬(TopologyByExample.CountablyTightSpace (sp7ALY4O5RK7E7)) :=
  propLogicFV2LFWBCLOWO _ _ _ factON5SYXJG4UJH («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factSAR3XKZ2RP3U : T1Space (spNJY2NW2EBO34) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factKCYQ4WTUEYT4 factH4NWBPCWMPAW («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factBWQIL7W3VB6H : TopologyByExample.UniqueSequentialLimitsSpace (spNJY2NW2EBO34) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factAEYMOCXPFME2 factHYMQSL4GJM5F («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factUDVGQHR53ZXH : ¬(TopologyByExample.KCSpace (spNJY2NW2EBO34)) :=
  propLogicEORSNBC7IGRK _ _ _ factHNUVQXJBPR6U («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factMVDOLNVM4PWW : ¬(TopologyByExample.KCSquare (spNJY2NW2EBO34)) :=
  propLogicEORSNBC7IGRK _ _ _ factMU3Z75X3HN4G («conditional_rule.sum-kc-square» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factUCPYLOWQ6XRT : ¬(T2Space (spNJY2NW2EBO34)) :=
  propLogicEORSNBC7IGRK _ _ _ factKNYI5WKVRBRH («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact7CQNJSZJ5M6F : ¬(CompactSpace (spNJY2NW2EBO34)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factB3NRUSPI5VWI («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact5WBFSB27GYPS : ¬(CountablyCompactSpace (spNJY2NW2EBO34)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factOWQSMVHRJSY4 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact2TGBVF3VM7LZ : ¬(TopologyByExample.AnticompactSpace (spNJY2NW2EBO34)) :=
  propLogicEORSNBC7IGRK _ _ _ factQJJWJDAJZCJ2 («conditional_rule.sum-anticompact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factJWU4TFK7YMDX : ¬(LocallyCompactSpace (spNJY2NW2EBO34)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factR2S2EH7QEQIL («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factW263TGKLWV3A : ¬(TopologyByExample.CoherentSpace (spNJY2NW2EBO34)) :=
  propLogicEORSNBC7IGRK _ _ _ factQIVOUWLSPEUP («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factF6UHGBUP4A57 : ¬(SequentialSpace (spNJY2NW2EBO34)) :=
  propLogicEORSNBC7IGRK _ _ _ factL57FTUEJIG7I («conditional_rule.sum-sequential» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact37LKXFYA6MZP : ¬(FrechetUrysohnSpace (spNJY2NW2EBO34)) :=
  propLogicEORSNBC7IGRK _ _ _ fact4CQQHNNNQVZH («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factC6CGBYMBARR6 : ¬(FirstCountableTopology (spNJY2NW2EBO34)) :=
  propLogicEORSNBC7IGRK _ _ _ factZU3Q6LKW7JMS («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factC2J6K5XRANCZ : TopologyByExample.SequentiallyDiscreteSpace (spNJY2NW2EBO34) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factTTBLEUH3HN7G factLGJZ64WWUPCK («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factJSJO5IF4LCWT : ¬(TopologyByExample.CountablyTightSpace (spNJY2NW2EBO34)) :=
  propLogicEORSNBC7IGRK _ _ _ factON5SYXJG4UJH («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factO42ZVMWOG7OM : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CoWeakPPointDeletion := TopologyByExample.CoWeakPPointDeletion.sequentiallyDiscreteSpace
private theorem fact5BUPVCUVCXUM : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CoWeakPPointDeletion :=
  propLogic2ONNXVYZFURY _ _ factO42ZVMWOG7OM (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factDLKAG24ENTED : T1Space TopologyByExample.CoWeakPPointDeletion :=
  propLogicOVQ5B3QYRHE2 _ _ fact5BUPVCUVCXUM (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact4THZ3EGHIGAX : T1Space (spYMBQ5QKMTXQJ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factXSHGWHYU6CNV factDLKAG24ENTED («conditional_rule.sum-t1» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact3UA4PD7QY5GS : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CoWeakPPointDeletion :=
  propLogic2ONNXVYZFURY _ _ factO42ZVMWOG7OM (fun _ ↦ «conditional_rule.sequentially-discrete-implies-unique-sequential-limits» (X := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factTVLJDH7QG5TE : TopologyByExample.UniqueSequentialLimitsSpace (spYMBQ5QKMTXQJ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factTQMQKVCTXB7B fact3UA4PD7QY5GS («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact3ZMJO2IGG4YD : ¬(TopologyByExample.KCSpace TopologyByExample.CoWeakPPointDeletion) := TopologyByExample.CoWeakPPointDeletion.not_kcSpace
private theorem factOVRTCYLNCIMH : ¬(TopologyByExample.KCSpace (spYMBQ5QKMTXQJ)) :=
  propLogicEORSNBC7IGRK _ _ _ fact3ZMJO2IGG4YD («conditional_rule.sum-kc-space» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factPWJPCA7KV5XN : ¬(TopologyByExample.KCSquare TopologyByExample.CoWeakPPointDeletion) :=
  propLogicBTI3WTX5LYSO _ _ fact3ZMJO2IGG4YD (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factZOMW6TR4PYE4 : ¬(TopologyByExample.KCSquare (spYMBQ5QKMTXQJ)) :=
  propLogicEORSNBC7IGRK _ _ _ factPWJPCA7KV5XN («conditional_rule.sum-kc-square» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factQWEXSLR27UNP : ¬(T2Space TopologyByExample.CoWeakPPointDeletion) :=
  propLogicBTI3WTX5LYSO _ _ fact3ZMJO2IGG4YD (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact3IPD76QL4RBQ : ¬(T2Space (spYMBQ5QKMTXQJ)) :=
  propLogicEORSNBC7IGRK _ _ _ factQWEXSLR27UNP («conditional_rule.sum-t2» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factYHP6VQGJM2T7 : ¬(CompactSpace (spYMBQ5QKMTXQJ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factPEZDQN7TWYOS («conditional_rule.sum-compact» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factZAZPQ2JZMLVN : ¬(CountablyCompactSpace (spYMBQ5QKMTXQJ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factRTFUNHT5CE3P («conditional_rule.sum-countably-compact» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factM7YDL52BGX7T : CompactSpace TopologyByExample.CoWeakPPointDeletion := TopologyByExample.CoWeakPPointDeletion.compactSpace
private theorem factV3BFXRYHAADE : SigmaCompactSpace TopologyByExample.CoWeakPPointDeletion :=
  propLogic2ONNXVYZFURY _ _ factM7YDL52BGX7T (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factOUJDI7LOXQKE : ¬(TopologicalSpace.SeparableSpace TopologyByExample.CoWeakPPointDeletion) := TopologyByExample.MediumCluster8MainClosures.CoWeakPPointDeletion.not_separableSpace
private theorem fact2BMLWC6EQZ4W : ¬(Countable TopologyByExample.CoWeakPPointDeletion) :=
  propLogicHSOW4744KAQM _ _ factOUJDI7LOXQKE (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factL6IAGEWTEG3R : ¬(TopologyByExample.AnticompactSpace TopologyByExample.CoWeakPPointDeletion) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factV3BFXRYHAADE fact2BMLWC6EQZ4W (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factVYNYRGF62ZSV : ¬(TopologyByExample.AnticompactSpace (spYMBQ5QKMTXQJ)) :=
  propLogicEORSNBC7IGRK _ _ _ factL6IAGEWTEG3R («conditional_rule.sum-anticompact» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factJXH4AJKY7ICC : ¬(LocallyCompactSpace (spYMBQ5QKMTXQJ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factYUMMAAXPQYKM («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factEYZ5PDFZILLW : TopologyByExample.CoherentSpace TopologyByExample.CoWeakPPointDeletion := TopologyByExample.CoWeakPPointDeletion.coherentSpace
private theorem factXHMCEZ3DTX4B : TopologyByExample.CoherentSpace (spYMBQ5QKMTXQJ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factGZ5Y6SQQPU2G factEYZ5PDFZILLW («conditional_rule.sum-coherent» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factMGKDNQX3R2NN : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CoWeakPPointDeletion) := TopologyByExample.CoWeakPPointDeletion.not_countablyTightSpace
private theorem fact5ZWCRTQ3K75I : ¬(SequentialSpace TopologyByExample.CoWeakPPointDeletion) :=
  propLogicBTI3WTX5LYSO _ _ factMGKDNQX3R2NN (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factVBVZHQC66U5C : ¬(SequentialSpace (spYMBQ5QKMTXQJ)) :=
  propLogicEORSNBC7IGRK _ _ _ fact5ZWCRTQ3K75I («conditional_rule.sum-sequential» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factPB23P7AA4FMT : ¬(FrechetUrysohnSpace TopologyByExample.CoWeakPPointDeletion) :=
  propLogicHSOW4744KAQM _ _ fact5ZWCRTQ3K75I (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factNKNQYXGMYAEC : ¬(FrechetUrysohnSpace (spYMBQ5QKMTXQJ)) :=
  propLogicEORSNBC7IGRK _ _ _ factPB23P7AA4FMT («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factMSFFISWBFGSQ : ¬(FirstCountableTopology TopologyByExample.CoWeakPPointDeletion) :=
  propLogicT6Q6UI2ZKA6R _ _ _ fact3UA4PD7QY5GS factQWEXSLR27UNP (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factLJFUFPLYET4A : ¬(FirstCountableTopology (spYMBQ5QKMTXQJ)) :=
  propLogicEORSNBC7IGRK _ _ _ factMSFFISWBFGSQ («conditional_rule.sum-first-countable» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factYPTJD2EDUL7G : ¬(TopologyByExample.SequentiallyDiscreteSpace (spYMBQ5QKMTXQJ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact63B2PFLPZWFN («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factE44ZRJ5HAGNN : ¬(TopologyByExample.CountablyTightSpace (spYMBQ5QKMTXQJ)) :=
  propLogicEORSNBC7IGRK _ _ _ factMGKDNQX3R2NN («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact2R74YDX3MM4T : T1Space (spB2ROJNMUYJTV) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factKCYQ4WTUEYT4 factDLKAG24ENTED («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact7BMBV7RBN2GI : TopologyByExample.UniqueSequentialLimitsSpace (spB2ROJNMUYJTV) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factAEYMOCXPFME2 fact3UA4PD7QY5GS («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factEVF2D73RAFFX : ¬(TopologyByExample.KCSpace (spB2ROJNMUYJTV)) :=
  propLogicEORSNBC7IGRK _ _ _ fact3ZMJO2IGG4YD («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factLPPN7D3UN66W : ¬(TopologyByExample.KCSquare (spB2ROJNMUYJTV)) :=
  propLogicEORSNBC7IGRK _ _ _ factPWJPCA7KV5XN («conditional_rule.sum-kc-square» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factLMHLRZD55C4L : ¬(T2Space (spB2ROJNMUYJTV)) :=
  propLogicEORSNBC7IGRK _ _ _ factQWEXSLR27UNP («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factOYOCMYTQOYWH : ¬(CompactSpace (spB2ROJNMUYJTV)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factB3NRUSPI5VWI («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factKCUUM2RE4FGX : ¬(CountablyCompactSpace (spB2ROJNMUYJTV)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factOWQSMVHRJSY4 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factGVAWCKZ6LDYD : ¬(TopologyByExample.AnticompactSpace (spB2ROJNMUYJTV)) :=
  propLogicEORSNBC7IGRK _ _ _ factL6IAGEWTEG3R («conditional_rule.sum-anticompact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factAMUHP4ZHGCMH : ¬(LocallyCompactSpace (spB2ROJNMUYJTV)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factR2S2EH7QEQIL («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact2IIDUTMUNBFH : TopologyByExample.CoherentSpace (spB2ROJNMUYJTV) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factVHXH2DADU2UA factEYZ5PDFZILLW («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factGC33YMRQH7TX : ¬(SequentialSpace (spB2ROJNMUYJTV)) :=
  propLogicEORSNBC7IGRK _ _ _ fact5ZWCRTQ3K75I («conditional_rule.sum-sequential» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factMZ7PS72H5GYR : ¬(FrechetUrysohnSpace (spB2ROJNMUYJTV)) :=
  propLogicEORSNBC7IGRK _ _ _ factPB23P7AA4FMT («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact2OCPKNJPMSRU : ¬(FirstCountableTopology (spB2ROJNMUYJTV)) :=
  propLogicEORSNBC7IGRK _ _ _ factMSFFISWBFGSQ («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factXXXBY4YBH2XM : TopologyByExample.SequentiallyDiscreteSpace (spB2ROJNMUYJTV) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factTTBLEUH3HN7G factO42ZVMWOG7OM («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factBUQZQQWPMC6P : ¬(TopologyByExample.CountablyTightSpace (spB2ROJNMUYJTV)) :=
  propLogicEORSNBC7IGRK _ _ _ factMGKDNQX3R2NN («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factK3FZUPELK5WB : DiscreteTopology (WithDiscreteTopology ℝ) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
private theorem fact2GWMHHM5CSAP : TopologyByExample.StronglyTwoHomogeneousSpace (WithDiscreteTopology ℝ) :=
  propLogic2ONNXVYZFURY _ _ factK3FZUPELK5WB (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (WithDiscreteTopology ℝ)))
private theorem factOE6AIDVSNH6X : ∃ s : Set (WithDiscreteTopology ℝ), IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.SizeTwoGapResolutions.discreteReals_closedDiscreteContinuum
private theorem factWX2J22GJJVB5 : TopologyByExample.HasClosedPoint (WithDiscreteTopology ℝ) :=
  propLogic2ONNXVYZFURY _ _ factOE6AIDVSNH6X (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-has-closed-point» (X := (WithDiscreteTopology ℝ)) (h1 := h1))
private theorem factKREAG4TBOH5B : T1Space (WithDiscreteTopology ℝ) :=
  propLogicLLVWTUDTSYOY _ _ _ fact2GWMHHM5CSAP factWX2J22GJJVB5 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-t1-implies-not-has-closed-point» (X := (WithDiscreteTopology ℝ)) (h2 := h2))
private theorem factN62LFHHCA6OZ : T1Space (spDHHJ35JNC3IP) :=
  propLogicWZFWVUAVDWQS _ _ _ factKREAG4TBOH5B factH4NWBPCWMPAW («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factZU2GHNIJ6TI6 : TopologyByExample.LocalModels.Fixed false (WithDiscreteTopology ℝ) :=
  propLogic2ONNXVYZFURY _ _ factK3FZUPELK5WB (fun _ ↦ «conditional_rule.discrete-implies-locally-n-euclidean» (X := (WithDiscreteTopology ℝ)))
private theorem fact3Z77GXP242FF : TopologyByExample.UltraparacompactSpace (WithDiscreteTopology ℝ) :=
  propLogic2ONNXVYZFURY _ _ factK3FZUPELK5WB (fun _ ↦ «conditional_rule.discrete-implies-ultraparacompact» (X := (WithDiscreteTopology ℝ)))
private theorem factFFDUYEPF7QTO : TopologyByExample.KCSpace (WithDiscreteTopology ℝ) :=
  propLogicNA4FZDH3CX7X _ _ _ factZU2GHNIJ6TI6 fact3Z77GXP242FF (fun h1 _ ↦ «conditional_rule.locally-n-euclidean-ultraparacompact-implies-kc-space» (X := (WithDiscreteTopology ℝ)) (h1 := h1))
private theorem factCKNLUDNTSTYQ : TopologyByExample.UniqueSequentialLimitsSpace (WithDiscreteTopology ℝ) :=
  propLogic2ONNXVYZFURY _ _ factFFDUYEPF7QTO (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (WithDiscreteTopology ℝ)))
private theorem factCLUTIUELHZFY : TopologyByExample.UniqueSequentialLimitsSpace (spDHHJ35JNC3IP) :=
  propLogicWZFWVUAVDWQS _ _ _ factCKNLUDNTSTYQ factHYMQSL4GJM5F («conditional_rule.sum-unique-sequential-limits» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factVVM36QG5LYYM : ¬(TopologyByExample.KCSpace (spDHHJ35JNC3IP)) :=
  propLogicEORSNBC7IGRK _ _ _ factHNUVQXJBPR6U («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factWRRGVTW3GRPQ : ¬(TopologyByExample.KCSquare (spDHHJ35JNC3IP)) :=
  propLogicEORSNBC7IGRK _ _ _ factMU3Z75X3HN4G («conditional_rule.sum-kc-square» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact6WXRHYPFUXIJ : ¬(T2Space (spDHHJ35JNC3IP)) :=
  propLogicEORSNBC7IGRK _ _ _ factKNYI5WKVRBRH («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factZE45X2SKL3TN : ¬(Finite (WithDiscreteTopology ℝ)) :=
  have h231 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h231
  have h232 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h231
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h232
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h231
    let h_infinite := h232
    exact (Infinite.not_finite))
private theorem fact3HNWCMST3GC6 : ¬(CompactSpace (WithDiscreteTopology ℝ)) :=
  propLogicNXLAYIACK4BU _ _ _ factK3FZUPELK5WB factZE45X2SKL3TN (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (WithDiscreteTopology ℝ)))
private theorem factNK6LW2NAFI26 : ¬(CompactSpace (spDHHJ35JNC3IP)) :=
  propLogic6LDRQV7FJAA5 _ _ _ fact3HNWCMST3GC6 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factYV57U74HX5AC : TopologyByExample.FullyT4Space (WithDiscreteTopology ℝ) :=
  propLogic2ONNXVYZFURY _ _ factK3FZUPELK5WB (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (WithDiscreteTopology ℝ)))
private theorem factKRPWKWZQDS42 : ¬(CountablyCompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic4UB2S7LKD7V7 _ _ _ factYV57U74HX5AC fact3HNWCMST3GC6 (fun _ _ ↦ «conditional_rule.countably-compact-fully-t4-implies-compact» (X := (WithDiscreteTopology ℝ)))
private theorem factXV5UG3JULTYC : ¬(CountablyCompactSpace (spDHHJ35JNC3IP)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factKRPWKWZQDS42 («conditional_rule.sum-countably-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact4XRDMRNCDBXI : ¬(TopologyByExample.AnticompactSpace (spDHHJ35JNC3IP)) :=
  propLogicEORSNBC7IGRK _ _ _ factQJJWJDAJZCJ2 («conditional_rule.sum-anticompact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factSEYMLXPGPBN4 : LocallyConnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic2ONNXVYZFURY _ _ factK3FZUPELK5WB (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (WithDiscreteTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factJ5TMS2ICREQL : ∃ o : LinearOrder (WithDiscreteTopology ℝ), @OrderTopology (WithDiscreteTopology ℝ) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h248 : (DiscreteTopology (WithDiscreteTopology ℝ)) → (∃ o : LinearOrder (WithDiscreteTopology ℝ), @OrderTopology (WithDiscreteTopology ℝ) _ o.toPreorder) := by
      clear * -
      let X : Type _ := WithDiscreteTopology ℝ
      intro h1
      let : DiscreteTopology (WithDiscreteTopology ℝ) := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder (WithDiscreteTopology ℝ), @OrderTopology (WithDiscreteTopology ℝ) _ o.toPreorder)
    have h247 : ∃ o : LinearOrder (WithDiscreteTopology ℝ), @OrderTopology (WithDiscreteTopology ℝ) _ o.toPreorder := propLogic2ONNXVYZFURY (DiscreteTopology (WithDiscreteTopology ℝ)) (∃ o : LinearOrder (WithDiscreteTopology ℝ), @OrderTopology (WithDiscreteTopology ℝ) _ o.toPreorder) factK3FZUPELK5WB h248
    exact h247
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factGZNJIG5LTERA : LocallyCompactSpace (WithDiscreteTopology ℝ) := by
  first
  | infer_instance
  |
    have h249 : (LocallyConnectedSpace (WithDiscreteTopology ℝ)) → (∃ o : LinearOrder (WithDiscreteTopology ℝ), @OrderTopology (WithDiscreteTopology ℝ) _ o.toPreorder) → (LocallyCompactSpace (WithDiscreteTopology ℝ)) := by
      clear * -
      let X : Type _ := WithDiscreteTopology ℝ
      intro h1 h2
      let : LocallyConnectedSpace (WithDiscreteTopology ℝ) := h1
      first
      | exact («conditional_rule.locally-connected-linearly-orderable-implies-locally-compact» (X := X) (h2 := h2) : LocallyCompactSpace (WithDiscreteTopology ℝ))
      | exact («conditional_rule.locally-connected-linearly-orderable-implies-locally-compact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : LocallyCompactSpace (WithDiscreteTopology ℝ))
    have h244 : LocallyCompactSpace (WithDiscreteTopology ℝ) := propLogicILAKSUV5ZV37 (∃ o : LinearOrder (WithDiscreteTopology ℝ), @OrderTopology (WithDiscreteTopology ℝ) _ o.toPreorder) (LocallyCompactSpace (WithDiscreteTopology ℝ)) (LocallyConnectedSpace (WithDiscreteTopology ℝ)) factSEYMLXPGPBN4 factJ5TMS2ICREQL h249
    exact h244
private theorem factJICOSVQH62AQ : LocallyCompactSpace (spDHHJ35JNC3IP) :=
  propLogicWZFWVUAVDWQS _ _ _ factGZNJIG5LTERA factUE36E6TTKEI2 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact6IFT2VW2AHKT : ¬(TopologyByExample.CoherentSpace (spDHHJ35JNC3IP)) :=
  propLogicEORSNBC7IGRK _ _ _ factQIVOUWLSPEUP («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factPWRQEJST5EFR : ¬(SequentialSpace (spDHHJ35JNC3IP)) :=
  propLogicEORSNBC7IGRK _ _ _ factL57FTUEJIG7I («conditional_rule.sum-sequential» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factAMGOASD764LR : ¬(FrechetUrysohnSpace (spDHHJ35JNC3IP)) :=
  propLogicEORSNBC7IGRK _ _ _ fact4CQQHNNNQVZH («conditional_rule.sum-frechet-urysohn» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factNWMKJBGBC4Z3 : ¬(FirstCountableTopology (spDHHJ35JNC3IP)) :=
  propLogicEORSNBC7IGRK _ _ _ factZU3Q6LKW7JMS («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factXADDRXLF4PEL : ExtremallyDisconnected (WithDiscreteTopology ℝ) :=
  propLogic2ONNXVYZFURY _ _ factK3FZUPELK5WB (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (WithDiscreteTopology ℝ)))
private theorem factISXZDUCPQPHH : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic2ONNXVYZFURY _ _ factK3FZUPELK5WB (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (WithDiscreteTopology ℝ)))
private theorem factYZ7D7U77WUOJ : T2Space (WithDiscreteTopology ℝ) :=
  propLogic2ONNXVYZFURY _ _ factISXZDUCPQPHH (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithDiscreteTopology ℝ)))
private theorem factUAMXKSPRCM6K : TopologyByExample.SequentiallyDiscreteSpace (WithDiscreteTopology ℝ) :=
  propLogicB6XQEAJICZUX _ _ _ factXADDRXLF4PEL factYZ7D7U77WUOJ (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (WithDiscreteTopology ℝ)))
private theorem factFWEYJW4CRWBS : TopologyByExample.SequentiallyDiscreteSpace (spDHHJ35JNC3IP) :=
  propLogicWZFWVUAVDWQS _ _ _ factUAMXKSPRCM6K factLGJZ64WWUPCK («conditional_rule.sum-sequentially-discrete» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact2RXONFEKXRGL : ¬(TopologyByExample.CountablyTightSpace (spDHHJ35JNC3IP)) :=
  propLogicEORSNBC7IGRK _ _ _ factON5SYXJG4UJH («conditional_rule.sum-countable-tightness» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factVHAUSWYPUWPE : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
private theorem factL2R2SRW6CPR6 : T2Space ℝ :=
  propLogic2ONNXVYZFURY _ _ factVHAUSWYPUWPE (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
private theorem factX7E4JT5B7UY7 : T1Space ℝ :=
  propLogicOVQ5B3QYRHE2 _ _ factL2R2SRW6CPR6 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
private theorem factZYUIJW5DLJU4 : T1Space (ℝ × ℝ) :=
  propLogic42THJ6MRAORO _ _ factX7E4JT5B7UY7 factX7E4JT5B7UY7 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℝ)) (Y := (ℝ)))
private theorem factXMVAKUC3VDEU : T1Space (sp7YPLHGQOQHDZ) :=
  propLogicWZFWVUAVDWQS _ _ _ factZYUIJW5DLJU4 factDLKAG24ENTED («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factZEKI4TJEXPCB : TopologyByExample.KCSpace ℝ :=
  propLogicOVQ5B3QYRHE2 _ _ factL2R2SRW6CPR6 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℝ)))
private theorem factXMLJ7TKINFV2 : TopologyByExample.UniqueSequentialLimitsSpace ℝ :=
  propLogic2ONNXVYZFURY _ _ factZEKI4TJEXPCB (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (ℝ)))
private theorem factKMJLFUCVGH3W : TopologyByExample.UniqueSequentialLimitsSpace (ℝ × ℝ) :=
  propLogic42THJ6MRAORO _ _ factXMLJ7TKINFV2 factXMLJ7TKINFV2 (fun _ _ ↦ «conditional_rule.product-unique-sequential-limits.forward» (X := (ℝ)) (Y := (ℝ)))
private theorem factIDQ6ZB7C2BJL : TopologyByExample.UniqueSequentialLimitsSpace (sp7YPLHGQOQHDZ) :=
  propLogicWZFWVUAVDWQS _ _ _ factKMJLFUCVGH3W fact3UA4PD7QY5GS («conditional_rule.sum-unique-sequential-limits» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factABWFUEJCR5VS : ¬(TopologyByExample.KCSpace (sp7YPLHGQOQHDZ)) :=
  propLogicEORSNBC7IGRK _ _ _ fact3ZMJO2IGG4YD («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factTHJH3FRPH7UL : ¬(TopologyByExample.KCSquare (sp7YPLHGQOQHDZ)) :=
  propLogicEORSNBC7IGRK _ _ _ factPWJPCA7KV5XN («conditional_rule.sum-kc-square» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact7NJTWRX46E37 : ¬(T2Space (sp7YPLHGQOQHDZ)) :=
  propLogicEORSNBC7IGRK _ _ _ factQWEXSLR27UNP («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factORBRTPO755C3 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionAS4LBJNNV7EO : Nonempty ℝ := by
  have h295 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h295
private theorem factWNG4EI44ISMV : ¬(CompactSpace (ℝ × ℝ)) :=
  have _h296 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h297 : Nonempty ℝ := conditionAS4LBJNNV7EO
  propLogicZ3UQKDYSAYKN _ _ factORBRTPO755C3 («conditional_rule.product-compact» (X := (ℝ)) (Y := (ℝ)))
private theorem factPAGJRRNRMWXP : ¬(CompactSpace (sp7YPLHGQOQHDZ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factWNG4EI44ISMV («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factAPS3T2DX26NJ : TopologyByExample.RealcompactSpace ℝ := inferInstance
private theorem factDGXUNJMN4EFA : ¬(TopologyByExample.PseudocompactSpace ℝ) :=
  propLogic7P4VMALEVM6E _ _ _ factAPS3T2DX26NJ factORBRTPO755C3 (fun _ _ ↦ «conditional_rule.realcompact-pseudocompact-implies-compact» (X := (ℝ)))
private theorem factTIV5CEZL3I3A : ¬(CountablyCompactSpace ℝ) :=
  propLogicHSOW4744KAQM _ _ factDGXUNJMN4EFA (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (ℝ)))
private theorem fact55C6O5O5UOHE : ¬(CountablyCompactSpace (ℝ × ℝ)) :=
  have _h306 : Nonempty ℝ := conditionAS4LBJNNV7EO
  propLogicAHLBXSEGHYIE _ _ factTIV5CEZL3I3A («conditional_rule.product-countably-compact-first-factor» (X := (ℝ)) (Y := (ℝ)))
private theorem factURUA3HNYOLHY : ¬(CountablyCompactSpace (sp7YPLHGQOQHDZ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ fact55C6O5O5UOHE («conditional_rule.sum-countably-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factUMYW2TNL3ISR : ¬(TopologyByExample.AnticompactSpace (sp7YPLHGQOQHDZ)) :=
  propLogicEORSNBC7IGRK _ _ _ factL6IAGEWTEG3R («conditional_rule.sum-anticompact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factNJHBFIV6BQT5 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
private theorem factMJN5IHBHX6WV : ∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder := TopologyByExample.PolishSpaces.realLine_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factBXMMXHS7ZHAG : FirstCountableTopology ℝ := by
  first
  | infer_instance
  |
    have h315 : (TopologyByExample.PathPreconnectedSpace ℝ) → (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (FirstCountableTopology ℝ) := by
      clear * -
      let X : Type _ := ℝ
      intro h1 h2
      let : TopologyByExample.PathPreconnectedSpace ℝ := h1
      first
      | exact («conditional_rule.path-connected-linearly-orderable-implies-first-countable» (X := X) (h2 := h2) : FirstCountableTopology ℝ)
      | exact («conditional_rule.path-connected-linearly-orderable-implies-first-countable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : FirstCountableTopology ℝ)
    have h314 : FirstCountableTopology ℝ := propLogicZ5QG5UVBVFQI (FirstCountableTopology ℝ) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) (TopologyByExample.PathPreconnectedSpace ℝ) factNJHBFIV6BQT5 factMJN5IHBHX6WV h315
    exact h314
private theorem factR2WCL74NM3XT : LocallyCompactSpace ℝ :=
  propLogicVXPYTCAQVOBL _ _ _ factVHAUSWYPUWPE factBXMMXHS7ZHAG (fun _ _ ↦ «conditional_rule.cw-complex-first-countable-implies-locally-compact» (X := (ℝ)))
private theorem factKNL3O56T6ZYZ : LocallyCompactSpace (ℝ × ℝ) :=
  propLogic42THJ6MRAORO _ _ factR2WCL74NM3XT factR2WCL74NM3XT (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℝ)) (Y := (ℝ)))
private theorem factEUP6TDRAMSBZ : LocallyCompactSpace TopologyByExample.CoWeakPPointDeletion := TopologyByExample.CoWeakPPointDeletion.locallyCompactSpace
private theorem factFMPPNILGFL4K : LocallyCompactSpace (sp7YPLHGQOQHDZ) :=
  propLogicWZFWVUAVDWQS _ _ _ factKNL3O56T6ZYZ factEUP6TDRAMSBZ («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factUYZNWAUJWACQ : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
private theorem factB4JGZY4LXYNG : CompletelyRegularSpace ℝ :=
  propLogic2ONNXVYZFURY _ _ factUYZNWAUJWACQ (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℝ)))
private theorem factD4LMTRH63KUP : RegularSpace ℝ :=
  propLogic2ONNXVYZFURY _ _ factB4JGZY4LXYNG (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℝ)))
private theorem fact2JX3W3UGST6O : RegularSpace (ℝ × ℝ) :=
  propLogic42THJ6MRAORO _ _ factD4LMTRH63KUP factD4LMTRH63KUP (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℝ)) (Y := (ℝ)))
private theorem fact6VLD7ODSNID2 : TopologyByExample.CoherentSpace (ℝ × ℝ) :=
  propLogicOVQ5B3QYRHE2 _ _ fact2JX3W3UGST6O (fun _ ↦ «conditional_rule.regular-implies-coherent» (X := (ℝ × ℝ)))
private theorem factQAD6WPMRB2PP : TopologyByExample.CoherentSpace (sp7YPLHGQOQHDZ) :=
  propLogicWZFWVUAVDWQS _ _ _ fact6VLD7ODSNID2 factEYZ5PDFZILLW («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact3MARY5CRG3LP : ¬(SequentialSpace (sp7YPLHGQOQHDZ)) :=
  propLogicEORSNBC7IGRK _ _ _ fact5ZWCRTQ3K75I («conditional_rule.sum-sequential» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factQQERMQWRBP7F : ¬(FrechetUrysohnSpace (sp7YPLHGQOQHDZ)) :=
  propLogicEORSNBC7IGRK _ _ _ factPB23P7AA4FMT («conditional_rule.sum-frechet-urysohn» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact4BBKP5N23GQD : ¬(FirstCountableTopology (sp7YPLHGQOQHDZ)) :=
  propLogicEORSNBC7IGRK _ _ _ factMSFFISWBFGSQ («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factHIY47BYKDU7T : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
private theorem factSLTATXNQZ2BO : ¬(TopologyByExample.TorontoSpace ℝ) := TopologyByExample.TargetSpaceClosures.not_toronto_real
private theorem factYQUULD2MIZOO : ¬(DiscreteTopology ℝ) :=
  propLogicHSOW4744KAQM _ _ factSLTATXNQZ2BO (fun _ ↦ «conditional_rule.discrete-implies-toronto» (X := (ℝ)))
private theorem factDQMQPY6ZDENH : ¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factHIY47BYKDU7T factYQUULD2MIZOO (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (ℝ)))
private theorem factS5H3A2KC76TZ : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × ℝ)) :=
  have _h342 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h343 : Nonempty ℝ := conditionAS4LBJNNV7EO
  propLogicZ3UQKDYSAYKN _ _ factDQMQPY6ZDENH («conditional_rule.product-totally-path-disconnected» (X := (ℝ)) (Y := (ℝ)))
private theorem factZDJFG2ITOUN5 : ¬(TopologyByExample.SequentiallyDiscreteSpace (ℝ × ℝ)) :=
  propLogicHSOW4744KAQM _ _ factS5H3A2KC76TZ (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (ℝ × ℝ)))
private theorem factVXFYEJWWVZNE : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp7YPLHGQOQHDZ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factZDJFG2ITOUN5 («conditional_rule.sum-sequentially-discrete» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factJBZCBXYMCM25 : ¬(TopologyByExample.CountablyTightSpace (sp7YPLHGQOQHDZ)) :=
  propLogicEORSNBC7IGRK _ _ _ factMGKDNQX3R2NN («conditional_rule.sum-countable-tightness» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factFTVD7R6Q5FU7 : T1Space (spCZUPRA3U3I7J) :=
  propLogicWZFWVUAVDWQS _ _ _ factKREAG4TBOH5B factDLKAG24ENTED («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact3K7J7T26GDSN : TopologyByExample.UniqueSequentialLimitsSpace (spCZUPRA3U3I7J) :=
  propLogicWZFWVUAVDWQS _ _ _ factCKNLUDNTSTYQ fact3UA4PD7QY5GS («conditional_rule.sum-unique-sequential-limits» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factJSCA6GB7WTT4 : ¬(TopologyByExample.KCSpace (spCZUPRA3U3I7J)) :=
  propLogicEORSNBC7IGRK _ _ _ fact3ZMJO2IGG4YD («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factEQIW5CRE6C55 : ¬(TopologyByExample.KCSquare (spCZUPRA3U3I7J)) :=
  propLogicEORSNBC7IGRK _ _ _ factPWJPCA7KV5XN («conditional_rule.sum-kc-square» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factBR6YVO64AS5F : ¬(T2Space (spCZUPRA3U3I7J)) :=
  propLogicEORSNBC7IGRK _ _ _ factQWEXSLR27UNP («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factQ7D4EXNHBXXC : ¬(CompactSpace (spCZUPRA3U3I7J)) :=
  propLogic6LDRQV7FJAA5 _ _ _ fact3HNWCMST3GC6 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factD577DEI332H2 : ¬(CountablyCompactSpace (spCZUPRA3U3I7J)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factKRPWKWZQDS42 («conditional_rule.sum-countably-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact364RPCLSRKHW : ¬(TopologyByExample.AnticompactSpace (spCZUPRA3U3I7J)) :=
  propLogicEORSNBC7IGRK _ _ _ factL6IAGEWTEG3R («conditional_rule.sum-anticompact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factEMR2QWJJPE2K : LocallyCompactSpace (spCZUPRA3U3I7J) :=
  propLogicWZFWVUAVDWQS _ _ _ factGZNJIG5LTERA factEUP6TDRAMSBZ («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact3T6EW3ZSVBJ5 : TopologyByExample.AdmitsTopologicalGroupStructure (WithDiscreteTopology ℝ) := TopologyByExample.HomeoGroups.discreteReals_admitsGroup
private theorem fact5JRRIQRLBMCV : CompletelyRegularSpace (WithDiscreteTopology ℝ) :=
  propLogic2ONNXVYZFURY _ _ fact3T6EW3ZSVBJ5 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (WithDiscreteTopology ℝ)))
private theorem factAGWHICHEV5OY : RegularSpace (WithDiscreteTopology ℝ) :=
  propLogic2ONNXVYZFURY _ _ fact5JRRIQRLBMCV (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithDiscreteTopology ℝ)))
private theorem factASMD7XREBQPT : TopologyByExample.CoherentSpace (WithDiscreteTopology ℝ) :=
  propLogicOVQ5B3QYRHE2 _ _ factAGWHICHEV5OY (fun _ ↦ «conditional_rule.regular-implies-coherent» (X := (WithDiscreteTopology ℝ)))
private theorem fact4JRYHAXHQ6T2 : TopologyByExample.CoherentSpace (spCZUPRA3U3I7J) :=
  propLogicWZFWVUAVDWQS _ _ _ factASMD7XREBQPT factEYZ5PDFZILLW («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factUIQG56UCWQ5M : ¬(SequentialSpace (spCZUPRA3U3I7J)) :=
  propLogicEORSNBC7IGRK _ _ _ fact5ZWCRTQ3K75I («conditional_rule.sum-sequential» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factU33424Q4RDCO : ¬(FrechetUrysohnSpace (spCZUPRA3U3I7J)) :=
  propLogicEORSNBC7IGRK _ _ _ factPB23P7AA4FMT («conditional_rule.sum-frechet-urysohn» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factLIGOLO7ZNGQ6 : ¬(FirstCountableTopology (spCZUPRA3U3I7J)) :=
  propLogicEORSNBC7IGRK _ _ _ factMSFFISWBFGSQ («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factAKFJW4SKR6VT : TopologyByExample.SequentiallyDiscreteSpace (spCZUPRA3U3I7J) :=
  propLogicWZFWVUAVDWQS _ _ _ factUAMXKSPRCM6K factO42ZVMWOG7OM («conditional_rule.sum-sequentially-discrete» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factOU6T6DYVGPI2 : ¬(TopologyByExample.CountablyTightSpace (spCZUPRA3U3I7J)) :=
  propLogicEORSNBC7IGRK _ _ _ factMGKDNQX3R2NN («conditional_rule.sum-countable-tightness» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factI3WSELDQ2GES : CountablyCompactSpace TopologyByExample.CoWeakPPointDeletion :=
  propLogic2ONNXVYZFURY _ _ factM7YDL52BGX7T (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factEYN4I7ULU56S : TotallyDisconnectedSpace TopologyByExample.CollapsedSpine.Compactification := TopologyByExample.MediumCluster8MainClosures.CollapsedSpine.totallyDisconnectedSpace
private theorem factOZEB4ZALXPJN : T1Space TopologyByExample.CollapsedSpine.Compactification :=
  propLogicOVQ5B3QYRHE2 _ _ factEYN4I7ULU56S (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factLDDDHBTA5CVN : T1Space (spNHORRD5HA4W3) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factKCYQ4WTUEYT4 factOZEB4ZALXPJN («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factYQ7EF2LPRHJW : TopologyByExample.KCSpace TopologyByExample.CollapsedSpine.Compactification := TopologyByExample.CollapsedSpine.kcSpace
private theorem factPKGZP4EKUJ3T : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CollapsedSpine.Compactification :=
  propLogic2ONNXVYZFURY _ _ factYQ7EF2LPRHJW (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factPE4KQ5QHVYK4 : TopologyByExample.UniqueSequentialLimitsSpace (spNHORRD5HA4W3) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factAEYMOCXPFME2 factPKGZP4EKUJ3T («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factJTIPDM26HM5X : TopologyByExample.KCSpace (spNHORRD5HA4W3) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factVK3MIINR3FXC factYQ7EF2LPRHJW («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factPNMJGFQZ3ZAH : CompactSpace TopologyByExample.CollapsedSpine.Compactification := TopologyByExample.CollapsedSpine.compactSpace
private theorem factWBR4XTR3WA5S : ¬(T2Space TopologyByExample.CollapsedSpine.Compactification) := TopologyByExample.CollapsedSpine.not_t2Space
private theorem factVTASVUE6QBZL : ¬(TopologyByExample.KCSquare TopologyByExample.CollapsedSpine.Compactification) :=
  propLogicZZGHTQPGM6GV _ _ _ factPNMJGFQZ3ZAH factWBR4XTR3WA5S (fun _ _ ↦ «conditional_rule.compact-kc-square-implies-t2» (X := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factLMHGWQSTLEPZ : ¬(TopologyByExample.KCSquare (spNHORRD5HA4W3)) :=
  propLogicEORSNBC7IGRK _ _ _ factVTASVUE6QBZL («conditional_rule.sum-kc-square» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factECW6W4HFA52C : ¬(T2Space (spNHORRD5HA4W3)) :=
  propLogicEORSNBC7IGRK _ _ _ factWBR4XTR3WA5S («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factOJT7WWQ42PRP : ¬(CompactSpace (spNHORRD5HA4W3)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factB3NRUSPI5VWI («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factTPKHIR4N5Z3Q : ¬(CountablyCompactSpace (spNHORRD5HA4W3)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factOWQSMVHRJSY4 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact7FW2KZBICWVF : ¬(TopologyByExample.AnticompactSpace TopologyByExample.CollapsedSpine.Compactification) :=
  propLogicNDFIW4KYMVYV _ _ _ factOZEB4ZALXPJN factVTASVUE6QBZL (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-square» (X := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factHV6SZ7YOBRTE : ¬(TopologyByExample.AnticompactSpace (spNHORRD5HA4W3)) :=
  propLogicEORSNBC7IGRK _ _ _ fact7FW2KZBICWVF («conditional_rule.sum-anticompact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact2ENJHCVOFW76 : TopologyByExample.WellFilteredSpace TopologyByExample.CollapsedSpine.Compactification :=
  propLogic2ONNXVYZFURY _ _ factYQ7EF2LPRHJW (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factD2ODU3XFKLRT : TopologyByExample.CoherentSpace TopologyByExample.CollapsedSpine.Compactification :=
  propLogicOVQ5B3QYRHE2 _ _ factYQ7EF2LPRHJW (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact7NVWATPJONUF : ¬(LocallyCompactSpace TopologyByExample.CollapsedSpine.Compactification) :=
  propLogic6HZANLTP7APJ _ _ _ _ _ factOZEB4ZALXPJN fact2ENJHCVOFW76 factD2ODU3XFKLRT factWBR4XTR3WA5S (fun _ _ _ _ ↦ «conditional_rule.t1-well-filtered-coherent-locally-compact-implies-t2» (X := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factYA3MBV44NA5Y : ¬(LocallyCompactSpace (spNHORRD5HA4W3)) :=
  propLogicEORSNBC7IGRK _ _ _ fact7NVWATPJONUF («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factDWZRPUQT2X5K : TopologyByExample.CoherentSpace (spNHORRD5HA4W3) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factVHXH2DADU2UA factD2ODU3XFKLRT («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factT6YRUZXJGXQE : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CollapsedSpine.Compactification) := TopologyByExample.CollapsedSpine.not_countablyTightSpace
private theorem factXKB2XUS6IGI6 : ¬(SequentialSpace TopologyByExample.CollapsedSpine.Compactification) :=
  propLogicBTI3WTX5LYSO _ _ factT6YRUZXJGXQE (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factIIR7A46YQJDO : ¬(SequentialSpace (spNHORRD5HA4W3)) :=
  propLogicEORSNBC7IGRK _ _ _ factXKB2XUS6IGI6 («conditional_rule.sum-sequential» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factAFF5CTJPGJEA : ¬(FrechetUrysohnSpace TopologyByExample.CollapsedSpine.Compactification) :=
  propLogicHSOW4744KAQM _ _ factXKB2XUS6IGI6 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factTT65SRRQ6IEH : ¬(FrechetUrysohnSpace (spNHORRD5HA4W3)) :=
  propLogicEORSNBC7IGRK _ _ _ factAFF5CTJPGJEA («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact7D67PBWMZ47Q : ¬(FirstCountableTopology TopologyByExample.CollapsedSpine.Compactification) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factPKGZP4EKUJ3T factWBR4XTR3WA5S (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factEGYCIP4D3RDL : ¬(FirstCountableTopology (spNHORRD5HA4W3)) :=
  propLogicEORSNBC7IGRK _ _ _ fact7D67PBWMZ47Q («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factM5UFPETHNGH5 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CollapsedSpine.Compactification := TopologyByExample.CollapsedSpine.sequentiallyDiscreteSpace
private theorem factSFKHYRPZD7XF : TopologyByExample.SequentiallyDiscreteSpace (spNHORRD5HA4W3) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factTTBLEUH3HN7G factM5UFPETHNGH5 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factIMFQNTC5VBSC : ¬(TopologyByExample.CountablyTightSpace (spNHORRD5HA4W3)) :=
  propLogicEORSNBC7IGRK _ _ _ factT6YRUZXJGXQE («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factNJVATIHYWGES : CountablyCompactSpace TopologyByExample.CollapsedSpine.Compactification :=
  propLogic2ONNXVYZFURY _ _ factPNMJGFQZ3ZAH (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact6WFP6ZHSXVMT : T1Space (spDMBWIGR5GAZS) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factKCYQ4WTUEYT4 Shared01.factGHJ35AVB2T26 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact37LEPCITZEEE : TopologyByExample.UniqueSequentialLimitsSpace (spDMBWIGR5GAZS) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factAEYMOCXPFME2 Shared01.factPIQO4636ZW4P («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem factRGAAD3L2VWAI : TopologyByExample.KCSpace (spDMBWIGR5GAZS) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factVK3MIINR3FXC Shared01.factNL3GGITARWCD («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem factIPU5MTBZ2ZKA : TopologyByExample.KCSquare (spDMBWIGR5GAZS) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factH62Z5X4K22PA Shared01.factUZUPQGS4L77P («conditional_rule.sum-kc-square» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact5ELJ47DZSH2K : ¬(T2Space (spDMBWIGR5GAZS)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factAUNEO7H5X6DT («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem factAJ3JYHHBKVGN : ¬(CompactSpace (spDMBWIGR5GAZS)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factDIJYPGFYCIOQ («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem factIJROPUYUSM6C : ¬(CountablyCompactSpace (spDMBWIGR5GAZS)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factOWQSMVHRJSY4 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem factAHR3JCWNGBMC : TopologyByExample.AnticompactSpace TopologyByExample.MisraE0 :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factPFYMA7LE35VW Shared01.factKCYQ4WTUEYT4 (fun _ _ ↦ «conditional_rule.p-space-t1-implies-anticompact» (X := (TopologyByExample.MisraE0)))
private theorem factY65BHQUTFQR5 : TopologyByExample.AnticompactSpace (spDMBWIGR5GAZS) :=
  propLogicWZFWVUAVDWQS _ _ _ factAHR3JCWNGBMC Shared01.factBXZOLCVQPEGA («conditional_rule.sum-anticompact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem factDU2X2ERF5TTS : ¬(LocallyCompactSpace (spDMBWIGR5GAZS)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factFFLK5HHDBS4O («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem factRIB2VKCO55LJ : TopologyByExample.CoherentSpace (spDMBWIGR5GAZS) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factVHXH2DADU2UA Shared01.factRSZ3PSVCYPRG («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem factGXS6KYAHVB3S : ¬(SequentialSpace (spDMBWIGR5GAZS)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factE47HW5CI64XI («conditional_rule.sum-sequential» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact2LBVPIYYML2X : ¬(FrechetUrysohnSpace (spDMBWIGR5GAZS)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact27EM4EJ52ASY («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem factPUOIXUOPYD4H : ¬(FirstCountableTopology (spDMBWIGR5GAZS)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factP526IPBTSXMQ («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem factZFBKIDRBHGF7 : TopologyByExample.SequentiallyDiscreteSpace (spDMBWIGR5GAZS) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factTTBLEUH3HN7G Shared01.factNCJO5O2CU4US («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem factEUV5XFTCX27J : ¬(TopologyByExample.CountablyTightSpace (spDMBWIGR5GAZS)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factEXZYSPJ6T2TG («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem factJTMP4GTS5YNF : T1Space (sp7EF4QGBWQNDY) :=
  propLogicWZFWVUAVDWQS _ _ _ factKREAG4TBOH5B Shared01.factX2WFOQR5ELSD («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem factHBUCZQXSK5E5 : TopologyByExample.UniqueSequentialLimitsSpace (sp7EF4QGBWQNDY) :=
  propLogicWZFWVUAVDWQS _ _ _ factCKNLUDNTSTYQ Shared01.factPZ7GMFCQFJTM («conditional_rule.sum-unique-sequential-limits» (X := (WithDiscreteTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem factOEI6JFWJWKJX : TopologyByExample.KCSpace (sp7EF4QGBWQNDY) :=
  propLogicWZFWVUAVDWQS _ _ _ factFFDUYEPF7QTO Shared01.fact57GCC743HJQ2 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem factWJPOFKAQW6ZU : TopologyByExample.KCSquare (WithDiscreteTopology ℝ) :=
  propLogicOVQ5B3QYRHE2 _ _ factYZ7D7U77WUOJ (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (WithDiscreteTopology ℝ)))
private theorem factB74HYDVXKJVL : TopologyByExample.KCSquare (sp7EF4QGBWQNDY) :=
  propLogicWZFWVUAVDWQS _ _ _ factWJPOFKAQW6ZU Shared01.fact2BH6GXJHCAF3 («conditional_rule.sum-kc-square» (X := (WithDiscreteTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem factJ26YL3VTHYAV : T2Space (sp7EF4QGBWQNDY) :=
  propLogicWZFWVUAVDWQS _ _ _ factYZ7D7U77WUOJ Shared01.factTDGYNQBOV3Q7 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem factKCG5HOBRRBRR : ¬(CompactSpace (sp7EF4QGBWQNDY)) :=
  propLogic6LDRQV7FJAA5 _ _ _ fact3HNWCMST3GC6 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem factCBPROLBRTOCJ : ¬(CountablyCompactSpace (sp7EF4QGBWQNDY)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factKRPWKWZQDS42 («conditional_rule.sum-countably-compact» (X := (WithDiscreteTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem factMA6X7BADBBMY : ¬(TopologyByExample.AnticompactSpace (sp7EF4QGBWQNDY)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factCPQ72SXFAZY2 («conditional_rule.sum-anticompact» (X := (WithDiscreteTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem factHVXNZNYSRSW3 : LocallyCompactSpace (sp7EF4QGBWQNDY) :=
  propLogicWZFWVUAVDWQS _ _ _ factGZNJIG5LTERA Shared01.factK2OB2TUCKQN7 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem factZTIC2J6RQ2V5 : TopologyByExample.CoherentSpace (sp7EF4QGBWQNDY) :=
  propLogicWZFWVUAVDWQS _ _ _ factASMD7XREBQPT Shared01.fact625UULXUUVFE («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact5GTVQ5MY77BO : ¬(SequentialSpace (sp7EF4QGBWQNDY)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factWFVOYKMJBGJ4 («conditional_rule.sum-sequential» (X := (WithDiscreteTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem factLAMXLVB2P45J : ¬(FrechetUrysohnSpace (sp7EF4QGBWQNDY)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact3M5UMUXYE27A («conditional_rule.sum-frechet-urysohn» (X := (WithDiscreteTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem factPLSMQZZ7RB5C : ¬(FirstCountableTopology (sp7EF4QGBWQNDY)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factHIL5WOU5KOZK («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem factVNDVDSTTC575 : TopologyByExample.SequentiallyDiscreteSpace (sp7EF4QGBWQNDY) :=
  propLogicWZFWVUAVDWQS _ _ _ factUAMXKSPRCM6K Shared01.fact5TZXO4HW4DPB («conditional_rule.sum-sequentially-discrete» (X := (WithDiscreteTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem factGZG5TBGORS2N : ¬(TopologyByExample.CountablyTightSpace (sp7EF4QGBWQNDY)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factWGMODQAWHN36 («conditional_rule.sum-countable-tightness» (X := (WithDiscreteTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem factEE4XTPGQHVGX : TopologyByExample.PSpace (WithDiscreteTopology ℝ) :=
  propLogic2ONNXVYZFURY _ _ factK3FZUPELK5WB (fun _ ↦ «conditional_rule.discrete-implies-p-space» (X := (WithDiscreteTopology ℝ)))
private theorem factKY7ANXZKGKXX : TopologyByExample.AnticompactSpace (WithDiscreteTopology ℝ) :=
  propLogicNA4FZDH3CX7X _ _ _ factEE4XTPGQHVGX factKREAG4TBOH5B (fun _ _ ↦ «conditional_rule.p-space-t1-implies-anticompact» (X := (WithDiscreteTopology ℝ)))
private theorem fact5ELGO7R2EW5K : TopologyByExample.CWComplexSpace (WithDiscreteTopology ℝ) :=
  propLogicOVQ5B3QYRHE2 _ _ factK3FZUPELK5WB (fun _ ↦ «conditional_rule.discrete-implies-cw-complex» (X := (WithDiscreteTopology ℝ)))
private theorem factDIOKLRLTZZ7P : SequentialSpace (WithDiscreteTopology ℝ) :=
  propLogic2ONNXVYZFURY _ _ fact5ELGO7R2EW5K (fun _ ↦ «conditional_rule.cw-complex-implies-sequential» (X := (WithDiscreteTopology ℝ)))
private theorem factS2K2TY4DIAW6 : FirstCountableTopology (WithDiscreteTopology ℝ) :=
  propLogicOVQ5B3QYRHE2 _ _ factISXZDUCPQPHH (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (WithDiscreteTopology ℝ)))
private theorem factJNGYNIPUQOT3 : FrechetUrysohnSpace (WithDiscreteTopology ℝ) :=
  propLogic2ONNXVYZFURY _ _ factS2K2TY4DIAW6 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (WithDiscreteTopology ℝ)))
private theorem factZ4BGULH7BN67 : TopologyByExample.CountablyTightSpace (WithDiscreteTopology ℝ) :=
  propLogicOVQ5B3QYRHE2 _ _ factDIOKLRLTZZ7P (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (WithDiscreteTopology ℝ)))
-- 000000001000000: sum(odd-even, double-ultrafilter)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness10 : (¬(T1Space ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.KCSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.KCSquare ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(T2Space ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(CompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(CountablyCompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (LocallyCompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (¬(TopologyByExample.CoherentSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(SequentialSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(FrechetUrysohnSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(FirstCountableTopology ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) := ⟨fact3LJ3RSHI72HO, fact6WVII55ZQAYB, factMIYXW2MME5BR, factAGIB65KDDBYY, factJ7WIUOQZBPUB, factJ3PQ2FPA7YVL, factKZA5RBUWNJ73, fact5AYNV7A6ORP2, factQU2B3WR34X7K, factDGAHCA4VPQNC, factB5HONIVP4M3X, fact7FLF6XJ4H7CR, factKEONBABSBG66, factHKSMAL2WCZNO, factQ2MPUJWVX73E⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises10 : Core.studyRow ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.DoubleUltrafilter.Space)) = (fun i ↦ (256 : Nat).testBit i.val) :=
  Core.mk_realises 256 (dec_false fact3LJ3RSHI72HO) (dec_false fact6WVII55ZQAYB) (dec_false factMIYXW2MME5BR) (dec_false factAGIB65KDDBYY) (dec_false factJ7WIUOQZBPUB) (dec_false factJ3PQ2FPA7YVL) (dec_false factKZA5RBUWNJ73) (dec_false fact5AYNV7A6ORP2) (dec_true factQU2B3WR34X7K) (dec_false factDGAHCA4VPQNC) (dec_false factB5HONIVP4M3X) (dec_false fact7FLF6XJ4H7CR) (dec_false factKEONBABSBG66) (dec_false factHKSMAL2WCZNO) (dec_false factQ2MPUJWVX73E)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow10 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (256 : Nat).testBit i.val) := by
  first
  | exact ⟨((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.DoubleUltrafilter.Space)), inferInstance, realises10⟩
  | let smallEquiv := (equivShrink.{0} ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.DoubleUltrafilter.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.DoubleUltrafilter.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 256 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact3LJ3RSHI72HO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact6WVII55ZQAYB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factMIYXW2MME5BR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factAGIB65KDDBYY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factJ7WIUOQZBPUB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factJ3PQ2FPA7YVL)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr factKZA5RBUWNJ73)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact5AYNV7A6ORP2)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr factQU2B3WR34X7K)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr factDGAHCA4VPQNC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factB5HONIVP4M3X)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact7FLF6XJ4H7CR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factKEONBABSBG66)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factHKSMAL2WCZNO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr factQ2MPUJWVX73E))
-- 000001100111101: rationals-open-extension
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness54 : (¬(T1Space (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.KCSquare (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ℚ))) ∧ (CompactSpace (TopologyByExample.OpenExtension ℚ)) ∧ (CountablyCompactSpace (TopologyByExample.OpenExtension ℚ)) ∧ (¬(TopologyByExample.AnticompactSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ℚ)) ∧ (SequentialSpace (TopologyByExample.OpenExtension ℚ)) ∧ (FrechetUrysohnSpace (TopologyByExample.OpenExtension ℚ)) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ℚ)) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.OpenExtension ℚ)) := ⟨Shared01.factKYXBGPYB3NBG, Shared01.factTZPFJCIMJONY, Shared01.fact7X3UKPWBN5RN, Shared01.factRH2KT6O5PERX, Shared01.factGYVFI67YXR6J, Shared01.fact3AKF6VV4SQW2, Shared01.factLJCHQ4WH2O5D, fact35E4VJ4NVKY2, Shared01.factZXTDE25HGRB7, Shared01.factBZHZXLG5ONO6, Shared01.factT54QNG6F2YCT, factEQBZZMULVG7M, factNMPTWF53JF3B, factABFYN5AZQCH7, Shared01.factUL7J5MHL2LYJ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises54 : Core.studyRow (TopologyByExample.OpenExtension ℚ) = (fun i ↦ (24160 : Nat).testBit i.val) :=
  Core.mk_realises 24160 (dec_false Shared01.factKYXBGPYB3NBG) (dec_false Shared01.factTZPFJCIMJONY) (dec_false Shared01.fact7X3UKPWBN5RN) (dec_false Shared01.factRH2KT6O5PERX) (dec_false Shared01.factGYVFI67YXR6J) (dec_true Shared01.fact3AKF6VV4SQW2) (dec_true Shared01.factLJCHQ4WH2O5D) (dec_false fact35E4VJ4NVKY2) (dec_false Shared01.factZXTDE25HGRB7) (dec_true Shared01.factBZHZXLG5ONO6) (dec_true Shared01.factT54QNG6F2YCT) (dec_true factEQBZZMULVG7M) (dec_true factNMPTWF53JF3B) (dec_false factABFYN5AZQCH7) (dec_true Shared01.factUL7J5MHL2LYJ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow54 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (24160 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.OpenExtension ℚ), inferInstance, realises54⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.OpenExtension ℚ)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.OpenExtension ℚ), inferInstance, ?_⟩
    exact Core.mk_realises 24160 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr Shared01.factKYXBGPYB3NBG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr Shared01.factTZPFJCIMJONY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact7X3UKPWBN5RN)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr Shared01.factRH2KT6O5PERX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr Shared01.factGYVFI67YXR6J)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared01.fact3AKF6VV4SQW2)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared01.factLJCHQ4WH2O5D)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact35E4VJ4NVKY2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr Shared01.factZXTDE25HGRB7)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared01.factBZHZXLG5ONO6)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr Shared01.factT54QNG6F2YCT)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr factEQBZZMULVG7M)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr factNMPTWF53JF3B)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factABFYN5AZQCH7)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared01.factUL7J5MHL2LYJ))
-- 110000000000000: sum(cross-fan, double-ultrafilter)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness126 : (T1Space ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(T2Space ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(CompactSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) := ⟨factOKVCPTR6TKF5, factHMVYY2XANRMY, factOK22POVIO52P, fact4LB2YQMZSU3Z, factZZOIQMF6ETQK, factQKSBK6RXIQYC, fact6YLEFGA3SXI5, factIZ676U6N6SRC, factUFJJE6INS5GB, factD3YGVKUMN7VM, factABKHKN64ATNY, factVLPWDAH3Y64U, fact6VEBK2N6LY7C, fact5NVTOEUKKDUS, factHK6BNICQTMIR⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises126 : Core.studyRow ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space)) = (fun i ↦ (3 : Nat).testBit i.val) :=
  Core.mk_realises 3 (dec_true factOKVCPTR6TKF5) (dec_true factHMVYY2XANRMY) (dec_false factOK22POVIO52P) (dec_false fact4LB2YQMZSU3Z) (dec_false factZZOIQMF6ETQK) (dec_false factQKSBK6RXIQYC) (dec_false fact6YLEFGA3SXI5) (dec_false factIZ676U6N6SRC) (dec_false factUFJJE6INS5GB) (dec_false factD3YGVKUMN7VM) (dec_false factABKHKN64ATNY) (dec_false factVLPWDAH3Y64U) (dec_false fact6VEBK2N6LY7C) (dec_false fact5NVTOEUKKDUS) (dec_false factHK6BNICQTMIR)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow126 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (3 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space)), inferInstance, realises126⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 3 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factOKVCPTR6TKF5)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr factHMVYY2XANRMY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factOK22POVIO52P)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact4LB2YQMZSU3Z)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factZZOIQMF6ETQK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factQKSBK6RXIQYC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact6YLEFGA3SXI5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factIZ676U6N6SRC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factUFJJE6INS5GB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr factD3YGVKUMN7VM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factABKHKN64ATNY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factVLPWDAH3Y64U)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact6VEBK2N6LY7C)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact5NVTOEUKKDUS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr factHK6BNICQTMIR))
-- 110000000000010: sum(misra-e0, double-ultrafilter)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness128 : (T1Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) := ⟨factSAR3XKZ2RP3U, factBWQIL7W3VB6H, factUDVGQHR53ZXH, factMVDOLNVM4PWW, factUCPYLOWQ6XRT, fact7CQNJSZJ5M6F, fact5WBFSB27GYPS, fact2TGBVF3VM7LZ, factJWU4TFK7YMDX, factW263TGKLWV3A, factF6UHGBUP4A57, fact37LKXFYA6MZP, factC6CGBYMBARR6, factC2J6K5XRANCZ, factJSJO5IF4LCWT⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises128 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleUltrafilter.Space)) = (fun i ↦ (8195 : Nat).testBit i.val) :=
  Core.mk_realises 8195 (dec_true factSAR3XKZ2RP3U) (dec_true factBWQIL7W3VB6H) (dec_false factUDVGQHR53ZXH) (dec_false factMVDOLNVM4PWW) (dec_false factUCPYLOWQ6XRT) (dec_false fact7CQNJSZJ5M6F) (dec_false fact5WBFSB27GYPS) (dec_false fact2TGBVF3VM7LZ) (dec_false factJWU4TFK7YMDX) (dec_false factW263TGKLWV3A) (dec_false factF6UHGBUP4A57) (dec_false fact37LKXFYA6MZP) (dec_false factC6CGBYMBARR6) (dec_true factC2J6K5XRANCZ) (dec_false factJSJO5IF4LCWT)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow128 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (8195 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleUltrafilter.Space)), inferInstance, realises128⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleUltrafilter.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleUltrafilter.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 8195 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factSAR3XKZ2RP3U)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr factBWQIL7W3VB6H)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factUDVGQHR53ZXH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factMVDOLNVM4PWW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factUCPYLOWQ6XRT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact7CQNJSZJ5M6F)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact5WBFSB27GYPS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact2TGBVF3VM7LZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factJWU4TFK7YMDX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr factW263TGKLWV3A)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factF6UHGBUP4A57)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact37LKXFYA6MZP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factC6CGBYMBARR6)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr factC2J6K5XRANCZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr factJSJO5IF4LCWT))
-- 110000000100000: sum(cross-fan, co-weak-p-point-deletion)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness129 : (T1Space ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(T2Space ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(CompactSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (¬(SequentialSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) := ⟨fact4THZ3EGHIGAX, factTVLJDH7QG5TE, factOVRTCYLNCIMH, factZOMW6TR4PYE4, fact3IPD76QL4RBQ, factYHP6VQGJM2T7, factZAZPQ2JZMLVN, factVYNYRGF62ZSV, factJXH4AJKY7ICC, factXHMCEZ3DTX4B, factVBVZHQC66U5C, factNKNQYXGMYAEC, factLJFUFPLYET4A, factYPTJD2EDUL7G, factE44ZRJ5HAGNN⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises129 : Core.studyRow ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoWeakPPointDeletion)) = (fun i ↦ (515 : Nat).testBit i.val) :=
  Core.mk_realises 515 (dec_true fact4THZ3EGHIGAX) (dec_true factTVLJDH7QG5TE) (dec_false factOVRTCYLNCIMH) (dec_false factZOMW6TR4PYE4) (dec_false fact3IPD76QL4RBQ) (dec_false factYHP6VQGJM2T7) (dec_false factZAZPQ2JZMLVN) (dec_false factVYNYRGF62ZSV) (dec_false factJXH4AJKY7ICC) (dec_true factXHMCEZ3DTX4B) (dec_false factVBVZHQC66U5C) (dec_false factNKNQYXGMYAEC) (dec_false factLJFUFPLYET4A) (dec_false factYPTJD2EDUL7G) (dec_false factE44ZRJ5HAGNN)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow129 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (515 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoWeakPPointDeletion)), inferInstance, realises129⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoWeakPPointDeletion))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoWeakPPointDeletion)), inferInstance, ?_⟩
    exact Core.mk_realises 515 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact4THZ3EGHIGAX)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr factTVLJDH7QG5TE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factOVRTCYLNCIMH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factZOMW6TR4PYE4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact3IPD76QL4RBQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factYHP6VQGJM2T7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr factZAZPQ2JZMLVN)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factVYNYRGF62ZSV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factJXH4AJKY7ICC)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factXHMCEZ3DTX4B)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factVBVZHQC66U5C)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factNKNQYXGMYAEC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factLJFUFPLYET4A)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factYPTJD2EDUL7G)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr factE44ZRJ5HAGNN))
-- 110000000100010: sum(misra-e0, co-weak-p-point-deletion)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness131 : (T1Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (¬(SequentialSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) := ⟨fact2R74YDX3MM4T, fact7BMBV7RBN2GI, factEVF2D73RAFFX, factLPPN7D3UN66W, factLMHLRZD55C4L, factOYOCMYTQOYWH, factKCUUM2RE4FGX, factGVAWCKZ6LDYD, factAMUHP4ZHGCMH, fact2IIDUTMUNBFH, factGC33YMRQH7TX, factMZ7PS72H5GYR, fact2OCPKNJPMSRU, factXXXBY4YBH2XM, factBUQZQQWPMC6P⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises131 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CoWeakPPointDeletion)) = (fun i ↦ (8707 : Nat).testBit i.val) :=
  Core.mk_realises 8707 (dec_true fact2R74YDX3MM4T) (dec_true fact7BMBV7RBN2GI) (dec_false factEVF2D73RAFFX) (dec_false factLPPN7D3UN66W) (dec_false factLMHLRZD55C4L) (dec_false factOYOCMYTQOYWH) (dec_false factKCUUM2RE4FGX) (dec_false factGVAWCKZ6LDYD) (dec_false factAMUHP4ZHGCMH) (dec_true fact2IIDUTMUNBFH) (dec_false factGC33YMRQH7TX) (dec_false factMZ7PS72H5GYR) (dec_false fact2OCPKNJPMSRU) (dec_true factXXXBY4YBH2XM) (dec_false factBUQZQQWPMC6P)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow131 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (8707 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CoWeakPPointDeletion)), inferInstance, realises131⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CoWeakPPointDeletion))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CoWeakPPointDeletion)), inferInstance, ?_⟩
    exact Core.mk_realises 8707 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact2R74YDX3MM4T)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact7BMBV7RBN2GI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factEVF2D73RAFFX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factLPPN7D3UN66W)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factLMHLRZD55C4L)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factOYOCMYTQOYWH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr factKCUUM2RE4FGX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factGVAWCKZ6LDYD)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factAMUHP4ZHGCMH)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact2IIDUTMUNBFH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factGC33YMRQH7TX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factMZ7PS72H5GYR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact2OCPKNJPMSRU)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr factXXXBY4YBH2XM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr factBUQZQQWPMC6P))
-- 110000001000010: sum(discrete-reals, double-ultrafilter)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness133 : (T1Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.KCSquare ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(CountablyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.AnticompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (¬(TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(SequentialSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(FrechetUrysohnSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (TopologyByExample.SequentiallyDiscreteSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (¬(TopologyByExample.CountablyTightSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) := ⟨factN62LFHHCA6OZ, factCLUTIUELHZFY, factVVM36QG5LYYM, factWRRGVTW3GRPQ, fact6WXRHYPFUXIJ, factNK6LW2NAFI26, factXV5UG3JULTYC, fact4XRDMRNCDBXI, factJICOSVQH62AQ, fact6IFT2VW2AHKT, factPWRQEJST5EFR, factAMGOASD764LR, factNWMKJBGBC4Z3, factFWEYJW4CRWBS, fact2RXONFEKXRGL⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises133 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)) = (fun i ↦ (8451 : Nat).testBit i.val) :=
  Core.mk_realises 8451 (dec_true factN62LFHHCA6OZ) (dec_true factCLUTIUELHZFY) (dec_false factVVM36QG5LYYM) (dec_false factWRRGVTW3GRPQ) (dec_false fact6WXRHYPFUXIJ) (dec_false factNK6LW2NAFI26) (dec_false factXV5UG3JULTYC) (dec_false fact4XRDMRNCDBXI) (dec_true factJICOSVQH62AQ) (dec_false fact6IFT2VW2AHKT) (dec_false factPWRQEJST5EFR) (dec_false factAMGOASD764LR) (dec_false factNWMKJBGBC4Z3) (dec_true factFWEYJW4CRWBS) (dec_false fact2RXONFEKXRGL)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow133 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (8451 : Nat).testBit i.val) := by
  first
  | exact ⟨((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)), inferInstance, realises133⟩
  | let smallEquiv := (equivShrink.{0} ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 8451 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factN62LFHHCA6OZ)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr factCLUTIUELHZFY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factVVM36QG5LYYM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factWRRGVTW3GRPQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact6WXRHYPFUXIJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factNK6LW2NAFI26)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr factXV5UG3JULTYC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact4XRDMRNCDBXI)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr factJICOSVQH62AQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact6IFT2VW2AHKT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factPWRQEJST5EFR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factAMGOASD764LR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factNWMKJBGBC4Z3)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr factFWEYJW4CRWBS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact2RXONFEKXRGL))
-- 110000001100000: sum(plane, co-weak-p-point-deletion)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness134 : (T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(TopologyByExample.KCSquare ((ℝ × ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(CountablyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (¬(SequentialSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(FrechetUrysohnSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) := ⟨factXMVAKUC3VDEU, factIDQ6ZB7C2BJL, factABWFUEJCR5VS, factTHJH3FRPH7UL, fact7NJTWRX46E37, factPAGJRRNRMWXP, factURUA3HNYOLHY, factUMYW2TNL3ISR, factFMPPNILGFL4K, factQAD6WPMRB2PP, fact3MARY5CRG3LP, factQQERMQWRBP7F, fact4BBKP5N23GQD, factVXFYEJWWVZNE, factJBZCBXYMCM25⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises134 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)) = (fun i ↦ (771 : Nat).testBit i.val) :=
  Core.mk_realises 771 (dec_true factXMVAKUC3VDEU) (dec_true factIDQ6ZB7C2BJL) (dec_false factABWFUEJCR5VS) (dec_false factTHJH3FRPH7UL) (dec_false fact7NJTWRX46E37) (dec_false factPAGJRRNRMWXP) (dec_false factURUA3HNYOLHY) (dec_false factUMYW2TNL3ISR) (dec_true factFMPPNILGFL4K) (dec_true factQAD6WPMRB2PP) (dec_false fact3MARY5CRG3LP) (dec_false factQQERMQWRBP7F) (dec_false fact4BBKP5N23GQD) (dec_false factVXFYEJWWVZNE) (dec_false factJBZCBXYMCM25)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow134 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (771 : Nat).testBit i.val) := by
  first
  | exact ⟨((ℝ × ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)), inferInstance, realises134⟩
  | let smallEquiv := (equivShrink.{0} ((ℝ × ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((ℝ × ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)), inferInstance, ?_⟩
    exact Core.mk_realises 771 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factXMVAKUC3VDEU)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr factIDQ6ZB7C2BJL)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factABWFUEJCR5VS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factTHJH3FRPH7UL)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact7NJTWRX46E37)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factPAGJRRNRMWXP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr factURUA3HNYOLHY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factUMYW2TNL3ISR)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr factFMPPNILGFL4K)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factQAD6WPMRB2PP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact3MARY5CRG3LP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factQQERMQWRBP7F)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact4BBKP5N23GQD)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factVXFYEJWWVZNE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr factJBZCBXYMCM25))
-- 110000001100010: sum(discrete-reals, co-weak-p-point-deletion)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness135 : (T1Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(TopologyByExample.KCSquare ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(CountablyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(TopologyByExample.AnticompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (¬(SequentialSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(FrechetUrysohnSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (TopologyByExample.SequentiallyDiscreteSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (¬(TopologyByExample.CountablyTightSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) := ⟨factFTVD7R6Q5FU7, fact3K7J7T26GDSN, factJSCA6GB7WTT4, factEQIW5CRE6C55, factBR6YVO64AS5F, factQ7D4EXNHBXXC, factD577DEI332H2, fact364RPCLSRKHW, factEMR2QWJJPE2K, fact4JRYHAXHQ6T2, factUIQG56UCWQ5M, factU33424Q4RDCO, factLIGOLO7ZNGQ6, factAKFJW4SKR6VT, factOU6T6DYVGPI2⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises135 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)) = (fun i ↦ (8963 : Nat).testBit i.val) :=
  Core.mk_realises 8963 (dec_true factFTVD7R6Q5FU7) (dec_true fact3K7J7T26GDSN) (dec_false factJSCA6GB7WTT4) (dec_false factEQIW5CRE6C55) (dec_false factBR6YVO64AS5F) (dec_false factQ7D4EXNHBXXC) (dec_false factD577DEI332H2) (dec_false fact364RPCLSRKHW) (dec_true factEMR2QWJJPE2K) (dec_true fact4JRYHAXHQ6T2) (dec_false factUIQG56UCWQ5M) (dec_false factU33424Q4RDCO) (dec_false factLIGOLO7ZNGQ6) (dec_true factAKFJW4SKR6VT) (dec_false factOU6T6DYVGPI2)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow135 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (8963 : Nat).testBit i.val) := by
  first
  | exact ⟨((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)), inferInstance, realises135⟩
  | let smallEquiv := (equivShrink.{0} ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)), inferInstance, ?_⟩
    exact Core.mk_realises 8963 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factFTVD7R6Q5FU7)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact3K7J7T26GDSN)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factJSCA6GB7WTT4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factEQIW5CRE6C55)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factBR6YVO64AS5F)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factQ7D4EXNHBXXC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr factD577DEI332H2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact364RPCLSRKHW)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr factEMR2QWJJPE2K)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact4JRYHAXHQ6T2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factUIQG56UCWQ5M)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factU33424Q4RDCO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factLIGOLO7ZNGQ6)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr factAKFJW4SKR6VT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr factOU6T6DYVGPI2))
-- 110001101100010: co-weak-p-point-deletion
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness155 : (T1Space TopologyByExample.CoWeakPPointDeletion) ∧ (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CoWeakPPointDeletion) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.CoWeakPPointDeletion)) ∧ (¬(TopologyByExample.KCSquare TopologyByExample.CoWeakPPointDeletion)) ∧ (¬(T2Space TopologyByExample.CoWeakPPointDeletion)) ∧ (CompactSpace TopologyByExample.CoWeakPPointDeletion) ∧ (CountablyCompactSpace TopologyByExample.CoWeakPPointDeletion) ∧ (¬(TopologyByExample.AnticompactSpace TopologyByExample.CoWeakPPointDeletion)) ∧ (LocallyCompactSpace TopologyByExample.CoWeakPPointDeletion) ∧ (TopologyByExample.CoherentSpace TopologyByExample.CoWeakPPointDeletion) ∧ (¬(SequentialSpace TopologyByExample.CoWeakPPointDeletion)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.CoWeakPPointDeletion)) ∧ (¬(FirstCountableTopology TopologyByExample.CoWeakPPointDeletion)) ∧ (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CoWeakPPointDeletion) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.CoWeakPPointDeletion)) := ⟨factDLKAG24ENTED, fact3UA4PD7QY5GS, fact3ZMJO2IGG4YD, factPWJPCA7KV5XN, factQWEXSLR27UNP, factM7YDL52BGX7T, factI3WSELDQ2GES, factL6IAGEWTEG3R, factEUP6TDRAMSBZ, factEYZ5PDFZILLW, fact5ZWCRTQ3K75I, factPB23P7AA4FMT, factMSFFISWBFGSQ, factO42ZVMWOG7OM, factMGKDNQX3R2NN⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises155 : Core.studyRow (TopologyByExample.CoWeakPPointDeletion) = (fun i ↦ (9059 : Nat).testBit i.val) :=
  Core.mk_realises 9059 (dec_true factDLKAG24ENTED) (dec_true fact3UA4PD7QY5GS) (dec_false fact3ZMJO2IGG4YD) (dec_false factPWJPCA7KV5XN) (dec_false factQWEXSLR27UNP) (dec_true factM7YDL52BGX7T) (dec_true factI3WSELDQ2GES) (dec_false factL6IAGEWTEG3R) (dec_true factEUP6TDRAMSBZ) (dec_true factEYZ5PDFZILLW) (dec_false fact5ZWCRTQ3K75I) (dec_false factPB23P7AA4FMT) (dec_false factMSFFISWBFGSQ) (dec_true factO42ZVMWOG7OM) (dec_false factMGKDNQX3R2NN)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow155 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (9059 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.CoWeakPPointDeletion), inferInstance, realises155⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.CoWeakPPointDeletion)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.CoWeakPPointDeletion), inferInstance, ?_⟩
    exact Core.mk_realises 9059 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factDLKAG24ENTED)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact3UA4PD7QY5GS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact3ZMJO2IGG4YD)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factPWJPCA7KV5XN)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factQWEXSLR27UNP)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factM7YDL52BGX7T)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factI3WSELDQ2GES)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factL6IAGEWTEG3R)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr factEUP6TDRAMSBZ)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factEYZ5PDFZILLW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact5ZWCRTQ3K75I)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factPB23P7AA4FMT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factMSFFISWBFGSQ)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr factO42ZVMWOG7OM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr factMGKDNQX3R2NN))
-- 111000000100010: sum(misra-e0, collapsed-spine)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness158 : (T1Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CollapsedSpine.Compactification))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CollapsedSpine.Compactification))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CollapsedSpine.Compactification))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CollapsedSpine.Compactification))) ∧ (¬(SequentialSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CollapsedSpine.Compactification))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) := ⟨factLDDDHBTA5CVN, factPE4KQ5QHVYK4, factJTIPDM26HM5X, factLMHGWQSTLEPZ, factECW6W4HFA52C, factOJT7WWQ42PRP, factTPKHIR4N5Z3Q, factHV6SZ7YOBRTE, factYA3MBV44NA5Y, factDWZRPUQT2X5K, factIIR7A46YQJDO, factTT65SRRQ6IEH, factEGYCIP4D3RDL, factSFKHYRPZD7XF, factIMFQNTC5VBSC⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises158 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CollapsedSpine.Compactification)) = (fun i ↦ (8711 : Nat).testBit i.val) :=
  Core.mk_realises 8711 (dec_true factLDDDHBTA5CVN) (dec_true factPE4KQ5QHVYK4) (dec_true factJTIPDM26HM5X) (dec_false factLMHGWQSTLEPZ) (dec_false factECW6W4HFA52C) (dec_false factOJT7WWQ42PRP) (dec_false factTPKHIR4N5Z3Q) (dec_false factHV6SZ7YOBRTE) (dec_false factYA3MBV44NA5Y) (dec_true factDWZRPUQT2X5K) (dec_false factIIR7A46YQJDO) (dec_false factTT65SRRQ6IEH) (dec_false factEGYCIP4D3RDL) (dec_true factSFKHYRPZD7XF) (dec_false factIMFQNTC5VBSC)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow158 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (8711 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CollapsedSpine.Compactification)), inferInstance, realises158⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CollapsedSpine.Compactification))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CollapsedSpine.Compactification)), inferInstance, ?_⟩
    exact Core.mk_realises 8711 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factLDDDHBTA5CVN)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr factPE4KQ5QHVYK4)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr factJTIPDM26HM5X)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factLMHGWQSTLEPZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factECW6W4HFA52C)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factOJT7WWQ42PRP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr factTPKHIR4N5Z3Q)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factHV6SZ7YOBRTE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factYA3MBV44NA5Y)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factDWZRPUQT2X5K)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factIIR7A46YQJDO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factTT65SRRQ6IEH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factEGYCIP4D3RDL)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr factSFKHYRPZD7XF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr factIMFQNTC5VBSC))
-- 111001100100010: collapsed-spine
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness168 : (T1Space TopologyByExample.CollapsedSpine.Compactification) ∧ (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CollapsedSpine.Compactification) ∧ (TopologyByExample.KCSpace TopologyByExample.CollapsedSpine.Compactification) ∧ (¬(TopologyByExample.KCSquare TopologyByExample.CollapsedSpine.Compactification)) ∧ (¬(T2Space TopologyByExample.CollapsedSpine.Compactification)) ∧ (CompactSpace TopologyByExample.CollapsedSpine.Compactification) ∧ (CountablyCompactSpace TopologyByExample.CollapsedSpine.Compactification) ∧ (¬(TopologyByExample.AnticompactSpace TopologyByExample.CollapsedSpine.Compactification)) ∧ (¬(LocallyCompactSpace TopologyByExample.CollapsedSpine.Compactification)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.CollapsedSpine.Compactification) ∧ (¬(SequentialSpace TopologyByExample.CollapsedSpine.Compactification)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.CollapsedSpine.Compactification)) ∧ (¬(FirstCountableTopology TopologyByExample.CollapsedSpine.Compactification)) ∧ (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CollapsedSpine.Compactification) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.CollapsedSpine.Compactification)) := ⟨factOZEB4ZALXPJN, factPKGZP4EKUJ3T, factYQ7EF2LPRHJW, factVTASVUE6QBZL, factWBR4XTR3WA5S, factPNMJGFQZ3ZAH, factNJVATIHYWGES, fact7FW2KZBICWVF, fact7NVWATPJONUF, factD2ODU3XFKLRT, factXKB2XUS6IGI6, factAFF5CTJPGJEA, fact7D67PBWMZ47Q, factM5UFPETHNGH5, factT6YRUZXJGXQE⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises168 : Core.studyRow (TopologyByExample.CollapsedSpine.Compactification) = (fun i ↦ (8807 : Nat).testBit i.val) :=
  Core.mk_realises 8807 (dec_true factOZEB4ZALXPJN) (dec_true factPKGZP4EKUJ3T) (dec_true factYQ7EF2LPRHJW) (dec_false factVTASVUE6QBZL) (dec_false factWBR4XTR3WA5S) (dec_true factPNMJGFQZ3ZAH) (dec_true factNJVATIHYWGES) (dec_false fact7FW2KZBICWVF) (dec_false fact7NVWATPJONUF) (dec_true factD2ODU3XFKLRT) (dec_false factXKB2XUS6IGI6) (dec_false factAFF5CTJPGJEA) (dec_false fact7D67PBWMZ47Q) (dec_true factM5UFPETHNGH5) (dec_false factT6YRUZXJGXQE)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow168 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (8807 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.CollapsedSpine.Compactification), inferInstance, realises168⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.CollapsedSpine.Compactification)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.CollapsedSpine.Compactification), inferInstance, ?_⟩
    exact Core.mk_realises 8807 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factOZEB4ZALXPJN)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr factPKGZP4EKUJ3T)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr factYQ7EF2LPRHJW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factVTASVUE6QBZL)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factWBR4XTR3WA5S)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factPNMJGFQZ3ZAH)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factNJVATIHYWGES)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact7FW2KZBICWVF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact7NVWATPJONUF)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factD2ODU3XFKLRT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factXKB2XUS6IGI6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factAFF5CTJPGJEA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact7D67PBWMZ47Q)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr factM5UFPETHNGH5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr factT6YRUZXJGXQE))
-- 111100010100010: sum(misra-e0, double-novak)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness176 : (T1Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleNovak.Space))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleNovak.Space))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleNovak.Space))) ∧ (TopologyByExample.KCSquare ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleNovak.Space))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (TopologyByExample.AnticompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleNovak.Space))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleNovak.Space))) ∧ (¬(SequentialSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleNovak.Space))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleNovak.Space)))) := ⟨fact6WFP6ZHSXVMT, fact37LEPCITZEEE, factRGAAD3L2VWAI, factIPU5MTBZ2ZKA, fact5ELJ47DZSH2K, factAJ3JYHHBKVGN, factIJROPUYUSM6C, factY65BHQUTFQR5, factDU2X2ERF5TTS, factRIB2VKCO55LJ, factGXS6KYAHVB3S, fact2LBVPIYYML2X, factPUOIXUOPYD4H, factZFBKIDRBHGF7, factEUV5XFTCX27J⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises176 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleNovak.Space)) = (fun i ↦ (8847 : Nat).testBit i.val) :=
  Core.mk_realises 8847 (dec_true fact6WFP6ZHSXVMT) (dec_true fact37LEPCITZEEE) (dec_true factRGAAD3L2VWAI) (dec_true factIPU5MTBZ2ZKA) (dec_false fact5ELJ47DZSH2K) (dec_false factAJ3JYHHBKVGN) (dec_false factIJROPUYUSM6C) (dec_true factY65BHQUTFQR5) (dec_false factDU2X2ERF5TTS) (dec_true factRIB2VKCO55LJ) (dec_false factGXS6KYAHVB3S) (dec_false fact2LBVPIYYML2X) (dec_false factPUOIXUOPYD4H) (dec_true factZFBKIDRBHGF7) (dec_false factEUV5XFTCX27J)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow176 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (8847 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleNovak.Space)), inferInstance, realises176⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleNovak.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleNovak.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 8847 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact6WFP6ZHSXVMT)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact37LEPCITZEEE)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr factRGAAD3L2VWAI)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr factIPU5MTBZ2ZKA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact5ELJ47DZSH2K)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factAJ3JYHHBKVGN)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr factIJROPUYUSM6C)) (dec_true ((TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph).mpr factY65BHQUTFQR5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factDU2X2ERF5TTS)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factRIB2VKCO55LJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factGXS6KYAHVB3S)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact2LBVPIYYML2X)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factPUOIXUOPYD4H)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr factZFBKIDRBHGF7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr factEUV5XFTCX27J))
-- 111110001100010: sum(discrete-reals, stone-cech-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness192 : (T1Space ((WithDiscreteTopology ℝ) ⊕ (Ultrafilter ℕ))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((WithDiscreteTopology ℝ) ⊕ (Ultrafilter ℕ))) ∧ (TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (Ultrafilter ℕ))) ∧ (TopologyByExample.KCSquare ((WithDiscreteTopology ℝ) ⊕ (Ultrafilter ℕ))) ∧ (T2Space ((WithDiscreteTopology ℝ) ⊕ (Ultrafilter ℕ))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (Ultrafilter ℕ)))) ∧ (¬(CountablyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.AnticompactSpace ((WithDiscreteTopology ℝ) ⊕ (Ultrafilter ℕ)))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (Ultrafilter ℕ))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (Ultrafilter ℕ))) ∧ (¬(SequentialSpace ((WithDiscreteTopology ℝ) ⊕ (Ultrafilter ℕ)))) ∧ (¬(FrechetUrysohnSpace ((WithDiscreteTopology ℝ) ⊕ (Ultrafilter ℕ)))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (Ultrafilter ℕ)))) ∧ (TopologyByExample.SequentiallyDiscreteSpace ((WithDiscreteTopology ℝ) ⊕ (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.CountablyTightSpace ((WithDiscreteTopology ℝ) ⊕ (Ultrafilter ℕ)))) := ⟨factJTMP4GTS5YNF, factHBUCZQXSK5E5, factOEI6JFWJWKJX, factB74HYDVXKJVL, factJ26YL3VTHYAV, factKCG5HOBRRBRR, factCBPROLBRTOCJ, factMA6X7BADBBMY, factHVXNZNYSRSW3, factZTIC2J6RQ2V5, fact5GTVQ5MY77BO, factLAMXLVB2P45J, factPLSMQZZ7RB5C, factVNDVDSTTC575, factGZG5TBGORS2N⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises192 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ (Ultrafilter ℕ)) = (fun i ↦ (8991 : Nat).testBit i.val) :=
  Core.mk_realises 8991 (dec_true factJTMP4GTS5YNF) (dec_true factHBUCZQXSK5E5) (dec_true factOEI6JFWJWKJX) (dec_true factB74HYDVXKJVL) (dec_true factJ26YL3VTHYAV) (dec_false factKCG5HOBRRBRR) (dec_false factCBPROLBRTOCJ) (dec_false factMA6X7BADBBMY) (dec_true factHVXNZNYSRSW3) (dec_true factZTIC2J6RQ2V5) (dec_false fact5GTVQ5MY77BO) (dec_false factLAMXLVB2P45J) (dec_false factPLSMQZZ7RB5C) (dec_true factVNDVDSTTC575) (dec_false factGZG5TBGORS2N)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow192 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (8991 : Nat).testBit i.val) := by
  first
  | exact ⟨((WithDiscreteTopology ℝ) ⊕ (Ultrafilter ℕ)), inferInstance, realises192⟩
  | let smallEquiv := (equivShrink.{0} ((WithDiscreteTopology ℝ) ⊕ (Ultrafilter ℕ))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((WithDiscreteTopology ℝ) ⊕ (Ultrafilter ℕ)), inferInstance, ?_⟩
    exact Core.mk_realises 8991 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factJTMP4GTS5YNF)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr factHBUCZQXSK5E5)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr factOEI6JFWJWKJX)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr factB74HYDVXKJVL)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr factJ26YL3VTHYAV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factKCG5HOBRRBRR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr factCBPROLBRTOCJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factMA6X7BADBBMY)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr factHVXNZNYSRSW3)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factZTIC2J6RQ2V5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact5GTVQ5MY77BO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factLAMXLVB2P45J)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factPLSMQZZ7RB5C)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr factVNDVDSTTC575)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr factGZG5TBGORS2N))
-- 111110011111111: discrete-reals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness198 : (T1Space (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.UniqueSequentialLimitsSpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.KCSpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.KCSquare (WithDiscreteTopology ℝ)) ∧ (T2Space (WithDiscreteTopology ℝ)) ∧ (¬(CompactSpace (WithDiscreteTopology ℝ))) ∧ (¬(CountablyCompactSpace (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.AnticompactSpace (WithDiscreteTopology ℝ)) ∧ (LocallyCompactSpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.CoherentSpace (WithDiscreteTopology ℝ)) ∧ (SequentialSpace (WithDiscreteTopology ℝ)) ∧ (FrechetUrysohnSpace (WithDiscreteTopology ℝ)) ∧ (FirstCountableTopology (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.SequentiallyDiscreteSpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.CountablyTightSpace (WithDiscreteTopology ℝ)) := ⟨factKREAG4TBOH5B, factCKNLUDNTSTYQ, factFFDUYEPF7QTO, factWJPOFKAQW6ZU, factYZ7D7U77WUOJ, fact3HNWCMST3GC6, factKRPWKWZQDS42, factKY7ANXZKGKXX, factGZNJIG5LTERA, factASMD7XREBQPT, factDIOKLRLTZZ7P, factJNGYNIPUQOT3, factS2K2TY4DIAW6, factUAMXKSPRCM6K, factZ4BGULH7BN67⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises198 : Core.studyRow (WithDiscreteTopology ℝ) = (fun i ↦ (32671 : Nat).testBit i.val) :=
  Core.mk_realises 32671 (dec_true factKREAG4TBOH5B) (dec_true factCKNLUDNTSTYQ) (dec_true factFFDUYEPF7QTO) (dec_true factWJPOFKAQW6ZU) (dec_true factYZ7D7U77WUOJ) (dec_false fact3HNWCMST3GC6) (dec_false factKRPWKWZQDS42) (dec_true factKY7ANXZKGKXX) (dec_true factGZNJIG5LTERA) (dec_true factASMD7XREBQPT) (dec_true factDIOKLRLTZZ7P) (dec_true factJNGYNIPUQOT3) (dec_true factS2K2TY4DIAW6) (dec_true factUAMXKSPRCM6K) (dec_true factZ4BGULH7BN67)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow198 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (32671 : Nat).testBit i.val) := by
  first
  | exact ⟨(WithDiscreteTopology ℝ), inferInstance, realises198⟩
  | let smallEquiv := (equivShrink.{0} (WithDiscreteTopology ℝ)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (WithDiscreteTopology ℝ), inferInstance, ?_⟩
    exact Core.mk_realises 32671 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factKREAG4TBOH5B)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr factCKNLUDNTSTYQ)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr factFFDUYEPF7QTO)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr factWJPOFKAQW6ZU)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr factYZ7D7U77WUOJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact3HNWCMST3GC6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr factKRPWKWZQDS42)) (dec_true ((TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph).mpr factKY7ANXZKGKXX)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr factGZNJIG5LTERA)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factASMD7XREBQPT)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr factDIOKLRLTZZ7P)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr factJNGYNIPUQOT3)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr factS2K2TY4DIAW6)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr factUAMXKSPRCM6K)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factZ4BGULH7BN67))
end TopologyByExample.Slices.WeakSeparation.Witnesses
