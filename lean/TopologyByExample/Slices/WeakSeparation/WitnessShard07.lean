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
public import TopologyByExample.Spaces.ArensFort
public import TopologyByExample.Spaces.ArensSpace
public import TopologyByExample.Spaces.CoherentFan
public import TopologyByExample.Spaces.CrossFan
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MultiFan
public import TopologyByExample.Spaces.OddEven
public import TopologyByExample.Spaces.OpcArensFort
public import TopologyByExample.Spaces.OrdinalFan
public import TopologyByExample.Spaces.RankExtension
public import TopologyByExample.Spaces.TightNovak
import TopologyByExample.Spaces.TightNovakSeparation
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
import TopologyByExample.Theorems.FullNormalityTransfers
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.HomeomorphInvariance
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
import TopologyByExample.Theorems.PolishSpacesExamples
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
import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated witness proof shard 07 for explicit study spaces.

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
private noncomputable abbrev spF6E4L7242QVY := (OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev spSWWOT3Z5OSGM := (OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.RankExtension)
private noncomputable abbrev spXXRNJJF2DRCX := (OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.CoherentFan)
private noncomputable abbrev spLEEHCPD5HFO5 := (TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.CoherentFan)
private noncomputable abbrev spB2UVVJ2KYKI4 := (TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.TightNovak.Space)
private noncomputable abbrev spE3L2Z63OPX34 := (TopologyByExample.CrossFan) ⊕ (TopologyByExample.TightNovak.Space)
private noncomputable abbrev spWDC35XY7J5JK := (TopologyByExample.MultiFan) ⊕ (TopologyByExample.TightNovak.Space)
private noncomputable abbrev spIUVZFUWQM5EH := (TopologyByExample.ArensSpace) ⊕ (TopologyByExample.CoherentFan)
private noncomputable abbrev spXM32NDWWR2JL := (TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoherentFan)
private noncomputable abbrev spKCEYXMWIR7N4 := (TopologyByExample.CrossFan) ⊕ (TopologyByExample.ArensSpace)
private noncomputable abbrev spRYGSOAY3WFSZ := (TopologyByExample.MultiFan) ⊕ (TopologyByExample.ArensSpace)
private noncomputable abbrev sp7D2J7IRV4EHN := (TopologyByExample.CrossFan) ⊕ (TopologyByExample.MultiFan)
private noncomputable abbrev sp2Y5QFJ3TZ4Y3 := (ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ArensSpace)
private theorem factYZINKOUFTDO6 : ¬(T1Space (sp2Y5QFJ3TZ4Y3)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factGZMDAKJ2SFR7 («conditional_rule.sum-t1» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact4KFWBJVO77RZ : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp2Y5QFJ3TZ4Y3)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factSCMXR2PX2JVO («conditional_rule.sum-unique-sequential-limits» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact56S2AQMVGPS7 : ¬(TopologyByExample.KCSpace (sp2Y5QFJ3TZ4Y3)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact5SYPHLUR7BIO («conditional_rule.sum-kc-space» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ArensSpace)))
private theorem factVEGMUYCBVJSV : ¬(TopologyByExample.KCSquare (sp2Y5QFJ3TZ4Y3)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact5KASPFVMCWP5 («conditional_rule.sum-kc-square» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ArensSpace)))
private theorem factQDSEZYD6VEHS : ¬(T2Space (sp2Y5QFJ3TZ4Y3)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factLIX4SJUFHPHB («conditional_rule.sum-t2» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ArensSpace)))
private theorem factQ5KX7NMCL4WY : ¬(CompactSpace (sp2Y5QFJ3TZ4Y3)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factC54DPOPSIUFB («conditional_rule.sum-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ArensSpace)))
private theorem factA52S2VW3GNZK : ¬(CountablyCompactSpace (sp2Y5QFJ3TZ4Y3)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factR3YLJKEACUF4 («conditional_rule.sum-countably-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ArensSpace)))
private theorem factE6MN3D33PGPM : ¬(TopologyByExample.AnticompactSpace (sp2Y5QFJ3TZ4Y3)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact7GCEYIN6USUV («conditional_rule.sum-anticompact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ArensSpace)))
private theorem factSUYFYVSRC2A7 : ¬(LocallyCompactSpace (sp2Y5QFJ3TZ4Y3)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factPN2JQP4X3SSG («conditional_rule.sum-locally-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ArensSpace)))
private theorem factXOBO2ILNO2ST : TopologyByExample.AdmitsTopologicalGroupStructure ℕ := TopologyByExample.PolishSpaces.nat_admitsTopologicalGroupStructure
private theorem factNNUUC6HDAYDH : CompletelyRegularSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factXOBO2ILNO2ST (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℕ)))
private theorem fact64RFBAA7DS3F : RegularSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factNNUUC6HDAYDH (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℕ)))
private theorem factPS5OQBUTTKFA : TopologyByExample.CoherentSpace ℕ :=
  propLogicOVQ5B3QYRHE2 _ _ fact64RFBAA7DS3F (fun _ ↦ «conditional_rule.regular-implies-coherent» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionA2PR2OKYK3HD : Nonempty ℕ := by
  have h28 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h28
  have h27 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h28
    exact (inferInstance))
  exact h27
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionF637V35DXUHK : Nonempty (WithTopology Bool ⊤) := by
  have h31 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h31
  have h30 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h31
    exact (inferInstance))
  exact h30
private theorem factGMATBEDAX3GM : TopologyByExample.CoherentSpace (ℕ × WithTopology Bool ⊤) :=
  have _h29 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h32 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicNZCYJMNKL4VZ _ _ _ _ _ factPS5OQBUTTKFA Shared00.factJ3AP5W254AIC («conditional_rule.product-coherent-transfers» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
private theorem fact7QQPMHOYOJLD : TopologyByExample.CoherentSpace (sp2Y5QFJ3TZ4Y3) :=
  propLogicWZFWVUAVDWQS _ _ _ factGMATBEDAX3GM Shared00.factUB7UDRTKQ56F («conditional_rule.sum-coherent» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact26JBYURJNA5B : SequentialSpace (sp2Y5QFJ3TZ4Y3) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factRZ6D2UPSSEI6 Shared00.factA43L2DEH6S6S («conditional_rule.sum-sequential» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ArensSpace)))
