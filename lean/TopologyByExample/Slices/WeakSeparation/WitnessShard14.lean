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
import TopologyByExample.Slices.WeakSeparation.WitnessShared02
import TopologyByExample.Slices.WeakSeparation.WitnessShared03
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
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.OddEven
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.VanDouwenCompact
public import TopologyByExample.Spaces.VanDouwenFrechet
public import TopologyByExample.Spaces.VanDouwenProperties
public import TopologyByExample.Spaces.VanDouwenTopology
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
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
import TopologyByExample.Theorems.DiscreteNaturalsPower
import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
import TopologyByExample.Theorems.ExcludedPointTopologies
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
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.MADLabelled
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.Morita.Balogh.Basic
import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
import TopologyByExample.Theorems.Morita.Balogh.Setup
import TopologyByExample.Theorems.Morita.BingH
import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
import TopologyByExample.Theorems.Morita.MichaelType
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SeparationQuotient
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SeqCompactProduct
import TopologyByExample.Theorems.SequentialInverseLimit
import TopologyByExample.Theorems.SigmaDiscreteBase
import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.SpaceProperties.NatProdOpcHomeo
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
Generated witness proof shard 14 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp1 := (TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)
private noncomputable abbrev sp2 := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp3 := TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily
private noncomputable abbrev sp4 := (TopologyByExample.ThomasPlank) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp5 := (TopologyByExample.Telophase) ⊕ (TopologyByExample.ThomasPlank)
private noncomputable abbrev sp6 := (ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ThomasPlank)
private noncomputable abbrev sp7 := (TopologyByExample.ThomasPlank) ⊕ (CofiniteTopology ℕ)
private theorem fact0 : ¬(T1Space (sp4)) :=
  propLogic24 _ _ _ Shared03.fact156 («conditional_rule.sum-t1» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp4)) :=
  propLogic24 _ _ _ Shared03.fact158 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic24 _ _ _ Shared03.fact147 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact3 : ¬(TopologyByExample.KCSquare (sp4)) :=
  propLogic24 _ _ _ Shared03.fact148 («conditional_rule.sum-kc-square» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact4 : ¬(T2Space (sp4)) :=
  propLogic24 _ _ _ Shared03.fact157 («conditional_rule.sum-t2» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact5 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.ThomasPlank) := TopologyByExample.ThomasPlank.not_countablyParacompactSpace
private theorem fact6 : ¬(CountablyCompactSpace TopologyByExample.ThomasPlank) :=
  propLogic1 _ _ fact5 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact7 : ¬(CompactSpace TopologyByExample.ThomasPlank) :=
  propLogic1 _ _ fact6 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact8 : ¬(CompactSpace (sp4)) :=
  propLogic26 _ _ _ fact7 («conditional_rule.sum-compact» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact9 : ¬(CountablyCompactSpace (sp4)) :=
  propLogic26 _ _ _ fact6 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact10 : ¬(TopologyByExample.AnticompactSpace (sp4)) :=
  propLogic24 _ _ _ Shared03.fact137 («conditional_rule.sum-anticompact» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact11 : TotallySeparatedSpace TopologyByExample.ThomasPlank := TopologyByExample.ThomasPlank.totallySeparatedSpace
private theorem fact12 : T2Space TopologyByExample.ThomasPlank :=
  propLogic0 _ _ fact11 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.ThomasPlank)))
private theorem fact13 : WeaklyLocallyCompactSpace TopologyByExample.ThomasPlank := TopologyByExample.ThomasPlank.weaklyLocallyCompactSpace
private theorem fact14 : RegularSpace TopologyByExample.ThomasPlank :=
  propLogic12 _ _ _ fact12 fact13 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ThomasPlank)))
private theorem fact15 : LocallyCompactSpace TopologyByExample.ThomasPlank :=
  propLogic12 _ _ _ fact14 fact13 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact16 : LocallyCompactSpace (sp4) :=
  propLogic25 _ _ _ fact15 Shared03.fact149 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact17 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic24 _ _ _ Shared03.fact136 («conditional_rule.sum-coherent» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact18 : FrechetUrysohnSpace TopologyByExample.ThomasPlank := TopologyByExample.ThomasPlank.frechetUrysohnSpace
private theorem fact19 : SequentialSpace TopologyByExample.ThomasPlank :=
  propLogic4 _ _ fact18 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ThomasPlank)))
private theorem fact20 : SequentialSpace (sp4) :=
  propLogic25 _ _ _ fact19 Shared03.fact153 («conditional_rule.sum-sequential» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact21 : FrechetUrysohnSpace (sp4) :=
  propLogic25 _ _ _ fact18 Shared03.fact146 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact22 : ¬(FirstCountableTopology TopologyByExample.ThomasPlank) := TopologyByExample.ThomasPlank.not_firstCountableTopology
private theorem fact23 : ¬(FirstCountableTopology (sp4)) :=
  propLogic26 _ _ _ fact22 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact24 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp4)) :=
  propLogic24 _ _ _ Shared03.fact155 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact25 : TopologyByExample.CountablyTightSpace TopologyByExample.ThomasPlank :=
  propLogic0 _ _ fact19 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.ThomasPlank)))
