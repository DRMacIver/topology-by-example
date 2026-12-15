/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
import Mathlib.Topology.Homeomorph.TransferInstance
public import TopologyByExample.Slices.WeakSeparation.WitnessCore
import TopologyByExample.Slices.WeakSeparation.WitnessShared00
import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CoCompact
import TopologyByExample.Spaces.DivisorMetacompactness
public import TopologyByExample.Spaces.DivisorTopology
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.NoetherianMAD
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakNotNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.NovakSpace
public import TopologyByExample.Spaces.PuncturedFedorchuk
import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Spaces.Torus
public import TopologyByExample.Spaces.WeakPPointDeletion
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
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
import TopologyByExample.Theorems.DomainTheorySeedValues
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
import TopologyByExample.Theorems.HomeomorphInvariance
import TopologyByExample.Theorems.HomotopyMore
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
public import TopologyByExample.Theorems.KCSquare
import TopologyByExample.Theorems.KappaDowker.Basic
import TopologyByExample.Theorems.KappaDowker.Cardinals
import TopologyByExample.Theorems.KappaDowker.Normal
public import TopologyByExample.Theorems.LinesWithOrigins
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
import TopologyByExample.Theorems.UltrafilterCardinalities
import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated witness proof shard 05 for explicit study spaces.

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
private noncomputable abbrev spKSRXBDYG42NH := (OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool)
private noncomputable abbrev spXBHS5KDHFBD4 := (TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)
private noncomputable abbrev spYEXSZZNQOIMA := (TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoWeakPPointDeletion)
private noncomputable abbrev spWAJSRZKAAW3J := (TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.LineWithOrigins Bool)
private noncomputable abbrev spZSOFDPCPSZRT := (TopologyByExample.WeakPPointDeletion) ⊕ (TopologyByExample.CoWeakPPointDeletion)
private noncomputable abbrev spTIQC7HGU6UMV := (TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DivisorTopology)
private noncomputable abbrev spF2AKMQHJS5NC := (TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.NovakSpace.Carrier)
private noncomputable abbrev spSSXPMBJP4XZZ := (TopologyByExample.LongRay) ⊕ (TopologyByExample.CoWeakPPointDeletion)
private noncomputable abbrev spGPHGWJBHAQ6A := (Circle × Circle) ⊕ (TopologyByExample.NovakSpace.Carrier)
private noncomputable abbrev sp36REO5DMLEQX := (TopologyByExample.NovakSpace.Carrier) ⊕ (Ultrafilter ℕ)
private noncomputable abbrev spML73WGA74ITA := (Ultrafilter ℕ) ⊕ (TopologyByExample.WeakPPointDeletion)
private noncomputable abbrev sp7HT7MNS3RYUX := TopologyByExample.LineWithOrigins Bool
private theorem factUBWKI7VX7GXV : ¬(TopologyByExample.DSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_dSpace
private theorem factOZUTFAARMLH2 : ¬(T1Space TopologyByExample.RealScottSpace) :=
  propLogicBTI3WTX5LYSO _ _ factUBWKI7VX7GXV (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.RealScottSpace)))
private theorem fact5IVLHYVVW4AR : ¬(T1Space (spF2AKMQHJS5NC)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factOZUTFAARMLH2 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact6PDP6UN2DJBM : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.RealScottSpace) :=
  propLogicBTI3WTX5LYSO _ _ factOZUTFAARMLH2 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.RealScottSpace)))
private theorem factAA2EMJDQGIXK : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spF2AKMQHJS5NC)) :=
  propLogic6LDRQV7FJAA5 _ _ _ fact6PDP6UN2DJBM («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem factVQLN3WOZWOC3 : T0Space TopologyByExample.RealScottSpace := inferInstance
private theorem factBULZRL4HBHGQ : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.RealScottSpace) :=
  propLogicHXGCY2TARWSJ _ _ _ factVQLN3WOZWOC3 factUBWKI7VX7GXV (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.RealScottSpace)))
private theorem factZH6GCCE7UYYR : ¬(TopologyByExample.KCSpace TopologyByExample.RealScottSpace) :=
  propLogicHSOW4744KAQM _ _ factBULZRL4HBHGQ (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.RealScottSpace)))
private theorem factANYOE2OSATFZ : ¬(TopologyByExample.KCSpace (spF2AKMQHJS5NC)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factZH6GCCE7UYYR («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem factO7E5DW2RYAF4 : ¬(TopologyByExample.KCSquare TopologyByExample.RealScottSpace) :=
  propLogicBTI3WTX5LYSO _ _ factZH6GCCE7UYYR (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.RealScottSpace)))
private theorem factSLPFJNJ27AXW : ¬(TopologyByExample.KCSquare (spF2AKMQHJS5NC)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factO7E5DW2RYAF4 («conditional_rule.sum-kc-square» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem factGLJRGPXWSKR3 : ¬(T2Space TopologyByExample.RealScottSpace) :=
  propLogicBTI3WTX5LYSO _ _ factOZUTFAARMLH2 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RealScottSpace)))
private theorem factG5IQZJ4JPG6R : ¬(T2Space (spF2AKMQHJS5NC)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factGLJRGPXWSKR3 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem factL6BWKOD5UCRX : ¬(CompactSpace (spF2AKMQHJS5NC)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factWLNEIK6VD3PR («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem factYCHCHSFLSXNO : SecondCountableTopology TopologyByExample.RealScottSpace := inferInstance
private theorem factSDB35JNUEFO5 : LindelofSpace TopologyByExample.RealScottSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factYCHCHSFLSXNO (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.RealScottSpace)))
private theorem factR3FK7274H42B : ¬(CompactSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_compactSpace
private theorem fact3W2VAAK4NOUO : ¬(CountablyCompactSpace TopologyByExample.RealScottSpace) :=
  propLogic7P4VMALEVM6E _ _ _ factSDB35JNUEFO5 factR3FK7274H42B (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.RealScottSpace)))
private theorem factXWUWHL2TOIPV : ¬(CountablyCompactSpace (spF2AKMQHJS5NC)) :=
  propLogic6LDRQV7FJAA5 _ _ _ fact3W2VAAK4NOUO («conditional_rule.sum-countably-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem factD3VVVRIZ4CO2 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.RealScottSpace) :=
  propLogicHSOW4744KAQM _ _ factBULZRL4HBHGQ (fun _ ↦ «conditional_rule.anticompact-implies-well-filtered» (X := (TopologyByExample.RealScottSpace)))
private theorem factPSUZYZSEB2JM : ¬(TopologyByExample.AnticompactSpace (spF2AKMQHJS5NC)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factD3VVVRIZ4CO2 («conditional_rule.sum-anticompact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem factH554VRJSRGND : ¬(LocallyCompactSpace (spF2AKMQHJS5NC)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factXSM2ICWFVGOG («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem factPDHUJRWYDUNT : TopologyByExample.CoherentSpace TopologyByExample.RealScottSpace := inferInstance
private theorem factKDXQIWDOZ226 : TopologyByExample.CoherentSpace (spF2AKMQHJS5NC) :=
  propLogicWZFWVUAVDWQS _ _ _ factPDHUJRWYDUNT Shared00.fact4XLDXFVAOWJZ («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem factRUMOZBRG7MQP : ¬(SequentialSpace (spF2AKMQHJS5NC)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact5T5CQYE5CMMU («conditional_rule.sum-sequential» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem factP7QKRHG7CF44 : ¬(FrechetUrysohnSpace (spF2AKMQHJS5NC)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factDBAOQKYJF2O5 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem factDU2MUVSDRRDL : ¬(FirstCountableTopology (spF2AKMQHJS5NC)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factQ2VH4N27JPK3 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem factANA7XX4EQCCC : TopologyByExample.CSpace TopologyByExample.RealScottSpace := inferInstance
private theorem fact73L2UQ6SMMM2 : TopologyByExample.LocalHomotopy.OpenPathComponents (TopologyByExample.RealScottSpace) :=
  propLogic2ONNXVYZFURY _ _ factANA7XX4EQCCC (fun _ ↦ «conditional_rule.c-space-implies-open-path-components» (X := (TopologyByExample.RealScottSpace)))
private theorem factY4MTVZYVEHBI : ¬(BaireSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_baireSpace
private theorem fact7JNJWHKVORAY : ¬(TopologyByExample.StronglyChoquetSpace TopologyByExample.RealScottSpace) :=
  propLogicBTI3WTX5LYSO _ _ factY4MTVZYVEHBI (fun _ ↦ «conditional_rule.strongly-choquet-implies-baire» (X := (TopologyByExample.RealScottSpace)))
private theorem factOPKHIBIXO2PG : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.RealScottSpace) :=
  propLogicZZGHTQPGM6GV _ _ _ fact73L2UQ6SMMM2 fact7JNJWHKVORAY (fun h1 _ ↦ «conditional_rule.open-path-components-sequentially-discrete-implies-strongly-choquet» (X := (TopologyByExample.RealScottSpace)) (h1 := h1))
private theorem factKXYO2D2L745T : ¬(TopologyByExample.SequentiallyDiscreteSpace (spF2AKMQHJS5NC)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factOPKHIBIXO2PG («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem factMGXOADKJDGUO : ¬(TopologyByExample.CountablyTightSpace (spF2AKMQHJS5NC)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factER6MPWL3VQ5M («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact52HZQU5EYRVH : LocallyCompactSpace TopologyByExample.RealScottSpace :=
  propLogic2ONNXVYZFURY _ _ factANA7XX4EQCCC (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.RealScottSpace)))
private theorem factDJGU3J7EZBV3 : FirstCountableTopology TopologyByExample.RealScottSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factYCHCHSFLSXNO (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.RealScottSpace)))
private theorem factVYLKMY4S7B7I : FrechetUrysohnSpace TopologyByExample.RealScottSpace :=
  propLogic2ONNXVYZFURY _ _ factDJGU3J7EZBV3 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.RealScottSpace)))
private theorem factMQD2Y2FAZ4IC : SequentialSpace TopologyByExample.RealScottSpace :=
  propLogic2ONNXVYZFURY _ _ factVYLKMY4S7B7I (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.RealScottSpace)))
private theorem factNGBE7GEPOOOK : TopologyByExample.HereditarilySeparableSpace TopologyByExample.RealScottSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factYCHCHSFLSXNO (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.RealScottSpace)))
private theorem factDHTKYKDVRUIK : TopologyByExample.CountablyTightSpace TopologyByExample.RealScottSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factNGBE7GEPOOOK (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.RealScottSpace)))
private theorem fact2NXDA5YSEMAZ : Countable TopologyByExample.DivisorTopology := inferInstance
private theorem factBXARYRD4DACX : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.DivisorTopology) := TopologyByExample.DivisorTopology.not_countablyMetacompactSpace
private theorem fact6ASF6R4C2CFC : ¬(TopologyByExample.MetacompactSpace TopologyByExample.DivisorTopology) :=
  propLogicBTI3WTX5LYSO _ _ factBXARYRD4DACX (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.DivisorTopology)))
private theorem factGROSQFJWFEKZ : ¬(T1Space TopologyByExample.DivisorTopology) :=
  propLogic35ABAMOZBBM3 _ _ _ fact2NXDA5YSEMAZ fact6ASF6R4C2CFC (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.DivisorTopology)))
private theorem factGOW3WMTEFCJC : ¬(T1Space (spTIQC7HGU6UMV)) :=
  propLogicEORSNBC7IGRK _ _ _ factGROSQFJWFEKZ («conditional_rule.sum-t1» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DivisorTopology)))
private theorem factU3UONNFTULDB : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.DivisorTopology) :=
  propLogicBTI3WTX5LYSO _ _ factGROSQFJWFEKZ (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.DivisorTopology)))
private theorem factVNRQHQQ6K3NI : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spTIQC7HGU6UMV)) :=
  propLogicEORSNBC7IGRK _ _ _ factU3UONNFTULDB («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DivisorTopology)))
private theorem factN4NOGL6HYOGB : SigmaCompactSpace TopologyByExample.DivisorTopology :=
  propLogic2ONNXVYZFURY _ _ fact2NXDA5YSEMAZ (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.DivisorTopology)))
private theorem factL23RQORYPNZ5 : ¬(TopologyByExample.KCSpace TopologyByExample.DivisorTopology) :=
  propLogicNDFIW4KYMVYV _ _ _ factN4NOGL6HYOGB fact6ASF6R4C2CFC (fun _ _ ↦ «conditional_rule.sigma-compact-kc-implies-metacompact» (X := (TopologyByExample.DivisorTopology)))
private theorem factR2F2JNI5IH27 : ¬(TopologyByExample.KCSpace (spTIQC7HGU6UMV)) :=
  propLogicEORSNBC7IGRK _ _ _ factL23RQORYPNZ5 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DivisorTopology)))
