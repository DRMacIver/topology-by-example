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
import TopologyByExample.Cardinals.StandardFanOrder
import TopologyByExample.Cardinals.StandardFanTrue
import TopologyByExample.Cardinals.StandardOrdinalFan
import TopologyByExample.Operators.ClosedExtension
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
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MultiFan
public import TopologyByExample.Spaces.OrdinalFan
public import TopologyByExample.Spaces.PosetTwoZeros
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
import TopologyByExample.Theorems.MediumCluster3MainClosures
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
Generated witness proof shard 13 for explicit study spaces.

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
private noncomputable abbrev spIYWH7MTGF6FS := (TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space))
private noncomputable abbrev spWG4N5FCHXZ6Y := (TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))
private noncomputable abbrev spJKZWPNFLSOQH := (TopologyByExample.MultiFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))
private noncomputable abbrev spJL4KLWURQPUM := (TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp565NQLVGRMXH := (TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.FranklinCompact.Space)
private noncomputable abbrev spMWQWZKF3LAQC := (TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space)
private noncomputable abbrev spMTUOA4ZTURDL := (TopologyByExample.ThomasPlank) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev spN4O7DNC5I2ZA := (TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev spTDZVNSRMF3UT := (TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp3LMKWF6YBLSI := (TopologyByExample.MultiFan) ⊕ (TopologyByExample.OrdinalFan)
private theorem factDXZEZI2GOH4O : ¬(T1Space (spMTUOA4ZTURDL)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factMB3WB5KQLTY5 («conditional_rule.sum-t1» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factPZGUJ7ULV5AG : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spMTUOA4ZTURDL)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factOEUR6C4ODNLZ («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factNNQGUUEQ2Q6R : ¬(TopologyByExample.KCSpace (spMTUOA4ZTURDL)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factG5IHLEE3MM67 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factUF6HZZPUEIGX : ¬(TopologyByExample.KCSquare (spMTUOA4ZTURDL)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factTR74UBOZDQAB («conditional_rule.sum-kc-square» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact6YAAIM573MJS : ¬(T2Space (spMTUOA4ZTURDL)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factVW6BVQPANVWH («conditional_rule.sum-t2» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact4NYTDRGWGCUV : ¬(CompactSpace (spMTUOA4ZTURDL)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factOCXCUL4UMFUA («conditional_rule.sum-compact» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factYBO47MPCJ3ND : ¬(CountablyCompactSpace (spMTUOA4ZTURDL)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factFGHRWP7KGHAL («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factTY7LE2AWD6ZL : ¬(TopologyByExample.AnticompactSpace (spMTUOA4ZTURDL)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact3K2VOVEFKPXC («conditional_rule.sum-anticompact» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factLPTPEWRZVFRJ : LocallyCompactSpace (spMTUOA4ZTURDL) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factRGADNQGNXAYJ Shared01.fact7WYZTZZPIAH3 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factOUIZPH7Y7O7M : ¬(TopologyByExample.CoherentSpace (spMTUOA4ZTURDL)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factPE7SUTDVBPIZ («conditional_rule.sum-coherent» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factHPP23VLNIHSO : SequentialSpace (spMTUOA4ZTURDL) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factD7AODYR7TJ6E Shared01.fact5AAX7NDZRMMR («conditional_rule.sum-sequential» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factOUAOUJ7FZTUS : FrechetUrysohnSpace (spMTUOA4ZTURDL) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factTOWZTXYV4FJK Shared01.fact6GYLFOLZOLHY («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factQNRPJU5ISROW : ¬(FirstCountableTopology (spMTUOA4ZTURDL)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact6GGYV7OHGJFK («conditional_rule.sum-first-countable» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factOE2AQQIHEQRN : ¬(TopologyByExample.SequentiallyDiscreteSpace (spMTUOA4ZTURDL)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factIISUDW4G635Y («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factUT6O6LZ4KBAY : TopologyByExample.CountablyTightSpace (spMTUOA4ZTURDL) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact52IPF6EIVBW3 Shared01.factRC7ERQAHPBDI («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factBQDJHLKJZJEQ : ¬(T1Space (spIYWH7MTGF6FS)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factMB3WB5KQLTY5 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (spMWQWZKF3LAQC)))
private theorem factHK6ZGUOTAD3M : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spIYWH7MTGF6FS)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factOEUR6C4ODNLZ («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.PosetTwoZeros)) (Y := (spMWQWZKF3LAQC)))
private theorem factEP4D6RJFRGEV : ¬(TopologyByExample.KCSpace (spIYWH7MTGF6FS)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factG5IHLEE3MM67 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (spMWQWZKF3LAQC)))
private theorem factHQGGN3D7KOHS : ¬(TopologyByExample.KCSquare (spIYWH7MTGF6FS)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factTR74UBOZDQAB («conditional_rule.sum-kc-square» (X := (TopologyByExample.PosetTwoZeros)) (Y := (spMWQWZKF3LAQC)))
private theorem factQJC4L7ZCX5LM : ¬(T2Space (spIYWH7MTGF6FS)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factVW6BVQPANVWH («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (spMWQWZKF3LAQC)))
private theorem factEPYHMQK3SGO5 : ¬(WeaklyLocallyCompactSpace TopologyByExample.OrdinalFan) := TopologyByExample.MediumCluster3MainClosures.ordinalFan_not_weaklyLocallyCompactSpace
private theorem factETJRB76AHZ7C : ¬(CompactSpace TopologyByExample.OrdinalFan) :=
  propLogicHSOW4744KAQM _ _ factEPYHMQK3SGO5 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.OrdinalFan)))
private theorem factIFECX3D2CN5A : ¬(CompactSpace (spMWQWZKF3LAQC)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factETJRB76AHZ7C («conditional_rule.sum-compact» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factUZRAFG5FUXIQ : ¬(CompactSpace (spIYWH7MTGF6FS)) :=
  propLogicAHF5TYLWUN4T _ _ _ factIFECX3D2CN5A («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (spMWQWZKF3LAQC)))
private theorem factEYFSPIRRB4SN : CountablyCompactSpace TopologyByExample.OrdinalFan := TopologyByExample.OrdinalFan.instCountablyCompactSpace
private theorem factIR64JDSFI4Z2 : CountablyCompactSpace (spMWQWZKF3LAQC) :=
  propLogicWZFWVUAVDWQS _ _ _ factEYFSPIRRB4SN Shared01.fact7MVMRALPLNRM («conditional_rule.sum-countably-compact» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact4DBYU6G4MY5F : CountablyCompactSpace (spIYWH7MTGF6FS) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factLZ4QVRZFXXHZ factIR64JDSFI4Z2 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (spMWQWZKF3LAQC)))
private theorem factQ4UQ4KRVBTYY : ¬(TopologyByExample.AnticompactSpace (spIYWH7MTGF6FS)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.fact3K2VOVEFKPXC («conditional_rule.sum-anticompact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (spMWQWZKF3LAQC)))
private theorem fact5TW2LXR4VGLY : ¬(LocallyCompactSpace TopologyByExample.OrdinalFan) :=
  propLogicHSOW4744KAQM _ _ factEPYHMQK3SGO5 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.OrdinalFan)))
private theorem factBNM5WZGWELBL : ¬(LocallyCompactSpace (spMWQWZKF3LAQC)) :=
  propLogic6LDRQV7FJAA5 _ _ _ fact5TW2LXR4VGLY («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factPIC4RPGWK3V5 : ¬(LocallyCompactSpace (spIYWH7MTGF6FS)) :=
  propLogicAHF5TYLWUN4T _ _ _ factBNM5WZGWELBL («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (spMWQWZKF3LAQC)))
private theorem fact3GQEPIZSYIEM : ¬(TopologyByExample.CoherentSpace (spIYWH7MTGF6FS)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factPE7SUTDVBPIZ («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (spMWQWZKF3LAQC)))
private theorem factOK3RPM5D3DET : FrechetUrysohnSpace TopologyByExample.OrdinalFan := TopologyByExample.OrdinalFan.instFrechetUrysohnSpace
private theorem factPU5EFGJUYX6X : SequentialSpace TopologyByExample.OrdinalFan :=
  propLogic2ONNXVYZFURY _ _ factOK3RPM5D3DET (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.OrdinalFan)))
private theorem fact3XNAPGQ4WPA7 : SequentialSpace (spMWQWZKF3LAQC) :=
  propLogicWZFWVUAVDWQS _ _ _ factPU5EFGJUYX6X Shared01.factVLPGSHHQMWD3 («conditional_rule.sum-sequential» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact2N36CN27SQ5W : SequentialSpace (spIYWH7MTGF6FS) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.fact5AAX7NDZRMMR fact3XNAPGQ4WPA7 («conditional_rule.sum-sequential» (X := (TopologyByExample.PosetTwoZeros)) (Y := (spMWQWZKF3LAQC)))
private theorem factKG5X5NNYIJ42 : ¬(FrechetUrysohnSpace (spMWQWZKF3LAQC)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factNYM7LZU4CV6S («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factIDDZHC2DJVV3 : ¬(FrechetUrysohnSpace (spIYWH7MTGF6FS)) :=
  propLogicAHF5TYLWUN4T _ _ _ factKG5X5NNYIJ42 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.PosetTwoZeros)) (Y := (spMWQWZKF3LAQC)))
private theorem factQRWG4ZX6YQCG : ¬(FirstCountableTopology (spMWQWZKF3LAQC)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factEIF6WO4HPCG6 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact2JLBKVTXAMPP : ¬(FirstCountableTopology (spIYWH7MTGF6FS)) :=
  propLogicAHF5TYLWUN4T _ _ _ factQRWG4ZX6YQCG («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (spMWQWZKF3LAQC)))
private theorem factYIDSVENOZBYN : ¬(TopologyByExample.SequentiallyDiscreteSpace (spIYWH7MTGF6FS)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factIISUDW4G635Y («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.PosetTwoZeros)) (Y := (spMWQWZKF3LAQC)))
private theorem fact45UATW2GSFK4 : TopologyByExample.CountablyTightSpace TopologyByExample.OrdinalFan :=
  propLogicOVQ5B3QYRHE2 _ _ factPU5EFGJUYX6X (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.OrdinalFan)))
private theorem factMCK4AMOTM3RY : TopologyByExample.CountablyTightSpace (spMWQWZKF3LAQC) :=
  propLogicWZFWVUAVDWQS _ _ _ fact45UATW2GSFK4 Shared01.factTEJQOTZ3D6ZQ («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factIN33CRK7AKAL : TopologyByExample.CountablyTightSpace (spIYWH7MTGF6FS) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factRC7ERQAHPBDI factMCK4AMOTM3RY («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.PosetTwoZeros)) (Y := (spMWQWZKF3LAQC)))
private theorem factDFL5HDRXR73Z : ¬(T1Space (spN4O7DNC5I2ZA)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factMB3WB5KQLTY5 («conditional_rule.sum-t1» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factHHLVIMN2B4AJ : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spN4O7DNC5I2ZA)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factOEUR6C4ODNLZ («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact2PZ4ISJVCHMK : ¬(TopologyByExample.KCSpace (spN4O7DNC5I2ZA)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factG5IHLEE3MM67 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factNK6UQP7QXYGM : ¬(TopologyByExample.KCSquare (spN4O7DNC5I2ZA)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factTR74UBOZDQAB («conditional_rule.sum-kc-square» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factILLEOBLBR47C : ¬(T2Space TopologyByExample.OrdinalFan) := TopologyByExample.OrdinalFan.not_t2Space
private theorem factDK2SG3J5AXHW : ¬(T2Space (spN4O7DNC5I2ZA)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factILLEOBLBR47C («conditional_rule.sum-t2» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factHIPLNJGRXAVD : ¬(CompactSpace (spN4O7DNC5I2ZA)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factETJRB76AHZ7C («conditional_rule.sum-compact» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factQ435MCE3F7GV : CountablyCompactSpace (spN4O7DNC5I2ZA) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factEYFSPIRRB4SN Shared01.factLZ4QVRZFXXHZ («conditional_rule.sum-countably-compact» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factHLFVKYDNY6UT : ∀ x : TopologyByExample.OrdinalFan, IsGδ ({x} : Set TopologyByExample.OrdinalFan) := TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mp (TopologyByExample.Cardinals.Standard.pseudocharacter_ordinalFan)
private theorem factFASTWX2SKCV5 : T1Space TopologyByExample.OrdinalFan :=
  propLogic2ONNXVYZFURY _ _ factHLFVKYDNY6UT (fun h1 ↦ «conditional_rule.gdelta-points-implies-t1» (X := (TopologyByExample.OrdinalFan)) (h1 := h1))
private theorem fact3AHGWPX47NUB : ¬(DiscreteTopology TopologyByExample.OrdinalFan) :=
  propLogicHSOW4744KAQM _ _ factEPYHMQK3SGO5 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.OrdinalFan)))
private theorem factNWY22D6A4AW3 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OrdinalFan) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factOK3RPM5D3DET fact3AHGWPX47NUB (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.OrdinalFan)))
private theorem factHE7YYAVB2NYU : ¬(TopologyByExample.AnticompactSpace TopologyByExample.OrdinalFan) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factFASTWX2SKCV5 factNWY22D6A4AW3 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.OrdinalFan)))
private theorem factGHCCYB5J3UDM : ¬(TopologyByExample.AnticompactSpace (spN4O7DNC5I2ZA)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factHE7YYAVB2NYU («conditional_rule.sum-anticompact» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factQCAH7T2NXYSH : ¬(LocallyCompactSpace (spN4O7DNC5I2ZA)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact5TW2LXR4VGLY («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factXSLUQZJHUW6E : ¬(TopologyByExample.CoherentSpace (spN4O7DNC5I2ZA)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factPE7SUTDVBPIZ («conditional_rule.sum-coherent» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factWUUCPW5WJKVQ : SequentialSpace (spN4O7DNC5I2ZA) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factPU5EFGJUYX6X Shared01.fact5AAX7NDZRMMR («conditional_rule.sum-sequential» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factEKFCBPOCWBHK : FrechetUrysohnSpace (spN4O7DNC5I2ZA) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factOK3RPM5D3DET Shared01.fact6GYLFOLZOLHY («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factH44D5WZ7NNFZ : ¬(FirstCountableTopology TopologyByExample.OrdinalFan) := mt TopologyByExample.Cardinals.character_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one TopologyByExample.Cardinals.Standard.aleph_one_le_ordinalFanCof) TopologyByExample.Cardinals.Standard.character_ordinalFan.ge))
private theorem factPSMC3D7DGFYI : ¬(FirstCountableTopology (spN4O7DNC5I2ZA)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factH44D5WZ7NNFZ («conditional_rule.sum-first-countable» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factZAX6QP36HUFO : ¬(TopologyByExample.SequentiallyDiscreteSpace (spN4O7DNC5I2ZA)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factNWY22D6A4AW3 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factWH7SM7D46MAD : TopologyByExample.CountablyTightSpace (spN4O7DNC5I2ZA) :=
  propLogicEZ2KJRZJYXM4 _ _ _ fact45UATW2GSFK4 Shared01.factRC7ERQAHPBDI («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factLT7JDC3CRBEK : ¬(T1Space (spWG4N5FCHXZ6Y)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factMB3WB5KQLTY5 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem factMJQXMEVVKNHR : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spWG4N5FCHXZ6Y)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factOEUR6C4ODNLZ («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem factOSEVZ3AZGYFF : ¬(TopologyByExample.KCSpace (spWG4N5FCHXZ6Y)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factG5IHLEE3MM67 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem factLMCXDS4EYNMK : ¬(TopologyByExample.KCSquare (spWG4N5FCHXZ6Y)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factTR74UBOZDQAB («conditional_rule.sum-kc-square» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem factEDVPQILOC5RQ : ¬(T2Space (spWG4N5FCHXZ6Y)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factVW6BVQPANVWH («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem factS2FTNV34F7BL : ¬(CompactSpace (spWG4N5FCHXZ6Y)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.fact24VM4XZZPYN3 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem factWSWUIVFXEAF5 : CountablyCompactSpace (spWG4N5FCHXZ6Y) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factLZ4QVRZFXXHZ Shared01.factQWBIQ2B5Y4JR («conditional_rule.sum-countably-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem factCABYKWDVAGPO : ¬(TopologyByExample.AnticompactSpace (spWG4N5FCHXZ6Y)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.fact3K2VOVEFKPXC («conditional_rule.sum-anticompact» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact3OJYPDMMOK43 : LocallyCompactSpace (spWG4N5FCHXZ6Y) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.fact7WYZTZZPIAH3 Shared01.factEGOYR7WJHS5M («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem factJ3UU3NZCO236 : ¬(TopologyByExample.CoherentSpace (spWG4N5FCHXZ6Y)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factPE7SUTDVBPIZ («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact2SAFCB5XD7MO : SequentialSpace (spWG4N5FCHXZ6Y) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.fact5AAX7NDZRMMR Shared01.factX2VNFOGDU7WW («conditional_rule.sum-sequential» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem factOWBB775TXQLG : ¬(FrechetUrysohnSpace (spWG4N5FCHXZ6Y)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factF6DRYS6QGCEC («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem factWZ4PBLIZASAB : ¬(FirstCountableTopology (spWG4N5FCHXZ6Y)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factBUMCQDEEN52C («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem factE3G4CL6YOQ4N : ¬(TopologyByExample.SequentiallyDiscreteSpace (spWG4N5FCHXZ6Y)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factIISUDW4G635Y («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem factLKJBHZ3WW47F : TopologyByExample.CountablyTightSpace (spWG4N5FCHXZ6Y) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factRC7ERQAHPBDI Shared01.factI7FIDMT444HN («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem factTU2UPRK4VPIE : ¬(TopologyByExample.AnticompactSpace (spTDZVNSRMF3UT)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factAIFIQNAC3BXP («conditional_rule.sum-anticompact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factCRI5Y5DQOUUN : FirstCountableTopology (spTDZVNSRMF3UT) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact2ML4HJ65INST Shared01.factDSXGKAI6K7DA («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact574QCRSBDDQ6 : ¬(TopologyByExample.SequentiallyDiscreteSpace (spTDZVNSRMF3UT)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factIREOCIXPX6NF («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factSUCTLL65NSJI : ¬(T1Space (sp565NQLVGRMXH)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factMB3WB5KQLTY5 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factXRRS5GNM5XS3 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp565NQLVGRMXH)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factOEUR6C4ODNLZ («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact22BX2J22QQUX : ¬(TopologyByExample.KCSpace (sp565NQLVGRMXH)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factG5IHLEE3MM67 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factVI5TPLDP2562 : ¬(TopologyByExample.KCSquare (sp565NQLVGRMXH)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factTR74UBOZDQAB («conditional_rule.sum-kc-square» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factDE6JL3YR5CIX : ¬(T2Space (sp565NQLVGRMXH)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factVW6BVQPANVWH («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factVIUFQIKIH57B : CompactSpace (sp565NQLVGRMXH) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factENO5UV6IIRBU Shared01.factRC3FUE2NFOHG («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factSQ4KOW6ZZ4ZK : CountablyCompactSpace (sp565NQLVGRMXH) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factLZ4QVRZFXXHZ Shared01.fact7MVMRALPLNRM («conditional_rule.sum-countably-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factKZTPHFV4EWXW : ¬(TopologyByExample.AnticompactSpace (sp565NQLVGRMXH)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factHAZ44ZT2Z2NG («conditional_rule.sum-anticompact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factKPA4H3DNO4NT : LocallyCompactSpace (sp565NQLVGRMXH) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact7WYZTZZPIAH3 Shared01.factRMX5KNSY5QWS («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factD7WICH7ZFBE2 : ¬(TopologyByExample.CoherentSpace (sp565NQLVGRMXH)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factPE7SUTDVBPIZ («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact5NQSQCZ44EKY : SequentialSpace (sp565NQLVGRMXH) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact5AAX7NDZRMMR Shared01.factVLPGSHHQMWD3 («conditional_rule.sum-sequential» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factGFEQ3EIJKP7J : ¬(FrechetUrysohnSpace (sp565NQLVGRMXH)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factNYM7LZU4CV6S («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact7AFIVE3MHP6E : ¬(FirstCountableTopology (sp565NQLVGRMXH)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factEIF6WO4HPCG6 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact56LXMACODQQV : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp565NQLVGRMXH)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factITQXECPRCPI5 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factGKVUA4YB3PUK : TopologyByExample.CountablyTightSpace (sp565NQLVGRMXH) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factRC7ERQAHPBDI Shared01.factTEJQOTZ3D6ZQ («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factJQE25HPWPVD4 : T1Space (spJKZWPNFLSOQH) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factAYXJTH4IA6D4 Shared01.factBBUS6ANOJ632 («conditional_rule.sum-t1» (X := (TopologyByExample.MultiFan)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem factTMPNGGG27WIH : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spJKZWPNFLSOQH)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factUO5JGNIRVP74 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.MultiFan)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact7GXHMONKMVOE : ¬(TopologyByExample.KCSpace (spJKZWPNFLSOQH)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factGXM6VI47M3TB («conditional_rule.sum-kc-space» (X := (TopologyByExample.MultiFan)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem factKDHEBO5VEE56 : ¬(TopologyByExample.KCSquare (spJKZWPNFLSOQH)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factHCRUBPPGOAH5 («conditional_rule.sum-kc-square» (X := (TopologyByExample.MultiFan)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact7X5VD7B3B6TN : ¬(T2Space (spJKZWPNFLSOQH)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factZJBGAOZGXVTN («conditional_rule.sum-t2» (X := (TopologyByExample.MultiFan)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact7QYB2PHBZWU2 : ¬(CompactSpace (spJKZWPNFLSOQH)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.fact24VM4XZZPYN3 («conditional_rule.sum-compact» (X := (TopologyByExample.MultiFan)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem factI5NREZLWP2D7 : CountablyCompactSpace (spJKZWPNFLSOQH) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factRL2Z4GLIPFLY Shared01.factQWBIQ2B5Y4JR («conditional_rule.sum-countably-compact» (X := (TopologyByExample.MultiFan)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem factNGUM5P74HYIT : ¬(TopologyByExample.AnticompactSpace (spJKZWPNFLSOQH)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factOWOE3XQ2IAJK («conditional_rule.sum-anticompact» (X := (TopologyByExample.MultiFan)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem factVZMKEZ3KAJXV : ¬(LocallyCompactSpace (spJKZWPNFLSOQH)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factQZVQ47GSFBXK («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MultiFan)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem factACSMCRFYFDOC : ¬(TopologyByExample.CoherentSpace (spJKZWPNFLSOQH)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factXAM3DCKAGOBR («conditional_rule.sum-coherent» (X := (TopologyByExample.MultiFan)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem factIMVEZM2QQAEI : SequentialSpace (spJKZWPNFLSOQH) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.fact3YFKN7UNXUZF Shared01.factX2VNFOGDU7WW («conditional_rule.sum-sequential» (X := (TopologyByExample.MultiFan)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem factACJ4WULATHDJ : ¬(FrechetUrysohnSpace (spJKZWPNFLSOQH)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factF6DRYS6QGCEC («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.MultiFan)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact7F6A3PXRTECF : ¬(FirstCountableTopology (spJKZWPNFLSOQH)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factBUMCQDEEN52C («conditional_rule.sum-first-countable» (X := (TopologyByExample.MultiFan)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem factAKP4IQ5Q5FSH : ¬(TopologyByExample.SequentiallyDiscreteSpace (spJKZWPNFLSOQH)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factHFP3JZQ3GJ4B («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.MultiFan)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem factOEPZ7VKRINPB : TopologyByExample.CountablyTightSpace (spJKZWPNFLSOQH) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factYOASZGDLHPCT Shared01.factI7FIDMT444HN («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.MultiFan)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem factW4QHBKMWXZF2 : T1Space (sp3LMKWF6YBLSI) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factAYXJTH4IA6D4 factFASTWX2SKCV5 («conditional_rule.sum-t1» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.OrdinalFan)))
private theorem factGOJEEFSD5CH4 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp3LMKWF6YBLSI)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factUO5JGNIRVP74 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.OrdinalFan)))
private theorem fact5USFFAMJVDTJ : ¬(TopologyByExample.KCSpace (sp3LMKWF6YBLSI)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factGXM6VI47M3TB («conditional_rule.sum-kc-space» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.OrdinalFan)))
private theorem factYYM4XOD5KE4H : ¬(TopologyByExample.KCSquare (sp3LMKWF6YBLSI)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factHCRUBPPGOAH5 («conditional_rule.sum-kc-square» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.OrdinalFan)))
private theorem factT7GD7OB642PC : ¬(T2Space (sp3LMKWF6YBLSI)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factZJBGAOZGXVTN («conditional_rule.sum-t2» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.OrdinalFan)))
private theorem factQVPFGYVTNYEP : ¬(CompactSpace (sp3LMKWF6YBLSI)) :=
  propLogicFV2LFWBCLOWO _ _ _ factETJRB76AHZ7C («conditional_rule.sum-compact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.OrdinalFan)))
private theorem factKRUJ6NTSVNAY : CountablyCompactSpace (sp3LMKWF6YBLSI) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factRL2Z4GLIPFLY factEYFSPIRRB4SN («conditional_rule.sum-countably-compact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.OrdinalFan)))
private theorem fact7ZEYHT3AKSPV : ¬(TopologyByExample.AnticompactSpace (sp3LMKWF6YBLSI)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factOWOE3XQ2IAJK («conditional_rule.sum-anticompact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.OrdinalFan)))
private theorem factNACXVOX4T6OX : ¬(LocallyCompactSpace (sp3LMKWF6YBLSI)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factQZVQ47GSFBXK («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.OrdinalFan)))
private theorem factTOZRYG7D7TO5 : ¬(TopologyByExample.CoherentSpace (sp3LMKWF6YBLSI)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factXAM3DCKAGOBR («conditional_rule.sum-coherent» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.OrdinalFan)))
private theorem factLYY3KLW3HEQZ : SequentialSpace (sp3LMKWF6YBLSI) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact3YFKN7UNXUZF factPU5EFGJUYX6X («conditional_rule.sum-sequential» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.OrdinalFan)))
private theorem factRDG4IJJ63LFX : FrechetUrysohnSpace (sp3LMKWF6YBLSI) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factQHV3JTA7YOXH factOK3RPM5D3DET («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.OrdinalFan)))
private theorem factQ7Z5GT4QR5CP : ¬(FirstCountableTopology (sp3LMKWF6YBLSI)) :=
  propLogicFV2LFWBCLOWO _ _ _ factH44D5WZ7NNFZ («conditional_rule.sum-first-countable» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.OrdinalFan)))
private theorem fact7WWT73LWVEVC : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp3LMKWF6YBLSI)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factHFP3JZQ3GJ4B («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.OrdinalFan)))
private theorem fact4HENITE6WYCX : TopologyByExample.CountablyTightSpace (sp3LMKWF6YBLSI) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factYOASZGDLHPCT fact45UATW2GSFK4 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.OrdinalFan)))
private theorem factVLXAXEGOI4LP : T1Space (spJL4KLWURQPUM) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact7GPQMHMZ2FWU Shared01.fact2LC337DV4JBQ («conditional_rule.sum-t1» (X := (TopologyByExample.FranklinCompact.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem factSBX44SDMMQQI : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spJL4KLWURQPUM)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factJEIEXDF5JTI4 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.FranklinCompact.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem factHHLUXRQZSXPV : ¬(TopologyByExample.KCSpace (spJL4KLWURQPUM)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factPSVK5QSK3LJM («conditional_rule.sum-kc-space» (X := (TopologyByExample.FranklinCompact.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem factRHGEE5QF7P62 : ¬(TopologyByExample.KCSquare (spJL4KLWURQPUM)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factVVBTSXAOKWOL («conditional_rule.sum-kc-square» (X := (TopologyByExample.FranklinCompact.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem factZIHJQDIHQFSF : ¬(T2Space (spJL4KLWURQPUM)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factXADZFMRSBHYK («conditional_rule.sum-t2» (X := (TopologyByExample.FranklinCompact.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem factCFN4MIQLA6KE : ¬(CompactSpace (spJL4KLWURQPUM)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factBR25R5OFU6NR («conditional_rule.sum-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact35ENKYMWVC24 : CountablyCompactSpace (spJL4KLWURQPUM) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact7MVMRALPLNRM Shared01.factQWPGVENSVXXN («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem factKI27WJ4XJCJ7 : ¬(TopologyByExample.AnticompactSpace (spJL4KLWURQPUM)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factHAZ44ZT2Z2NG («conditional_rule.sum-anticompact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact2UXHPSDNYTGT : LocallyCompactSpace (spJL4KLWURQPUM) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factRMX5KNSY5QWS Shared01.factR3G5VQ2HY4ES («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem factTZV6VIZKT2LQ : TopologyByExample.CoherentSpace (spJL4KLWURQPUM) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factQWKCPFDIPXQP Shared01.factRHHB35TI3ICM («conditional_rule.sum-coherent» (X := (TopologyByExample.FranklinCompact.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem factKRINF5WLJOWU : SequentialSpace (spJL4KLWURQPUM) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factVLPGSHHQMWD3 Shared01.factWEXRBXDRQQ7M («conditional_rule.sum-sequential» (X := (TopologyByExample.FranklinCompact.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem factX4AKQ73ZJ4OZ : ¬(FrechetUrysohnSpace (spJL4KLWURQPUM)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factNYM7LZU4CV6S («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem factD3YIRTFRIIP6 : ¬(FirstCountableTopology (spJL4KLWURQPUM)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factEIF6WO4HPCG6 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem factJFT3L24WJPJL : ¬(TopologyByExample.SequentiallyDiscreteSpace (spJL4KLWURQPUM)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factITQXECPRCPI5 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.FranklinCompact.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem factSLLY6AI2Q5GA : TopologyByExample.CountablyTightSpace (spJL4KLWURQPUM) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factTEJQOTZ3D6ZQ Shared01.factFUVVYXIL3RNC («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem factMOBR5ALOUQNP : T1Space (spMWQWZKF3LAQC) :=
  propLogicWZFWVUAVDWQS _ _ _ factFASTWX2SKCV5 Shared01.fact7GPQMHMZ2FWU («conditional_rule.sum-t1» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact3G7TWKCXWRM5 : TopologyByExample.KCSquare TopologyByExample.OrdinalFan := TopologyByExample.OrdinalFan.instKCSquare
private theorem factODCF73VOTHS3 : TopologyByExample.KCSpace TopologyByExample.OrdinalFan :=
  propLogicOVQ5B3QYRHE2 _ _ fact3G7TWKCXWRM5 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.OrdinalFan)))
private theorem factAGBXYDNZFEMH : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.OrdinalFan :=
  propLogic2ONNXVYZFURY _ _ factODCF73VOTHS3 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.OrdinalFan)))
private theorem factHRYSPBK7FENP : TopologyByExample.UniqueSequentialLimitsSpace (spMWQWZKF3LAQC) :=
  propLogicWZFWVUAVDWQS _ _ _ factAGBXYDNZFEMH Shared01.fact2IYCFLSKQY3X («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factS6GSSC4QJ5IJ : TopologyByExample.KCSpace (spMWQWZKF3LAQC) :=
  propLogicWZFWVUAVDWQS _ _ _ factODCF73VOTHS3 Shared01.factKUKCSCERBFJS («conditional_rule.sum-kc-space» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factWSJ6JRJNHW4V : TopologyByExample.KCSquare (spMWQWZKF3LAQC) :=
  propLogicWZFWVUAVDWQS _ _ _ fact3G7TWKCXWRM5 Shared01.factSTALECPAC5S5 («conditional_rule.sum-kc-square» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factABUWYW2SLJWK : ¬(T2Space (spMWQWZKF3LAQC)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factILLEOBLBR47C («conditional_rule.sum-t2» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factY4TXMXUPMHAP : ¬(TopologyByExample.AnticompactSpace (spMWQWZKF3LAQC)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factHAZ44ZT2Z2NG («conditional_rule.sum-anticompact» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factMBGCNFSPFXSM : TopologyByExample.CoherentSpace TopologyByExample.OrdinalFan :=
  propLogicOVQ5B3QYRHE2 _ _ factODCF73VOTHS3 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.OrdinalFan)))
private theorem factKPY4U3YE46ZF : TopologyByExample.CoherentSpace (spMWQWZKF3LAQC) :=
  propLogicWZFWVUAVDWQS _ _ _ factMBGCNFSPFXSM Shared01.factQWKCPFDIPXQP («conditional_rule.sum-coherent» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factGSRPH6XYU5AA : ¬(TopologyByExample.SequentiallyDiscreteSpace (spMWQWZKF3LAQC)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factITQXECPRCPI5 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
-- 000000001011001: sum(thomas-plank, poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness13 : (¬(T1Space ((TopologyByExample.ThomasPlank) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.ThomasPlank) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ThomasPlank) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.ThomasPlank) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((TopologyByExample.ThomasPlank) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(CompactSpace ((TopologyByExample.ThomasPlank) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.ThomasPlank) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.ThomasPlank) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (LocallyCompactSpace ((TopologyByExample.ThomasPlank) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ThomasPlank) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (SequentialSpace ((TopologyByExample.ThomasPlank) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (FrechetUrysohnSpace ((TopologyByExample.ThomasPlank) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ThomasPlank) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.ThomasPlank) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.ThomasPlank) ⊕ (TopologyByExample.PosetTwoZeros))) := ⟨factDXZEZI2GOH4O, factPZGUJ7ULV5AG, factNNQGUUEQ2Q6R, factUF6HZZPUEIGX, fact6YAAIM573MJS, fact4NYTDRGWGCUV, factYBO47MPCJ3ND, factTY7LE2AWD6ZL, factLPTPEWRZVFRJ, factOUIZPH7Y7O7M, factHPP23VLNIHSO, factOUAOUJ7FZTUS, factQNRPJU5ISROW, factOE2AQQIHEQRN, factUT6O6LZ4KBAY⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises13 : Core.studyRow ((TopologyByExample.ThomasPlank) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (19712 : Nat).testBit i.val) :=
  Core.mk_realises 19712 (dec_false factDXZEZI2GOH4O) (dec_false factPZGUJ7ULV5AG) (dec_false factNNQGUUEQ2Q6R) (dec_false factUF6HZZPUEIGX) (dec_false fact6YAAIM573MJS) (dec_false fact4NYTDRGWGCUV) (dec_false factYBO47MPCJ3ND) (dec_false factTY7LE2AWD6ZL) (dec_true factLPTPEWRZVFRJ) (dec_false factOUIZPH7Y7O7M) (dec_true factHPP23VLNIHSO) (dec_true factOUAOUJ7FZTUS) (dec_false factQNRPJU5ISROW) (dec_false factOE2AQQIHEQRN) (dec_true factUT6O6LZ4KBAY)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow13 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (19712 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.ThomasPlank) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, realises13⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.ThomasPlank) ⊕ (TopologyByExample.PosetTwoZeros))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.ThomasPlank) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, ?_⟩
    exact Core.mk_realises 19712 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr factDXZEZI2GOH4O)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factPZGUJ7ULV5AG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factNNQGUUEQ2Q6R)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factUF6HZZPUEIGX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact6YAAIM573MJS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact4NYTDRGWGCUV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr factYBO47MPCJ3ND)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factTY7LE2AWD6ZL)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr factLPTPEWRZVFRJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr factOUIZPH7Y7O7M)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr factHPP23VLNIHSO)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr factOUAOUJ7FZTUS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factQNRPJU5ISROW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factOE2AQQIHEQRN)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factUT6O6LZ4KBAY))
-- 000000100010001: sum(poset-two-zeros, sum(ordinal-fan, franklin-compact))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness25 : (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (CountablyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (SequentialSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space)))) := ⟨factBQDJHLKJZJEQ, factHK6ZGUOTAD3M, factEP4D6RJFRGEV, factHQGGN3D7KOHS, factQJC4L7ZCX5LM, factUZRAFG5FUXIQ, fact4DBYU6G4MY5F, factQ4UQ4KRVBTYY, factPIC4RPGWK3V5, fact3GQEPIZSYIEM, fact2N36CN27SQ5W, factIDDZHC2DJVV3, fact2JLBKVTXAMPP, factYIDSVENOZBYN, factIN33CRK7AKAL⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises25 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space))) = (fun i ↦ (17472 : Nat).testBit i.val) :=
  Core.mk_realises 17472 (dec_false factBQDJHLKJZJEQ) (dec_false factHK6ZGUOTAD3M) (dec_false factEP4D6RJFRGEV) (dec_false factHQGGN3D7KOHS) (dec_false factQJC4L7ZCX5LM) (dec_false factUZRAFG5FUXIQ) (dec_true fact4DBYU6G4MY5F) (dec_false factQ4UQ4KRVBTYY) (dec_false factPIC4RPGWK3V5) (dec_false fact3GQEPIZSYIEM) (dec_true fact2N36CN27SQ5W) (dec_false factIDDZHC2DJVV3) (dec_false fact2JLBKVTXAMPP) (dec_false factYIDSVENOZBYN) (dec_true factIN33CRK7AKAL)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow25 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17472 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space))), inferInstance, realises25⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space)))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space))), inferInstance, ?_⟩
    exact Core.mk_realises 17472 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr factBQDJHLKJZJEQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factHK6ZGUOTAD3M)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factEP4D6RJFRGEV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factHQGGN3D7KOHS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factQJC4L7ZCX5LM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factUZRAFG5FUXIQ)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact4DBYU6G4MY5F)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factQ4UQ4KRVBTYY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factPIC4RPGWK3V5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact3GQEPIZSYIEM)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact2N36CN27SQ5W)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factIDDZHC2DJVV3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact2JLBKVTXAMPP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factYIDSVENOZBYN)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factIN33CRK7AKAL))
-- 000000100011001: sum(ordinal-fan, poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness26 : (¬(T1Space ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(CompactSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (CountablyCompactSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (SequentialSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (FrechetUrysohnSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.PosetTwoZeros))) := ⟨factDFL5HDRXR73Z, factHHLVIMN2B4AJ, fact2PZ4ISJVCHMK, factNK6UQP7QXYGM, factDK2SG3J5AXHW, factHIPLNJGRXAVD, factQ435MCE3F7GV, factGHCCYB5J3UDM, factQCAH7T2NXYSH, factXSLUQZJHUW6E, factWUUCPW5WJKVQ, factEKFCBPOCWBHK, factPSMC3D7DGFYI, factZAX6QP36HUFO, factWH7SM7D46MAD⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises26 : Core.studyRow ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (19520 : Nat).testBit i.val) :=
  Core.mk_realises 19520 (dec_false factDFL5HDRXR73Z) (dec_false factHHLVIMN2B4AJ) (dec_false fact2PZ4ISJVCHMK) (dec_false factNK6UQP7QXYGM) (dec_false factDK2SG3J5AXHW) (dec_false factHIPLNJGRXAVD) (dec_true factQ435MCE3F7GV) (dec_false factGHCCYB5J3UDM) (dec_false factQCAH7T2NXYSH) (dec_false factXSLUQZJHUW6E) (dec_true factWUUCPW5WJKVQ) (dec_true factEKFCBPOCWBHK) (dec_false factPSMC3D7DGFYI) (dec_false factZAX6QP36HUFO) (dec_true factWH7SM7D46MAD)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow26 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (19520 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, realises26⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.PosetTwoZeros))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, ?_⟩
    exact Core.mk_realises 19520 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr factDFL5HDRXR73Z)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factHHLVIMN2B4AJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact2PZ4ISJVCHMK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factNK6UQP7QXYGM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factDK2SG3J5AXHW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factHIPLNJGRXAVD)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factQ435MCE3F7GV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factGHCCYB5J3UDM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factQCAH7T2NXYSH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr factXSLUQZJHUW6E)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr factWUUCPW5WJKVQ)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr factEKFCBPOCWBHK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factPSMC3D7DGFYI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factZAX6QP36HUFO)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factWH7SM7D46MAD))
-- 000000101010001: sum(poset-two-zeros, sum(long-ray, franklin-compact))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness35 : (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (CountablyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (SequentialSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))) := ⟨factLT7JDC3CRBEK, factMJQXMEVVKNHR, factOSEVZ3AZGYFF, factLMCXDS4EYNMK, factEDVPQILOC5RQ, factS2FTNV34F7BL, factWSWUIVFXEAF5, factCABYKWDVAGPO, fact3OJYPDMMOK43, factJ3UU3NZCO236, fact2SAFCB5XD7MO, factOWBB775TXQLG, factWZ4PBLIZASAB, factE3G4CL6YOQ4N, factLKJBHZ3WW47F⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises35 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))) = (fun i ↦ (17728 : Nat).testBit i.val) :=
  Core.mk_realises 17728 (dec_false factLT7JDC3CRBEK) (dec_false factMJQXMEVVKNHR) (dec_false factOSEVZ3AZGYFF) (dec_false factLMCXDS4EYNMK) (dec_false factEDVPQILOC5RQ) (dec_false factS2FTNV34F7BL) (dec_true factWSWUIVFXEAF5) (dec_false factCABYKWDVAGPO) (dec_true fact3OJYPDMMOK43) (dec_false factJ3UU3NZCO236) (dec_true fact2SAFCB5XD7MO) (dec_false factOWBB775TXQLG) (dec_false factWZ4PBLIZASAB) (dec_false factE3G4CL6YOQ4N) (dec_true factLKJBHZ3WW47F)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow35 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17728 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))), inferInstance, realises35⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))), inferInstance, ?_⟩
    exact Core.mk_realises 17728 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr factLT7JDC3CRBEK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factMJQXMEVVKNHR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factOSEVZ3AZGYFF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factLMCXDS4EYNMK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factEDVPQILOC5RQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factS2FTNV34F7BL)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factWSWUIVFXEAF5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factCABYKWDVAGPO)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact3OJYPDMMOK43)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr factJ3UU3NZCO236)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact2SAFCB5XD7MO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factOWBB775TXQLG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factWZ4PBLIZASAB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factE3G4CL6YOQ4N)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factLKJBHZ3WW47F))
-- 000000101011101: sum(long-ray, poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness37 : (¬(T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (CountablyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (SequentialSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (FrechetUrysohnSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))) := ⟨Shared01.factWZ53MWNUXZSQ, Shared01.factSC3JAXL6DBWS, Shared01.fact3GBZ62KDRX3P, Shared01.factVI3BIUCNNBX3, Shared01.factG2U632ZDFXMF, Shared01.factLWZQLGOHYUFS, Shared01.factZUXQMYIA7EDK, factTU2UPRK4VPIE, Shared01.factRVQ4HQIU3CWW, Shared01.fact4QIEXKODIWHE, Shared01.fact66VIUS5OAGHO, Shared01.factT6PYBNIZBI72, factCRI5Y5DQOUUN, fact574QCRSBDDQ6, Shared01.factR5D4CXZP3HJK⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises37 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (23872 : Nat).testBit i.val) :=
  Core.mk_realises 23872 (dec_false Shared01.factWZ53MWNUXZSQ) (dec_false Shared01.factSC3JAXL6DBWS) (dec_false Shared01.fact3GBZ62KDRX3P) (dec_false Shared01.factVI3BIUCNNBX3) (dec_false Shared01.factG2U632ZDFXMF) (dec_false Shared01.factLWZQLGOHYUFS) (dec_true Shared01.factZUXQMYIA7EDK) (dec_false factTU2UPRK4VPIE) (dec_true Shared01.factRVQ4HQIU3CWW) (dec_false Shared01.fact4QIEXKODIWHE) (dec_true Shared01.fact66VIUS5OAGHO) (dec_true Shared01.factT6PYBNIZBI72) (dec_true factCRI5Y5DQOUUN) (dec_false fact574QCRSBDDQ6) (dec_true Shared01.factR5D4CXZP3HJK)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow37 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (23872 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, realises37⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, ?_⟩
    exact Core.mk_realises 23872 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr Shared01.factWZ53MWNUXZSQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr Shared01.factSC3JAXL6DBWS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact3GBZ62KDRX3P)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr Shared01.factVI3BIUCNNBX3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr Shared01.factG2U632ZDFXMF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr Shared01.factLWZQLGOHYUFS)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared01.factZUXQMYIA7EDK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factTU2UPRK4VPIE)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr Shared01.factRVQ4HQIU3CWW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact4QIEXKODIWHE)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr Shared01.fact66VIUS5OAGHO)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr Shared01.factT6PYBNIZBI72)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr factCRI5Y5DQOUUN)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact574QCRSBDDQ6)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared01.factR5D4CXZP3HJK))
-- 000001101010001: sum(poset-two-zeros, franklin-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness57 : (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (CountablyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (SequentialSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.FranklinCompact.Space))) := ⟨factSUCTLL65NSJI, factXRRS5GNM5XS3, fact22BX2J22QQUX, factVI5TPLDP2562, factDE6JL3YR5CIX, factVIUFQIKIH57B, factSQ4KOW6ZZ4ZK, factKZTPHFV4EWXW, factKPA4H3DNO4NT, factD7WICH7ZFBE2, fact5NQSQCZ44EKY, factGFEQ3EIJKP7J, fact7AFIVE3MHP6E, fact56LXMACODQQV, factGKVUA4YB3PUK⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises57 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (17760 : Nat).testBit i.val) :=
  Core.mk_realises 17760 (dec_false factSUCTLL65NSJI) (dec_false factXRRS5GNM5XS3) (dec_false fact22BX2J22QQUX) (dec_false factVI5TPLDP2562) (dec_false factDE6JL3YR5CIX) (dec_true factVIUFQIKIH57B) (dec_true factSQ4KOW6ZZ4ZK) (dec_false factKZTPHFV4EWXW) (dec_true factKPA4H3DNO4NT) (dec_false factD7WICH7ZFBE2) (dec_true fact5NQSQCZ44EKY) (dec_false factGFEQ3EIJKP7J) (dec_false fact7AFIVE3MHP6E) (dec_false fact56LXMACODQQV) (dec_true factGKVUA4YB3PUK)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow57 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17760 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, realises57⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.FranklinCompact.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 17760 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr factSUCTLL65NSJI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factXRRS5GNM5XS3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact22BX2J22QQUX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factVI5TPLDP2562)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factDE6JL3YR5CIX)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factVIUFQIKIH57B)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factSQ4KOW6ZZ4ZK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factKZTPHFV4EWXW)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr factKPA4H3DNO4NT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr factD7WICH7ZFBE2)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact5NQSQCZ44EKY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factGFEQ3EIJKP7J)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact7AFIVE3MHP6E)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact56LXMACODQQV)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factGKVUA4YB3PUK))
-- 100000100010001: sum(multi-fan, sum(long-ray, franklin-compact))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness88 : (T1Space ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(T2Space ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(CompactSpace ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (CountablyCompactSpace ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (SequentialSpace ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))) := ⟨factJQE25HPWPVD4, factTMPNGGG27WIH, fact7GXHMONKMVOE, factKDHEBO5VEE56, fact7X5VD7B3B6TN, fact7QYB2PHBZWU2, factI5NREZLWP2D7, factNGUM5P74HYIT, factVZMKEZ3KAJXV, factACSMCRFYFDOC, factIMVEZM2QQAEI, factACJ4WULATHDJ, fact7F6A3PXRTECF, factAKP4IQ5Q5FSH, factOEPZ7VKRINPB⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises88 : Core.studyRow ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))) = (fun i ↦ (17473 : Nat).testBit i.val) :=
  Core.mk_realises 17473 (dec_true factJQE25HPWPVD4) (dec_false factTMPNGGG27WIH) (dec_false fact7GXHMONKMVOE) (dec_false factKDHEBO5VEE56) (dec_false fact7X5VD7B3B6TN) (dec_false fact7QYB2PHBZWU2) (dec_true factI5NREZLWP2D7) (dec_false factNGUM5P74HYIT) (dec_false factVZMKEZ3KAJXV) (dec_false factACSMCRFYFDOC) (dec_true factIMVEZM2QQAEI) (dec_false factACJ4WULATHDJ) (dec_false fact7F6A3PXRTECF) (dec_false factAKP4IQ5Q5FSH) (dec_true factOEPZ7VKRINPB)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow88 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17473 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))), inferInstance, realises88⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))), inferInstance, ?_⟩
    exact Core.mk_realises 17473 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factJQE25HPWPVD4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factTMPNGGG27WIH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact7GXHMONKMVOE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factKDHEBO5VEE56)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact7X5VD7B3B6TN)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact7QYB2PHBZWU2)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factI5NREZLWP2D7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factNGUM5P74HYIT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factVZMKEZ3KAJXV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr factACSMCRFYFDOC)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr factIMVEZM2QQAEI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factACJ4WULATHDJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact7F6A3PXRTECF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factAKP4IQ5Q5FSH)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factOEPZ7VKRINPB))
-- 100000100011001: sum(multi-fan, ordinal-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness89 : (T1Space ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.OrdinalFan))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.OrdinalFan)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.OrdinalFan)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.OrdinalFan)))) ∧ (¬(T2Space ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.OrdinalFan)))) ∧ (¬(CompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.OrdinalFan)))) ∧ (CountablyCompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.OrdinalFan))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.OrdinalFan)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.OrdinalFan)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.OrdinalFan)))) ∧ (SequentialSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.OrdinalFan))) ∧ (FrechetUrysohnSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.OrdinalFan))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.OrdinalFan)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.OrdinalFan)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.OrdinalFan))) := ⟨factW4QHBKMWXZF2, factGOJEEFSD5CH4, fact5USFFAMJVDTJ, factYYM4XOD5KE4H, factT7GD7OB642PC, factQVPFGYVTNYEP, factKRUJ6NTSVNAY, fact7ZEYHT3AKSPV, factNACXVOX4T6OX, factTOZRYG7D7TO5, factLYY3KLW3HEQZ, factRDG4IJJ63LFX, factQ7Z5GT4QR5CP, fact7WWT73LWVEVC, fact4HENITE6WYCX⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises89 : Core.studyRow ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.OrdinalFan)) = (fun i ↦ (19521 : Nat).testBit i.val) :=
  Core.mk_realises 19521 (dec_true factW4QHBKMWXZF2) (dec_false factGOJEEFSD5CH4) (dec_false fact5USFFAMJVDTJ) (dec_false factYYM4XOD5KE4H) (dec_false factT7GD7OB642PC) (dec_false factQVPFGYVTNYEP) (dec_true factKRUJ6NTSVNAY) (dec_false fact7ZEYHT3AKSPV) (dec_false factNACXVOX4T6OX) (dec_false factTOZRYG7D7TO5) (dec_true factLYY3KLW3HEQZ) (dec_true factRDG4IJJ63LFX) (dec_false factQ7Z5GT4QR5CP) (dec_false fact7WWT73LWVEVC) (dec_true fact4HENITE6WYCX)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow89 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (19521 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.MultiFan) ⊕ (TopologyByExample.OrdinalFan)), inferInstance, realises89⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.OrdinalFan))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.OrdinalFan)), inferInstance, ?_⟩
    exact Core.mk_realises 19521 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factW4QHBKMWXZF2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factGOJEEFSD5CH4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact5USFFAMJVDTJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factYYM4XOD5KE4H)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factT7GD7OB642PC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factQVPFGYVTNYEP)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factKRUJ6NTSVNAY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact7ZEYHT3AKSPV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factNACXVOX4T6OX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr factTOZRYG7D7TO5)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr factLYY3KLW3HEQZ)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr factRDG4IJJ63LFX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factQ7Z5GT4QR5CP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact7WWT73LWVEVC)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact4HENITE6WYCX))