private theorem fact26 : TopologyByExample.CountablyTightSpace (sp4) :=
  propLogic25 _ _ _ fact25 Shared03.fact142 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact27 : ¬(T1Space (sp6)) :=
  propLogic26 _ _ _ Shared02.fact158 («conditional_rule.sum-t1» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ThomasPlank)))
private theorem fact28 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp6)) :=
  propLogic26 _ _ _ Shared02.fact164 («conditional_rule.sum-unique-sequential-limits» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ThomasPlank)))
private theorem fact29 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic26 _ _ _ Shared02.fact144 («conditional_rule.sum-kc-space» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ThomasPlank)))
private theorem fact30 : ¬(TopologyByExample.KCSquare (sp6)) :=
  propLogic26 _ _ _ Shared02.fact145 («conditional_rule.sum-kc-square» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ThomasPlank)))
private theorem fact31 : ¬(T2Space (sp6)) :=
  propLogic26 _ _ _ Shared02.fact163 («conditional_rule.sum-t2» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ThomasPlank)))
private theorem fact32 : ¬(CompactSpace (sp6)) :=
  propLogic26 _ _ _ Shared02.fact126 («conditional_rule.sum-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ThomasPlank)))
private theorem fact33 : ¬(CountablyCompactSpace (sp6)) :=
  propLogic26 _ _ _ Shared02.fact133 («conditional_rule.sum-countably-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ThomasPlank)))
private theorem fact34 : T1Space TopologyByExample.ThomasPlank :=
  propLogic0 _ _ fact12 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ThomasPlank)))
private theorem fact35 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ThomasPlank) :=
  propLogic3 _ _ fact22 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact36 : ¬(DiscreteTopology TopologyByExample.ThomasPlank) :=
  propLogic1 _ _ fact35 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact37 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.ThomasPlank) :=
  propLogic34 _ _ _ _ fact34 fact13 fact36 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (TopologyByExample.ThomasPlank)))
private theorem fact38 : ¬(TopologyByExample.AnticompactSpace (sp6)) :=
  propLogic24 _ _ _ fact37 («conditional_rule.sum-anticompact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ThomasPlank)))
private theorem fact39 : LocallyCompactSpace (sp6) :=
  propLogic25 _ _ _ Shared02.fact151 fact15 («conditional_rule.sum-locally-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ThomasPlank)))
private theorem fact40 : TopologyByExample.KCSpace TopologyByExample.ThomasPlank :=
  propLogic0 _ _ fact12 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.ThomasPlank)))
private theorem fact41 : TopologyByExample.CoherentSpace TopologyByExample.ThomasPlank :=
  propLogic0 _ _ fact40 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.ThomasPlank)))
private theorem fact42 : TopologyByExample.CoherentSpace (sp6) :=
  propLogic25 _ _ _ Shared02.fact123 fact41 («conditional_rule.sum-coherent» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ThomasPlank)))
private theorem fact43 : SequentialSpace (sp6) :=
  propLogic25 _ _ _ Shared02.fact152 fact19 («conditional_rule.sum-sequential» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ThomasPlank)))
private theorem fact44 : FrechetUrysohnSpace (sp6) :=
  propLogic25 _ _ _ Shared02.fact140 fact18 («conditional_rule.sum-frechet-urysohn» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ThomasPlank)))
private theorem fact45 : ¬(FirstCountableTopology (sp6)) :=
  propLogic24 _ _ _ fact22 («conditional_rule.sum-first-countable» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ThomasPlank)))
private theorem fact46 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp6)) :=
  propLogic26 _ _ _ Shared02.fact157 («conditional_rule.sum-sequentially-discrete» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ThomasPlank)))
private theorem fact47 : TopologyByExample.CountablyTightSpace (sp6) :=
  propLogic25 _ _ _ Shared02.fact129 fact25 («conditional_rule.sum-countable-tightness» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ThomasPlank)))
private theorem fact48 : T1Space (sp5) :=
  propLogic31 _ _ _ Shared02.fact247 fact34 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.ThomasPlank)))
private theorem fact49 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp5)) :=
  propLogic30 _ _ _ Shared02.fact253 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.ThomasPlank)))
private theorem fact50 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic30 _ _ _ Shared02.fact239 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.ThomasPlank)))
private theorem fact51 : ¬(TopologyByExample.KCSquare (sp5)) :=
  propLogic30 _ _ _ Shared02.fact241 («conditional_rule.sum-kc-square» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.ThomasPlank)))
private theorem fact52 : ¬(T2Space (sp5)) :=
  propLogic30 _ _ _ Shared02.fact251 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.ThomasPlank)))
private theorem fact53 : ¬(CompactSpace (sp5)) :=
  propLogic29 _ _ _ fact7 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.ThomasPlank)))
private theorem fact54 : ¬(CountablyCompactSpace (sp5)) :=
  propLogic29 _ _ _ fact6 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.ThomasPlank)))