private theorem factCNCHIQJH7B6N : ¬(TopologyByExample.KCSquare TopologyByExample.DivisorTopology) :=
  propLogicBTI3WTX5LYSO _ _ factL23RQORYPNZ5 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.DivisorTopology)))
private theorem factXHSIRUXFIK2R : ¬(TopologyByExample.KCSquare (spTIQC7HGU6UMV)) :=
  propLogicEORSNBC7IGRK _ _ _ factCNCHIQJH7B6N («conditional_rule.sum-kc-square» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DivisorTopology)))
private theorem factUPOF4VLFT34A : ¬(T2Space TopologyByExample.DivisorTopology) :=
  propLogicHXGCY2TARWSJ _ _ _ factN4NOGL6HYOGB fact6ASF6R4C2CFC (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.DivisorTopology)))
private theorem factIW44DO6K3LJX : ¬(T2Space (spTIQC7HGU6UMV)) :=
  propLogicEORSNBC7IGRK _ _ _ factUPOF4VLFT34A («conditional_rule.sum-t2» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DivisorTopology)))
private theorem fact22Q4IQ43MJFE : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.DivisorTopology) := TopologyByExample.DivisorTopology.not_locallyRelativelyCompactSpace
private theorem factQCUV6CKZI2NY : ¬(CompactSpace TopologyByExample.DivisorTopology) :=
  propLogicHSOW4744KAQM _ _ fact22Q4IQ43MJFE (fun _ ↦ «conditional_rule.compact-implies-locally-relatively-compact» (X := (TopologyByExample.DivisorTopology)))
private theorem factVBIGYQIPJ5BA : ¬(CompactSpace (spTIQC7HGU6UMV)) :=
  propLogicEORSNBC7IGRK _ _ _ factQCUV6CKZI2NY («conditional_rule.sum-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DivisorTopology)))
private theorem factRYKT667HGIK4 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.DivisorTopology) :=
  propLogicBTI3WTX5LYSO _ _ factBXARYRD4DACX (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.DivisorTopology)))
private theorem factSPZCQVDXTPO5 : ¬(CountablyCompactSpace TopologyByExample.DivisorTopology) :=
  propLogicHSOW4744KAQM _ _ factRYKT667HGIK4 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.DivisorTopology)))
private theorem factHONL5VJLVDBB : ¬(CountablyCompactSpace (spTIQC7HGU6UMV)) :=
  propLogicEORSNBC7IGRK _ _ _ factSPZCQVDXTPO5 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DivisorTopology)))
private theorem factIFBPW5J5LTKT : TopologyByExample.AnticompactSpace TopologyByExample.DivisorTopology := TopologyByExample.DivisorTopology.anticompactSpace
private theorem fact5AQNKVFFIDXV : TopologyByExample.AnticompactSpace (spTIQC7HGU6UMV) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact6WPDGSTOH6XN factIFBPW5J5LTKT («conditional_rule.sum-anticompact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DivisorTopology)))
private theorem factYWPHNEAFXNLI : ¬(LocallyCompactSpace (spTIQC7HGU6UMV)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factXSM2ICWFVGOG («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DivisorTopology)))
private theorem factL4LYX5FMF73O : TopologyByExample.CoherentSpace TopologyByExample.DivisorTopology := TopologyByExample.DomainTheorySeedValues.divisorTopology_coherentSpace
private theorem factEM4BA4NICETD : TopologyByExample.CoherentSpace (spTIQC7HGU6UMV) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact4XLDXFVAOWJZ factL4LYX5FMF73O («conditional_rule.sum-coherent» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DivisorTopology)))
private theorem factE7B6LBVS4VM7 : ¬(SequentialSpace (spTIQC7HGU6UMV)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact5T5CQYE5CMMU («conditional_rule.sum-sequential» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DivisorTopology)))
private theorem factBGDLK2JDXIUS : ¬(FrechetUrysohnSpace (spTIQC7HGU6UMV)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factDBAOQKYJF2O5 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DivisorTopology)))
private theorem factGSMJDYE4MIYJ : ¬(FirstCountableTopology (spTIQC7HGU6UMV)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factQ2VH4N27JPK3 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DivisorTopology)))
private theorem factLPY6SNBLMBZS : ContractibleSpace TopologyByExample.DivisorTopology := TopologyByExample.HomotopyMore.divisor
private theorem factGLAWB5QMON5C : TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.DivisorTopology) :=
  propLogic2ONNXVYZFURY _ _ factLPY6SNBLMBZS (fun _ ↦ «conditional_rule.contractible-implies-weakly-contractible» (X := (TopologyByExample.DivisorTopology)))
private theorem fact3OIAV56YRQR4 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DivisorTopology) :=
  propLogic4UB2S7LKD7V7 _ _ _ factGLAWB5QMON5C factBXARYRD4DACX (fun _ h2 ↦ «conditional_rule.sequentially-discrete-weakly-contractible-implies-countably-metacompact» (X := (TopologyByExample.DivisorTopology)) (h2 := h2))
private theorem fact5LBDJPYJUIR7 : ¬(TopologyByExample.SequentiallyDiscreteSpace (spTIQC7HGU6UMV)) :=
  propLogicEORSNBC7IGRK _ _ _ fact3OIAV56YRQR4 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DivisorTopology)))
private theorem fact6JO5A2MF64QM : ¬(TopologyByExample.CountablyTightSpace (spTIQC7HGU6UMV)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factER6MPWL3VQ5M («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DivisorTopology)))
private theorem fact5ZISKBLDA6QL : AlexandrovDiscrete TopologyByExample.DivisorTopology := inferInstance
private theorem factH63NZ3PBXCQV : LocallyCompactSpace TopologyByExample.DivisorTopology :=
  propLogic2ONNXVYZFURY _ _ fact5ZISKBLDA6QL (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.DivisorTopology)))
private theorem factIFLXWVCEJ5XV : FirstCountableTopology TopologyByExample.DivisorTopology :=
  propLogic2ONNXVYZFURY _ _ fact5ZISKBLDA6QL (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.DivisorTopology)))
private theorem factP3PTTGO2ME5I : FrechetUrysohnSpace TopologyByExample.DivisorTopology :=
  propLogic2ONNXVYZFURY _ _ factIFLXWVCEJ5XV (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.DivisorTopology)))
private theorem factBNDYEMIMEZE3 : SequentialSpace TopologyByExample.DivisorTopology :=
  propLogic2ONNXVYZFURY _ _ factP3PTTGO2ME5I (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.DivisorTopology)))
private theorem fact2H3H6WJFULT6 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.DivisorTopology :=
  propLogic2ONNXVYZFURY _ _ fact2NXDA5YSEMAZ (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.DivisorTopology)))
private theorem factOSS65ODAI4RO : TopologyByExample.CountablyTightSpace TopologyByExample.DivisorTopology :=
  propLogicOVQ5B3QYRHE2 _ _ fact2H3H6WJFULT6 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.DivisorTopology)))
private theorem fact6ULKPRQHM5SR : T1Space (spWAJSRZKAAW3J) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factQSXSVQL6BMAJ Shared00.factYQP7SNJRA4WB («conditional_rule.sum-t1» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (sp7HT7MNS3RYUX)))
private theorem factZYOEEY2OFXR7 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spWAJSRZKAAW3J)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factC2G3VPR4RUIB («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (sp7HT7MNS3RYUX)))
private theorem factL4K6ZZAT56LT : ¬(TopologyByExample.KCSpace (spWAJSRZKAAW3J)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factLLNJ35IC6ROZ («conditional_rule.sum-kc-space» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (sp7HT7MNS3RYUX)))
private theorem factVHFLH5RPRH2W : ¬(TopologyByExample.KCSquare (spWAJSRZKAAW3J)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factFAETFYZVB4Q2 («conditional_rule.sum-kc-square» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (sp7HT7MNS3RYUX)))
private theorem factB3KXYQUS75TA : ¬(T2Space (spWAJSRZKAAW3J)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factZQZ54IRGLDTG («conditional_rule.sum-t2» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (sp7HT7MNS3RYUX)))
private theorem factG5EWBOS54C22 : ¬(CompactSpace (spWAJSRZKAAW3J)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factUT47LE5YPJP6 («conditional_rule.sum-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (sp7HT7MNS3RYUX)))
private theorem factK3XWT4NP2V2C : ¬(CountablyCompactSpace (spWAJSRZKAAW3J)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factPDIS6EVC2TD4 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (sp7HT7MNS3RYUX)))
private theorem factJG7B3VTNDXPA : ¬(TopologyByExample.AnticompactSpace (sp7HT7MNS3RYUX)) :=
  propLogicHSOW4744KAQM _ _ Shared00.factLOEXBYRG2VHU (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (sp7HT7MNS3RYUX)))
private theorem factV4RWTSUNRWXN : ¬(TopologyByExample.AnticompactSpace (spWAJSRZKAAW3J)) :=
  propLogicEORSNBC7IGRK _ _ _ factJG7B3VTNDXPA («conditional_rule.sum-anticompact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (sp7HT7MNS3RYUX)))
private theorem factRMCTDWKLMUD3 : ¬(LocallyCompactSpace (spWAJSRZKAAW3J)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factXSM2ICWFVGOG («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (sp7HT7MNS3RYUX)))
private theorem factI52YYBCB7HXB : ¬(TopologyByExample.CoherentSpace (spWAJSRZKAAW3J)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factLOEXBYRG2VHU («conditional_rule.sum-coherent» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (sp7HT7MNS3RYUX)))
private theorem factRHZWIYRFPXAX : ¬(SequentialSpace (spWAJSRZKAAW3J)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact5T5CQYE5CMMU («conditional_rule.sum-sequential» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (sp7HT7MNS3RYUX)))
private theorem fact7EGZANVEPX5F : ¬(FrechetUrysohnSpace (spWAJSRZKAAW3J)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factDBAOQKYJF2O5 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (sp7HT7MNS3RYUX)))
private theorem factQXPBR7ZHWBI5 : ¬(FirstCountableTopology (spWAJSRZKAAW3J)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factQ2VH4N27JPK3 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (sp7HT7MNS3RYUX)))
private theorem factOX4X3WL5LWFZ : HereditarilyLindelofSpace (sp7HT7MNS3RYUX) :=
  propLogicOVQ5B3QYRHE2 _ _ Shared00.factEAAIRKGEIYQN (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-lindelof» (X := (sp7HT7MNS3RYUX)))
private theorem factO373RRIK74RY : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp7HT7MNS3RYUX)) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factOX4X3WL5LWFZ factJG7B3VTNDXPA (fun _ _ ↦ «conditional_rule.sequentially-discrete-hereditarily-lindelof-implies-anticompact» (X := (sp7HT7MNS3RYUX)))
private theorem fact4A3QNAGIPAJZ : ¬(TopologyByExample.SequentiallyDiscreteSpace (spWAJSRZKAAW3J)) :=
  propLogicEORSNBC7IGRK _ _ _ factO373RRIK74RY («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (sp7HT7MNS3RYUX)))
private theorem factJSBSTRCT4KGV : ¬(TopologyByExample.CountablyTightSpace (spWAJSRZKAAW3J)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factER6MPWL3VQ5M («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (sp7HT7MNS3RYUX)))
private theorem fact4VRORO3ZGJOL : T1Space (spKSRXBDYG42NH) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factD64NVSAAUUNU Shared00.factYQP7SNJRA4WB («conditional_rule.sum-t1» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (sp7HT7MNS3RYUX)))
private theorem factAFA6LXCRUJOT : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spKSRXBDYG42NH)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factC2G3VPR4RUIB («conditional_rule.sum-unique-sequential-limits» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (sp7HT7MNS3RYUX)))
private theorem factVXNAXBPON56R : ¬(TopologyByExample.KCSpace (spKSRXBDYG42NH)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factLLNJ35IC6ROZ («conditional_rule.sum-kc-space» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (sp7HT7MNS3RYUX)))
private theorem factZAT6BAYEIMLY : ¬(TopologyByExample.KCSquare (spKSRXBDYG42NH)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factFAETFYZVB4Q2 («conditional_rule.sum-kc-square» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (sp7HT7MNS3RYUX)))
private theorem factUK3VR3ZVPQ4G : ¬(T2Space (spKSRXBDYG42NH)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factZQZ54IRGLDTG («conditional_rule.sum-t2» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (sp7HT7MNS3RYUX)))
private theorem fact4IA2PT6PGMCJ : ¬(CompactSpace (spKSRXBDYG42NH)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factUT47LE5YPJP6 («conditional_rule.sum-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (sp7HT7MNS3RYUX)))
private theorem factDOTAI4R3UXN3 : ¬(CountablyCompactSpace (spKSRXBDYG42NH)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factPDIS6EVC2TD4 («conditional_rule.sum-countably-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (sp7HT7MNS3RYUX)))
private theorem fact7BMZQYWMOZVM : ¬(TopologyByExample.AnticompactSpace (spKSRXBDYG42NH)) :=
  propLogicFV2LFWBCLOWO _ _ _ factJG7B3VTNDXPA («conditional_rule.sum-anticompact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (sp7HT7MNS3RYUX)))