-- 100000101110001: sum(franklin-compact, sum(long-ray, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness103 : (T1Space ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (CountablyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (SequentialSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) := ⟨factVLXAXEGOI4LP, factSBX44SDMMQQI, factHHLUXRQZSXPV, factRHGEE5QF7P62, factZIHJQDIHQFSF, factCFN4MIQLA6KE, fact35ENKYMWVC24, factKI27WJ4XJCJ7, fact2UXHPSDNYTGT, factTZV6VIZKT2LQ, factKRINF5WLJOWU, factX4AKQ73ZJ4OZ, factD3YIRTFRIIP6, factJFT3L24WJPJL, factSLLY6AI2Q5GA⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises103 : Core.studyRow ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (18241 : Nat).testBit i.val) :=
  Core.mk_realises 18241 (dec_true factVLXAXEGOI4LP) (dec_false factSBX44SDMMQQI) (dec_false factHHLUXRQZSXPV) (dec_false factRHGEE5QF7P62) (dec_false factZIHJQDIHQFSF) (dec_false factCFN4MIQLA6KE) (dec_true fact35ENKYMWVC24) (dec_false factKI27WJ4XJCJ7) (dec_true fact2UXHPSDNYTGT) (dec_true factTZV6VIZKT2LQ) (dec_true factKRINF5WLJOWU) (dec_false factX4AKQ73ZJ4OZ) (dec_false factD3YIRTFRIIP6) (dec_false factJFT3L24WJPJL) (dec_true factSLLY6AI2Q5GA)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow103 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (18241 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))), inferInstance, realises103⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))), inferInstance, ?_⟩
    exact Core.mk_realises 18241 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factVLXAXEGOI4LP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factSBX44SDMMQQI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factHHLUXRQZSXPV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factRHGEE5QF7P62)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factZIHJQDIHQFSF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factCFN4MIQLA6KE)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact35ENKYMWVC24)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factKI27WJ4XJCJ7)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact2UXHPSDNYTGT)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factTZV6VIZKT2LQ)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr factKRINF5WLJOWU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factX4AKQ73ZJ4OZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factD3YIRTFRIIP6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factJFT3L24WJPJL)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factSLLY6AI2Q5GA))