private theorem fact55 : ¬(TopologyByExample.AnticompactSpace (sp5)) :=
  propLogic30 _ _ _ Shared00.fact180 («conditional_rule.sum-anticompact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.ThomasPlank)))
private theorem fact56 : LocallyCompactSpace (sp5) :=
  propLogic31 _ _ _ Shared00.fact191 fact15 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.ThomasPlank)))
private theorem fact57 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic30 _ _ _ Shared02.fact228 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.ThomasPlank)))
private theorem fact58 : SequentialSpace (sp5) :=
  propLogic31 _ _ _ Shared02.fact245 fact19 («conditional_rule.sum-sequential» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.ThomasPlank)))
private theorem fact59 : FrechetUrysohnSpace (sp5) :=
  propLogic31 _ _ _ Shared02.fact244 fact18 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.ThomasPlank)))
private theorem fact60 : ¬(FirstCountableTopology (sp5)) :=
  propLogic29 _ _ _ fact22 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.ThomasPlank)))
private theorem fact61 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp5)) :=
  propLogic30 _ _ _ Shared00.fact196 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.ThomasPlank)))
private theorem fact62 : TopologyByExample.CountablyTightSpace (sp5) :=
  propLogic31 _ _ _ Shared02.fact232 fact25 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.ThomasPlank)))
private theorem fact63 : T1Space (sp7) :=
  propLogic25 _ _ _ fact34 Shared03.fact21 («conditional_rule.sum-t1» (X := (TopologyByExample.ThomasPlank)) (Y := (CofiniteTopology ℕ)))
private theorem fact64 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp7)) :=
  propLogic24 _ _ _ Shared03.fact39 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.ThomasPlank)) (Y := (CofiniteTopology ℕ)))
private theorem fact65 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic24 _ _ _ Shared03.fact23 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ThomasPlank)) (Y := (CofiniteTopology ℕ)))
private theorem fact66 : ¬(TopologyByExample.KCSquare (sp7)) :=
  propLogic24 _ _ _ Shared03.fact36 («conditional_rule.sum-kc-square» (X := (TopologyByExample.ThomasPlank)) (Y := (CofiniteTopology ℕ)))
private theorem fact67 : ¬(T2Space (sp7)) :=
  propLogic24 _ _ _ Shared03.fact35 («conditional_rule.sum-t2» (X := (TopologyByExample.ThomasPlank)) (Y := (CofiniteTopology ℕ)))
private theorem fact68 : ¬(CompactSpace (sp7)) :=
  propLogic26 _ _ _ fact7 («conditional_rule.sum-compact» (X := (TopologyByExample.ThomasPlank)) (Y := (CofiniteTopology ℕ)))
private theorem fact69 : ¬(CountablyCompactSpace (sp7)) :=
  propLogic26 _ _ _ fact6 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ThomasPlank)) (Y := (CofiniteTopology ℕ)))
private theorem fact70 : ¬(TopologyByExample.AnticompactSpace (sp7)) :=
  propLogic24 _ _ _ Shared03.fact24 («conditional_rule.sum-anticompact» (X := (TopologyByExample.ThomasPlank)) (Y := (CofiniteTopology ℕ)))
private theorem fact71 : LocallyCompactSpace (sp7) :=
  propLogic25 _ _ _ fact15 Shared03.fact37 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ThomasPlank)) (Y := (CofiniteTopology ℕ)))
private theorem fact72 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic25 _ _ _ fact41 Shared03.fact26 («conditional_rule.sum-coherent» (X := (TopologyByExample.ThomasPlank)) (Y := (CofiniteTopology ℕ)))
private theorem fact73 : SequentialSpace (sp7) :=
  propLogic25 _ _ _ fact19 Shared03.fact38 («conditional_rule.sum-sequential» (X := (TopologyByExample.ThomasPlank)) (Y := (CofiniteTopology ℕ)))
private theorem fact74 : FrechetUrysohnSpace (sp7) :=
  propLogic25 _ _ _ fact18 Shared03.fact34 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.ThomasPlank)) (Y := (CofiniteTopology ℕ)))
private theorem fact75 : ¬(FirstCountableTopology (sp7)) :=
  propLogic26 _ _ _ fact22 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ThomasPlank)) (Y := (CofiniteTopology ℕ)))
private theorem fact76 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp7)) :=
  propLogic24 _ _ _ Shared03.fact40 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.ThomasPlank)) (Y := (CofiniteTopology ℕ)))
private theorem fact77 : TopologyByExample.CountablyTightSpace (sp7) :=
  propLogic25 _ _ _ fact25 Shared03.fact31 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.ThomasPlank)) (Y := (CofiniteTopology ℕ)))
private theorem fact78 : T1Space (sp0) :=
  propLogic69 _ _ _ Shared00.fact200 Shared03.fact192 («conditional_rule.sum-t1» (X := (sp3)) (Y := ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ))))
private theorem fact79 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp0)) :=
  propLogic71 _ _ _ Shared03.fact194 («conditional_rule.sum-unique-sequential-limits» (X := (sp3)) (Y := ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ))))