private theorem fact7CV2SSZQKW5S : TopologyByExample.SoberSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic6EVPMKMUMNJM _ _ _ _ _ _ _ _ _ _ Shared00.factHRVL7DIBQ5TE («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem factRUQ65EJIT5I4 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
private theorem factXDMCQXA3HQ2V : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogicOVQ5B3QYRHE2 _ _ factRUQ65EJIT5I4 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factVUTYBJBPS52V : LocallyCompactSpace TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h194 : (PreconnectedSpace TopologyByExample.OpenLongRay) → (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (LocallyCompactSpace TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1 h2
      let : PreconnectedSpace TopologyByExample.OpenLongRay := h1
      first
      | exact («conditional_rule.connected-linearly-orderable-implies-locally-compact» (X := X) (h2 := h2) : LocallyCompactSpace TopologyByExample.OpenLongRay)
      | exact («conditional_rule.connected-linearly-orderable-implies-locally-compact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : LocallyCompactSpace TopologyByExample.OpenLongRay)
    have h191 : LocallyCompactSpace TopologyByExample.OpenLongRay := propLogicVXPYTCAQVOBL (PreconnectedSpace TopologyByExample.OpenLongRay) (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (LocallyCompactSpace TopologyByExample.OpenLongRay) factXDMCQXA3HQ2V Shared00.factDIAN5KLJY6EM h194
    exact h191
private theorem factK4F2RDOU36IF : TopologyByExample.CoreCompactSpace TopologyByExample.OpenLongRay :=
  propLogicOVQ5B3QYRHE2 _ _ factVUTYBJBPS52V (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem factL2UOZD3NXTJB : TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic7WQE6H76QIW7 _ _ _ _ Shared00.factDFBC6VVNNVOY factK4F2RDOU36IF («conditional_rule.one-point-compactification-core-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem factHLU6RL7CL7DB : LocallyCompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogicILAKSUV5ZV37 _ _ _ fact7CV2SSZQKW5S factL2UOZD3NXTJB (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact5O3L2SRUSC6J : LocallyCompactSpace (spKSRXBDYG42NH) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factHLU6RL7CL7DB Shared00.factLLXOBXNNHAVC («conditional_rule.sum-locally-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (sp7HT7MNS3RYUX)))
private theorem factIRJNHVM3POFG : ¬(TopologyByExample.CoherentSpace (spKSRXBDYG42NH)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factLOEXBYRG2VHU («conditional_rule.sum-coherent» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (sp7HT7MNS3RYUX)))
private theorem factNFTKTI36LGSI : ¬(SequentialSpace (spKSRXBDYG42NH)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factE763N4FKNJ4K («conditional_rule.sum-sequential» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (sp7HT7MNS3RYUX)))
private theorem factNTPKPBRYIIA5 : ¬(FrechetUrysohnSpace (spKSRXBDYG42NH)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factPKUXGHPLNBNU («conditional_rule.sum-frechet-urysohn» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (sp7HT7MNS3RYUX)))
private theorem factBICM7ZSAGPLV : ¬(FirstCountableTopology (spKSRXBDYG42NH)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factNHUPBJ6KSZDK («conditional_rule.sum-first-countable» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (sp7HT7MNS3RYUX)))
private theorem factN5XQ5LVD3UPR : ¬(TopologyByExample.SequentiallyDiscreteSpace (spKSRXBDYG42NH)) :=
  propLogicFV2LFWBCLOWO _ _ _ factO373RRIK74RY («conditional_rule.sum-sequentially-discrete» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (sp7HT7MNS3RYUX)))
private theorem factXPGU7KUEUW3V : ¬(TopologyByExample.CountablyTightSpace (spKSRXBDYG42NH)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factU3GB6ULNG6PR («conditional_rule.sum-countable-tightness» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (sp7HT7MNS3RYUX)))
private theorem factSK2LBBCDYZGY : T1Space (spXBHS5KDHFBD4) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact6Z42ATX3NRRR Shared00.factYQP7SNJRA4WB («conditional_rule.sum-t1» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (sp7HT7MNS3RYUX)))
private theorem factX2ZBMGCFPDJC : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spXBHS5KDHFBD4)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factC2G3VPR4RUIB («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (sp7HT7MNS3RYUX)))
private theorem factHAK6BIX6P547 : ¬(TopologyByExample.KCSpace (spXBHS5KDHFBD4)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factLLNJ35IC6ROZ («conditional_rule.sum-kc-space» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (sp7HT7MNS3RYUX)))
private theorem factBKZEX3PNYRN6 : ¬(TopologyByExample.KCSquare (spXBHS5KDHFBD4)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factFAETFYZVB4Q2 («conditional_rule.sum-kc-square» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (sp7HT7MNS3RYUX)))
private theorem factV2M4NPGXQEZC : ¬(T2Space (spXBHS5KDHFBD4)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factZQZ54IRGLDTG («conditional_rule.sum-t2» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (sp7HT7MNS3RYUX)))
private theorem factCSR4GMUNPZJM : ¬(CompactSpace (spXBHS5KDHFBD4)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factUT47LE5YPJP6 («conditional_rule.sum-compact» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (sp7HT7MNS3RYUX)))
private theorem fact3KTDJEUPLI3H : ¬(CountablyCompactSpace (spXBHS5KDHFBD4)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factPDIS6EVC2TD4 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (sp7HT7MNS3RYUX)))
private theorem factUAHDK7PWW5F3 : ¬(TopologyByExample.AnticompactSpace (spXBHS5KDHFBD4)) :=
  propLogicEORSNBC7IGRK _ _ _ factJG7B3VTNDXPA («conditional_rule.sum-anticompact» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (sp7HT7MNS3RYUX)))
private theorem fact5UXAAT3KTMCZ : LocallyCompactSpace (spXBHS5KDHFBD4) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factVBDBNNSAJO4U Shared00.factLLXOBXNNHAVC («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (sp7HT7MNS3RYUX)))
private theorem fact7VVTX4L4ZTEH : ¬(TopologyByExample.CoherentSpace (spXBHS5KDHFBD4)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factLOEXBYRG2VHU («conditional_rule.sum-coherent» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (sp7HT7MNS3RYUX)))
private theorem fact55OXQJNJZMWI : ¬(SequentialSpace (spXBHS5KDHFBD4)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factZ3JRNHWQW4BB («conditional_rule.sum-sequential» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (sp7HT7MNS3RYUX)))
private theorem factWA4XXWMKG5KJ : ¬(FrechetUrysohnSpace (spXBHS5KDHFBD4)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factEC6AXT7B3WQ5 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (sp7HT7MNS3RYUX)))
private theorem factYAZF2QJHTRUH : ¬(FirstCountableTopology (spXBHS5KDHFBD4)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factI2LCBSDFCM6W («conditional_rule.sum-first-countable» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (sp7HT7MNS3RYUX)))
private theorem factQRZY57ZWPKXD : ¬(TopologyByExample.SequentiallyDiscreteSpace (spXBHS5KDHFBD4)) :=
  propLogicEORSNBC7IGRK _ _ _ factO373RRIK74RY («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (sp7HT7MNS3RYUX)))