-- 100001101111101: cofinite-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness125 : (T1Space (CofiniteTopology ℕ)) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSquare (CofiniteTopology ℕ))) ∧ (¬(T2Space (CofiniteTopology ℕ))) ∧ (CompactSpace (CofiniteTopology ℕ)) ∧ (CountablyCompactSpace (CofiniteTopology ℕ)) ∧ (¬(TopologyByExample.AnticompactSpace (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace (CofiniteTopology ℕ)) ∧ (TopologyByExample.CoherentSpace (CofiniteTopology ℕ)) ∧ (SequentialSpace (CofiniteTopology ℕ)) ∧ (FrechetUrysohnSpace (CofiniteTopology ℕ)) ∧ (FirstCountableTopology (CofiniteTopology ℕ)) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace (CofiniteTopology ℕ))) ∧ (TopologyByExample.CountablyTightSpace (CofiniteTopology ℕ)) := ⟨Shared01.fact3VXDTSFHJJO3, Shared01.fact3ML3TVITQTFI, Shared01.factAXJBHG4YVC52, Shared01.factM463FZZ3YZIS, Shared01.factFJR63YRR3QDS, Shared01.factVBONXKV6KFI6, Shared01.fact64ZP2CD6CAZY, Shared01.factG65YQHG2Z7SZ, Shared01.factNJH7ZYBPV7CA, Shared01.factBJ47GC5MPJOY, Shared01.factXVL5B4YGOJWQ, Shared01.factOY5T6T3OIK6K, Shared01.factJ476K57ZPHUB, Shared01.fact44P2UKX6CT3N, Shared01.factBJHHYKRQOXFP⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises125 : Core.studyRow (CofiniteTopology ℕ) = (fun i ↦ (24417 : Nat).testBit i.val) :=
  Core.mk_realises 24417 (dec_true Shared01.fact3VXDTSFHJJO3) (dec_false Shared01.fact3ML3TVITQTFI) (dec_false Shared01.factAXJBHG4YVC52) (dec_false Shared01.factM463FZZ3YZIS) (dec_false Shared01.factFJR63YRR3QDS) (dec_true Shared01.factVBONXKV6KFI6) (dec_true Shared01.fact64ZP2CD6CAZY) (dec_false Shared01.factG65YQHG2Z7SZ) (dec_true Shared01.factNJH7ZYBPV7CA) (dec_true Shared01.factBJ47GC5MPJOY) (dec_true Shared01.factXVL5B4YGOJWQ) (dec_true Shared01.factOY5T6T3OIK6K) (dec_true Shared01.factJ476K57ZPHUB) (dec_false Shared01.fact44P2UKX6CT3N) (dec_true Shared01.factBJHHYKRQOXFP)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow125 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (24417 : Nat).testBit i.val) := by
  first
  | exact ⟨(CofiniteTopology ℕ), inferInstance, realises125⟩
  | let smallEquiv := (equivShrink.{0} (CofiniteTopology ℕ)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (CofiniteTopology ℕ), inferInstance, ?_⟩
    exact Core.mk_realises 24417 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared01.fact3VXDTSFHJJO3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact3ML3TVITQTFI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr Shared01.factAXJBHG4YVC52)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr Shared01.factM463FZZ3YZIS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr Shared01.factFJR63YRR3QDS)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared01.factVBONXKV6KFI6)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared01.fact64ZP2CD6CAZY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr Shared01.factG65YQHG2Z7SZ)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr Shared01.factNJH7ZYBPV7CA)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared01.factBJ47GC5MPJOY)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr Shared01.factXVL5B4YGOJWQ)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr Shared01.factOY5T6T3OIK6K)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr Shared01.factJ476K57ZPHUB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact44P2UKX6CT3N)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared01.factBJHHYKRQOXFP))