private theorem fact80 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic71 _ _ _ Shared03.fact187 («conditional_rule.sum-kc-space» (X := (sp3)) (Y := ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ))))
private theorem fact81 : ¬(TopologyByExample.KCSquare (sp0)) :=
  propLogic71 _ _ _ Shared03.fact188 («conditional_rule.sum-kc-square» (X := (sp3)) (Y := ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ))))
private theorem fact82 : ¬(T2Space (sp0)) :=
  propLogic71 _ _ _ Shared03.fact193 («conditional_rule.sum-t2» (X := (sp3)) (Y := ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ))))
private theorem fact83 : CompactSpace (sp0) :=
  propLogic69 _ _ _ Shared00.fact201 Shared03.fact177 («conditional_rule.sum-compact» (X := (sp3)) (Y := ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ))))
private theorem fact84 : CountablyCompactSpace (sp0) :=
  propLogic69 _ _ _ Shared00.fact214 Shared03.fact182 («conditional_rule.sum-countably-compact» (X := (sp3)) (Y := ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ))))
private theorem fact85 : ¬(TopologyByExample.AnticompactSpace (sp0)) :=
  propLogic71 _ _ _ Shared03.fact171 («conditional_rule.sum-anticompact» (X := (sp3)) (Y := ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ))))
private theorem fact86 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic70 _ _ _ Shared00.fact220 («conditional_rule.sum-locally-compact» (X := (sp3)) (Y := ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ))))
private theorem fact87 : TopologyByExample.CoherentSpace (sp0) :=
  propLogic69 _ _ _ Shared00.fact209 Shared03.fact175 («conditional_rule.sum-coherent» (X := (sp3)) (Y := ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ))))
private theorem fact88 : SequentialSpace (sp0) :=
  propLogic69 _ _ _ Shared00.fact212 Shared03.fact189 («conditional_rule.sum-sequential» (X := (sp3)) (Y := ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ))))
private theorem fact89 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic71 _ _ _ Shared03.fact186 («conditional_rule.sum-frechet-urysohn» (X := (sp3)) (Y := ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ))))
private theorem fact90 : ¬(FirstCountableTopology (sp0)) :=
  propLogic71 _ _ _ Shared03.fact185 («conditional_rule.sum-first-countable» (X := (sp3)) (Y := ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ))))
private theorem fact91 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp0)) :=
  propLogic71 _ _ _ Shared03.fact190 («conditional_rule.sum-sequentially-discrete» (X := (sp3)) (Y := ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ))))
private theorem fact92 : TopologyByExample.CountablyTightSpace (sp0) :=
  propLogic69 _ _ _ Shared00.fact213 Shared03.fact180 («conditional_rule.sum-countable-tightness» (X := (sp3)) (Y := ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ))))
private theorem fact93 : T1Space (sp2) :=
  propLogic25 _ _ _ Shared00.fact200 Shared03.fact21 («conditional_rule.sum-t1» (X := (sp3)) (Y := (CofiniteTopology ℕ)))
private theorem fact94 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp2)) :=
  propLogic24 _ _ _ Shared03.fact39 («conditional_rule.sum-unique-sequential-limits» (X := (sp3)) (Y := (CofiniteTopology ℕ)))
private theorem fact95 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic24 _ _ _ Shared03.fact23 («conditional_rule.sum-kc-space» (X := (sp3)) (Y := (CofiniteTopology ℕ)))
private theorem fact96 : ¬(TopologyByExample.KCSquare (sp2)) :=
  propLogic24 _ _ _ Shared03.fact36 («conditional_rule.sum-kc-square» (X := (sp3)) (Y := (CofiniteTopology ℕ)))
private theorem fact97 : ¬(T2Space (sp2)) :=
  propLogic24 _ _ _ Shared03.fact35 («conditional_rule.sum-t2» (X := (sp3)) (Y := (CofiniteTopology ℕ)))
private theorem fact98 : CompactSpace (sp2) :=
  propLogic25 _ _ _ Shared00.fact201 Shared03.fact27 («conditional_rule.sum-compact» (X := (sp3)) (Y := (CofiniteTopology ℕ)))
private theorem fact99 : CountablyCompactSpace (sp2) :=
  propLogic25 _ _ _ Shared00.fact214 Shared03.fact32 («conditional_rule.sum-countably-compact» (X := (sp3)) (Y := (CofiniteTopology ℕ)))
private theorem fact100 : ¬(TopologyByExample.AnticompactSpace (sp2)) :=
  propLogic24 _ _ _ Shared03.fact24 («conditional_rule.sum-anticompact» (X := (sp3)) (Y := (CofiniteTopology ℕ)))
private theorem fact101 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic26 _ _ _ Shared00.fact220 («conditional_rule.sum-locally-compact» (X := (sp3)) (Y := (CofiniteTopology ℕ)))
private theorem fact102 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic25 _ _ _ Shared00.fact209 Shared03.fact26 («conditional_rule.sum-coherent» (X := (sp3)) (Y := (CofiniteTopology ℕ)))
private theorem fact103 : SequentialSpace (sp2) :=
  propLogic25 _ _ _ Shared00.fact212 Shared03.fact38 («conditional_rule.sum-sequential» (X := (sp3)) (Y := (CofiniteTopology ℕ)))