private theorem fact7BLQXXRK6Q3S : TopologyByExample.CountablyTightSpace (spXBHS5KDHFBD4) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factVM3IHNA7RER4 Shared00.fact23ATKOJBE77U («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (sp7HT7MNS3RYUX)))
private theorem factPJHPPWCSK6Q3 : T1Space (spYEXSZZNQOIMA) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factQSXSVQL6BMAJ Shared00.factDLKAG24ENTED («conditional_rule.sum-t1» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factA3SVYNFXGUZB : TopologyByExample.UniqueSequentialLimitsSpace (spYEXSZZNQOIMA) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factPRB4KIMGKBWB Shared00.fact3UA4PD7QY5GS («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factFWWKDLSPYEC7 : ¬(TopologyByExample.KCSpace (spYEXSZZNQOIMA)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact3ZMJO2IGG4YD («conditional_rule.sum-kc-space» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factQPTE5CQE3LBS : ¬(TopologyByExample.KCSquare (spYEXSZZNQOIMA)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factPWJPCA7KV5XN («conditional_rule.sum-kc-square» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factC26YLYJK2F7H : ¬(T2Space (spYEXSZZNQOIMA)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factQWEXSLR27UNP («conditional_rule.sum-t2» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factDI2EEH5E4E3Z : ¬(CompactSpace (spYEXSZZNQOIMA)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factWLNEIK6VD3PR («conditional_rule.sum-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factCCIBKK35VB3V : CountablyCompactSpace (spYEXSZZNQOIMA) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factXUETBPPR5ZK4 Shared00.factI3WSELDQ2GES («conditional_rule.sum-countably-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact63IUUIPZ4RH6 : ¬(TopologyByExample.AnticompactSpace (spYEXSZZNQOIMA)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factL6IAGEWTEG3R («conditional_rule.sum-anticompact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factE5S7OQ3OMBZU : ¬(LocallyCompactSpace (spYEXSZZNQOIMA)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factXSM2ICWFVGOG («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factONH3TWU4M4BX : TopologyByExample.CoherentSpace (spYEXSZZNQOIMA) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact4XLDXFVAOWJZ Shared00.factEYZ5PDFZILLW («conditional_rule.sum-coherent» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factRTBV5YUZ4NVA : ¬(SequentialSpace (spYEXSZZNQOIMA)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact5ZWCRTQ3K75I («conditional_rule.sum-sequential» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factEX2DLXBCP4OA : ¬(FrechetUrysohnSpace (spYEXSZZNQOIMA)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factPB23P7AA4FMT («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factJVS5SFM2QTX6 : ¬(FirstCountableTopology (spYEXSZZNQOIMA)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factMSFFISWBFGSQ («conditional_rule.sum-first-countable» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factEKIE3R74WIG6 : TopologyByExample.SequentiallyDiscreteSpace (spYEXSZZNQOIMA) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact6JIB6S4MMBAL Shared00.factO42ZVMWOG7OM («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factTLBMQZWXOAVX : ¬(TopologyByExample.CountablyTightSpace (spYEXSZZNQOIMA)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factMGKDNQX3R2NN («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact2SFLYZ626DOS : T1Space (spSSXPMBJP4XZZ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factU54EA26I3X4O Shared00.factDLKAG24ENTED («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factVXHQ3XIZ2NLH : TopologyByExample.UniqueSequentialLimitsSpace (spSSXPMBJP4XZZ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factSPENSDOJV2B5 Shared00.fact3UA4PD7QY5GS («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factA6XTDEWHR3FZ : ¬(TopologyByExample.KCSpace (spSSXPMBJP4XZZ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact3ZMJO2IGG4YD («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact6QPOA6PJDRLD : ¬(TopologyByExample.KCSquare (spSSXPMBJP4XZZ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factPWJPCA7KV5XN («conditional_rule.sum-kc-square» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factYZBDQHYOEUWD : ¬(T2Space (spSSXPMBJP4XZZ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factQWEXSLR27UNP («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factOJQ4IZJXYZCM : ¬(CompactSpace (spSSXPMBJP4XZZ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factJQVBATZEF2AA («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factCDC6CD7OO3XO : CountablyCompactSpace (spSSXPMBJP4XZZ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factV57I7D3BVCGR Shared00.factI3WSELDQ2GES («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factN7GSW6OYNYUQ : ¬(TopologyByExample.AnticompactSpace (spSSXPMBJP4XZZ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factL6IAGEWTEG3R («conditional_rule.sum-anticompact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factZHQ65EJFEVCY : LocallyCompactSpace (spSSXPMBJP4XZZ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factAMM3WOYIQXUO Shared00.factEUP6TDRAMSBZ («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact32MIBNPT3K6L : TopologyByExample.CoherentSpace (spSSXPMBJP4XZZ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factYEZA6BJT2KIO Shared00.factEYZ5PDFZILLW («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factP33LTV3DOBS7 : ¬(SequentialSpace (spSSXPMBJP4XZZ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact5ZWCRTQ3K75I («conditional_rule.sum-sequential» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factJHHFBI3NTXXQ : ¬(FrechetUrysohnSpace (spSSXPMBJP4XZZ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factPB23P7AA4FMT («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factKRDHDWZNPUE5 : ¬(FirstCountableTopology (spSSXPMBJP4XZZ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factMSFFISWBFGSQ («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact52QQQSCDNHD4 : ¬(TopologyByExample.SequentiallyDiscreteSpace (spSSXPMBJP4XZZ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factIREOCIXPX6NF («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factQJ2KYWJPUWMO : ¬(TopologyByExample.CountablyTightSpace (spSSXPMBJP4XZZ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factMGKDNQX3R2NN («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact3UKDDB7VUDTV : T1Space (spZSOFDPCPSZRT) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact2LXMHJJELKX3 Shared00.factDLKAG24ENTED («conditional_rule.sum-t1» (X := (TopologyByExample.WeakPPointDeletion)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factAXDH4EEY6CX6 : TopologyByExample.UniqueSequentialLimitsSpace (spZSOFDPCPSZRT) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factBV7YQ4QO5ZAD Shared00.fact3UA4PD7QY5GS («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.WeakPPointDeletion)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factUQJSFQTJYA2A : ¬(TopologyByExample.KCSpace (spZSOFDPCPSZRT)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact3ZMJO2IGG4YD («conditional_rule.sum-kc-space» (X := (TopologyByExample.WeakPPointDeletion)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact7QQOEWU57R37 : ¬(TopologyByExample.KCSquare (spZSOFDPCPSZRT)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factPWJPCA7KV5XN («conditional_rule.sum-kc-square» (X := (TopologyByExample.WeakPPointDeletion)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factIS5JKQREIPA2 : ¬(T2Space (spZSOFDPCPSZRT)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factQWEXSLR27UNP («conditional_rule.sum-t2» (X := (TopologyByExample.WeakPPointDeletion)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact3SOSIHRBWAPT : ¬(CompactSpace (spZSOFDPCPSZRT)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factZUEX2OAEWYEH («conditional_rule.sum-compact» (X := (TopologyByExample.WeakPPointDeletion)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factFYUEBM2FIAI4 : CountablyCompactSpace (spZSOFDPCPSZRT) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factZB4NPVOTQ4UT Shared00.factI3WSELDQ2GES («conditional_rule.sum-countably-compact» (X := (TopologyByExample.WeakPPointDeletion)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factQVKWCIVZUXZO : ¬(TopologyByExample.AnticompactSpace (spZSOFDPCPSZRT)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factL6IAGEWTEG3R («conditional_rule.sum-anticompact» (X := (TopologyByExample.WeakPPointDeletion)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factHWEHXRRMGOFF : LocallyCompactSpace (spZSOFDPCPSZRT) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factZWUUHRV2KPNY Shared00.factEUP6TDRAMSBZ («conditional_rule.sum-locally-compact» (X := (TopologyByExample.WeakPPointDeletion)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factUKHYRJPQC4FN : TopologyByExample.CoherentSpace TopologyByExample.WeakPPointDeletion :=
  propLogicOVQ5B3QYRHE2 _ _ Shared00.factZ3DJEBZKDZMP (fun _ ↦ «conditional_rule.regular-implies-coherent» (X := (TopologyByExample.WeakPPointDeletion)))
private theorem fact2RCE255RBTPK : TopologyByExample.CoherentSpace (spZSOFDPCPSZRT) :=
  propLogicWZFWVUAVDWQS _ _ _ factUKHYRJPQC4FN Shared00.factEYZ5PDFZILLW («conditional_rule.sum-coherent» (X := (TopologyByExample.WeakPPointDeletion)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factRNLRKSSGKA6P : ¬(SequentialSpace (spZSOFDPCPSZRT)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact5ZWCRTQ3K75I («conditional_rule.sum-sequential» (X := (TopologyByExample.WeakPPointDeletion)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact62WK2LF7MEEH : ¬(FrechetUrysohnSpace (spZSOFDPCPSZRT)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factPB23P7AA4FMT («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.WeakPPointDeletion)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factIMF7PJK3GXUR : ¬(FirstCountableTopology (spZSOFDPCPSZRT)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factMSFFISWBFGSQ («conditional_rule.sum-first-countable» (X := (TopologyByExample.WeakPPointDeletion)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factIWBDWMCYE6DO : TopologyByExample.SequentiallyDiscreteSpace (spZSOFDPCPSZRT) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factOMPQCHB3MMDF Shared00.factO42ZVMWOG7OM («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.WeakPPointDeletion)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact2RRUOBQQJK42 : ¬(TopologyByExample.CountablyTightSpace (spZSOFDPCPSZRT)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factMGKDNQX3R2NN («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.WeakPPointDeletion)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factO6NHCU7QGMR5 : T1Space (spGPHGWJBHAQ6A) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factW4GWKEEKABAF Shared00.factQSXSVQL6BMAJ («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem factGEFEHSKUCTIR : TopologyByExample.UniqueSequentialLimitsSpace (spGPHGWJBHAQ6A) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factSX5TO6WAI4PI Shared00.factPRB4KIMGKBWB («conditional_rule.sum-unique-sequential-limits» (X := (Circle × Circle)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem factY2TFCWKWIWRQ : TopologyByExample.KCSpace (spGPHGWJBHAQ6A) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factTZBMATUQQ5D3 Shared00.factNDFQR2IQAQEK («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem factCUFF6KXWDET4 : TopologyByExample.KCSquare (spGPHGWJBHAQ6A) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact27UGMAN2WHVB Shared00.factM6EHMKDC7VNU («conditional_rule.sum-kc-square» (X := (Circle × Circle)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem factXIXIJDVESH72 : T2Space (spGPHGWJBHAQ6A) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factDOUG2WRTL3ZT Shared00.factMCJOADYL7PFF («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact63IGTT2ZNG2N : ¬(CompactSpace (spGPHGWJBHAQ6A)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factWLNEIK6VD3PR («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem factO34DKZFVKJJ2 : CountablyCompactSpace (spGPHGWJBHAQ6A) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factZN2TIXAV66D2 Shared00.factXUETBPPR5ZK4 («conditional_rule.sum-countably-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem factE2722HSWXWUZ : ¬(TopologyByExample.AnticompactSpace (spGPHGWJBHAQ6A)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factLGLNZM2AULND («conditional_rule.sum-anticompact» (X := (Circle × Circle)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem factWGKAHUKA5DHH : ¬(LocallyCompactSpace (spGPHGWJBHAQ6A)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factXSM2ICWFVGOG («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact6PIO424YOG3F : TopologyByExample.CoherentSpace (spGPHGWJBHAQ6A) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factI3BSUZY7OBM2 Shared00.fact4XLDXFVAOWJZ («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact4Z2H7N6AG6YO : ¬(SequentialSpace (spGPHGWJBHAQ6A)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact5T5CQYE5CMMU («conditional_rule.sum-sequential» (X := (Circle × Circle)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem factJQJWGWABQ3CP : ¬(FrechetUrysohnSpace (spGPHGWJBHAQ6A)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factDBAOQKYJF2O5 («conditional_rule.sum-frechet-urysohn» (X := (Circle × Circle)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem factETG4K4SBH4X2 : ¬(FirstCountableTopology (spGPHGWJBHAQ6A)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factQ2VH4N27JPK3 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem factT77ZXI54GGTT : ¬(TopologyByExample.SequentiallyDiscreteSpace (spGPHGWJBHAQ6A)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factHNFL4OAKPEWS («conditional_rule.sum-sequentially-discrete» (X := (Circle × Circle)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact77TKWGYWN7LG : ¬(TopologyByExample.CountablyTightSpace (spGPHGWJBHAQ6A)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factER6MPWL3VQ5M («conditional_rule.sum-countable-tightness» (X := (Circle × Circle)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem factTDGYNQBOV3Q7 : T2Space (Ultrafilter ℕ) := inferInstance
private theorem factX2WFOQR5ELSD : T1Space (Ultrafilter ℕ) :=
  propLogicOVQ5B3QYRHE2 _ _ factTDGYNQBOV3Q7 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Ultrafilter ℕ)))
private theorem factNLJKCOY3BEB3 : T1Space (sp36REO5DMLEQX) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factQSXSVQL6BMAJ factX2WFOQR5ELSD («conditional_rule.sum-t1» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (Ultrafilter ℕ)))
private theorem fact57GCC743HJQ2 : TopologyByExample.KCSpace (Ultrafilter ℕ) :=
  propLogicOVQ5B3QYRHE2 _ _ factTDGYNQBOV3Q7 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (Ultrafilter ℕ)))
private theorem factPZ7GMFCQFJTM : TopologyByExample.UniqueSequentialLimitsSpace (Ultrafilter ℕ) :=
  propLogic2ONNXVYZFURY _ _ fact57GCC743HJQ2 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (Ultrafilter ℕ)))
private theorem factXU45TZTMDCEJ : TopologyByExample.UniqueSequentialLimitsSpace (sp36REO5DMLEQX) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factPRB4KIMGKBWB factPZ7GMFCQFJTM («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (Ultrafilter ℕ)))
private theorem fact27ITG2DV7FNT : TopologyByExample.KCSpace (sp36REO5DMLEQX) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factNDFQR2IQAQEK fact57GCC743HJQ2 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (Ultrafilter ℕ)))
private theorem fact2BH6GXJHCAF3 : TopologyByExample.KCSquare (Ultrafilter ℕ) :=
  propLogicOVQ5B3QYRHE2 _ _ factTDGYNQBOV3Q7 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (Ultrafilter ℕ)))
private theorem factVQB6OY47AMLV : TopologyByExample.KCSquare (sp36REO5DMLEQX) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factM6EHMKDC7VNU fact2BH6GXJHCAF3 («conditional_rule.sum-kc-square» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (Ultrafilter ℕ)))
private theorem factJ6PYJZXTML2U : T2Space (sp36REO5DMLEQX) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factMCJOADYL7PFF factTDGYNQBOV3Q7 («conditional_rule.sum-t2» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (Ultrafilter ℕ)))
private theorem factMP6KBB3ZBJAD : ¬(CompactSpace (sp36REO5DMLEQX)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factWLNEIK6VD3PR («conditional_rule.sum-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (Ultrafilter ℕ)))
private theorem factXWL4VDCORLLL : CompactSpace (Ultrafilter ℕ) := inferInstance
private theorem factEAO6A2T7Y3OF : CountablyCompactSpace (Ultrafilter ℕ) :=
  propLogic2ONNXVYZFURY _ _ factXWL4VDCORLLL (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Ultrafilter ℕ)))
private theorem factIFWST3BR2QZT : CountablyCompactSpace (sp36REO5DMLEQX) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factXUETBPPR5ZK4 factEAO6A2T7Y3OF («conditional_rule.sum-countably-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (Ultrafilter ℕ)))
private theorem factGUNGVOBZD4ER : SigmaCompactSpace (Ultrafilter ℕ) :=
  propLogic2ONNXVYZFURY _ _ factXWL4VDCORLLL (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Ultrafilter ℕ)))
private theorem factAIQ727OIR46D : ¬(Cardinal.mk (Ultrafilter ℕ) < Cardinal.continuum) := TopologyByExample.UltrafilterCardinalities.stoneCech_not_less
private theorem factYJGVYMYS7DYE : ¬(Countable (Ultrafilter ℕ)) :=
  propLogicBTI3WTX5LYSO _ _ factAIQ727OIR46D (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (Ultrafilter ℕ)))
private theorem factCPQ72SXFAZY2 : ¬(TopologyByExample.AnticompactSpace (Ultrafilter ℕ)) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factGUNGVOBZD4ER factYJGVYMYS7DYE (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (Ultrafilter ℕ)))
private theorem factNP6K44ZTVWHX : ¬(TopologyByExample.AnticompactSpace (sp36REO5DMLEQX)) :=
  propLogicFV2LFWBCLOWO _ _ _ factCPQ72SXFAZY2 («conditional_rule.sum-anticompact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (Ultrafilter ℕ)))
private theorem factI2ECH4B7S3OI : ¬(LocallyCompactSpace (sp36REO5DMLEQX)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factXSM2ICWFVGOG («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (Ultrafilter ℕ)))
private theorem fact625UULXUUVFE : TopologyByExample.CoherentSpace (Ultrafilter ℕ) :=
  propLogicOVQ5B3QYRHE2 _ _ fact57GCC743HJQ2 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (Ultrafilter ℕ)))
private theorem factYAPH5DKT45KU : TopologyByExample.CoherentSpace (sp36REO5DMLEQX) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact4XLDXFVAOWJZ fact625UULXUUVFE («conditional_rule.sum-coherent» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (Ultrafilter ℕ)))
private theorem factDOYGXF4JPXXK : ¬(SequentialSpace (sp36REO5DMLEQX)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact5T5CQYE5CMMU («conditional_rule.sum-sequential» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (Ultrafilter ℕ)))
private theorem factQPXNSPBHY66F : ¬(FrechetUrysohnSpace (sp36REO5DMLEQX)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factDBAOQKYJF2O5 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (Ultrafilter ℕ)))
private theorem factFMJQX2IBW4XR : ¬(FirstCountableTopology (sp36REO5DMLEQX)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factQ2VH4N27JPK3 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (Ultrafilter ℕ)))
private theorem fact5VIN3CRV23SN : ExtremallyDisconnected (Ultrafilter ℕ) := TopologyByExample.StoneCechNaturals.extremallyDisconnected
private theorem fact5TZXO4HW4DPB : TopologyByExample.SequentiallyDiscreteSpace (Ultrafilter ℕ) :=
  propLogicB6XQEAJICZUX _ _ _ fact5VIN3CRV23SN factTDGYNQBOV3Q7 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (Ultrafilter ℕ)))
private theorem factMBSDCMCEQIZ6 : TopologyByExample.SequentiallyDiscreteSpace (sp36REO5DMLEQX) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact6JIB6S4MMBAL fact5TZXO4HW4DPB («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (Ultrafilter ℕ)))
private theorem factRJIHHLAHOWKT : ¬(TopologyByExample.CountablyTightSpace (sp36REO5DMLEQX)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factER6MPWL3VQ5M («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (Ultrafilter ℕ)))
private theorem fact22V5ERSVV4LU : T1Space (spML73WGA74ITA) :=
  propLogicWZFWVUAVDWQS _ _ _ factX2WFOQR5ELSD Shared00.fact2LXMHJJELKX3 («conditional_rule.sum-t1» (X := (Ultrafilter ℕ)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem factHXNPQZWNYHRQ : TopologyByExample.UniqueSequentialLimitsSpace (spML73WGA74ITA) :=
  propLogicWZFWVUAVDWQS _ _ _ factPZ7GMFCQFJTM Shared00.factBV7YQ4QO5ZAD («conditional_rule.sum-unique-sequential-limits» (X := (Ultrafilter ℕ)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem factBORAQY426LM6 : TopologyByExample.KCSpace TopologyByExample.WeakPPointDeletion :=
  propLogicOVQ5B3QYRHE2 _ _ Shared00.factXKU23KQIDX62 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.WeakPPointDeletion)))
private theorem factQE5LDFGCMDF3 : TopologyByExample.KCSpace (spML73WGA74ITA) :=
  propLogicWZFWVUAVDWQS _ _ _ fact57GCC743HJQ2 factBORAQY426LM6 («conditional_rule.sum-kc-space» (X := (Ultrafilter ℕ)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem factMIWIH5CNMFZ7 : TopologyByExample.KCSquare TopologyByExample.WeakPPointDeletion :=
  propLogicOVQ5B3QYRHE2 _ _ Shared00.factXKU23KQIDX62 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (TopologyByExample.WeakPPointDeletion)))
private theorem factB7FZYVEQKYNA : TopologyByExample.KCSquare (spML73WGA74ITA) :=
  propLogicWZFWVUAVDWQS _ _ _ fact2BH6GXJHCAF3 factMIWIH5CNMFZ7 («conditional_rule.sum-kc-square» (X := (Ultrafilter ℕ)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem factIR3K5VBQZKF5 : T2Space (spML73WGA74ITA) :=
  propLogicWZFWVUAVDWQS _ _ _ factTDGYNQBOV3Q7 Shared00.factXKU23KQIDX62 («conditional_rule.sum-t2» (X := (Ultrafilter ℕ)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem factD5ZSGQFUNLYI : ¬(CompactSpace (spML73WGA74ITA)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factZUEX2OAEWYEH («conditional_rule.sum-compact» (X := (Ultrafilter ℕ)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem factQ66XJ5JEL6OP : CountablyCompactSpace (spML73WGA74ITA) :=
  propLogicWZFWVUAVDWQS _ _ _ factEAO6A2T7Y3OF Shared00.factZB4NPVOTQ4UT («conditional_rule.sum-countably-compact» (X := (Ultrafilter ℕ)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem factH7RWF6E7CGQU : ¬(TopologyByExample.AnticompactSpace (spML73WGA74ITA)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factCPQ72SXFAZY2 («conditional_rule.sum-anticompact» (X := (Ultrafilter ℕ)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem factMVVSNA5V63LV : WeaklyLocallyCompactSpace (Ultrafilter ℕ) :=
  propLogic2ONNXVYZFURY _ _ factXWL4VDCORLLL (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Ultrafilter ℕ)))
private theorem factMSKRPQGXN6LC : RegularSpace (Ultrafilter ℕ) :=
  propLogicNA4FZDH3CX7X _ _ _ factTDGYNQBOV3Q7 factMVVSNA5V63LV (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (Ultrafilter ℕ)))
private theorem factK2OB2TUCKQN7 : LocallyCompactSpace (Ultrafilter ℕ) :=
  propLogicNA4FZDH3CX7X _ _ _ factMSKRPQGXN6LC factMVVSNA5V63LV (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (Ultrafilter ℕ)))
private theorem factNOGBQ2JB542R : LocallyCompactSpace (spML73WGA74ITA) :=
  propLogicWZFWVUAVDWQS _ _ _ factK2OB2TUCKQN7 Shared00.factZWUUHRV2KPNY («conditional_rule.sum-locally-compact» (X := (Ultrafilter ℕ)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem factP33Z5M4HPLDY : TopologyByExample.CoherentSpace (spML73WGA74ITA) :=
  propLogicWZFWVUAVDWQS _ _ _ fact625UULXUUVFE factUKHYRJPQC4FN («conditional_rule.sum-coherent» (X := (Ultrafilter ℕ)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem factDTEWA4Z4YROV : ¬(SeqCompactSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_seqCompactSpace
private theorem factWFVOYKMJBGJ4 : ¬(SequentialSpace (Ultrafilter ℕ)) :=
  propLogicYBXLQPAK6EFF _ _ _ factEAO6A2T7Y3OF factDTEWA4Z4YROV (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (Ultrafilter ℕ)))
private theorem factQCV3UFZ6UKEW : ¬(SequentialSpace (spML73WGA74ITA)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factWFVOYKMJBGJ4 («conditional_rule.sum-sequential» (X := (Ultrafilter ℕ)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem factVAETURBQYAYU : ¬(TopologyByExample.ScatteredSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_scatteredSpace
private theorem factIFNFRNNUX6ZM : ¬(DiscreteTopology (Ultrafilter ℕ)) :=
  propLogicHSOW4744KAQM _ _ factVAETURBQYAYU (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Ultrafilter ℕ)))
private theorem fact3M5UMUXYE27A : ¬(FrechetUrysohnSpace (Ultrafilter ℕ)) :=
  propLogic7P4VMALEVM6E _ _ _ fact5TZXO4HW4DPB factIFNFRNNUX6ZM (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (Ultrafilter ℕ)))
private theorem factHJRCBSCTUB43 : ¬(FrechetUrysohnSpace (spML73WGA74ITA)) :=
  propLogic6LDRQV7FJAA5 _ _ _ fact3M5UMUXYE27A («conditional_rule.sum-frechet-urysohn» (X := (Ultrafilter ℕ)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem fact5UZ57QWPZUBX : ¬(Cardinal.mk (Ultrafilter ℕ) = Cardinal.continuum) := TopologyByExample.UltrafilterCardinalities.stoneCech_not_continuum
private theorem fact2YXUBE4R6AJA : ¬(Cardinal.mk (Ultrafilter ℕ) ≤ Cardinal.continuum) :=
  propLogicNBUBIG26CRZ5 _ _ _ factAIQ727OIR46D fact5UZ57QWPZUBX (fun h1 h2 ↦ «conditional_rule.cardinality-at-most-c-not-less-implies-cardinality-c» (X := (Ultrafilter ℕ)) (h1 := h1) (h2 := h2))
private theorem factHIL5WOU5KOZK : ¬(FirstCountableTopology (Ultrafilter ℕ)) :=
  propLogicDDLLHAHM7F4X _ _ _ _ factXWL4VDCORLLL factX2WFOQR5ELSD fact2YXUBE4R6AJA (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (Ultrafilter ℕ)))
private theorem fact5VSX3YJZLHPC : ¬(FirstCountableTopology (spML73WGA74ITA)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factHIL5WOU5KOZK («conditional_rule.sum-first-countable» (X := (Ultrafilter ℕ)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem fact5XUOFNJ2MAHA : TopologyByExample.SequentiallyDiscreteSpace (spML73WGA74ITA) :=
  propLogicWZFWVUAVDWQS _ _ _ fact5TZXO4HW4DPB Shared00.factOMPQCHB3MMDF («conditional_rule.sum-sequentially-discrete» (X := (Ultrafilter ℕ)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem factHLGQK4BN62LA : TopologyByExample.FSpace (Ultrafilter ℕ) :=
  propLogic2ONNXVYZFURY _ _ fact5VIN3CRV23SN (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (Ultrafilter ℕ)))
private theorem factW26YMEOFYJSX : ¬(Finite (Ultrafilter ℕ)) :=
  propLogicBTI3WTX5LYSO _ _ factYJGVYMYS7DYE (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Ultrafilter ℕ)))
private theorem factITREWGOGLFLI : TopologyByExample.ContainsBetaNat (Ultrafilter ℕ) :=
  propLogicGNMDZKDMK7SW _ _ _ _ _ factHLGQK4BN62LA factXWL4VDCORLLL factTDGYNQBOV3Q7 factW26YMEOFYJSX (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (Ultrafilter ℕ)) (h4 := h4))
private theorem factWGMODQAWHN36 : ¬(TopologyByExample.CountablyTightSpace (Ultrafilter ℕ)) :=
  propLogic5WFBFOOQH3TN _ _ factITREWGOGLFLI (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (Ultrafilter ℕ)))
private theorem fact3V7M4GXSSZO5 : ¬(TopologyByExample.CountablyTightSpace (spML73WGA74ITA)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factWGMODQAWHN36 («conditional_rule.sum-countable-tightness» (X := (Ultrafilter ℕ)) (Y := (TopologyByExample.WeakPPointDeletion)))
-- 000000000100000: sum(real-scott, novak-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness5 : (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.NovakSpace.Carrier))) ∧ (¬(SequentialSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.NovakSpace.Carrier)))) := ⟨fact5IVLHYVVW4AR, factAA2EMJDQGIXK, factANYOE2OSATFZ, factSLPFJNJ27AXW, factG5IQZJ4JPG6R, factL6BWKOD5UCRX, factXWUWHL2TOIPV, factPSUZYZSEB2JM, factH554VRJSRGND, factKDXQIWDOZ226, factRUMOZBRG7MQP, factP7QKRHG7CF44, factDU2MUVSDRRDL, factKXYO2D2L745T, factMGXOADKJDGUO⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises5 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.NovakSpace.Carrier)) = (fun i ↦ (512 : Nat).testBit i.val) :=
  Core.mk_realises 512 (dec_false fact5IVLHYVVW4AR) (dec_false factAA2EMJDQGIXK) (dec_false factANYOE2OSATFZ) (dec_false factSLPFJNJ27AXW) (dec_false factG5IQZJ4JPG6R) (dec_false factL6BWKOD5UCRX) (dec_false factXWUWHL2TOIPV) (dec_false factPSUZYZSEB2JM) (dec_false factH554VRJSRGND) (dec_true factKDXQIWDOZ226) (dec_false factRUMOZBRG7MQP) (dec_false factP7QKRHG7CF44) (dec_false factDU2MUVSDRRDL) (dec_false factKXYO2D2L745T) (dec_false factMGXOADKJDGUO)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow5 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (512 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.NovakSpace.Carrier)), inferInstance, realises5⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.NovakSpace.Carrier))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.NovakSpace.Carrier)), inferInstance, ?_⟩
    exact Core.mk_realises 512 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact5IVLHYVVW4AR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factAA2EMJDQGIXK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factANYOE2OSATFZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factSLPFJNJ27AXW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factG5IQZJ4JPG6R)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factL6BWKOD5UCRX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr factXWUWHL2TOIPV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factPSUZYZSEB2JM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factH554VRJSRGND)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factKDXQIWDOZ226)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factRUMOZBRG7MQP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factP7QKRHG7CF44)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factDU2MUVSDRRDL)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factKXYO2D2L745T)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr factMGXOADKJDGUO))
-- 000000001111101: real-scott
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness19 : (¬(T1Space TopologyByExample.RealScottSpace)) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.RealScottSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.RealScottSpace)) ∧ (¬(TopologyByExample.KCSquare TopologyByExample.RealScottSpace)) ∧ (¬(T2Space TopologyByExample.RealScottSpace)) ∧ (¬(CompactSpace TopologyByExample.RealScottSpace)) ∧ (¬(CountablyCompactSpace TopologyByExample.RealScottSpace)) ∧ (¬(TopologyByExample.AnticompactSpace TopologyByExample.RealScottSpace)) ∧ (LocallyCompactSpace TopologyByExample.RealScottSpace) ∧ (TopologyByExample.CoherentSpace TopologyByExample.RealScottSpace) ∧ (SequentialSpace TopologyByExample.RealScottSpace) ∧ (FrechetUrysohnSpace TopologyByExample.RealScottSpace) ∧ (FirstCountableTopology TopologyByExample.RealScottSpace) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.RealScottSpace)) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.RealScottSpace) := ⟨factOZUTFAARMLH2, fact6PDP6UN2DJBM, factZH6GCCE7UYYR, factO7E5DW2RYAF4, factGLJRGPXWSKR3, factR3FK7274H42B, fact3W2VAAK4NOUO, factD3VVVRIZ4CO2, fact52HZQU5EYRVH, factPDHUJRWYDUNT, factMQD2Y2FAZ4IC, factVYLKMY4S7B7I, factDJGU3J7EZBV3, factOPKHIBIXO2PG, factDHTKYKDVRUIK⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises19 : Core.studyRow (TopologyByExample.RealScottSpace) = (fun i ↦ (24320 : Nat).testBit i.val) :=
  Core.mk_realises 24320 (dec_false factOZUTFAARMLH2) (dec_false fact6PDP6UN2DJBM) (dec_false factZH6GCCE7UYYR) (dec_false factO7E5DW2RYAF4) (dec_false factGLJRGPXWSKR3) (dec_false factR3FK7274H42B) (dec_false fact3W2VAAK4NOUO) (dec_false factD3VVVRIZ4CO2) (dec_true fact52HZQU5EYRVH) (dec_true factPDHUJRWYDUNT) (dec_true factMQD2Y2FAZ4IC) (dec_true factVYLKMY4S7B7I) (dec_true factDJGU3J7EZBV3) (dec_false factOPKHIBIXO2PG) (dec_true factDHTKYKDVRUIK)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow19 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (24320 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.RealScottSpace), inferInstance, realises19⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.RealScottSpace)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.RealScottSpace), inferInstance, ?_⟩
    exact Core.mk_realises 24320 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr factOZUTFAARMLH2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact6PDP6UN2DJBM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factZH6GCCE7UYYR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factO7E5DW2RYAF4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factGLJRGPXWSKR3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factR3FK7274H42B)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact3W2VAAK4NOUO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factD3VVVRIZ4CO2)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact52HZQU5EYRVH)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factPDHUJRWYDUNT)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr factMQD2Y2FAZ4IC)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr factVYLKMY4S7B7I)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr factDJGU3J7EZBV3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factOPKHIBIXO2PG)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factDHTKYKDVRUIK))
-- 000000010100000: sum(novak-space, divisor-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness20 : (¬(T1Space ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DivisorTopology)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DivisorTopology)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DivisorTopology)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DivisorTopology)))) ∧ (¬(T2Space ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DivisorTopology)))) ∧ (¬(CompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DivisorTopology)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DivisorTopology)))) ∧ (TopologyByExample.AnticompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DivisorTopology))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DivisorTopology)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DivisorTopology))) ∧ (¬(SequentialSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DivisorTopology)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DivisorTopology)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DivisorTopology)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DivisorTopology)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DivisorTopology)))) := ⟨factGOW3WMTEFCJC, factVNRQHQQ6K3NI, factR2F2JNI5IH27, factXHSIRUXFIK2R, factIW44DO6K3LJX, factVBIGYQIPJ5BA, factHONL5VJLVDBB, fact5AQNKVFFIDXV, factYWPHNEAFXNLI, factEM4BA4NICETD, factE7B6LBVS4VM7, factBGDLK2JDXIUS, factGSMJDYE4MIYJ, fact5LBDJPYJUIR7, fact6JO5A2MF64QM⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises20 : Core.studyRow ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DivisorTopology)) = (fun i ↦ (640 : Nat).testBit i.val) :=
  Core.mk_realises 640 (dec_false factGOW3WMTEFCJC) (dec_false factVNRQHQQ6K3NI) (dec_false factR2F2JNI5IH27) (dec_false factXHSIRUXFIK2R) (dec_false factIW44DO6K3LJX) (dec_false factVBIGYQIPJ5BA) (dec_false factHONL5VJLVDBB) (dec_true fact5AQNKVFFIDXV) (dec_false factYWPHNEAFXNLI) (dec_true factEM4BA4NICETD) (dec_false factE7B6LBVS4VM7) (dec_false factBGDLK2JDXIUS) (dec_false factGSMJDYE4MIYJ) (dec_false fact5LBDJPYJUIR7) (dec_false fact6JO5A2MF64QM)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow20 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (640 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DivisorTopology)), inferInstance, realises20⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DivisorTopology))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DivisorTopology)), inferInstance, ?_⟩
    exact Core.mk_realises 640 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr factGOW3WMTEFCJC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factVNRQHQQ6K3NI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factR2F2JNI5IH27)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factXHSIRUXFIK2R)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factIW44DO6K3LJX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factVBIGYQIPJ5BA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr factHONL5VJLVDBB)) (dec_true ((TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph).mpr fact5AQNKVFFIDXV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factYWPHNEAFXNLI)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factEM4BA4NICETD)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factE7B6LBVS4VM7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factBGDLK2JDXIUS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factGSMJDYE4MIYJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact5LBDJPYJUIR7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact6JO5A2MF64QM))
-- 000000011111101: divisor-topology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness22 : (¬(T1Space TopologyByExample.DivisorTopology)) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.DivisorTopology)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.DivisorTopology)) ∧ (¬(TopologyByExample.KCSquare TopologyByExample.DivisorTopology)) ∧ (¬(T2Space TopologyByExample.DivisorTopology)) ∧ (¬(CompactSpace TopologyByExample.DivisorTopology)) ∧ (¬(CountablyCompactSpace TopologyByExample.DivisorTopology)) ∧ (TopologyByExample.AnticompactSpace TopologyByExample.DivisorTopology) ∧ (LocallyCompactSpace TopologyByExample.DivisorTopology) ∧ (TopologyByExample.CoherentSpace TopologyByExample.DivisorTopology) ∧ (SequentialSpace TopologyByExample.DivisorTopology) ∧ (FrechetUrysohnSpace TopologyByExample.DivisorTopology) ∧ (FirstCountableTopology TopologyByExample.DivisorTopology) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DivisorTopology)) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.DivisorTopology) := ⟨factGROSQFJWFEKZ, factU3UONNFTULDB, factL23RQORYPNZ5, factCNCHIQJH7B6N, factUPOF4VLFT34A, factQCUV6CKZI2NY, factSPZCQVDXTPO5, factIFBPW5J5LTKT, factH63NZ3PBXCQV, factL4LYX5FMF73O, factBNDYEMIMEZE3, factP3PTTGO2ME5I, factIFLXWVCEJ5XV, fact3OIAV56YRQR4, factOSS65ODAI4RO⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises22 : Core.studyRow (TopologyByExample.DivisorTopology) = (fun i ↦ (24448 : Nat).testBit i.val) :=
  Core.mk_realises 24448 (dec_false factGROSQFJWFEKZ) (dec_false factU3UONNFTULDB) (dec_false factL23RQORYPNZ5) (dec_false factCNCHIQJH7B6N) (dec_false factUPOF4VLFT34A) (dec_false factQCUV6CKZI2NY) (dec_false factSPZCQVDXTPO5) (dec_true factIFBPW5J5LTKT) (dec_true factH63NZ3PBXCQV) (dec_true factL4LYX5FMF73O) (dec_true factBNDYEMIMEZE3) (dec_true factP3PTTGO2ME5I) (dec_true factIFLXWVCEJ5XV) (dec_false fact3OIAV56YRQR4) (dec_true factOSS65ODAI4RO)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow22 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (24448 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.DivisorTopology), inferInstance, realises22⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.DivisorTopology)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.DivisorTopology), inferInstance, ?_⟩
    exact Core.mk_realises 24448 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr factGROSQFJWFEKZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factU3UONNFTULDB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factL23RQORYPNZ5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factCNCHIQJH7B6N)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factUPOF4VLFT34A)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factQCUV6CKZI2NY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr factSPZCQVDXTPO5)) (dec_true ((TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph).mpr factIFBPW5J5LTKT)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr factH63NZ3PBXCQV)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factL4LYX5FMF73O)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr factBNDYEMIMEZE3)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr factP3PTTGO2ME5I)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr factIFLXWVCEJ5XV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact3OIAV56YRQR4)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factOSS65ODAI4RO))
-- 100000000000000: sum(novak-space, line-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness66 : (T1Space ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(T2Space ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(CompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(SequentialSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.LineWithOrigins Bool)))) := ⟨fact6ULKPRQHM5SR, factZYOEEY2OFXR7, factL4K6ZZAT56LT, factVHFLH5RPRH2W, factB3KXYQUS75TA, factG5EWBOS54C22, factK3XWT4NP2V2C, factV4RWTSUNRWXN, factRMCTDWKLMUD3, factI52YYBCB7HXB, factRHZWIYRFPXAX, fact7EGZANVEPX5F, factQXPBR7ZHWBI5, fact4A3QNAGIPAJZ, factJSBSTRCT4KGV⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises66 : Core.studyRow ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.LineWithOrigins Bool)) = (fun i ↦ (1 : Nat).testBit i.val) :=
  Core.mk_realises 1 (dec_true fact6ULKPRQHM5SR) (dec_false factZYOEEY2OFXR7) (dec_false factL4K6ZZAT56LT) (dec_false factVHFLH5RPRH2W) (dec_false factB3KXYQUS75TA) (dec_false factG5EWBOS54C22) (dec_false factK3XWT4NP2V2C) (dec_false factV4RWTSUNRWXN) (dec_false factRMCTDWKLMUD3) (dec_false factI52YYBCB7HXB) (dec_false factRHZWIYRFPXAX) (dec_false fact7EGZANVEPX5F) (dec_false factQXPBR7ZHWBI5) (dec_false fact4A3QNAGIPAJZ) (dec_false factJSBSTRCT4KGV)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow66 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (1 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.LineWithOrigins Bool)), inferInstance, realises66⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.LineWithOrigins Bool))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.LineWithOrigins Bool)), inferInstance, ?_⟩
    exact Core.mk_realises 1 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact6ULKPRQHM5SR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factZYOEEY2OFXR7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factL4K6ZZAT56LT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factVHFLH5RPRH2W)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factB3KXYQUS75TA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factG5EWBOS54C22)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr factK3XWT4NP2V2C)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factV4RWTSUNRWXN)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factRMCTDWKLMUD3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr factI52YYBCB7HXB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factRHZWIYRFPXAX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact7EGZANVEPX5F)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factQXPBR7ZHWBI5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact4A3QNAGIPAJZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr factJSBSTRCT4KGV))
-- 100000001000000: sum(long-circle, line-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness76 : (T1Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.KCSquare ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(CompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(CountablyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.AnticompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (LocallyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(SequentialSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(FrechetUrysohnSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool)))) := ⟨fact4VRORO3ZGJOL, factAFA6LXCRUJOT, factVXNAXBPON56R, factZAT6BAYEIMLY, factUK3VR3ZVPQ4G, fact4IA2PT6PGMCJ, factDOTAI4R3UXN3, fact7BMZQYWMOZVM, fact5O3L2SRUSC6J, factIRJNHVM3POFG, factNFTKTI36LGSI, factNTPKPBRYIIA5, factBICM7ZSAGPLV, factN5XQ5LVD3UPR, factXPGU7KUEUW3V⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises76 : Core.studyRow ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool)) = (fun i ↦ (257 : Nat).testBit i.val) :=
  Core.mk_realises 257 (dec_true fact4VRORO3ZGJOL) (dec_false factAFA6LXCRUJOT) (dec_false factVXNAXBPON56R) (dec_false factZAT6BAYEIMLY) (dec_false factUK3VR3ZVPQ4G) (dec_false fact4IA2PT6PGMCJ) (dec_false factDOTAI4R3UXN3) (dec_false fact7BMZQYWMOZVM) (dec_true fact5O3L2SRUSC6J) (dec_false factIRJNHVM3POFG) (dec_false factNFTKTI36LGSI) (dec_false factNTPKPBRYIIA5) (dec_false factBICM7ZSAGPLV) (dec_false factN5XQ5LVD3UPR) (dec_false factXPGU7KUEUW3V)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow76 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (257 : Nat).testBit i.val) := by
  first
  | exact ⟨((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool)), inferInstance, realises76⟩
  | let smallEquiv := (equivShrink.{0} ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool)), inferInstance, ?_⟩
    exact Core.mk_realises 257 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact4VRORO3ZGJOL)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factAFA6LXCRUJOT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factVXNAXBPON56R)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factZAT6BAYEIMLY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factUK3VR3ZVPQ4G)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact4IA2PT6PGMCJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr factDOTAI4R3UXN3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact7BMZQYWMOZVM)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact5O3L2SRUSC6J)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr factIRJNHVM3POFG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factNFTKTI36LGSI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factNTPKPBRYIIA5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factBICM7ZSAGPLV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factN5XQ5LVD3UPR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr factXPGU7KUEUW3V))
-- 100000001000001: sum(noetherian-mad, line-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness77 : (T1Space ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(T2Space ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(CompactSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (LocallyCompactSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(SequentialSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.LineWithOrigins Bool))) := ⟨factSK2LBBCDYZGY, factX2ZBMGCFPDJC, factHAK6BIX6P547, factBKZEX3PNYRN6, factV2M4NPGXQEZC, factCSR4GMUNPZJM, fact3KTDJEUPLI3H, factUAHDK7PWW5F3, fact5UXAAT3KTMCZ, fact7VVTX4L4ZTEH, fact55OXQJNJZMWI, factWA4XXWMKG5KJ, factYAZF2QJHTRUH, factQRZY57ZWPKXD, fact7BLQXXRK6Q3S⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises77 : Core.studyRow ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)) = (fun i ↦ (16641 : Nat).testBit i.val) :=
  Core.mk_realises 16641 (dec_true factSK2LBBCDYZGY) (dec_false factX2ZBMGCFPDJC) (dec_false factHAK6BIX6P547) (dec_false factBKZEX3PNYRN6) (dec_false factV2M4NPGXQEZC) (dec_false factCSR4GMUNPZJM) (dec_false fact3KTDJEUPLI3H) (dec_false factUAHDK7PWW5F3) (dec_true fact5UXAAT3KTMCZ) (dec_false fact7VVTX4L4ZTEH) (dec_false fact55OXQJNJZMWI) (dec_false factWA4XXWMKG5KJ) (dec_false factYAZF2QJHTRUH) (dec_false factQRZY57ZWPKXD) (dec_true fact7BLQXXRK6Q3S)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow77 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16641 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)), inferInstance, realises77⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.LineWithOrigins Bool))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)), inferInstance, ?_⟩
    exact Core.mk_realises 16641 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factSK2LBBCDYZGY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factX2ZBMGCFPDJC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factHAK6BIX6P547)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factBKZEX3PNYRN6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factV2M4NPGXQEZC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factCSR4GMUNPZJM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact3KTDJEUPLI3H)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factUAHDK7PWW5F3)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact5UXAAT3KTMCZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact7VVTX4L4ZTEH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact55OXQJNJZMWI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factWA4XXWMKG5KJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factYAZF2QJHTRUH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factQRZY57ZWPKXD)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact7BLQXXRK6Q3S))