-- 111100100110001: sum(ordinal-fan, franklin-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness181 : (T1Space ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.KCSquare ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(T2Space ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(CompactSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (CountablyCompactSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (SequentialSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space))) := ⟨factMOBR5ALOUQNP, factHRYSPBK7FENP, factS6GSSC4QJ5IJ, factWSJ6JRJNHW4V, factABUWYW2SLJWK, factIFECX3D2CN5A, factIR64JDSFI4Z2, factY4TXMXUPMHAP, factBNM5WZGWELBL, factKPY4U3YE46ZF, fact3XNAPGQ4WPA7, factKG5X5NNYIJ42, factQRWG4ZX6YQCG, factGSRPH6XYU5AA, factMCK4AMOTM3RY⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises181 : Core.studyRow ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (17999 : Nat).testBit i.val) :=
  Core.mk_realises 17999 (dec_true factMOBR5ALOUQNP) (dec_true factHRYSPBK7FENP) (dec_true factS6GSSC4QJ5IJ) (dec_true factWSJ6JRJNHW4V) (dec_false factABUWYW2SLJWK) (dec_false factIFECX3D2CN5A) (dec_true factIR64JDSFI4Z2) (dec_false factY4TXMXUPMHAP) (dec_false factBNM5WZGWELBL) (dec_true factKPY4U3YE46ZF) (dec_true fact3XNAPGQ4WPA7) (dec_false factKG5X5NNYIJ42) (dec_false factQRWG4ZX6YQCG) (dec_false factGSRPH6XYU5AA) (dec_true factMCK4AMOTM3RY)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow181 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17999 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, realises181⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 17999 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factMOBR5ALOUQNP)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr factHRYSPBK7FENP)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr factS6GSSC4QJ5IJ)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr factWSJ6JRJNHW4V)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factABUWYW2SLJWK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factIFECX3D2CN5A)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factIR64JDSFI4Z2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factY4TXMXUPMHAP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factBNM5WZGWELBL)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factKPY4U3YE46ZF)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact3XNAPGQ4WPA7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factKG5X5NNYIJ42)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factQRWG4ZX6YQCG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factGSRPH6XYU5AA)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factMCK4AMOTM3RY))