private theorem fact104 : FrechetUrysohnSpace (sp2) :=
  propLogic25 _ _ _ Shared00.fact211 Shared03.fact34 («conditional_rule.sum-frechet-urysohn» (X := (sp3)) (Y := (CofiniteTopology ℕ)))
private theorem fact105 : ¬(FirstCountableTopology (sp2)) :=
  propLogic26 _ _ _ Shared00.fact203 («conditional_rule.sum-first-countable» (X := (sp3)) (Y := (CofiniteTopology ℕ)))
private theorem fact106 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp2)) :=
  propLogic24 _ _ _ Shared03.fact40 («conditional_rule.sum-sequentially-discrete» (X := (sp3)) (Y := (CofiniteTopology ℕ)))
private theorem fact107 : TopologyByExample.CountablyTightSpace (sp2) :=
  propLogic25 _ _ _ Shared00.fact213 Shared03.fact31 («conditional_rule.sum-countable-tightness» (X := (sp3)) (Y := (CofiniteTopology ℕ)))
private theorem fact108 : T1Space (sp1) :=
  propLogic31 _ _ _ Shared03.fact191 Shared00.fact200 («conditional_rule.sum-t1» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp3)))
private theorem fact109 : TopologyByExample.UniqueSequentialLimitsSpace (sp1) :=
  propLogic31 _ _ _ Shared02.fact89 Shared00.fact221 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp3)))
private theorem fact110 : TopologyByExample.KCSpace (sp1) :=
  propLogic31 _ _ _ Shared03.fact173 Shared00.fact208 («conditional_rule.sum-kc-space» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp3)))
private theorem fact111 : ¬(TopologyByExample.KCSquare (sp1)) :=
  propLogic29 _ _ _ Shared00.fact218 («conditional_rule.sum-kc-square» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp3)))
private theorem fact112 : ¬(T2Space (sp1)) :=
  propLogic29 _ _ _ Shared00.fact217 («conditional_rule.sum-t2» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp3)))
private theorem fact113 : CompactSpace (sp1) :=
  propLogic31 _ _ _ Shared03.fact176 Shared00.fact201 («conditional_rule.sum-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp3)))
private theorem fact114 : CountablyCompactSpace (sp1) :=
  propLogic31 _ _ _ Shared03.fact181 Shared00.fact214 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp3)))
private theorem fact115 : ¬(TopologyByExample.AnticompactSpace (sp1)) :=
  propLogic30 _ _ _ Shared02.fact70 («conditional_rule.sum-anticompact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp3)))
private theorem fact116 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic29 _ _ _ Shared00.fact220 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp3)))
private theorem fact117 : TopologyByExample.CoherentSpace (sp1) :=
  propLogic31 _ _ _ Shared03.fact174 Shared00.fact209 («conditional_rule.sum-coherent» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp3)))
private theorem fact118 : SequentialSpace (sp1) :=
  propLogic31 _ _ _ Shared03.fact178 Shared00.fact212 («conditional_rule.sum-sequential» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp3)))
private theorem fact119 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic30 _ _ _ Shared03.fact183 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp3)))
private theorem fact120 : ¬(FirstCountableTopology (sp1)) :=
  propLogic30 _ _ _ Shared03.fact184 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp3)))
private theorem fact121 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp1)) :=
  propLogic30 _ _ _ Shared02.fact87 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp3)))
private theorem fact122 : TopologyByExample.CountablyTightSpace (sp1) :=
  propLogic31 _ _ _ Shared03.fact179 Shared00.fact213 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp3)))
private theorem fact123 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp3)) :=
  propLogic7 _ _ _ Shared00.fact211 Shared00.fact205 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (sp3)))
private theorem fact124 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.ThomasPlank :=
  propLogic4 _ _ fact40 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.ThomasPlank)))
private theorem fact125 : TopologyByExample.KCSquare TopologyByExample.ThomasPlank :=
  propLogic0 _ _ fact12 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (TopologyByExample.ThomasPlank)))
private theorem fact126 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.ThomasPlank) :=
  propLogic7 _ _ _ fact18 fact36 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.ThomasPlank)))