-- 100000001011101: line-two-origins
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness80 : (T1Space (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.KCSquare (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(T2Space (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(CompactSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(CountablyCompactSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.AnticompactSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (LocallyCompactSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (SequentialSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (FrechetUrysohnSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (FirstCountableTopology (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.LineWithOrigins Bool)) := ⟨Shared00.factYQP7SNJRA4WB, Shared00.factC2G3VPR4RUIB, Shared00.factLLNJ35IC6ROZ, Shared00.factFAETFYZVB4Q2, Shared00.factZQZ54IRGLDTG, Shared00.factUT47LE5YPJP6, Shared00.factPDIS6EVC2TD4, factJG7B3VTNDXPA, Shared00.factLLXOBXNNHAVC, Shared00.factLOEXBYRG2VHU, Shared00.factJBTCPEXFNIAL, Shared00.factZ45NKFSYRCGF, Shared00.factDBVCKUTQG4GR, factO373RRIK74RY, Shared00.fact23ATKOJBE77U⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises80 : Core.studyRow (TopologyByExample.LineWithOrigins Bool) = (fun i ↦ (23809 : Nat).testBit i.val) :=
  Core.mk_realises 23809 (dec_true Shared00.factYQP7SNJRA4WB) (dec_false Shared00.factC2G3VPR4RUIB) (dec_false Shared00.factLLNJ35IC6ROZ) (dec_false Shared00.factFAETFYZVB4Q2) (dec_false Shared00.factZQZ54IRGLDTG) (dec_false Shared00.factUT47LE5YPJP6) (dec_false Shared00.factPDIS6EVC2TD4) (dec_false factJG7B3VTNDXPA) (dec_true Shared00.factLLXOBXNNHAVC) (dec_false Shared00.factLOEXBYRG2VHU) (dec_true Shared00.factJBTCPEXFNIAL) (dec_true Shared00.factZ45NKFSYRCGF) (dec_true Shared00.factDBVCKUTQG4GR) (dec_false factO373RRIK74RY) (dec_true Shared00.fact23ATKOJBE77U)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow80 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (23809 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.LineWithOrigins Bool), inferInstance, realises80⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.LineWithOrigins Bool)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.LineWithOrigins Bool), inferInstance, ?_⟩
    exact Core.mk_realises 23809 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared00.factYQP7SNJRA4WB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr Shared00.factC2G3VPR4RUIB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr Shared00.factLLNJ35IC6ROZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr Shared00.factFAETFYZVB4Q2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr Shared00.factZQZ54IRGLDTG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr Shared00.factUT47LE5YPJP6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr Shared00.factPDIS6EVC2TD4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factJG7B3VTNDXPA)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr Shared00.factLLXOBXNNHAVC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr Shared00.factLOEXBYRG2VHU)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr Shared00.factJBTCPEXFNIAL)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr Shared00.factZ45NKFSYRCGF)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr Shared00.factDBVCKUTQG4GR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factO373RRIK74RY)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared00.fact23ATKOJBE77U))
-- 110000100100010: sum(novak-space, co-weak-p-point-deletion)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness141 : (T1Space ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(T2Space ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(CompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (CountablyCompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (¬(SequentialSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) := ⟨factPJHPPWCSK6Q3, factA3SVYNFXGUZB, factFWWKDLSPYEC7, factQPTE5CQE3LBS, factC26YLYJK2F7H, factDI2EEH5E4E3Z, factCCIBKK35VB3V, fact63IUUIPZ4RH6, factE5S7OQ3OMBZU, factONH3TWU4M4BX, factRTBV5YUZ4NVA, factEX2DLXBCP4OA, factJVS5SFM2QTX6, factEKIE3R74WIG6, factTLBMQZWXOAVX⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises141 : Core.studyRow ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoWeakPPointDeletion)) = (fun i ↦ (8771 : Nat).testBit i.val) :=
  Core.mk_realises 8771 (dec_true factPJHPPWCSK6Q3) (dec_true factA3SVYNFXGUZB) (dec_false factFWWKDLSPYEC7) (dec_false factQPTE5CQE3LBS) (dec_false factC26YLYJK2F7H) (dec_false factDI2EEH5E4E3Z) (dec_true factCCIBKK35VB3V) (dec_false fact63IUUIPZ4RH6) (dec_false factE5S7OQ3OMBZU) (dec_true factONH3TWU4M4BX) (dec_false factRTBV5YUZ4NVA) (dec_false factEX2DLXBCP4OA) (dec_false factJVS5SFM2QTX6) (dec_true factEKIE3R74WIG6) (dec_false factTLBMQZWXOAVX)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow141 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (8771 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoWeakPPointDeletion)), inferInstance, realises141⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoWeakPPointDeletion))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoWeakPPointDeletion)), inferInstance, ?_⟩
    exact Core.mk_realises 8771 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factPJHPPWCSK6Q3)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr factA3SVYNFXGUZB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factFWWKDLSPYEC7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factQPTE5CQE3LBS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factC26YLYJK2F7H)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factDI2EEH5E4E3Z)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factCCIBKK35VB3V)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact63IUUIPZ4RH6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factE5S7OQ3OMBZU)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factONH3TWU4M4BX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factRTBV5YUZ4NVA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factEX2DLXBCP4OA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factJVS5SFM2QTX6)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr factEKIE3R74WIG6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr factTLBMQZWXOAVX))