private theorem factOP5UL2THCGCC : ¬(FrechetUrysohnSpace (sp2Y5QFJ3TZ4Y3)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factPPQV5AFJG2FN («conditional_rule.sum-frechet-urysohn» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ArensSpace)))
private theorem factT4UBBIWU62MW : ¬(FirstCountableTopology (sp2Y5QFJ3TZ4Y3)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factHAJ6EUHASKRY («conditional_rule.sum-first-countable» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ArensSpace)))
private theorem factKPIHA6B7J4ZZ : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp2Y5QFJ3TZ4Y3)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factC2OUB45TNQ5G («conditional_rule.sum-sequentially-discrete» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ArensSpace)))
private theorem factWD2WQAVRZENW : TopologyByExample.CountablyTightSpace (sp2Y5QFJ3TZ4Y3) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factS74JABCRE3RR Shared00.fact2ZWANFCUBX4H («conditional_rule.sum-countable-tightness» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ArensSpace)))
private theorem factEP3EJ3NFHOFU : T1Space (spRYGSOAY3WFSZ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factAYXJTH4IA6D4 Shared00.fact5UDOMEBJFFOX («conditional_rule.sum-t1» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.ArensSpace)))
private theorem factHRBBGUOMJ2AJ : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spRYGSOAY3WFSZ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factUO5JGNIRVP74 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.ArensSpace)))
private theorem factEM5S4VXZKHNW : ¬(TopologyByExample.KCSpace (spRYGSOAY3WFSZ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factGXM6VI47M3TB («conditional_rule.sum-kc-space» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact5KKHB5WMKHBB : ¬(TopologyByExample.KCSquare (spRYGSOAY3WFSZ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factHCRUBPPGOAH5 («conditional_rule.sum-kc-square» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact5OH7WE345RZU : ¬(T2Space (spRYGSOAY3WFSZ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factZJBGAOZGXVTN («conditional_rule.sum-t2» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact2S6BFRF6WEII : ¬(CompactSpace (spRYGSOAY3WFSZ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factC54DPOPSIUFB («conditional_rule.sum-compact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact424DYFPXMTEP : ¬(CountablyCompactSpace (spRYGSOAY3WFSZ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factR3YLJKEACUF4 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.ArensSpace)))
private theorem factIGXTIKBF4QM2 : ¬(TopologyByExample.AnticompactSpace (spRYGSOAY3WFSZ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact7GCEYIN6USUV («conditional_rule.sum-anticompact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.ArensSpace)))
private theorem factW3BPK7J3SOZ7 : ¬(LocallyCompactSpace (spRYGSOAY3WFSZ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factPN2JQP4X3SSG («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.ArensSpace)))
private theorem factGTGKEXFQ6MUJ : ¬(TopologyByExample.CoherentSpace (spRYGSOAY3WFSZ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factXAM3DCKAGOBR («conditional_rule.sum-coherent» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.ArensSpace)))
private theorem factQOCHFNZT6MPV : SequentialSpace (spRYGSOAY3WFSZ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact3YFKN7UNXUZF Shared00.factA43L2DEH6S6S («conditional_rule.sum-sequential» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.ArensSpace)))
private theorem factGQ6KRZGQ66SN : ¬(FrechetUrysohnSpace (spRYGSOAY3WFSZ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factPPQV5AFJG2FN («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.ArensSpace)))
private theorem factQGWL2YBQBY3I : ¬(FirstCountableTopology (spRYGSOAY3WFSZ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factHAJ6EUHASKRY («conditional_rule.sum-first-countable» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.ArensSpace)))
private theorem factRK2FHF4XYCYC : ¬(TopologyByExample.SequentiallyDiscreteSpace (spRYGSOAY3WFSZ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factC2OUB45TNQ5G («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.ArensSpace)))
private theorem factJ4KMQCFLND37 : TopologyByExample.CountablyTightSpace (spRYGSOAY3WFSZ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factYOASZGDLHPCT Shared00.fact2ZWANFCUBX4H («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.ArensSpace)))
private theorem factO5CGHRF2H5G5 : T1Space (sp7D2J7IRV4EHN) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factXSHGWHYU6CNV Shared00.factAYXJTH4IA6D4 («conditional_rule.sum-t1» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.MultiFan)))
private theorem factRHUTMZ3WIZE7 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp7D2J7IRV4EHN)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factUO5JGNIRVP74 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.MultiFan)))
private theorem factOTXPSPELGI3F : ¬(TopologyByExample.KCSpace (sp7D2J7IRV4EHN)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factGXM6VI47M3TB («conditional_rule.sum-kc-space» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.MultiFan)))
private theorem factAHHFK3MLM6KR : ¬(TopologyByExample.KCSquare (sp7D2J7IRV4EHN)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factHCRUBPPGOAH5 («conditional_rule.sum-kc-square» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.MultiFan)))
private theorem factD3LYDYEBJB7X : ¬(T2Space (sp7D2J7IRV4EHN)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factZ2I2K6HPIHNT («conditional_rule.sum-t2» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.MultiFan)))
private theorem factIIRSCUV3JGYR : ¬(CompactSpace (sp7D2J7IRV4EHN)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factPEZDQN7TWYOS («conditional_rule.sum-compact» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.MultiFan)))
private theorem factCCNXC75KM5BU : ¬(CountablyCompactSpace (sp7D2J7IRV4EHN)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factRTFUNHT5CE3P («conditional_rule.sum-countably-compact» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.MultiFan)))
private theorem factGTASGLAS7TTL : ¬(TopologyByExample.AnticompactSpace (sp7D2J7IRV4EHN)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factPHPIKSXMJFRL («conditional_rule.sum-anticompact» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.MultiFan)))
private theorem factIISOJ23MN4AB : ¬(LocallyCompactSpace (sp7D2J7IRV4EHN)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factYUMMAAXPQYKM («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.MultiFan)))
private theorem fact6WOKP6KR5W44 : ¬(TopologyByExample.CoherentSpace (sp7D2J7IRV4EHN)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factXAM3DCKAGOBR («conditional_rule.sum-coherent» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.MultiFan)))
private theorem factWIIIRBOYP6EW : SequentialSpace (sp7D2J7IRV4EHN) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factOLMNWPXWW7LW Shared00.fact3YFKN7UNXUZF («conditional_rule.sum-sequential» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.MultiFan)))
private theorem factE6BZUV2LMO6B : FrechetUrysohnSpace (sp7D2J7IRV4EHN) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factTA6DZEQZKHY6 Shared00.factQHV3JTA7YOXH («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.MultiFan)))
private theorem factTOYFFX74I7D6 : ¬(FirstCountableTopology (sp7D2J7IRV4EHN)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factJDTWHRIDF4FV («conditional_rule.sum-first-countable» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.MultiFan)))
private theorem factR7BA6ROUXWJ5 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp7D2J7IRV4EHN)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact63B2PFLPZWFN («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.MultiFan)))
private theorem factLUQ2IQTPXQ35 : TopologyByExample.CountablyTightSpace (sp7D2J7IRV4EHN) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factAPLFSVNDWEOY Shared00.factYOASZGDLHPCT («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.MultiFan)))
private theorem factJGEPDRBEIDLI : T1Space (spIUVZFUWQM5EH) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact5UDOMEBJFFOX Shared00.factKHL7KR6KH3NS («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.CoherentFan)))
private theorem factMQJRBXLDFRUS : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spIUVZFUWQM5EH)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factAKGXPRAXDWCG («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.CoherentFan)))
private theorem factXYSETJKII7XX : ¬(TopologyByExample.KCSpace (spIUVZFUWQM5EH)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factW2OBOCUGCZ37 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact3XW6JNYZANOM : ¬(TopologyByExample.KCSquare (spIUVZFUWQM5EH)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factFSVCNR6TH5C4 («conditional_rule.sum-kc-square» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.CoherentFan)))
private theorem factSBJILRYUKVJQ : ¬(T2Space (spIUVZFUWQM5EH)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factJ3BKGGOMDT6E («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.CoherentFan)))
private theorem factOGO6N5NVRTGS : ¬(CompactSpace (spIUVZFUWQM5EH)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factC54DPOPSIUFB («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.CoherentFan)))
private theorem factZDPSCNFVGFA6 : ¬(CountablyCompactSpace (spIUVZFUWQM5EH)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factR3YLJKEACUF4 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.CoherentFan)))
private theorem factIJVWXFJQ24OD : ¬(TopologyByExample.AnticompactSpace (spIUVZFUWQM5EH)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact7GCEYIN6USUV («conditional_rule.sum-anticompact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.CoherentFan)))
private theorem factVXMCXC7IO2DZ : ¬(LocallyCompactSpace (spIUVZFUWQM5EH)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factPN2JQP4X3SSG («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.CoherentFan)))
private theorem factWZRL3LEAT4MP : TopologyByExample.CoherentSpace (spIUVZFUWQM5EH) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factUB7UDRTKQ56F Shared00.factDBFPBHBWNY2Z («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.CoherentFan)))
private theorem factLSLDB72BQAUZ : SequentialSpace (spIUVZFUWQM5EH) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factA43L2DEH6S6S Shared00.fact42QTYMPYIJMW («conditional_rule.sum-sequential» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact5TITAKLBLSFR : ¬(FrechetUrysohnSpace (spIUVZFUWQM5EH)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factPPQV5AFJG2FN («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.CoherentFan)))
private theorem factWFMXDJJB42UE : ¬(FirstCountableTopology (spIUVZFUWQM5EH)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factHAJ6EUHASKRY («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.CoherentFan)))
private theorem factVEA74JETQKV3 : ¬(TopologyByExample.SequentiallyDiscreteSpace (spIUVZFUWQM5EH)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factC2OUB45TNQ5G («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact56JT4ORHTFIC : TopologyByExample.CountablyTightSpace (spIUVZFUWQM5EH) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact2ZWANFCUBX4H Shared00.factSO5ZIGTEFCC2 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.CoherentFan)))
private theorem factAR52AKJJTD5C : T1Space (spXM32NDWWR2JL) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factXSHGWHYU6CNV Shared00.factKHL7KR6KH3NS («conditional_rule.sum-t1» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.CoherentFan)))
private theorem factZDQY5REPESSX : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spXM32NDWWR2JL)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factAKGXPRAXDWCG («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.CoherentFan)))
private theorem factTKEI4RMKJ2T3 : ¬(TopologyByExample.KCSpace (spXM32NDWWR2JL)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factW2OBOCUGCZ37 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.CoherentFan)))
private theorem factH32TAKXCHJKM : ¬(TopologyByExample.KCSquare (spXM32NDWWR2JL)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factFSVCNR6TH5C4 («conditional_rule.sum-kc-square» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.CoherentFan)))
private theorem factUZMWZXC3WE5K : ¬(T2Space (spXM32NDWWR2JL)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factJ3BKGGOMDT6E («conditional_rule.sum-t2» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.CoherentFan)))
private theorem factG5CS2MUWYZW6 : ¬(CompactSpace (spXM32NDWWR2JL)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factPEZDQN7TWYOS («conditional_rule.sum-compact» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.CoherentFan)))
private theorem factHXZHCJLECDFQ : ¬(CountablyCompactSpace (spXM32NDWWR2JL)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factRTFUNHT5CE3P («conditional_rule.sum-countably-compact» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact4CAXJJX7BOP2 : ¬(TopologyByExample.AnticompactSpace (spXM32NDWWR2JL)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factLURCMJL3IGL5 («conditional_rule.sum-anticompact» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact27N7LBIKXTN2 : ¬(LocallyCompactSpace (spXM32NDWWR2JL)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact7QEVOXDSKFCP («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.CoherentFan)))
private theorem factGZ5Y6SQQPU2G : TopologyByExample.CoherentSpace TopologyByExample.CrossFan :=
  propLogicOVQ5B3QYRHE2 _ _ Shared00.factRGUYLLXXUIXZ (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.CrossFan)))
private theorem factJRHXRAZ57H3J : TopologyByExample.CoherentSpace (spXM32NDWWR2JL) :=
  propLogicWZFWVUAVDWQS _ _ _ factGZ5Y6SQQPU2G Shared00.factDBFPBHBWNY2Z («conditional_rule.sum-coherent» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.CoherentFan)))