-- 000000001011001: sum(thomas-plank, poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness12 : (¬(T1Space ((TopologyByExample.ThomasPlank) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.ThomasPlank) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ThomasPlank) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.ThomasPlank) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((TopologyByExample.ThomasPlank) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(CompactSpace ((TopologyByExample.ThomasPlank) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.ThomasPlank) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.ThomasPlank) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (LocallyCompactSpace ((TopologyByExample.ThomasPlank) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ThomasPlank) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (SequentialSpace ((TopologyByExample.ThomasPlank) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (FrechetUrysohnSpace ((TopologyByExample.ThomasPlank) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ThomasPlank) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.ThomasPlank) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.ThomasPlank) ⊕ (TopologyByExample.PosetTwoZeros))) := ⟨fact0, fact1, fact2, fact3, fact4, fact8, fact9, fact10, fact16, fact17, fact20, fact21, fact23, fact24, fact26⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises12 : Core.studyRow ((TopologyByExample.ThomasPlank) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (19712 : Nat).testBit i.val) :=
  Core.mk_realises 19712 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_true fact16) (dec_false fact17) (dec_true fact20) (dec_true fact21) (dec_false fact23) (dec_false fact24) (dec_true fact26)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow12 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (19712 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.ThomasPlank) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, realises12⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.ThomasPlank) ⊕ (TopologyByExample.PosetTwoZeros))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.ThomasPlank) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, ?_⟩
    exact Core.mk_realises 19712 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact0)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact1)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact8)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact9)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact10)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact16)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact17)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact20)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact21)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact23)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact24)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact26))
-- 000000001111001: sum(odd-even, thomas-plank)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness16 : (¬(T1Space ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.KCSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.KCSquare ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ThomasPlank)))) ∧ (¬(T2Space ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ThomasPlank)))) ∧ (¬(CompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ThomasPlank)))) ∧ (¬(CountablyCompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ThomasPlank)))) ∧ (LocallyCompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ThomasPlank))) ∧ (TopologyByExample.CoherentSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ThomasPlank))) ∧ (SequentialSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ThomasPlank))) ∧ (FrechetUrysohnSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ThomasPlank))) ∧ (¬(FirstCountableTopology ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ThomasPlank)))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ThomasPlank))) := ⟨fact27, fact28, fact29, fact30, fact31, fact32, fact33, fact38, fact39, fact42, fact43, fact44, fact45, fact46, fact47⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises16 : Core.studyRow ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ThomasPlank)) = (fun i ↦ (20224 : Nat).testBit i.val) :=
  Core.mk_realises 20224 (dec_false fact27) (dec_false fact28) (dec_false fact29) (dec_false fact30) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact38) (dec_true fact39) (dec_true fact42) (dec_true fact43) (dec_true fact44) (dec_false fact45) (dec_false fact46) (dec_true fact47)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow16 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (20224 : Nat).testBit i.val) := by
  first
  | exact ⟨((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ThomasPlank)), inferInstance, realises16⟩
  | let smallEquiv := (equivShrink.{0} ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ThomasPlank))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ThomasPlank)), inferInstance, ?_⟩
    exact Core.mk_realises 20224 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact27)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact28)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact29)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact30)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact31)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact32)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact33)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact38)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact39)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact42)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact43)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact44)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact45)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact46)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact47))
-- 100000001011001: sum(telophase, thomas-plank)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness70 : (T1Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ThomasPlank))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ThomasPlank)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ThomasPlank)))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ThomasPlank)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ThomasPlank)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ThomasPlank))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ThomasPlank)))) ∧ (SequentialSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ThomasPlank))) ∧ (FrechetUrysohnSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ThomasPlank))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ThomasPlank)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ThomasPlank))) := ⟨fact48, fact49, fact50, fact51, fact52, fact53, fact54, fact55, fact56, fact57, fact58, fact59, fact60, fact61, fact62⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises70 : Core.studyRow ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ThomasPlank)) = (fun i ↦ (19713 : Nat).testBit i.val) :=
  Core.mk_realises 19713 (dec_true fact48) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_true fact56) (dec_false fact57) (dec_true fact58) (dec_true fact59) (dec_false fact60) (dec_false fact61) (dec_true fact62)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow70 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (19713 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.Telophase) ⊕ (TopologyByExample.ThomasPlank)), inferInstance, realises70⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ThomasPlank))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ThomasPlank)), inferInstance, ?_⟩
    exact Core.mk_realises 19713 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact48)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact49)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact50)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact51)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact52)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact53)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact54)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact55)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact56)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact57)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact58)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact59)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact60)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact61)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact62))
-- 100000001111001: sum(thomas-plank, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness74 : (T1Space ((TopologyByExample.ThomasPlank) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.ThomasPlank) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ThomasPlank) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.ThomasPlank) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.ThomasPlank) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.ThomasPlank) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.ThomasPlank) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.ThomasPlank) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.ThomasPlank) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ThomasPlank) ⊕ (CofiniteTopology ℕ))) ∧ (SequentialSpace ((TopologyByExample.ThomasPlank) ⊕ (CofiniteTopology ℕ))) ∧ (FrechetUrysohnSpace ((TopologyByExample.ThomasPlank) ⊕ (CofiniteTopology ℕ))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ThomasPlank) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.ThomasPlank) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.ThomasPlank) ⊕ (CofiniteTopology ℕ))) := ⟨fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact76, fact77⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises74 : Core.studyRow ((TopologyByExample.ThomasPlank) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (20225 : Nat).testBit i.val) :=
  Core.mk_realises 20225 (dec_true fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_true fact71) (dec_true fact72) (dec_true fact73) (dec_true fact74) (dec_false fact75) (dec_false fact76) (dec_true fact77)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow74 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (20225 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.ThomasPlank) ⊕ (CofiniteTopology ℕ)), inferInstance, realises74⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.ThomasPlank) ⊕ (CofiniteTopology ℕ))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.ThomasPlank) ⊕ (CofiniteTopology ℕ)), inferInstance, ?_⟩
    exact Core.mk_realises 20225 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact63)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact64)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact65)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact66)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact67)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact68)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact69)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact70)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact71)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact72)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact73)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact74)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact75)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact76)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact77))