-- 110000101100000: sum(long-ray, co-weak-p-point-deletion)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness144 : (T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (CountablyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (¬(SequentialSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) := ⟨fact2SFLYZ626DOS, factVXHQ3XIZ2NLH, factA6XTDEWHR3FZ, fact6QPOA6PJDRLD, factYZBDQHYOEUWD, factOJQ4IZJXYZCM, factCDC6CD7OO3XO, factN7GSW6OYNYUQ, factZHQ65EJFEVCY, fact32MIBNPT3K6L, factP33LTV3DOBS7, factJHHFBI3NTXXQ, factKRDHDWZNPUE5, fact52QQQSCDNHD4, factQJ2KYWJPUWMO⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises144 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoWeakPPointDeletion)) = (fun i ↦ (835 : Nat).testBit i.val) :=
  Core.mk_realises 835 (dec_true fact2SFLYZ626DOS) (dec_true factVXHQ3XIZ2NLH) (dec_false factA6XTDEWHR3FZ) (dec_false fact6QPOA6PJDRLD) (dec_false factYZBDQHYOEUWD) (dec_false factOJQ4IZJXYZCM) (dec_true factCDC6CD7OO3XO) (dec_false factN7GSW6OYNYUQ) (dec_true factZHQ65EJFEVCY) (dec_true fact32MIBNPT3K6L) (dec_false factP33LTV3DOBS7) (dec_false factJHHFBI3NTXXQ) (dec_false factKRDHDWZNPUE5) (dec_false fact52QQQSCDNHD4) (dec_false factQJ2KYWJPUWMO)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow144 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (835 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoWeakPPointDeletion)), inferInstance, realises144⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoWeakPPointDeletion))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoWeakPPointDeletion)), inferInstance, ?_⟩
    exact Core.mk_realises 835 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact2SFLYZ626DOS)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr factVXHQ3XIZ2NLH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factA6XTDEWHR3FZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact6QPOA6PJDRLD)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factYZBDQHYOEUWD)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factOJQ4IZJXYZCM)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factCDC6CD7OO3XO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factN7GSW6OYNYUQ)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr factZHQ65EJFEVCY)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact32MIBNPT3K6L)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factP33LTV3DOBS7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factJHHFBI3NTXXQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factKRDHDWZNPUE5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact52QQQSCDNHD4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr factQJ2KYWJPUWMO))