private theorem factEAUSBHAD5ACN : SequentialSpace (spXM32NDWWR2JL) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factOLMNWPXWW7LW Shared00.fact42QTYMPYIJMW («conditional_rule.sum-sequential» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.CoherentFan)))
private theorem factHLOFUAMMZ562 : FrechetUrysohnSpace (spXM32NDWWR2JL) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factTA6DZEQZKHY6 Shared00.factA7V66IHYQSDG («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.CoherentFan)))
private theorem factFV7IQAGFKXUV : ¬(FirstCountableTopology (spXM32NDWWR2JL)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factJDTWHRIDF4FV («conditional_rule.sum-first-countable» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact7HWXQCBROHMF : ¬(TopologyByExample.SequentiallyDiscreteSpace (spXM32NDWWR2JL)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factYC2BHW4DENLD («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.CoherentFan)))
private theorem factWRAGPSNMVKXR : TopologyByExample.CountablyTightSpace (spXM32NDWWR2JL) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factAPLFSVNDWEOY Shared00.factSO5ZIGTEFCC2 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.CoherentFan)))
private theorem factYRCNEJUSXWC6 : T1Space (spWDC35XY7J5JK) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factAYXJTH4IA6D4 Shared00.fact3I42ZXUZFZ4Q («conditional_rule.sum-t1» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factDWTYOMA3N2BS : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spWDC35XY7J5JK)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factUO5JGNIRVP74 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factPB5RH6W5EKKD : ¬(TopologyByExample.KCSpace (spWDC35XY7J5JK)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factGXM6VI47M3TB («conditional_rule.sum-kc-space» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factRRU7WP5XO7AX : ¬(TopologyByExample.KCSquare (spWDC35XY7J5JK)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factHCRUBPPGOAH5 («conditional_rule.sum-kc-square» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factTDBH47OFXXTT : ¬(T2Space (spWDC35XY7J5JK)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factZJBGAOZGXVTN («conditional_rule.sum-t2» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factAHAAW54UH2PF : ¬(CompactSpace (spWDC35XY7J5JK)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factNKBKYF4Y34XQ («conditional_rule.sum-compact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factIK6LKC7EZ7ZR : CountablyCompactSpace (spWDC35XY7J5JK) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factRL2Z4GLIPFLY Shared00.factABGKXZ6NJLP5 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factI5ATODDRJCIF : ¬(TopologyByExample.AnticompactSpace (spWDC35XY7J5JK)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factOWOE3XQ2IAJK («conditional_rule.sum-anticompact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factTSW5OM45I3PA : ¬(LocallyCompactSpace (spWDC35XY7J5JK)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factQZVQ47GSFBXK («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factURUZKBUJZSEB : ¬(TopologyByExample.CoherentSpace (spWDC35XY7J5JK)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factXAM3DCKAGOBR («conditional_rule.sum-coherent» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factULQS3NLT2EOC : ¬(SequentialSpace (spWDC35XY7J5JK)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factP35M5BHVWM3G («conditional_rule.sum-sequential» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factLRQFN4LURJ6X : ¬(FrechetUrysohnSpace (spWDC35XY7J5JK)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factKGSOKZIRBZMG («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factRZKN3QTPZWJK : ¬(FirstCountableTopology (spWDC35XY7J5JK)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factXK6AW76TVXOC («conditional_rule.sum-first-countable» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factSEOCKVAKADYF : ¬(TopologyByExample.SequentiallyDiscreteSpace (spWDC35XY7J5JK)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factHFP3JZQ3GJ4B («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factCMWPOLJV6YVK : TopologyByExample.CountablyTightSpace (spWDC35XY7J5JK) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factYOASZGDLHPCT Shared00.factAYZ3IFGTO7E2 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factUEJLCRYMLO53 : T1Space (spLEEHCPD5HFO5) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact3I42ZXUZFZ4Q Shared00.factKHL7KR6KH3NS («conditional_rule.sum-t1» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.CoherentFan)))
private theorem factOUUOINL4PQWJ : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spLEEHCPD5HFO5)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factAKGXPRAXDWCG («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.CoherentFan)))
private theorem factN25NDBLAQCNW : ¬(TopologyByExample.KCSpace (spLEEHCPD5HFO5)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factW2OBOCUGCZ37 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.CoherentFan)))
private theorem factT2FW4Y46BEZT : ¬(TopologyByExample.KCSquare (spLEEHCPD5HFO5)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factFSVCNR6TH5C4 («conditional_rule.sum-kc-square» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact6VZURBTMCTQM : ¬(T2Space (spLEEHCPD5HFO5)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factJ3BKGGOMDT6E («conditional_rule.sum-t2» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.CoherentFan)))
private theorem factCBJREPAEWXSB : ¬(CompactSpace (spLEEHCPD5HFO5)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factNKBKYF4Y34XQ («conditional_rule.sum-compact» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.CoherentFan)))
private theorem factIJEFJG6PBSC6 : CountablyCompactSpace (spLEEHCPD5HFO5) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factABGKXZ6NJLP5 Shared00.factMBCZSGOIIIFH («conditional_rule.sum-countably-compact» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.CoherentFan)))
private theorem factYYMMCMDGIIWY : ¬(TopologyByExample.AnticompactSpace (spLEEHCPD5HFO5)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factLURCMJL3IGL5 («conditional_rule.sum-anticompact» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.CoherentFan)))
private theorem factLFL4T4FD7NDM : ¬(LocallyCompactSpace (spLEEHCPD5HFO5)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact7QEVOXDSKFCP («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.CoherentFan)))
private theorem factCYNODMIRY4ZJ : TopologyByExample.CoherentSpace (spLEEHCPD5HFO5) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factP7LVBKPNKT5C Shared00.factDBFPBHBWNY2Z («conditional_rule.sum-coherent» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.CoherentFan)))
private theorem factB7UJ7AWT7FKY : ¬(SequentialSpace (spLEEHCPD5HFO5)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factP35M5BHVWM3G («conditional_rule.sum-sequential» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.CoherentFan)))
private theorem factR3UBGPQC3JHB : ¬(FrechetUrysohnSpace (spLEEHCPD5HFO5)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factKGSOKZIRBZMG («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact4DMHDHMP4ZDQ : ¬(FirstCountableTopology (spLEEHCPD5HFO5)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factXK6AW76TVXOC («conditional_rule.sum-first-countable» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.CoherentFan)))
private theorem factUK26XDONHFLM : ¬(TopologyByExample.SequentiallyDiscreteSpace (spLEEHCPD5HFO5)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factYC2BHW4DENLD («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact4LQJQBIOEIXC : TopologyByExample.CountablyTightSpace (spLEEHCPD5HFO5) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factAYZ3IFGTO7E2 Shared00.factSO5ZIGTEFCC2 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact6FFH6YTLAF3J : T1Space (spXXRNJJF2DRCX) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factD64NVSAAUUNU Shared00.factKHL7KR6KH3NS («conditional_rule.sum-t1» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem factK7A2PMGIQ3O2 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spXXRNJJF2DRCX)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factAKGXPRAXDWCG («conditional_rule.sum-unique-sequential-limits» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem factU5XKG6U2UCAD : ¬(TopologyByExample.KCSpace (spXXRNJJF2DRCX)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factW2OBOCUGCZ37 («conditional_rule.sum-kc-space» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem factOC6HN6I34J67 : ¬(TopologyByExample.KCSquare (spXXRNJJF2DRCX)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factFSVCNR6TH5C4 («conditional_rule.sum-kc-square» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem factRE5J334CJJ7N : ¬(T2Space (spXXRNJJF2DRCX)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factJ3BKGGOMDT6E («conditional_rule.sum-t2» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact7YDBE7P2X2UL : CompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem factBW2HOWVB7HMR : CompactSpace (spXXRNJJF2DRCX) :=
  propLogicEZ2KJRZJYXM4 _ _ _ fact7YDBE7P2X2UL Shared00.fact64GUNWZ5QLYI («conditional_rule.sum-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem factNBFTPUHCT7ZT : CountablyCompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic2ONNXVYZFURY _ _ fact7YDBE7P2X2UL (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factAJOZQEZEV532 : CountablyCompactSpace (spXXRNJJF2DRCX) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factNBFTPUHCT7ZT Shared00.factMBCZSGOIIIFH («conditional_rule.sum-countably-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem factY2CWTWUJLJA5 : ¬(TopologyByExample.AnticompactSpace (spXXRNJJF2DRCX)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factLURCMJL3IGL5 («conditional_rule.sum-anticompact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem factORASZNBPD6M5 : ¬(LocallyCompactSpace (spXXRNJJF2DRCX)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact7QEVOXDSKFCP («conditional_rule.sum-locally-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem factIYMLB3YAZGSF : TopologyByExample.CoherentSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogicOIS37JTDJG7Z _ _ _ _ _ _ _ _ _ _ Shared00.factHRVL7DIBQ5TE («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem factK4BCAQZK6JYA : TopologyByExample.CoherentSpace (spXXRNJJF2DRCX) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factIYMLB3YAZGSF Shared00.factDBFPBHBWNY2Z («conditional_rule.sum-coherent» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact3EB77SME5RGD : ¬(SequentialSpace (spXXRNJJF2DRCX)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factE763N4FKNJ4K («conditional_rule.sum-sequential» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem factTDQCRXK6IVLC : ¬(FrechetUrysohnSpace (spXXRNJJF2DRCX)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factPKUXGHPLNBNU («conditional_rule.sum-frechet-urysohn» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact54E5PWHP5VXD : ¬(FirstCountableTopology (spXXRNJJF2DRCX)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factNHUPBJ6KSZDK («conditional_rule.sum-first-countable» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact7GI6WYODFKDX : ¬(TopologyByExample.SequentiallyDiscreteSpace (spXXRNJJF2DRCX)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factYC2BHW4DENLD («conditional_rule.sum-sequentially-discrete» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem factDPBPOG3CCEUS : ¬(TopologyByExample.CountablyTightSpace (spXXRNJJF2DRCX)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factU3GB6ULNG6PR («conditional_rule.sum-countable-tightness» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact5KMA4BIM7YKV : T1Space (spSWWOT3Z5OSGM) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factD64NVSAAUUNU Shared00.factGKKB7IZNHC63 («conditional_rule.sum-t1» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.RankExtension)))
private theorem factDFBC6VVNNVOY : TopologyByExample.KCSpace TopologyByExample.OpenLongRay :=
  propLogicOVQ5B3QYRHE2 _ _ Shared00.factHRVL7DIBQ5TE (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.OpenLongRay)))
private theorem factY6J4IOC6DBAT : TopologyByExample.UniqueSequentialLimitsSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogicDA662PRTXB2T _ _ factDFBC6VVNNVOY («conditional_rule.one-point-compactification-kc-implies-unique-sequential-limits» (X := (TopologyByExample.OpenLongRay)))
private theorem factOSG5KN7PEERX : TopologyByExample.UniqueSequentialLimitsSpace (spSWWOT3Z5OSGM) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factY6J4IOC6DBAT Shared00.factY4AH5QMH26XT («conditional_rule.sum-unique-sequential-limits» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.RankExtension)))
private theorem factMNJLUF4RGTEJ : ¬(TopologyByExample.KCSpace (spSWWOT3Z5OSGM)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factOIOKDK7S2UMK («conditional_rule.sum-kc-space» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.RankExtension)))
private theorem fact7YRX23OHXJNT : ¬(TopologyByExample.KCSquare (spSWWOT3Z5OSGM)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factARAHUUTEPS75 («conditional_rule.sum-kc-square» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.RankExtension)))
private theorem factX7VMDFONTS6E : ¬(T2Space (spSWWOT3Z5OSGM)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact72I6XCD3U66P («conditional_rule.sum-t2» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.RankExtension)))
private theorem factSLKWBHZEMC5E : CompactSpace (spSWWOT3Z5OSGM) :=
  propLogicEZ2KJRZJYXM4 _ _ _ fact7YDBE7P2X2UL Shared00.fact3GZWM4AFEHR4 («conditional_rule.sum-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.RankExtension)))
private theorem factYJHCVG4CEN2Y : CountablyCompactSpace (spSWWOT3Z5OSGM) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factNBFTPUHCT7ZT Shared00.factABS7NT6WJMW5 («conditional_rule.sum-countably-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.RankExtension)))
private theorem factWGKSDANLMGOW : TopologyByExample.ArcConnectedSpace (OnePoint TopologyByExample.OpenLongRay) := TopologyByExample.LongCircle.arcConnectedSpace
private theorem factI4UP2RVT34DS : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
private theorem factDN735ZKS3CKJ : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogicHSOW4744KAQM _ _ factI4UP2RVT34DS (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem factQ6OUKQNVO2C2 : ¬(DiscreteTopology (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicAHLBXSEGHYIE _ _ factDN735ZKS3CKJ («conditional_rule.one-point-compactification-not-discrete» (X := (TopologyByExample.OpenLongRay)))
private theorem factLOYU2WM7R5RR : ¬(TopologyByExample.AnticompactSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicPO62FX7M2V75 _ _ _ factWGKSDANLMGOW factQ6OUKQNVO2C2 (fun _ _ ↦ «conditional_rule.anticompact-arc-connected-implies-discrete» (X := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factTRWCAACYP7NS : ¬(TopologyByExample.AnticompactSpace (spSWWOT3Z5OSGM)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factLOYU2WM7R5RR («conditional_rule.sum-anticompact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.RankExtension)))
private theorem factLZVKN66T2Z6P : ¬(LocallyCompactSpace (spSWWOT3Z5OSGM)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact6SNY6ZMRZGXM («conditional_rule.sum-locally-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.RankExtension)))
private theorem factZYSAACCEK3FU : ¬(TopologyByExample.CoherentSpace (spSWWOT3Z5OSGM)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factJOTHK6TGEHJS («conditional_rule.sum-coherent» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.RankExtension)))
private theorem fact3M7RARC2YHA5 : ¬(SequentialSpace (spSWWOT3Z5OSGM)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factE763N4FKNJ4K («conditional_rule.sum-sequential» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.RankExtension)))
private theorem factNT55QUZHAUSA : ¬(FrechetUrysohnSpace (spSWWOT3Z5OSGM)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factPKUXGHPLNBNU («conditional_rule.sum-frechet-urysohn» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.RankExtension)))
private theorem factQJLIRNS26L2G : ¬(FirstCountableTopology (spSWWOT3Z5OSGM)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factNHUPBJ6KSZDK («conditional_rule.sum-first-countable» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.RankExtension)))
private theorem fact4A7QBJ32HIBO : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.locallyArcConnectedSpace
private theorem factTEW3QIPVD6BB : LocallyPathConnectedSpace TopologyByExample.OpenLongRay :=
  propLogic2ONNXVYZFURY _ _ fact4A7QBJ32HIBO (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.OpenLongRay)))
private theorem factYJTS7GXPZ5QV : ¬(TopologyByExample.FullyT4Space TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_fullyT4Space
private theorem factZ7TANQX5OKYJ : ¬(DiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogicHSOW4744KAQM _ _ factYJTS7GXPZ5QV (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.OpenLongRay)))
private theorem fact75TM4G2OGXFC : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OpenLongRay) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factTEW3QIPVD6BB factZ7TANQX5OKYJ (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.OpenLongRay)))
private theorem factZ2KESDUWGBIH : ¬(TopologyByExample.TotallyPathDisconnectedSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic65OWCPMFE6TS _ _ fact75TM4G2OGXFC («conditional_rule.one-point-compactification-totally-path-disconnected» (X := (TopologyByExample.OpenLongRay)))
private theorem factQ7GP24CUQXQL : ¬(TopologyByExample.SequentiallyDiscreteSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicHSOW4744KAQM _ _ factZ2KESDUWGBIH (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factSPHGCB742Y2C : ¬(TopologyByExample.SequentiallyDiscreteSpace (spSWWOT3Z5OSGM)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factQ7GP24CUQXQL («conditional_rule.sum-sequentially-discrete» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.RankExtension)))
private theorem factADLMZGJT5GPN : ¬(TopologyByExample.CountablyTightSpace (spSWWOT3Z5OSGM)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factU3GB6ULNG6PR («conditional_rule.sum-countable-tightness» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.RankExtension)))
private theorem factXKMUMQFXFLNS : T1Space (spF6E4L7242QVY) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factD64NVSAAUUNU Shared00.factT27H2U5S2QYM («conditional_rule.sum-t1» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem factTFUSJM4JAPYG : TopologyByExample.UniqueSequentialLimitsSpace (spF6E4L7242QVY) :=
  propLogicWZFWVUAVDWQS _ _ _ factY6J4IOC6DBAT Shared00.factFQLI3P7SOETA («conditional_rule.sum-unique-sequential-limits» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem factDP46HWQDVYMP : ¬(TopologyByExample.KCSpace (spF6E4L7242QVY)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factZZA6VJ7TL4ID («conditional_rule.sum-kc-space» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem factAIQAB7XMHC6W : ¬(TopologyByExample.KCSquare (spF6E4L7242QVY)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factUTW3XGP3ZZDZ («conditional_rule.sum-kc-square» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact2K6NB6O75UQS : ¬(T2Space (spF6E4L7242QVY)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact7JDXZC3OIBBZ («conditional_rule.sum-t2» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem factF5ZQH6YAE3YP : CompactSpace (spF6E4L7242QVY) :=
  propLogicWZFWVUAVDWQS _ _ _ fact7YDBE7P2X2UL Shared00.factJK3OWAST366I («conditional_rule.sum-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem factWWXQY65U4PNM : CountablyCompactSpace (spF6E4L7242QVY) :=
  propLogicWZFWVUAVDWQS _ _ _ factNBFTPUHCT7ZT Shared00.fact5AA23YSIM3WA («conditional_rule.sum-countably-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem factPHOGEAJXMXWK : ¬(TopologyByExample.AnticompactSpace (spF6E4L7242QVY)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factLOYU2WM7R5RR («conditional_rule.sum-anticompact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem factWDL6KGSTV6IM : ¬(LocallyCompactSpace (spF6E4L7242QVY)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factHWRK3F4QSMKT («conditional_rule.sum-locally-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem factGYWQWWSZSIOR : TopologyByExample.CoherentSpace (spF6E4L7242QVY) :=
  propLogicWZFWVUAVDWQS _ _ _ factIYMLB3YAZGSF Shared00.factDRYAHW3W2IH7 («conditional_rule.sum-coherent» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem factTXKBAOKV5ZHV : ¬(SequentialSpace (spF6E4L7242QVY)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factE763N4FKNJ4K («conditional_rule.sum-sequential» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem factIW5SMY43OHAL : ¬(FrechetUrysohnSpace (spF6E4L7242QVY)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factPKUXGHPLNBNU («conditional_rule.sum-frechet-urysohn» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact44NPWMTJICBW : ¬(FirstCountableTopology (spF6E4L7242QVY)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factNHUPBJ6KSZDK («conditional_rule.sum-first-countable» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem factPBIC7CHQEZYQ : ¬(TopologyByExample.SequentiallyDiscreteSpace (spF6E4L7242QVY)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factQ7GP24CUQXQL («conditional_rule.sum-sequentially-discrete» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem factE56B6DUMS43V : ¬(TopologyByExample.CountablyTightSpace (spF6E4L7242QVY)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factU3GB6ULNG6PR («conditional_rule.sum-countable-tightness» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem factXTSEIPQAAEIG : T1Space (spE3L2Z63OPX34) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factXSHGWHYU6CNV Shared00.fact3I42ZXUZFZ4Q («conditional_rule.sum-t1» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factSCJUYUP6H24J : TopologyByExample.UniqueSequentialLimitsSpace (spE3L2Z63OPX34) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factTQMQKVCTXB7B Shared00.factA6MWFBSARZN3 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factOORQSWAALOUD : TopologyByExample.KCSpace (spE3L2Z63OPX34) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factRGUYLLXXUIXZ Shared00.factWJPGPM6HKYUS («conditional_rule.sum-kc-space» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factDZRCJ2LFOOEW : TopologyByExample.KCSquare (spE3L2Z63OPX34) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact7OKIH5AW7WHO Shared00.factZCLDBZBPHG5J («conditional_rule.sum-kc-square» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factMMD4V2QLNQLI : ¬(T2Space (spE3L2Z63OPX34)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factZ2I2K6HPIHNT («conditional_rule.sum-t2» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factEJEYR7MNTU7N : ¬(CompactSpace (spE3L2Z63OPX34)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factPEZDQN7TWYOS («conditional_rule.sum-compact» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factLBIDFX46XPO6 : ¬(CountablyCompactSpace (spE3L2Z63OPX34)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factRTFUNHT5CE3P («conditional_rule.sum-countably-compact» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factRNYHI7NSEKVW : ¬(TopologyByExample.AnticompactSpace (spE3L2Z63OPX34)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factPHPIKSXMJFRL («conditional_rule.sum-anticompact» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factHLT7GT5XDZRC : ¬(LocallyCompactSpace (spE3L2Z63OPX34)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factYUMMAAXPQYKM («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factOFPHUC3Y53DZ : TopologyByExample.CoherentSpace (spE3L2Z63OPX34) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factGZ5Y6SQQPU2G Shared00.factP7LVBKPNKT5C («conditional_rule.sum-coherent» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact5L2WH67C3N56 : ¬(SequentialSpace (spE3L2Z63OPX34)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factP35M5BHVWM3G («conditional_rule.sum-sequential» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factTUBLKH2HSYIS : ¬(FrechetUrysohnSpace (spE3L2Z63OPX34)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factKGSOKZIRBZMG («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factJAMUHCEFRUBD : ¬(FirstCountableTopology (spE3L2Z63OPX34)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factJDTWHRIDF4FV («conditional_rule.sum-first-countable» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact2T74H5CZRLBM : ¬(TopologyByExample.SequentiallyDiscreteSpace (spE3L2Z63OPX34)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact63B2PFLPZWFN («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factID5A72TYX5VX : TopologyByExample.CountablyTightSpace (spE3L2Z63OPX34) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factAPLFSVNDWEOY Shared00.factAYZ3IFGTO7E2 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factW4DATDQKETEA : T1Space (spKCEYXMWIR7N4) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factXSHGWHYU6CNV Shared00.fact5UDOMEBJFFOX («conditional_rule.sum-t1» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.ArensSpace)))
private theorem factAI36ZYTOBW7C : TopologyByExample.UniqueSequentialLimitsSpace (spKCEYXMWIR7N4) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factTQMQKVCTXB7B Shared00.factGTVV37GQAMCQ («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.ArensSpace)))
private theorem factEZ3OHFNITKSP : TopologyByExample.KCSpace (spKCEYXMWIR7N4) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factRGUYLLXXUIXZ Shared00.factNYC6LDMMTHTG («conditional_rule.sum-kc-space» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact3KELQY22CJRJ : TopologyByExample.KCSquare (spKCEYXMWIR7N4) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact7OKIH5AW7WHO Shared00.factGLNSDCBCZMHO («conditional_rule.sum-kc-square» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.ArensSpace)))
private theorem factCNVYNPPOP6V5 : ¬(T2Space (spKCEYXMWIR7N4)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factZ2I2K6HPIHNT («conditional_rule.sum-t2» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.ArensSpace)))
private theorem factHNO6TSXOFGSH : ¬(CompactSpace (spKCEYXMWIR7N4)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factC54DPOPSIUFB («conditional_rule.sum-compact» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.ArensSpace)))
private theorem factIHCP6R2N7P4F : ¬(CountablyCompactSpace (spKCEYXMWIR7N4)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factR3YLJKEACUF4 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.ArensSpace)))
private theorem factXKQQN3DFF3RC : ¬(TopologyByExample.AnticompactSpace (spKCEYXMWIR7N4)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact7GCEYIN6USUV («conditional_rule.sum-anticompact» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.ArensSpace)))
private theorem factAYTIMT2STFGW : ¬(LocallyCompactSpace (spKCEYXMWIR7N4)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factPN2JQP4X3SSG («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.ArensSpace)))
private theorem factNUWGLXNOKQQ7 : TopologyByExample.CoherentSpace (spKCEYXMWIR7N4) :=
  propLogicWZFWVUAVDWQS _ _ _ factGZ5Y6SQQPU2G Shared00.factUB7UDRTKQ56F («conditional_rule.sum-coherent» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.ArensSpace)))
private theorem factGOOFTQZIKPRM : SequentialSpace (spKCEYXMWIR7N4) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factOLMNWPXWW7LW Shared00.factA43L2DEH6S6S («conditional_rule.sum-sequential» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.ArensSpace)))
private theorem factMBYP3ISSSSRB : ¬(FrechetUrysohnSpace (spKCEYXMWIR7N4)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factPPQV5AFJG2FN («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.ArensSpace)))
private theorem factUSVDGGRHVFWN : ¬(FirstCountableTopology (spKCEYXMWIR7N4)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factHAJ6EUHASKRY («conditional_rule.sum-first-countable» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.ArensSpace)))
private theorem factT76DTVSD4ECF : ¬(TopologyByExample.SequentiallyDiscreteSpace (spKCEYXMWIR7N4)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factC2OUB45TNQ5G («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.ArensSpace)))
private theorem factDY5BZ4PSCTBX : TopologyByExample.CountablyTightSpace (spKCEYXMWIR7N4) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factAPLFSVNDWEOY Shared00.fact2ZWANFCUBX4H («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.ArensSpace)))
private theorem factGQLLFVF6ENRZ : T1Space (spB2UVVJ2KYKI4) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factFASTWX2SKCV5 Shared00.fact3I42ZXUZFZ4Q («conditional_rule.sum-t1» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factUSM4VNVGAYUS : TopologyByExample.UniqueSequentialLimitsSpace (spB2UVVJ2KYKI4) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factAGBXYDNZFEMH Shared00.factA6MWFBSARZN3 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factN6YDTLFOMV2O : TopologyByExample.KCSpace (spB2UVVJ2KYKI4) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factODCF73VOTHS3 Shared00.factWJPGPM6HKYUS («conditional_rule.sum-kc-space» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factEUEH5GAVQZ7S : TopologyByExample.KCSquare (spB2UVVJ2KYKI4) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact3G7TWKCXWRM5 Shared00.factZCLDBZBPHG5J («conditional_rule.sum-kc-square» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factILLEOBLBR47C : ¬(T2Space TopologyByExample.OrdinalFan) := TopologyByExample.OrdinalFan.not_t2Space
private theorem fact3AYVSO7WEZWR : ¬(T2Space (spB2UVVJ2KYKI4)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factILLEOBLBR47C («conditional_rule.sum-t2» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factNKJFLXNGMEBL : ¬(CompactSpace (spB2UVVJ2KYKI4)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factETJRB76AHZ7C («conditional_rule.sum-compact» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factKGDRCSGUNUL2 : CountablyCompactSpace (spB2UVVJ2KYKI4) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factEYFSPIRRB4SN Shared00.factABGKXZ6NJLP5 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factHE7YYAVB2NYU : ¬(TopologyByExample.AnticompactSpace TopologyByExample.OrdinalFan) :=
  propLogicT6Q6UI2ZKA6R _ _ _ Shared00.factFASTWX2SKCV5 Shared00.factNWY22D6A4AW3 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.OrdinalFan)))
private theorem fact2IIJJU3T4ZQB : ¬(TopologyByExample.AnticompactSpace (spB2UVVJ2KYKI4)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factHE7YYAVB2NYU («conditional_rule.sum-anticompact» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factAKVKIQ2VK2JE : ¬(LocallyCompactSpace (spB2UVVJ2KYKI4)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact5TW2LXR4VGLY («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factUM7PVQYAHZFR : TopologyByExample.CoherentSpace (spB2UVVJ2KYKI4) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factMBGCNFSPFXSM Shared00.factP7LVBKPNKT5C («conditional_rule.sum-coherent» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factYTG2TDLQK7UY : ¬(SequentialSpace (spB2UVVJ2KYKI4)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factP35M5BHVWM3G («conditional_rule.sum-sequential» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factSQZUXTCGQJFH : ¬(FrechetUrysohnSpace (spB2UVVJ2KYKI4)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factKGSOKZIRBZMG («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factKN7DAPLVILYM : ¬(FirstCountableTopology (spB2UVVJ2KYKI4)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factH44D5WZ7NNFZ («conditional_rule.sum-first-countable» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factVE4BHHRIUXAU : ¬(TopologyByExample.SequentiallyDiscreteSpace (spB2UVVJ2KYKI4)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factNWY22D6A4AW3 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factD5MDRPZLYWOB : TopologyByExample.CountablyTightSpace (spB2UVVJ2KYKI4) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact45UATW2GSFK4 Shared00.factAYZ3IFGTO7E2 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factAR5DMINOYYNX : ExtremallyDisconnected TopologyByExample.TightNovak.Space := TopologyByExample.TightNovak.extremallyDisconnected
private theorem factJ5GMXUL6KSKR : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.TightNovak.Space :=
  propLogicB6XQEAJICZUX _ _ _ factAR5DMINOYYNX Shared00.factMJWM6GHROYKX (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.TightNovak.Space)))
-- 000000000110001: sum(odd-even, arens-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness7 : (¬(T1Space ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.KCSquare ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(T2Space ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(CompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(CountablyCompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(LocallyCompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ArensSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ArensSpace))) ∧ (SequentialSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ArensSpace))) ∧ (¬(FrechetUrysohnSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(FirstCountableTopology ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ArensSpace)))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ArensSpace))) := ⟨factYZINKOUFTDO6, fact4KFWBJVO77RZ, fact56S2AQMVGPS7, factVEGMUYCBVJSV, factQDSEZYD6VEHS, factQ5KX7NMCL4WY, factA52S2VW3GNZK, factE6MN3D33PGPM, factSUYFYVSRC2A7, fact7QQPMHOYOJLD, fact26JBYURJNA5B, factOP5UL2THCGCC, factT4UBBIWU62MW, factKPIHA6B7J4ZZ, factWD2WQAVRZENW⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises7 : Core.studyRow ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ArensSpace)) = (fun i ↦ (17920 : Nat).testBit i.val) :=
  Core.mk_realises 17920 (dec_false factYZINKOUFTDO6) (dec_false fact4KFWBJVO77RZ) (dec_false fact56S2AQMVGPS7) (dec_false factVEGMUYCBVJSV) (dec_false factQDSEZYD6VEHS) (dec_false factQ5KX7NMCL4WY) (dec_false factA52S2VW3GNZK) (dec_false factE6MN3D33PGPM) (dec_false factSUYFYVSRC2A7) (dec_true fact7QQPMHOYOJLD) (dec_true fact26JBYURJNA5B) (dec_false factOP5UL2THCGCC) (dec_false factT4UBBIWU62MW) (dec_false factKPIHA6B7J4ZZ) (dec_true factWD2WQAVRZENW)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow7 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17920 : Nat).testBit i.val) := by
  first
  | exact ⟨((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ArensSpace)), inferInstance, realises7⟩
  | let smallEquiv := (equivShrink.{0} ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ArensSpace))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ArensSpace)), inferInstance, ?_⟩
    exact Core.mk_realises 17920 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr factYZINKOUFTDO6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact4KFWBJVO77RZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact56S2AQMVGPS7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factVEGMUYCBVJSV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factQDSEZYD6VEHS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factQ5KX7NMCL4WY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr factA52S2VW3GNZK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factE6MN3D33PGPM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factSUYFYVSRC2A7)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact7QQPMHOYOJLD)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact26JBYURJNA5B)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factOP5UL2THCGCC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factT4UBBIWU62MW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factKPIHA6B7J4ZZ)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factWD2WQAVRZENW))
-- 100000000010001: sum(multi-fan, arens-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness68 : (T1Space ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.ArensSpace))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(T2Space ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.ArensSpace)))) ∧ (SequentialSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.ArensSpace))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.ArensSpace)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.ArensSpace))) := ⟨factEP3EJ3NFHOFU, factHRBBGUOMJ2AJ, factEM5S4VXZKHNW, fact5KKHB5WMKHBB, fact5OH7WE345RZU, fact2S6BFRF6WEII, fact424DYFPXMTEP, factIGXTIKBF4QM2, factW3BPK7J3SOZ7, factGTGKEXFQ6MUJ, factQOCHFNZT6MPV, factGQ6KRZGQ66SN, factQGWL2YBQBY3I, factRK2FHF4XYCYC, factJ4KMQCFLND37⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises68 : Core.studyRow ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.ArensSpace)) = (fun i ↦ (17409 : Nat).testBit i.val) :=
  Core.mk_realises 17409 (dec_true factEP3EJ3NFHOFU) (dec_false factHRBBGUOMJ2AJ) (dec_false factEM5S4VXZKHNW) (dec_false fact5KKHB5WMKHBB) (dec_false fact5OH7WE345RZU) (dec_false fact2S6BFRF6WEII) (dec_false fact424DYFPXMTEP) (dec_false factIGXTIKBF4QM2) (dec_false factW3BPK7J3SOZ7) (dec_false factGTGKEXFQ6MUJ) (dec_true factQOCHFNZT6MPV) (dec_false factGQ6KRZGQ66SN) (dec_false factQGWL2YBQBY3I) (dec_false factRK2FHF4XYCYC) (dec_true factJ4KMQCFLND37)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow68 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17409 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.MultiFan) ⊕ (TopologyByExample.ArensSpace)), inferInstance, realises68⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.ArensSpace))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.ArensSpace)), inferInstance, ?_⟩
    exact Core.mk_realises 17409 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factEP3EJ3NFHOFU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factHRBBGUOMJ2AJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factEM5S4VXZKHNW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact5KKHB5WMKHBB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact5OH7WE345RZU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact2S6BFRF6WEII)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact424DYFPXMTEP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factIGXTIKBF4QM2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factW3BPK7J3SOZ7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr factGTGKEXFQ6MUJ)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr factQOCHFNZT6MPV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factGQ6KRZGQ66SN)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factQGWL2YBQBY3I)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factRK2FHF4XYCYC)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factJ4KMQCFLND37))
-- 100000000011001: sum(cross-fan, multi-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness69 : (T1Space ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.MultiFan))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.MultiFan)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.MultiFan)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.MultiFan)))) ∧ (¬(T2Space ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.MultiFan)))) ∧ (¬(CompactSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.MultiFan)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.MultiFan)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.MultiFan)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.MultiFan)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.MultiFan)))) ∧ (SequentialSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.MultiFan))) ∧ (FrechetUrysohnSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.MultiFan))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.MultiFan)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.MultiFan)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.MultiFan))) := ⟨factO5CGHRF2H5G5, factRHUTMZ3WIZE7, factOTXPSPELGI3F, factAHHFK3MLM6KR, factD3LYDYEBJB7X, factIIRSCUV3JGYR, factCCNXC75KM5BU, factGTASGLAS7TTL, factIISOJ23MN4AB, fact6WOKP6KR5W44, factWIIIRBOYP6EW, factE6BZUV2LMO6B, factTOYFFX74I7D6, factR7BA6ROUXWJ5, factLUQ2IQTPXQ35⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises69 : Core.studyRow ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.MultiFan)) = (fun i ↦ (19457 : Nat).testBit i.val) :=
  Core.mk_realises 19457 (dec_true factO5CGHRF2H5G5) (dec_false factRHUTMZ3WIZE7) (dec_false factOTXPSPELGI3F) (dec_false factAHHFK3MLM6KR) (dec_false factD3LYDYEBJB7X) (dec_false factIIRSCUV3JGYR) (dec_false factCCNXC75KM5BU) (dec_false factGTASGLAS7TTL) (dec_false factIISOJ23MN4AB) (dec_false fact6WOKP6KR5W44) (dec_true factWIIIRBOYP6EW) (dec_true factE6BZUV2LMO6B) (dec_false factTOYFFX74I7D6) (dec_false factR7BA6ROUXWJ5) (dec_true factLUQ2IQTPXQ35)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow69 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (19457 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.CrossFan) ⊕ (TopologyByExample.MultiFan)), inferInstance, realises69⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.MultiFan))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.MultiFan)), inferInstance, ?_⟩
    exact Core.mk_realises 19457 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factO5CGHRF2H5G5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factRHUTMZ3WIZE7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factOTXPSPELGI3F)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factAHHFK3MLM6KR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factD3LYDYEBJB7X)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factIIRSCUV3JGYR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr factCCNXC75KM5BU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factGTASGLAS7TTL)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factIISOJ23MN4AB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact6WOKP6KR5W44)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr factWIIIRBOYP6EW)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr factE6BZUV2LMO6B)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factTOYFFX74I7D6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factR7BA6ROUXWJ5)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factLUQ2IQTPXQ35))