-- 100001100110001: sum(van-douwen-space, sum(franklin-compact, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness100 : (T1Space ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (CountablyCompactSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (SequentialSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ)))) := ⟨fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact88, fact89, fact90, fact91, fact92⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises100 : Core.studyRow ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (18017 : Nat).testBit i.val) :=
  Core.mk_realises 18017 (dec_true fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_true fact83) (dec_true fact84) (dec_false fact85) (dec_false fact86) (dec_true fact87) (dec_true fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_true fact92)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow100 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (18017 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ))), inferInstance, realises100⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ)))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ))), inferInstance, ?_⟩
    exact Core.mk_realises 18017 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact78)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact79)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact80)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact81)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact82)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact83)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact84)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact85)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact86)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact87)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact88)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact89)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact90)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact91)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact92))
-- 100001100111001: sum(van-douwen-space, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness101 : (T1Space ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (CofiniteTopology ℕ))) ∧ (CountablyCompactSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (CofiniteTopology ℕ))) ∧ (SequentialSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (CofiniteTopology ℕ))) ∧ (FrechetUrysohnSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (CofiniteTopology ℕ))) ∧ (¬(FirstCountableTopology ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (CofiniteTopology ℕ))) := ⟨fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact104, fact105, fact106, fact107⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises101 : Core.studyRow ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (20065 : Nat).testBit i.val) :=
  Core.mk_realises 20065 (dec_true fact93) (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_false fact97) (dec_true fact98) (dec_true fact99) (dec_false fact100) (dec_false fact101) (dec_true fact102) (dec_true fact103) (dec_true fact104) (dec_false fact105) (dec_false fact106) (dec_true fact107)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow101 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (20065 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (CofiniteTopology ℕ)), inferInstance, realises101⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (CofiniteTopology ℕ))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (CofiniteTopology ℕ)), inferInstance, ?_⟩
    exact Core.mk_realises 20065 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact93)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact94)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact95)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact96)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact97)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact98)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact99)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact100)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact101)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact102)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact103)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact104)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact105)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact106)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact107))
-- 100001101011101: telophase
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness105 : (T1Space TopologyByExample.Telophase) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.Telophase)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.Telophase)) ∧ (¬(TopologyByExample.KCSquare TopologyByExample.Telophase)) ∧ (¬(T2Space TopologyByExample.Telophase)) ∧ (CompactSpace TopologyByExample.Telophase) ∧ (CountablyCompactSpace TopologyByExample.Telophase) ∧ (¬(TopologyByExample.AnticompactSpace TopologyByExample.Telophase)) ∧ (LocallyCompactSpace TopologyByExample.Telophase) ∧ (¬(TopologyByExample.CoherentSpace TopologyByExample.Telophase)) ∧ (SequentialSpace TopologyByExample.Telophase) ∧ (FrechetUrysohnSpace TopologyByExample.Telophase) ∧ (FirstCountableTopology TopologyByExample.Telophase) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Telophase)) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.Telophase) := ⟨Shared02.fact247, Shared02.fact253, Shared02.fact239, Shared02.fact241, Shared02.fact251, Shared02.fact234, Shared02.fact235, Shared00.fact180, Shared00.fact191, Shared02.fact228, Shared02.fact245, Shared02.fact244, Shared02.fact243, Shared00.fact196, Shared02.fact232⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises105 : Core.studyRow (TopologyByExample.Telophase) = (fun i ↦ (23905 : Nat).testBit i.val) :=
  Core.mk_realises 23905 (dec_true Shared02.fact247) (dec_false Shared02.fact253) (dec_false Shared02.fact239) (dec_false Shared02.fact241) (dec_false Shared02.fact251) (dec_true Shared02.fact234) (dec_true Shared02.fact235) (dec_false Shared00.fact180) (dec_true Shared00.fact191) (dec_false Shared02.fact228) (dec_true Shared02.fact245) (dec_true Shared02.fact244) (dec_true Shared02.fact243) (dec_false Shared00.fact196) (dec_true Shared02.fact232)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow105 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (23905 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.Telophase), inferInstance, realises105⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.Telophase)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.Telophase), inferInstance, ?_⟩
    exact Core.mk_realises 23905 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared02.fact247)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact253)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact239)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr Shared02.fact241)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr Shared02.fact251)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared02.fact234)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared02.fact235)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact180)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr Shared00.fact191)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact228)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr Shared02.fact245)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr Shared02.fact244)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr Shared02.fact243)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact196)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared02.fact232))