-- 110000101100010: sum(weak-p-point-deletion, co-weak-p-point-deletion)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness145 : (T1Space ((TopologyByExample.WeakPPointDeletion) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.WeakPPointDeletion) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.WeakPPointDeletion) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.WeakPPointDeletion) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(T2Space ((TopologyByExample.WeakPPointDeletion) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(CompactSpace ((TopologyByExample.WeakPPointDeletion) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (CountablyCompactSpace ((TopologyByExample.WeakPPointDeletion) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.WeakPPointDeletion) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (LocallyCompactSpace ((TopologyByExample.WeakPPointDeletion) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.WeakPPointDeletion) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (¬(SequentialSpace ((TopologyByExample.WeakPPointDeletion) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.WeakPPointDeletion) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.WeakPPointDeletion) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.WeakPPointDeletion) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.WeakPPointDeletion) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) := ⟨fact3UKDDB7VUDTV, factAXDH4EEY6CX6, factUQJSFQTJYA2A, fact7QQOEWU57R37, factIS5JKQREIPA2, fact3SOSIHRBWAPT, factFYUEBM2FIAI4, factQVKWCIVZUXZO, factHWEHXRRMGOFF, fact2RCE255RBTPK, factRNLRKSSGKA6P, fact62WK2LF7MEEH, factIMF7PJK3GXUR, factIWBDWMCYE6DO, fact2RRUOBQQJK42⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises145 : Core.studyRow ((TopologyByExample.WeakPPointDeletion) ⊕ (TopologyByExample.CoWeakPPointDeletion)) = (fun i ↦ (9027 : Nat).testBit i.val) :=
  Core.mk_realises 9027 (dec_true fact3UKDDB7VUDTV) (dec_true factAXDH4EEY6CX6) (dec_false factUQJSFQTJYA2A) (dec_false fact7QQOEWU57R37) (dec_false factIS5JKQREIPA2) (dec_false fact3SOSIHRBWAPT) (dec_true factFYUEBM2FIAI4) (dec_false factQVKWCIVZUXZO) (dec_true factHWEHXRRMGOFF) (dec_true fact2RCE255RBTPK) (dec_false factRNLRKSSGKA6P) (dec_false fact62WK2LF7MEEH) (dec_false factIMF7PJK3GXUR) (dec_true factIWBDWMCYE6DO) (dec_false fact2RRUOBQQJK42)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow145 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (9027 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.WeakPPointDeletion) ⊕ (TopologyByExample.CoWeakPPointDeletion)), inferInstance, realises145⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.WeakPPointDeletion) ⊕ (TopologyByExample.CoWeakPPointDeletion))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.WeakPPointDeletion) ⊕ (TopologyByExample.CoWeakPPointDeletion)), inferInstance, ?_⟩
    exact Core.mk_realises 9027 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact3UKDDB7VUDTV)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr factAXDH4EEY6CX6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factUQJSFQTJYA2A)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact7QQOEWU57R37)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factIS5JKQREIPA2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact3SOSIHRBWAPT)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factFYUEBM2FIAI4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factQVKWCIVZUXZO)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr factHWEHXRRMGOFF)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact2RCE255RBTPK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factRNLRKSSGKA6P)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact62WK2LF7MEEH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factIMF7PJK3GXUR)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr factIWBDWMCYE6DO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact2RRUOBQQJK42))