-- 100000000110001: sum(arens-space, coherent-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness73 : (T1Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.CoherentFan))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(T2Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.CoherentFan)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.CoherentFan))) ∧ (SequentialSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.CoherentFan))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.CoherentFan)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.CoherentFan))) := ⟨factJGEPDRBEIDLI, factMQJRBXLDFRUS, factXYSETJKII7XX, fact3XW6JNYZANOM, factSBJILRYUKVJQ, factOGO6N5NVRTGS, factZDPSCNFVGFA6, factIJVWXFJQ24OD, factVXMCXC7IO2DZ, factWZRL3LEAT4MP, factLSLDB72BQAUZ, fact5TITAKLBLSFR, factWFMXDJJB42UE, factVEA74JETQKV3, fact56JT4ORHTFIC⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises73 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.CoherentFan)) = (fun i ↦ (17921 : Nat).testBit i.val) :=
  Core.mk_realises 17921 (dec_true factJGEPDRBEIDLI) (dec_false factMQJRBXLDFRUS) (dec_false factXYSETJKII7XX) (dec_false fact3XW6JNYZANOM) (dec_false factSBJILRYUKVJQ) (dec_false factOGO6N5NVRTGS) (dec_false factZDPSCNFVGFA6) (dec_false factIJVWXFJQ24OD) (dec_false factVXMCXC7IO2DZ) (dec_true factWZRL3LEAT4MP) (dec_true factLSLDB72BQAUZ) (dec_false fact5TITAKLBLSFR) (dec_false factWFMXDJJB42UE) (dec_false factVEA74JETQKV3) (dec_true fact56JT4ORHTFIC)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow73 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17921 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.CoherentFan)), inferInstance, realises73⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.CoherentFan))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.CoherentFan)), inferInstance, ?_⟩
    exact Core.mk_realises 17921 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factJGEPDRBEIDLI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factMQJRBXLDFRUS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factXYSETJKII7XX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact3XW6JNYZANOM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factSBJILRYUKVJQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factOGO6N5NVRTGS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr factZDPSCNFVGFA6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factIJVWXFJQ24OD)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factVXMCXC7IO2DZ)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factWZRL3LEAT4MP)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr factLSLDB72BQAUZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact5TITAKLBLSFR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factWFMXDJJB42UE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factVEA74JETQKV3)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact56JT4ORHTFIC))