-- 111001100110001: sum(franklin-compact, van-douwen-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness129 : (T1Space ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(T2Space ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (CompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (CountablyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (SequentialSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) := ⟨fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact119, fact120, fact121, fact122⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises129 : Core.studyRow ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) = (fun i ↦ (18023 : Nat).testBit i.val) :=
  Core.mk_realises 18023 (dec_true fact108) (dec_true fact109) (dec_true fact110) (dec_false fact111) (dec_false fact112) (dec_true fact113) (dec_true fact114) (dec_false fact115) (dec_false fact116) (dec_true fact117) (dec_true fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_true fact122)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow129 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (18023 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)), inferInstance, realises129⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)), inferInstance, ?_⟩
    exact Core.mk_realises 18023 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact108)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact109)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact110)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact111)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact112)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact113)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact114)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact115)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact116)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact117)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact118)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact119)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact120)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact121)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact122))
-- 111001100111001: van-douwen-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness130 : (T1Space (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) ∧ (TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) ∧ (TopologyByExample.KCSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) ∧ (¬(TopologyByExample.KCSquare (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(T2Space (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (CompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) ∧ (CountablyCompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) ∧ (¬(TopologyByExample.AnticompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(LocallyCompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) ∧ (SequentialSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) ∧ (FrechetUrysohnSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) ∧ (¬(FirstCountableTopology (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) := ⟨Shared00.fact200, Shared00.fact221, Shared00.fact208, Shared00.fact218, Shared00.fact217, Shared00.fact201, Shared00.fact214, Shared00.fact206, Shared00.fact220, Shared00.fact209, Shared00.fact212, Shared00.fact211, Shared00.fact203, fact123, Shared00.fact213⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises130 : Core.studyRow (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) = (fun i ↦ (20071 : Nat).testBit i.val) :=
  Core.mk_realises 20071 (dec_true Shared00.fact200) (dec_true Shared00.fact221) (dec_true Shared00.fact208) (dec_false Shared00.fact218) (dec_false Shared00.fact217) (dec_true Shared00.fact201) (dec_true Shared00.fact214) (dec_false Shared00.fact206) (dec_false Shared00.fact220) (dec_true Shared00.fact209) (dec_true Shared00.fact212) (dec_true Shared00.fact211) (dec_false Shared00.fact203) (dec_false fact123) (dec_true Shared00.fact213)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow130 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (20071 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily), inferInstance, realises130⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily), inferInstance, ?_⟩
    exact Core.mk_realises 20071 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared00.fact200)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr Shared00.fact221)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr Shared00.fact208)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr Shared00.fact218)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr Shared00.fact217)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared00.fact201)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared00.fact214)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact206)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact220)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared00.fact209)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr Shared00.fact212)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr Shared00.fact211)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr Shared00.fact203)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact123)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared00.fact213))
-- 111110001111001: thomas-plank
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness145 : (T1Space TopologyByExample.ThomasPlank) ∧ (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.ThomasPlank) ∧ (TopologyByExample.KCSpace TopologyByExample.ThomasPlank) ∧ (TopologyByExample.KCSquare TopologyByExample.ThomasPlank) ∧ (T2Space TopologyByExample.ThomasPlank) ∧ (¬(CompactSpace TopologyByExample.ThomasPlank)) ∧ (¬(CountablyCompactSpace TopologyByExample.ThomasPlank)) ∧ (¬(TopologyByExample.AnticompactSpace TopologyByExample.ThomasPlank)) ∧ (LocallyCompactSpace TopologyByExample.ThomasPlank) ∧ (TopologyByExample.CoherentSpace TopologyByExample.ThomasPlank) ∧ (SequentialSpace TopologyByExample.ThomasPlank) ∧ (FrechetUrysohnSpace TopologyByExample.ThomasPlank) ∧ (¬(FirstCountableTopology TopologyByExample.ThomasPlank)) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.ThomasPlank)) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.ThomasPlank) := ⟨fact34, fact124, fact40, fact125, fact12, fact7, fact6, fact37, fact15, fact41, fact19, fact18, fact22, fact126, fact25⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises145 : Core.studyRow (TopologyByExample.ThomasPlank) = (fun i ↦ (20255 : Nat).testBit i.val) :=
  Core.mk_realises 20255 (dec_true fact34) (dec_true fact124) (dec_true fact40) (dec_true fact125) (dec_true fact12) (dec_false fact7) (dec_false fact6) (dec_false fact37) (dec_true fact15) (dec_true fact41) (dec_true fact19) (dec_true fact18) (dec_false fact22) (dec_false fact126) (dec_true fact25)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow145 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (20255 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.ThomasPlank), inferInstance, realises145⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.ThomasPlank)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.ThomasPlank), inferInstance, ?_⟩
    exact Core.mk_realises 20255 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact34)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact124)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact40)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact125)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr fact12)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact37)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact15)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact41)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact19)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact18)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact22)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact126)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact25))
end TopologyByExample.Slices.WeakSeparation.Witnesses