-- 111100100111001: ordinal-fan
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness182 : (T1Space TopologyByExample.OrdinalFan) ∧ (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.OrdinalFan) ∧ (TopologyByExample.KCSpace TopologyByExample.OrdinalFan) ∧ (TopologyByExample.KCSquare TopologyByExample.OrdinalFan) ∧ (¬(T2Space TopologyByExample.OrdinalFan)) ∧ (¬(CompactSpace TopologyByExample.OrdinalFan)) ∧ (CountablyCompactSpace TopologyByExample.OrdinalFan) ∧ (¬(TopologyByExample.AnticompactSpace TopologyByExample.OrdinalFan)) ∧ (¬(LocallyCompactSpace TopologyByExample.OrdinalFan)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.OrdinalFan) ∧ (SequentialSpace TopologyByExample.OrdinalFan) ∧ (FrechetUrysohnSpace TopologyByExample.OrdinalFan) ∧ (¬(FirstCountableTopology TopologyByExample.OrdinalFan)) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OrdinalFan)) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.OrdinalFan) := ⟨factFASTWX2SKCV5, factAGBXYDNZFEMH, factODCF73VOTHS3, fact3G7TWKCXWRM5, factILLEOBLBR47C, factETJRB76AHZ7C, factEYFSPIRRB4SN, factHE7YYAVB2NYU, fact5TW2LXR4VGLY, factMBGCNFSPFXSM, factPU5EFGJUYX6X, factOK3RPM5D3DET, factH44D5WZ7NNFZ, factNWY22D6A4AW3, fact45UATW2GSFK4⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises182 : Core.studyRow (TopologyByExample.OrdinalFan) = (fun i ↦ (20047 : Nat).testBit i.val) :=
  Core.mk_realises 20047 (dec_true factFASTWX2SKCV5) (dec_true factAGBXYDNZFEMH) (dec_true factODCF73VOTHS3) (dec_true fact3G7TWKCXWRM5) (dec_false factILLEOBLBR47C) (dec_false factETJRB76AHZ7C) (dec_true factEYFSPIRRB4SN) (dec_false factHE7YYAVB2NYU) (dec_false fact5TW2LXR4VGLY) (dec_true factMBGCNFSPFXSM) (dec_true factPU5EFGJUYX6X) (dec_true factOK3RPM5D3DET) (dec_false factH44D5WZ7NNFZ) (dec_false factNWY22D6A4AW3) (dec_true fact45UATW2GSFK4)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow182 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (20047 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.OrdinalFan), inferInstance, realises182⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.OrdinalFan)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.OrdinalFan), inferInstance, ?_⟩
    exact Core.mk_realises 20047 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factFASTWX2SKCV5)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr factAGBXYDNZFEMH)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr factODCF73VOTHS3)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact3G7TWKCXWRM5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factILLEOBLBR47C)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factETJRB76AHZ7C)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factEYFSPIRRB4SN)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factHE7YYAVB2NYU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact5TW2LXR4VGLY)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factMBGCNFSPFXSM)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr factPU5EFGJUYX6X)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr factOK3RPM5D3DET)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factH44D5WZ7NNFZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factNWY22D6A4AW3)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact45UATW2GSFK4))