-- 100000000111001: sum(cross-fan, coherent-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness74 : (T1Space ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoherentFan))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(T2Space ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(CompactSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoherentFan)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoherentFan))) ∧ (SequentialSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoherentFan))) ∧ (FrechetUrysohnSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoherentFan))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoherentFan)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoherentFan))) := ⟨factAR52AKJJTD5C, factZDQY5REPESSX, factTKEI4RMKJ2T3, factH32TAKXCHJKM, factUZMWZXC3WE5K, factG5CS2MUWYZW6, factHXZHCJLECDFQ, fact4CAXJJX7BOP2, fact27N7LBIKXTN2, factJRHXRAZ57H3J, factEAUSBHAD5ACN, factHLOFUAMMZ562, factFV7IQAGFKXUV, fact7HWXQCBROHMF, factWRAGPSNMVKXR⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises74 : Core.studyRow ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoherentFan)) = (fun i ↦ (19969 : Nat).testBit i.val) :=
  Core.mk_realises 19969 (dec_true factAR52AKJJTD5C) (dec_false factZDQY5REPESSX) (dec_false factTKEI4RMKJ2T3) (dec_false factH32TAKXCHJKM) (dec_false factUZMWZXC3WE5K) (dec_false factG5CS2MUWYZW6) (dec_false factHXZHCJLECDFQ) (dec_false fact4CAXJJX7BOP2) (dec_false fact27N7LBIKXTN2) (dec_true factJRHXRAZ57H3J) (dec_true factEAUSBHAD5ACN) (dec_true factHLOFUAMMZ562) (dec_false factFV7IQAGFKXUV) (dec_false fact7HWXQCBROHMF) (dec_true factWRAGPSNMVKXR)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow74 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (19969 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoherentFan)), inferInstance, realises74⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoherentFan))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoherentFan)), inferInstance, ?_⟩
    exact Core.mk_realises 19969 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factAR52AKJJTD5C)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factZDQY5REPESSX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factTKEI4RMKJ2T3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factH32TAKXCHJKM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factUZMWZXC3WE5K)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factG5CS2MUWYZW6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr factHXZHCJLECDFQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact4CAXJJX7BOP2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact27N7LBIKXTN2)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factJRHXRAZ57H3J)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr factEAUSBHAD5ACN)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr factHLOFUAMMZ562)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factFV7IQAGFKXUV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact7HWXQCBROHMF)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factWRAGPSNMVKXR))