-- 111110100100000: sum(torus, novak-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness199 : (T1Space ((Circle × Circle) ⊕ (TopologyByExample.NovakSpace.Carrier))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((Circle × Circle) ⊕ (TopologyByExample.NovakSpace.Carrier))) ∧ (TopologyByExample.KCSpace ((Circle × Circle) ⊕ (TopologyByExample.NovakSpace.Carrier))) ∧ (TopologyByExample.KCSquare ((Circle × Circle) ⊕ (TopologyByExample.NovakSpace.Carrier))) ∧ (T2Space ((Circle × Circle) ⊕ (TopologyByExample.NovakSpace.Carrier))) ∧ (¬(CompactSpace ((Circle × Circle) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (CountablyCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.NovakSpace.Carrier))) ∧ (¬(TopologyByExample.AnticompactSpace ((Circle × Circle) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(LocallyCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (TopologyByExample.NovakSpace.Carrier))) ∧ (¬(SequentialSpace ((Circle × Circle) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(FrechetUrysohnSpace ((Circle × Circle) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((Circle × Circle) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((Circle × Circle) ⊕ (TopologyByExample.NovakSpace.Carrier)))) := ⟨factO6NHCU7QGMR5, factGEFEHSKUCTIR, factY2TFCWKWIWRQ, factCUFF6KXWDET4, factXIXIJDVESH72, fact63IGTT2ZNG2N, factO34DKZFVKJJ2, factE2722HSWXWUZ, factWGKAHUKA5DHH, fact6PIO424YOG3F, fact4Z2H7N6AG6YO, factJQJWGWABQ3CP, factETG4K4SBH4X2, factT77ZXI54GGTT, fact77TKWGYWN7LG⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises199 : Core.studyRow ((Circle × Circle) ⊕ (TopologyByExample.NovakSpace.Carrier)) = (fun i ↦ (607 : Nat).testBit i.val) :=
  Core.mk_realises 607 (dec_true factO6NHCU7QGMR5) (dec_true factGEFEHSKUCTIR) (dec_true factY2TFCWKWIWRQ) (dec_true factCUFF6KXWDET4) (dec_true factXIXIJDVESH72) (dec_false fact63IGTT2ZNG2N) (dec_true factO34DKZFVKJJ2) (dec_false factE2722HSWXWUZ) (dec_false factWGKAHUKA5DHH) (dec_true fact6PIO424YOG3F) (dec_false fact4Z2H7N6AG6YO) (dec_false factJQJWGWABQ3CP) (dec_false factETG4K4SBH4X2) (dec_false factT77ZXI54GGTT) (dec_false fact77TKWGYWN7LG)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow199 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (607 : Nat).testBit i.val) := by
  first
  | exact ⟨((Circle × Circle) ⊕ (TopologyByExample.NovakSpace.Carrier)), inferInstance, realises199⟩
  | let smallEquiv := (equivShrink.{0} ((Circle × Circle) ⊕ (TopologyByExample.NovakSpace.Carrier))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((Circle × Circle) ⊕ (TopologyByExample.NovakSpace.Carrier)), inferInstance, ?_⟩
    exact Core.mk_realises 607 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factO6NHCU7QGMR5)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr factGEFEHSKUCTIR)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr factY2TFCWKWIWRQ)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr factCUFF6KXWDET4)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr factXIXIJDVESH72)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact63IGTT2ZNG2N)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factO34DKZFVKJJ2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factE2722HSWXWUZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factWGKAHUKA5DHH)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact6PIO424YOG3F)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact4Z2H7N6AG6YO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factJQJWGWABQ3CP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factETG4K4SBH4X2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factT77ZXI54GGTT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact77TKWGYWN7LG))
-- 111110100100010: sum(novak-space, stone-cech-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness201 : (T1Space ((TopologyByExample.NovakSpace.Carrier) ⊕ (Ultrafilter ℕ))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (Ultrafilter ℕ))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (Ultrafilter ℕ))) ∧ (TopologyByExample.KCSquare ((TopologyByExample.NovakSpace.Carrier) ⊕ (Ultrafilter ℕ))) ∧ (T2Space ((TopologyByExample.NovakSpace.Carrier) ⊕ (Ultrafilter ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (Ultrafilter ℕ)))) ∧ (CountablyCompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (Ultrafilter ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (Ultrafilter ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (Ultrafilter ℕ))) ∧ (¬(SequentialSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (Ultrafilter ℕ)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (Ultrafilter ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NovakSpace.Carrier) ⊕ (Ultrafilter ℕ)))) ∧ (TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (Ultrafilter ℕ)))) := ⟨factNLJKCOY3BEB3, factXU45TZTMDCEJ, fact27ITG2DV7FNT, factVQB6OY47AMLV, factJ6PYJZXTML2U, factMP6KBB3ZBJAD, factIFWST3BR2QZT, factNP6K44ZTVWHX, factI2ECH4B7S3OI, factYAPH5DKT45KU, factDOYGXF4JPXXK, factQPXNSPBHY66F, factFMJQX2IBW4XR, factMBSDCMCEQIZ6, factRJIHHLAHOWKT⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises201 : Core.studyRow ((TopologyByExample.NovakSpace.Carrier) ⊕ (Ultrafilter ℕ)) = (fun i ↦ (8799 : Nat).testBit i.val) :=
  Core.mk_realises 8799 (dec_true factNLJKCOY3BEB3) (dec_true factXU45TZTMDCEJ) (dec_true fact27ITG2DV7FNT) (dec_true factVQB6OY47AMLV) (dec_true factJ6PYJZXTML2U) (dec_false factMP6KBB3ZBJAD) (dec_true factIFWST3BR2QZT) (dec_false factNP6K44ZTVWHX) (dec_false factI2ECH4B7S3OI) (dec_true factYAPH5DKT45KU) (dec_false factDOYGXF4JPXXK) (dec_false factQPXNSPBHY66F) (dec_false factFMJQX2IBW4XR) (dec_true factMBSDCMCEQIZ6) (dec_false factRJIHHLAHOWKT)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow201 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (8799 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.NovakSpace.Carrier) ⊕ (Ultrafilter ℕ)), inferInstance, realises201⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.NovakSpace.Carrier) ⊕ (Ultrafilter ℕ))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.NovakSpace.Carrier) ⊕ (Ultrafilter ℕ)), inferInstance, ?_⟩
    exact Core.mk_realises 8799 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factNLJKCOY3BEB3)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr factXU45TZTMDCEJ)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact27ITG2DV7FNT)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr factVQB6OY47AMLV)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr factJ6PYJZXTML2U)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factMP6KBB3ZBJAD)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factIFWST3BR2QZT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factNP6K44ZTVWHX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factI2ECH4B7S3OI)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factYAPH5DKT45KU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factDOYGXF4JPXXK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factQPXNSPBHY66F)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factFMJQX2IBW4XR)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr factMBSDCMCEQIZ6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr factRJIHHLAHOWKT))
-- 111110101100010: sum(stone-cech-naturals, weak-p-point-deletion)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness206 : (T1Space ((Ultrafilter ℕ) ⊕ (TopologyByExample.WeakPPointDeletion))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((Ultrafilter ℕ) ⊕ (TopologyByExample.WeakPPointDeletion))) ∧ (TopologyByExample.KCSpace ((Ultrafilter ℕ) ⊕ (TopologyByExample.WeakPPointDeletion))) ∧ (TopologyByExample.KCSquare ((Ultrafilter ℕ) ⊕ (TopologyByExample.WeakPPointDeletion))) ∧ (T2Space ((Ultrafilter ℕ) ⊕ (TopologyByExample.WeakPPointDeletion))) ∧ (¬(CompactSpace ((Ultrafilter ℕ) ⊕ (TopologyByExample.WeakPPointDeletion)))) ∧ (CountablyCompactSpace ((Ultrafilter ℕ) ⊕ (TopologyByExample.WeakPPointDeletion))) ∧ (¬(TopologyByExample.AnticompactSpace ((Ultrafilter ℕ) ⊕ (TopologyByExample.WeakPPointDeletion)))) ∧ (LocallyCompactSpace ((Ultrafilter ℕ) ⊕ (TopologyByExample.WeakPPointDeletion))) ∧ (TopologyByExample.CoherentSpace ((Ultrafilter ℕ) ⊕ (TopologyByExample.WeakPPointDeletion))) ∧ (¬(SequentialSpace ((Ultrafilter ℕ) ⊕ (TopologyByExample.WeakPPointDeletion)))) ∧ (¬(FrechetUrysohnSpace ((Ultrafilter ℕ) ⊕ (TopologyByExample.WeakPPointDeletion)))) ∧ (¬(FirstCountableTopology ((Ultrafilter ℕ) ⊕ (TopologyByExample.WeakPPointDeletion)))) ∧ (TopologyByExample.SequentiallyDiscreteSpace ((Ultrafilter ℕ) ⊕ (TopologyByExample.WeakPPointDeletion))) ∧ (¬(TopologyByExample.CountablyTightSpace ((Ultrafilter ℕ) ⊕ (TopologyByExample.WeakPPointDeletion)))) := ⟨fact22V5ERSVV4LU, factHXNPQZWNYHRQ, factQE5LDFGCMDF3, factB7FZYVEQKYNA, factIR3K5VBQZKF5, factD5ZSGQFUNLYI, factQ66XJ5JEL6OP, factH7RWF6E7CGQU, factNOGBQ2JB542R, factP33Z5M4HPLDY, factQCV3UFZ6UKEW, factHJRCBSCTUB43, fact5VSX3YJZLHPC, fact5XUOFNJ2MAHA, fact3V7M4GXSSZO5⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises206 : Core.studyRow ((Ultrafilter ℕ) ⊕ (TopologyByExample.WeakPPointDeletion)) = (fun i ↦ (9055 : Nat).testBit i.val) :=
  Core.mk_realises 9055 (dec_true fact22V5ERSVV4LU) (dec_true factHXNPQZWNYHRQ) (dec_true factQE5LDFGCMDF3) (dec_true factB7FZYVEQKYNA) (dec_true factIR3K5VBQZKF5) (dec_false factD5ZSGQFUNLYI) (dec_true factQ66XJ5JEL6OP) (dec_false factH7RWF6E7CGQU) (dec_true factNOGBQ2JB542R) (dec_true factP33Z5M4HPLDY) (dec_false factQCV3UFZ6UKEW) (dec_false factHJRCBSCTUB43) (dec_false fact5VSX3YJZLHPC) (dec_true fact5XUOFNJ2MAHA) (dec_false fact3V7M4GXSSZO5)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow206 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (9055 : Nat).testBit i.val) := by
  first
  | exact ⟨((Ultrafilter ℕ) ⊕ (TopologyByExample.WeakPPointDeletion)), inferInstance, realises206⟩
  | let smallEquiv := (equivShrink.{0} ((Ultrafilter ℕ) ⊕ (TopologyByExample.WeakPPointDeletion))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((Ultrafilter ℕ) ⊕ (TopologyByExample.WeakPPointDeletion)), inferInstance, ?_⟩
    exact Core.mk_realises 9055 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact22V5ERSVV4LU)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr factHXNPQZWNYHRQ)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr factQE5LDFGCMDF3)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr factB7FZYVEQKYNA)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr factIR3K5VBQZKF5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factD5ZSGQFUNLYI)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factQ66XJ5JEL6OP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factH7RWF6E7CGQU)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr factNOGBQ2JB542R)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factP33Z5M4HPLDY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factQCV3UFZ6UKEW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factHJRCBSCTUB43)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact5VSX3YJZLHPC)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr fact5XUOFNJ2MAHA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact3V7M4GXSSZO5))
end TopologyByExample.Slices.WeakSeparation.Witnesses