-- 111110101111101: long-ray
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness209 : (T1Space TopologyByExample.LongRay) ∧ (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.LongRay) ∧ (TopologyByExample.KCSpace TopologyByExample.LongRay) ∧ (TopologyByExample.KCSquare TopologyByExample.LongRay) ∧ (T2Space TopologyByExample.LongRay) ∧ (¬(CompactSpace TopologyByExample.LongRay)) ∧ (CountablyCompactSpace TopologyByExample.LongRay) ∧ (¬(TopologyByExample.AnticompactSpace TopologyByExample.LongRay)) ∧ (LocallyCompactSpace TopologyByExample.LongRay) ∧ (TopologyByExample.CoherentSpace TopologyByExample.LongRay) ∧ (SequentialSpace TopologyByExample.LongRay) ∧ (FrechetUrysohnSpace TopologyByExample.LongRay) ∧ (FirstCountableTopology TopologyByExample.LongRay) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LongRay)) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.LongRay) := ⟨Shared01.factU54EA26I3X4O, Shared01.factSPENSDOJV2B5, Shared01.fact6L4W33OSCQNR, Shared01.factUWCMYJVNFZRN, Shared01.factJ2FL5GYVFVZF, Shared01.factJQVBATZEF2AA, Shared01.factV57I7D3BVCGR, Shared01.factAIFIQNAC3BXP, Shared01.factAMM3WOYIQXUO, Shared01.factYEZA6BJT2KIO, Shared01.factYFQYRULYNLNE, Shared01.factOFX6BM46PN5P, Shared01.fact2ML4HJ65INST, Shared01.factIREOCIXPX6NF, Shared01.factFUCKOBNC3I65⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises209 : Core.studyRow (TopologyByExample.LongRay) = (fun i ↦ (24415 : Nat).testBit i.val) :=
  Core.mk_realises 24415 (dec_true Shared01.factU54EA26I3X4O) (dec_true Shared01.factSPENSDOJV2B5) (dec_true Shared01.fact6L4W33OSCQNR) (dec_true Shared01.factUWCMYJVNFZRN) (dec_true Shared01.factJ2FL5GYVFVZF) (dec_false Shared01.factJQVBATZEF2AA) (dec_true Shared01.factV57I7D3BVCGR) (dec_false Shared01.factAIFIQNAC3BXP) (dec_true Shared01.factAMM3WOYIQXUO) (dec_true Shared01.factYEZA6BJT2KIO) (dec_true Shared01.factYFQYRULYNLNE) (dec_true Shared01.factOFX6BM46PN5P) (dec_true Shared01.fact2ML4HJ65INST) (dec_false Shared01.factIREOCIXPX6NF) (dec_true Shared01.factFUCKOBNC3I65)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow209 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (24415 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.LongRay), inferInstance, realises209⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.LongRay)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.LongRay), inferInstance, ?_⟩
    exact Core.mk_realises 24415 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared01.factU54EA26I3X4O)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr Shared01.factSPENSDOJV2B5)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr Shared01.fact6L4W33OSCQNR)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr Shared01.factUWCMYJVNFZRN)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr Shared01.factJ2FL5GYVFVZF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr Shared01.factJQVBATZEF2AA)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared01.factV57I7D3BVCGR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr Shared01.factAIFIQNAC3BXP)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr Shared01.factAMM3WOYIQXUO)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared01.factYEZA6BJT2KIO)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr Shared01.factYFQYRULYNLNE)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr Shared01.factOFX6BM46PN5P)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr Shared01.fact2ML4HJ65INST)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr Shared01.factIREOCIXPX6NF)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared01.factFUCKOBNC3I65))
end TopologyByExample.Slices.WeakSeparation.Witnesses