-- 100000100000001: sum(multi-fan, tight-novak)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness87 : (T1Space ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.TightNovak.Space))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(T2Space ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(CompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (CountablyCompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.TightNovak.Space))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.TightNovak.Space))) := ⟨factYRCNEJUSXWC6, factDWTYOMA3N2BS, factPB5RH6W5EKKD, factRRU7WP5XO7AX, factTDBH47OFXXTT, factAHAAW54UH2PF, factIK6LKC7EZ7ZR, factI5ATODDRJCIF, factTSW5OM45I3PA, factURUZKBUJZSEB, factULQS3NLT2EOC, factLRQFN4LURJ6X, factRZKN3QTPZWJK, factSEOCKVAKADYF, factCMWPOLJV6YVK⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises87 : Core.studyRow ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.TightNovak.Space)) = (fun i ↦ (16449 : Nat).testBit i.val) :=
  Core.mk_realises 16449 (dec_true factYRCNEJUSXWC6) (dec_false factDWTYOMA3N2BS) (dec_false factPB5RH6W5EKKD) (dec_false factRRU7WP5XO7AX) (dec_false factTDBH47OFXXTT) (dec_false factAHAAW54UH2PF) (dec_true factIK6LKC7EZ7ZR) (dec_false factI5ATODDRJCIF) (dec_false factTSW5OM45I3PA) (dec_false factURUZKBUJZSEB) (dec_false factULQS3NLT2EOC) (dec_false factLRQFN4LURJ6X) (dec_false factRZKN3QTPZWJK) (dec_false factSEOCKVAKADYF) (dec_true factCMWPOLJV6YVK)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow87 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16449 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.MultiFan) ⊕ (TopologyByExample.TightNovak.Space)), inferInstance, realises87⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.TightNovak.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.TightNovak.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 16449 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factYRCNEJUSXWC6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factDWTYOMA3N2BS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factPB5RH6W5EKKD)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factRRU7WP5XO7AX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factTDBH47OFXXTT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factAHAAW54UH2PF)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factIK6LKC7EZ7ZR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factI5ATODDRJCIF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factTSW5OM45I3PA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr factURUZKBUJZSEB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factULQS3NLT2EOC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factLRQFN4LURJ6X)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factRZKN3QTPZWJK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factSEOCKVAKADYF)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factCMWPOLJV6YVK))
-- 100000100100001: sum(tight-novak, coherent-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness92 : (T1Space ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.CoherentFan))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(T2Space ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(CompactSpace ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.CoherentFan)))) ∧ (CountablyCompactSpace ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.CoherentFan))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.CoherentFan)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.CoherentFan))) ∧ (¬(SequentialSpace ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.CoherentFan)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.CoherentFan))) := ⟨factUEJLCRYMLO53, factOUUOINL4PQWJ, factN25NDBLAQCNW, factT2FW4Y46BEZT, fact6VZURBTMCTQM, factCBJREPAEWXSB, factIJEFJG6PBSC6, factYYMMCMDGIIWY, factLFL4T4FD7NDM, factCYNODMIRY4ZJ, factB7UJ7AWT7FKY, factR3UBGPQC3JHB, fact4DMHDHMP4ZDQ, factUK26XDONHFLM, fact4LQJQBIOEIXC⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises92 : Core.studyRow ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.CoherentFan)) = (fun i ↦ (16961 : Nat).testBit i.val) :=
  Core.mk_realises 16961 (dec_true factUEJLCRYMLO53) (dec_false factOUUOINL4PQWJ) (dec_false factN25NDBLAQCNW) (dec_false factT2FW4Y46BEZT) (dec_false fact6VZURBTMCTQM) (dec_false factCBJREPAEWXSB) (dec_true factIJEFJG6PBSC6) (dec_false factYYMMCMDGIIWY) (dec_false factLFL4T4FD7NDM) (dec_true factCYNODMIRY4ZJ) (dec_false factB7UJ7AWT7FKY) (dec_false factR3UBGPQC3JHB) (dec_false fact4DMHDHMP4ZDQ) (dec_false factUK26XDONHFLM) (dec_true fact4LQJQBIOEIXC)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow92 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16961 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.CoherentFan)), inferInstance, realises92⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.CoherentFan))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.CoherentFan)), inferInstance, ?_⟩
    exact Core.mk_realises 16961 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factUEJLCRYMLO53)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factOUUOINL4PQWJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factN25NDBLAQCNW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factT2FW4Y46BEZT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact6VZURBTMCTQM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factCBJREPAEWXSB)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factIJEFJG6PBSC6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factYYMMCMDGIIWY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factLFL4T4FD7NDM)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factCYNODMIRY4ZJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factB7UJ7AWT7FKY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factR3UBGPQC3JHB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact4DMHDHMP4ZDQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factUK26XDONHFLM)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact4LQJQBIOEIXC))
-- 100001100100000: sum(long-circle, coherent-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness111 : (T1Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.CoherentFan))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(TopologyByExample.KCSquare ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.CoherentFan)))) ∧ (CompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.CoherentFan))) ∧ (CountablyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.CoherentFan))) ∧ (¬(TopologyByExample.AnticompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.CoherentFan)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.CoherentFan))) ∧ (¬(SequentialSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(FrechetUrysohnSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.CoherentFan)))) := ⟨fact6FFH6YTLAF3J, factK7A2PMGIQ3O2, factU5XKG6U2UCAD, factOC6HN6I34J67, factRE5J334CJJ7N, factBW2HOWVB7HMR, factAJOZQEZEV532, factY2CWTWUJLJA5, factORASZNBPD6M5, factK4BCAQZK6JYA, fact3EB77SME5RGD, factTDQCRXK6IVLC, fact54E5PWHP5VXD, fact7GI6WYODFKDX, factDPBPOG3CCEUS⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises111 : Core.studyRow ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.CoherentFan)) = (fun i ↦ (609 : Nat).testBit i.val) :=
  Core.mk_realises 609 (dec_true fact6FFH6YTLAF3J) (dec_false factK7A2PMGIQ3O2) (dec_false factU5XKG6U2UCAD) (dec_false factOC6HN6I34J67) (dec_false factRE5J334CJJ7N) (dec_true factBW2HOWVB7HMR) (dec_true factAJOZQEZEV532) (dec_false factY2CWTWUJLJA5) (dec_false factORASZNBPD6M5) (dec_true factK4BCAQZK6JYA) (dec_false fact3EB77SME5RGD) (dec_false factTDQCRXK6IVLC) (dec_false fact54E5PWHP5VXD) (dec_false fact7GI6WYODFKDX) (dec_false factDPBPOG3CCEUS)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow111 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (609 : Nat).testBit i.val) := by
  first
  | exact ⟨((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.CoherentFan)), inferInstance, realises111⟩
  | let smallEquiv := (equivShrink.{0} ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.CoherentFan))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.CoherentFan)), inferInstance, ?_⟩
    exact Core.mk_realises 609 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact6FFH6YTLAF3J)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factK7A2PMGIQ3O2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factU5XKG6U2UCAD)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factOC6HN6I34J67)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factRE5J334CJJ7N)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factBW2HOWVB7HMR)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factAJOZQEZEV532)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factY2CWTWUJLJA5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factORASZNBPD6M5)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factK4BCAQZK6JYA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact3EB77SME5RGD)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factTDQCRXK6IVLC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact54E5PWHP5VXD)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact7GI6WYODFKDX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr factDPBPOG3CCEUS))
-- 110001100000000: sum(long-circle, rank-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness146 : (T1Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.RankExtension))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.RankExtension))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(TopologyByExample.KCSquare ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.RankExtension)))) ∧ (CompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.RankExtension))) ∧ (CountablyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.RankExtension))) ∧ (¬(TopologyByExample.AnticompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(SequentialSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(FrechetUrysohnSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.RankExtension)))) := ⟨fact5KMA4BIM7YKV, factOSG5KN7PEERX, factMNJLUF4RGTEJ, fact7YRX23OHXJNT, factX7VMDFONTS6E, factSLKWBHZEMC5E, factYJHCVG4CEN2Y, factTRWCAACYP7NS, factLZVKN66T2Z6P, factZYSAACCEK3FU, fact3M7RARC2YHA5, factNT55QUZHAUSA, factQJLIRNS26L2G, factSPHGCB742Y2C, factADLMZGJT5GPN⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises146 : Core.studyRow ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.RankExtension)) = (fun i ↦ (99 : Nat).testBit i.val) :=
  Core.mk_realises 99 (dec_true fact5KMA4BIM7YKV) (dec_true factOSG5KN7PEERX) (dec_false factMNJLUF4RGTEJ) (dec_false fact7YRX23OHXJNT) (dec_false factX7VMDFONTS6E) (dec_true factSLKWBHZEMC5E) (dec_true factYJHCVG4CEN2Y) (dec_false factTRWCAACYP7NS) (dec_false factLZVKN66T2Z6P) (dec_false factZYSAACCEK3FU) (dec_false fact3M7RARC2YHA5) (dec_false factNT55QUZHAUSA) (dec_false factQJLIRNS26L2G) (dec_false factSPHGCB742Y2C) (dec_false factADLMZGJT5GPN)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow146 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (99 : Nat).testBit i.val) := by
  first
  | exact ⟨((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.RankExtension)), inferInstance, realises146⟩
  | let smallEquiv := (equivShrink.{0} ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.RankExtension))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.RankExtension)), inferInstance, ?_⟩
    exact Core.mk_realises 99 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact5KMA4BIM7YKV)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr factOSG5KN7PEERX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factMNJLUF4RGTEJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact7YRX23OHXJNT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factX7VMDFONTS6E)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factSLKWBHZEMC5E)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factYJHCVG4CEN2Y)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factTRWCAACYP7NS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factLZVKN66T2Z6P)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr factZYSAACCEK3FU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact3M7RARC2YHA5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factNT55QUZHAUSA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factQJLIRNS26L2G)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factSPHGCB742Y2C)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr factADLMZGJT5GPN))
-- 110001100100000: sum(long-circle, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness149 : (T1Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.KCSquare ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (CountablyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.AnticompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(SequentialSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FrechetUrysohnSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint TopologyByExample.ArensFort)))) := ⟨factXKMUMQFXFLNS, factTFUSJM4JAPYG, factDP46HWQDVYMP, factAIQAB7XMHC6W, fact2K6NB6O75UQS, factF5ZQH6YAE3YP, factWWXQY65U4PNM, factPHOGEAJXMXWK, factWDL6KGSTV6IM, factGYWQWWSZSIOR, factTXKBAOKV5ZHV, factIW5SMY43OHAL, fact44NPWMTJICBW, factPBIC7CHQEZYQ, factE56B6DUMS43V⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises149 : Core.studyRow ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (611 : Nat).testBit i.val) :=
  Core.mk_realises 611 (dec_true factXKMUMQFXFLNS) (dec_true factTFUSJM4JAPYG) (dec_false factDP46HWQDVYMP) (dec_false factAIQAB7XMHC6W) (dec_false fact2K6NB6O75UQS) (dec_true factF5ZQH6YAE3YP) (dec_true factWWXQY65U4PNM) (dec_false factPHOGEAJXMXWK) (dec_false factWDL6KGSTV6IM) (dec_true factGYWQWWSZSIOR) (dec_false factTXKBAOKV5ZHV) (dec_false factIW5SMY43OHAL) (dec_false fact44NPWMTJICBW) (dec_false factPBIC7CHQEZYQ) (dec_false factE56B6DUMS43V)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow149 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (611 : Nat).testBit i.val) := by
  first
  | exact ⟨((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, realises149⟩
  | let smallEquiv := (equivShrink.{0} ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint TopologyByExample.ArensFort))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, ?_⟩
    exact Core.mk_realises 611 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factXKMUMQFXFLNS)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr factTFUSJM4JAPYG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factDP46HWQDVYMP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factAIQAB7XMHC6W)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact2K6NB6O75UQS)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factF5ZQH6YAE3YP)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factWWXQY65U4PNM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factPHOGEAJXMXWK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factWDL6KGSTV6IM)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factGYWQWWSZSIOR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factTXKBAOKV5ZHV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factIW5SMY43OHAL)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact44NPWMTJICBW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factPBIC7CHQEZYQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr factE56B6DUMS43V))
-- 111100000100001: sum(cross-fan, tight-novak)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness172 : (T1Space ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.TightNovak.Space))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.TightNovak.Space))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.TightNovak.Space))) ∧ (TopologyByExample.KCSquare ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.TightNovak.Space))) ∧ (¬(T2Space ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(CompactSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.TightNovak.Space))) ∧ (¬(SequentialSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.TightNovak.Space))) := ⟨factXTSEIPQAAEIG, factSCJUYUP6H24J, factOORQSWAALOUD, factDZRCJ2LFOOEW, factMMD4V2QLNQLI, factEJEYR7MNTU7N, factLBIDFX46XPO6, factRNYHI7NSEKVW, factHLT7GT5XDZRC, factOFPHUC3Y53DZ, fact5L2WH67C3N56, factTUBLKH2HSYIS, factJAMUHCEFRUBD, fact2T74H5CZRLBM, factID5A72TYX5VX⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises172 : Core.studyRow ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.TightNovak.Space)) = (fun i ↦ (16911 : Nat).testBit i.val) :=
  Core.mk_realises 16911 (dec_true factXTSEIPQAAEIG) (dec_true factSCJUYUP6H24J) (dec_true factOORQSWAALOUD) (dec_true factDZRCJ2LFOOEW) (dec_false factMMD4V2QLNQLI) (dec_false factEJEYR7MNTU7N) (dec_false factLBIDFX46XPO6) (dec_false factRNYHI7NSEKVW) (dec_false factHLT7GT5XDZRC) (dec_true factOFPHUC3Y53DZ) (dec_false fact5L2WH67C3N56) (dec_false factTUBLKH2HSYIS) (dec_false factJAMUHCEFRUBD) (dec_false fact2T74H5CZRLBM) (dec_true factID5A72TYX5VX)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow172 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16911 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.CrossFan) ⊕ (TopologyByExample.TightNovak.Space)), inferInstance, realises172⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.TightNovak.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.TightNovak.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 16911 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factXTSEIPQAAEIG)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr factSCJUYUP6H24J)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr factOORQSWAALOUD)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr factDZRCJ2LFOOEW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factMMD4V2QLNQLI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factEJEYR7MNTU7N)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr factLBIDFX46XPO6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factRNYHI7NSEKVW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factHLT7GT5XDZRC)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factOFPHUC3Y53DZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact5L2WH67C3N56)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factTUBLKH2HSYIS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factJAMUHCEFRUBD)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact2T74H5CZRLBM)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factID5A72TYX5VX))
-- 111100000110001: sum(cross-fan, arens-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness174 : (T1Space ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.ArensSpace))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.ArensSpace))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.ArensSpace))) ∧ (TopologyByExample.KCSquare ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.ArensSpace))) ∧ (¬(T2Space ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.ArensSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.ArensSpace))) ∧ (SequentialSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.ArensSpace))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.ArensSpace)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.ArensSpace))) := ⟨factW4DATDQKETEA, factAI36ZYTOBW7C, factEZ3OHFNITKSP, fact3KELQY22CJRJ, factCNVYNPPOP6V5, factHNO6TSXOFGSH, factIHCP6R2N7P4F, factXKQQN3DFF3RC, factAYTIMT2STFGW, factNUWGLXNOKQQ7, factGOOFTQZIKPRM, factMBYP3ISSSSRB, factUSVDGGRHVFWN, factT76DTVSD4ECF, factDY5BZ4PSCTBX⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises174 : Core.studyRow ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.ArensSpace)) = (fun i ↦ (17935 : Nat).testBit i.val) :=
  Core.mk_realises 17935 (dec_true factW4DATDQKETEA) (dec_true factAI36ZYTOBW7C) (dec_true factEZ3OHFNITKSP) (dec_true fact3KELQY22CJRJ) (dec_false factCNVYNPPOP6V5) (dec_false factHNO6TSXOFGSH) (dec_false factIHCP6R2N7P4F) (dec_false factXKQQN3DFF3RC) (dec_false factAYTIMT2STFGW) (dec_true factNUWGLXNOKQQ7) (dec_true factGOOFTQZIKPRM) (dec_false factMBYP3ISSSSRB) (dec_false factUSVDGGRHVFWN) (dec_false factT76DTVSD4ECF) (dec_true factDY5BZ4PSCTBX)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow174 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17935 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.CrossFan) ⊕ (TopologyByExample.ArensSpace)), inferInstance, realises174⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.ArensSpace))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.ArensSpace)), inferInstance, ?_⟩
    exact Core.mk_realises 17935 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factW4DATDQKETEA)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr factAI36ZYTOBW7C)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr factEZ3OHFNITKSP)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact3KELQY22CJRJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factCNVYNPPOP6V5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factHNO6TSXOFGSH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr factIHCP6R2N7P4F)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factXKQQN3DFF3RC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factAYTIMT2STFGW)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factNUWGLXNOKQQ7)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr factGOOFTQZIKPRM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factMBYP3ISSSSRB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factUSVDGGRHVFWN)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factT76DTVSD4ECF)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factDY5BZ4PSCTBX))
-- 111100100100001: sum(ordinal-fan, tight-novak)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness179 : (T1Space ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.TightNovak.Space))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.TightNovak.Space))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.TightNovak.Space))) ∧ (TopologyByExample.KCSquare ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.TightNovak.Space))) ∧ (¬(T2Space ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(CompactSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (CountablyCompactSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.TightNovak.Space))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.TightNovak.Space))) ∧ (¬(SequentialSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.TightNovak.Space))) := ⟨factGQLLFVF6ENRZ, factUSM4VNVGAYUS, factN6YDTLFOMV2O, factEUEH5GAVQZ7S, fact3AYVSO7WEZWR, factNKJFLXNGMEBL, factKGDRCSGUNUL2, fact2IIJJU3T4ZQB, factAKVKIQ2VK2JE, factUM7PVQYAHZFR, factYTG2TDLQK7UY, factSQZUXTCGQJFH, factKN7DAPLVILYM, factVE4BHHRIUXAU, factD5MDRPZLYWOB⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises179 : Core.studyRow ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.TightNovak.Space)) = (fun i ↦ (16975 : Nat).testBit i.val) :=
  Core.mk_realises 16975 (dec_true factGQLLFVF6ENRZ) (dec_true factUSM4VNVGAYUS) (dec_true factN6YDTLFOMV2O) (dec_true factEUEH5GAVQZ7S) (dec_false fact3AYVSO7WEZWR) (dec_false factNKJFLXNGMEBL) (dec_true factKGDRCSGUNUL2) (dec_false fact2IIJJU3T4ZQB) (dec_false factAKVKIQ2VK2JE) (dec_true factUM7PVQYAHZFR) (dec_false factYTG2TDLQK7UY) (dec_false factSQZUXTCGQJFH) (dec_false factKN7DAPLVILYM) (dec_false factVE4BHHRIUXAU) (dec_true factD5MDRPZLYWOB)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow179 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16975 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.TightNovak.Space)), inferInstance, realises179⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.TightNovak.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.TightNovak.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 16975 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factGQLLFVF6ENRZ)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr factUSM4VNVGAYUS)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr factN6YDTLFOMV2O)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr factEUEH5GAVQZ7S)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact3AYVSO7WEZWR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factNKJFLXNGMEBL)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factKGDRCSGUNUL2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact2IIJJU3T4ZQB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factAKVKIQ2VK2JE)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factUM7PVQYAHZFR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factYTG2TDLQK7UY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factSQZUXTCGQJFH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factKN7DAPLVILYM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factVE4BHHRIUXAU)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factD5MDRPZLYWOB))
-- 111110110100011: tight-novak
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness211 : (T1Space TopologyByExample.TightNovak.Space) ∧ (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.TightNovak.Space) ∧ (TopologyByExample.KCSpace TopologyByExample.TightNovak.Space) ∧ (TopologyByExample.KCSquare TopologyByExample.TightNovak.Space) ∧ (T2Space TopologyByExample.TightNovak.Space) ∧ (¬(CompactSpace TopologyByExample.TightNovak.Space)) ∧ (CountablyCompactSpace TopologyByExample.TightNovak.Space) ∧ (TopologyByExample.AnticompactSpace TopologyByExample.TightNovak.Space) ∧ (¬(LocallyCompactSpace TopologyByExample.TightNovak.Space)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.TightNovak.Space) ∧ (¬(SequentialSpace TopologyByExample.TightNovak.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.TightNovak.Space)) ∧ (¬(FirstCountableTopology TopologyByExample.TightNovak.Space)) ∧ (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.TightNovak.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.TightNovak.Space) := ⟨Shared00.fact3I42ZXUZFZ4Q, Shared00.factA6MWFBSARZN3, Shared00.factWJPGPM6HKYUS, Shared00.factZCLDBZBPHG5J, Shared00.factMJWM6GHROYKX, Shared00.factNKBKYF4Y34XQ, Shared00.factABGKXZ6NJLP5, Shared00.factRJKEXFDKEG43, Shared00.factNQ5B2AUHEBOT, Shared00.factP7LVBKPNKT5C, Shared00.factP35M5BHVWM3G, Shared00.factKGSOKZIRBZMG, Shared00.factXK6AW76TVXOC, factJ5GMXUL6KSKR, Shared00.factAYZ3IFGTO7E2⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises211 : Core.studyRow (TopologyByExample.TightNovak.Space) = (fun i ↦ (25311 : Nat).testBit i.val) :=
  Core.mk_realises 25311 (dec_true Shared00.fact3I42ZXUZFZ4Q) (dec_true Shared00.factA6MWFBSARZN3) (dec_true Shared00.factWJPGPM6HKYUS) (dec_true Shared00.factZCLDBZBPHG5J) (dec_true Shared00.factMJWM6GHROYKX) (dec_false Shared00.factNKBKYF4Y34XQ) (dec_true Shared00.factABGKXZ6NJLP5) (dec_true Shared00.factRJKEXFDKEG43) (dec_false Shared00.factNQ5B2AUHEBOT) (dec_true Shared00.factP7LVBKPNKT5C) (dec_false Shared00.factP35M5BHVWM3G) (dec_false Shared00.factKGSOKZIRBZMG) (dec_false Shared00.factXK6AW76TVXOC) (dec_true factJ5GMXUL6KSKR) (dec_true Shared00.factAYZ3IFGTO7E2)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow211 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (25311 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.TightNovak.Space), inferInstance, realises211⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.TightNovak.Space)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.TightNovak.Space), inferInstance, ?_⟩
    exact Core.mk_realises 25311 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared00.fact3I42ZXUZFZ4Q)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr Shared00.factA6MWFBSARZN3)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr Shared00.factWJPGPM6HKYUS)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr Shared00.factZCLDBZBPHG5J)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr Shared00.factMJWM6GHROYKX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr Shared00.factNKBKYF4Y34XQ)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared00.factABGKXZ6NJLP5)) (dec_true ((TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph).mpr Shared00.factRJKEXFDKEG43)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr Shared00.factNQ5B2AUHEBOT)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared00.factP7LVBKPNKT5C)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr Shared00.factP35M5BHVWM3G)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr Shared00.factKGSOKZIRBZMG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr Shared00.factXK6AW76TVXOC)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr factJ5GMXUL6KSKR)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared00.factAYZ3IFGTO7E2))
end TopologyByExample.Slices.WeakSeparation.Witnesses
