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
import TopologyByExample.Slices.WeakSeparation.WitnessShared01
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
public import TopologyByExample.Spaces.DoubleUltrafilter
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.VanDouwenCompact
public import TopologyByExample.Spaces.VanDouwenFrechet
public import TopologyByExample.Spaces.VanDouwenProperties
public import TopologyByExample.Spaces.VanDouwenTopology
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
Generated witness proof shard 15 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))
private noncomputable abbrev sp1 := (TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.Telophase) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))
private noncomputable abbrev sp2 := (TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))
private noncomputable abbrev sp3 := (TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))
private noncomputable abbrev sp4 := (TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))
private noncomputable abbrev sp5 := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp6 := (TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)
private noncomputable abbrev sp7 := (TopologyByExample.Telophase) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)
private noncomputable abbrev sp8 := (TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)
private noncomputable abbrev sp9 := (TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.WeakPPointDeletion)
private noncomputable abbrev sp10 := (Ultrafilter ℕ) ⊕ (TopologyByExample.WeakPPointDeletion)
private theorem fact0 : ¬(T1Space (sp3)) :=
  propLogic70 _ _ _ Shared03.fact156 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp8)))
private theorem fact1 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp3)) :=
  propLogic70 _ _ _ Shared03.fact158 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp8)))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic70 _ _ _ Shared03.fact147 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp8)))
private theorem fact3 : ¬(TopologyByExample.KCSquare (sp3)) :=
  propLogic70 _ _ _ Shared03.fact148 («conditional_rule.sum-kc-square» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp8)))
private theorem fact4 : ¬(T2Space (sp3)) :=
  propLogic70 _ _ _ Shared03.fact157 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp8)))
private theorem fact5 : ¬(CompactSpace (sp8)) :=
  propLogic30 _ _ _ Shared03.fact195 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact6 : ¬(CompactSpace (sp3)) :=
  propLogic71 _ _ _ fact5 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp8)))
private theorem fact7 : CountablyCompactSpace (sp8) :=
  propLogic31 _ _ _ Shared03.fact203 Shared00.fact214 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact8 : CountablyCompactSpace (sp3) :=
  propLogic69 _ _ _ Shared03.fact143 fact7 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp8)))
private theorem fact9 : ¬(TopologyByExample.AnticompactSpace (sp3)) :=
  propLogic70 _ _ _ Shared03.fact137 («conditional_rule.sum-anticompact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp8)))
private theorem fact10 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic29 _ _ _ Shared00.fact220 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact11 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic71 _ _ _ fact10 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp8)))
private theorem fact12 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic70 _ _ _ Shared03.fact136 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp8)))
private theorem fact13 : SequentialSpace (sp8) :=
  propLogic31 _ _ _ Shared03.fact199 Shared00.fact212 («conditional_rule.sum-sequential» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact14 : SequentialSpace (sp3) :=
  propLogic69 _ _ _ Shared03.fact153 fact13 («conditional_rule.sum-sequential» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp8)))
private theorem fact15 : FrechetUrysohnSpace (sp8) :=
  propLogic31 _ _ _ Shared03.fact198 Shared00.fact211 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact16 : FrechetUrysohnSpace (sp3) :=
  propLogic69 _ _ _ Shared03.fact146 fact15 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp8)))
private theorem fact17 : ¬(FirstCountableTopology (sp8)) :=
  propLogic29 _ _ _ Shared00.fact203 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact18 : ¬(FirstCountableTopology (sp3)) :=
  propLogic71 _ _ _ fact17 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp8)))
private theorem fact19 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp3)) :=
  propLogic70 _ _ _ Shared03.fact155 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp8)))
private theorem fact20 : TopologyByExample.CountablyTightSpace (sp8) :=
  propLogic31 _ _ _ Shared03.fact200 Shared00.fact213 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact21 : TopologyByExample.CountablyTightSpace (sp3) :=
  propLogic69 _ _ _ Shared03.fact142 fact20 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp8)))
private theorem fact22 : ¬(T1Space (sp6)) :=
  propLogic30 _ _ _ Shared03.fact156 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact23 : ¬(T1Space (sp0)) :=
  propLogic24 _ _ _ fact22 («conditional_rule.sum-t1» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp6)))
private theorem fact24 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp6)) :=
  propLogic30 _ _ _ Shared03.fact158 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact25 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp0)) :=
  propLogic24 _ _ _ fact24 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp6)))
private theorem fact26 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic30 _ _ _ Shared03.fact147 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact27 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic24 _ _ _ fact26 («conditional_rule.sum-kc-space» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp6)))
private theorem fact28 : ¬(TopologyByExample.KCSquare (sp6)) :=
  propLogic30 _ _ _ Shared03.fact148 («conditional_rule.sum-kc-square» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact29 : ¬(TopologyByExample.KCSquare (sp0)) :=
  propLogic24 _ _ _ fact28 («conditional_rule.sum-kc-square» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp6)))
private theorem fact30 : ¬(T2Space (sp6)) :=
  propLogic30 _ _ _ Shared03.fact157 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact31 : ¬(T2Space (sp0)) :=
  propLogic24 _ _ _ fact30 («conditional_rule.sum-t2» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp6)))
private theorem fact32 : CompactSpace (sp6) :=
  propLogic31 _ _ _ Shared03.fact138 Shared00.fact201 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact33 : CompactSpace (sp0) :=
  propLogic25 _ _ _ Shared03.fact176 fact32 («conditional_rule.sum-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp6)))
private theorem fact34 : CountablyCompactSpace (sp6) :=
  propLogic31 _ _ _ Shared03.fact143 Shared00.fact214 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact35 : CountablyCompactSpace (sp0) :=
  propLogic25 _ _ _ Shared03.fact181 fact34 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp6)))
private theorem fact36 : ¬(TopologyByExample.AnticompactSpace (sp0)) :=
  propLogic26 _ _ _ Shared02.fact70 («conditional_rule.sum-anticompact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp6)))
private theorem fact37 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic29 _ _ _ Shared00.fact220 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact38 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic24 _ _ _ fact37 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp6)))
private theorem fact39 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic30 _ _ _ Shared03.fact136 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact40 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic24 _ _ _ fact39 («conditional_rule.sum-coherent» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp6)))
private theorem fact41 : SequentialSpace (sp6) :=
  propLogic31 _ _ _ Shared03.fact153 Shared00.fact212 («conditional_rule.sum-sequential» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact42 : SequentialSpace (sp0) :=
  propLogic25 _ _ _ Shared03.fact178 fact41 («conditional_rule.sum-sequential» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp6)))
private theorem fact43 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic26 _ _ _ Shared03.fact183 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp6)))
private theorem fact44 : ¬(FirstCountableTopology (sp0)) :=
  propLogic26 _ _ _ Shared03.fact184 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp6)))
private theorem fact45 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp0)) :=
  propLogic26 _ _ _ Shared02.fact87 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp6)))
private theorem fact46 : TopologyByExample.CountablyTightSpace (sp6) :=
  propLogic31 _ _ _ Shared03.fact142 Shared00.fact213 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact47 : TopologyByExample.CountablyTightSpace (sp0) :=
  propLogic25 _ _ _ Shared03.fact179 fact46 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp6)))
private theorem fact48 : ¬(TopologyByExample.AnticompactSpace (sp6)) :=
  propLogic30 _ _ _ Shared03.fact137 («conditional_rule.sum-anticompact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact49 : FrechetUrysohnSpace (sp6) :=
  propLogic31 _ _ _ Shared03.fact146 Shared00.fact211 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact50 : ¬(FirstCountableTopology (sp6)) :=
  propLogic29 _ _ _ Shared00.fact203 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact51 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp6)) :=
  propLogic30 _ _ _ Shared03.fact155 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact52 : T1Space (sp8) :=
  propLogic31 _ _ _ Shared02.fact92 Shared00.fact200 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact53 : T1Space (sp4) :=
  propLogic69 _ _ _ Shared02.fact247 fact52 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (sp8)))
private theorem fact54 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp4)) :=
  propLogic70 _ _ _ Shared02.fact253 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.Telophase)) (Y := (sp8)))
private theorem fact55 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic70 _ _ _ Shared02.fact239 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp8)))
private theorem fact56 : ¬(TopologyByExample.KCSquare (sp8)) :=
  propLogic29 _ _ _ Shared00.fact218 («conditional_rule.sum-kc-square» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact57 : ¬(TopologyByExample.KCSquare (sp4)) :=
  propLogic71 _ _ _ fact56 («conditional_rule.sum-kc-square» (X := (TopologyByExample.Telophase)) (Y := (sp8)))
private theorem fact58 : ¬(T2Space (sp8)) :=
  propLogic29 _ _ _ Shared00.fact217 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact59 : ¬(T2Space (sp4)) :=
  propLogic71 _ _ _ fact58 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp8)))
private theorem fact60 : ¬(CompactSpace (sp4)) :=
  propLogic71 _ _ _ fact5 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (sp8)))
private theorem fact61 : CountablyCompactSpace (sp4) :=
  propLogic69 _ _ _ Shared02.fact235 fact7 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Telophase)) (Y := (sp8)))
private theorem fact62 : ¬(TopologyByExample.AnticompactSpace (sp8)) :=
  propLogic30 _ _ _ Shared02.fact97 («conditional_rule.sum-anticompact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact63 : ¬(TopologyByExample.AnticompactSpace (sp4)) :=
  propLogic71 _ _ _ fact62 («conditional_rule.sum-anticompact» (X := (TopologyByExample.Telophase)) (Y := (sp8)))
private theorem fact64 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic71 _ _ _ fact10 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp8)))
private theorem fact65 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic70 _ _ _ Shared02.fact228 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp8)))
private theorem fact66 : SequentialSpace (sp4) :=
  propLogic69 _ _ _ Shared02.fact245 fact13 («conditional_rule.sum-sequential» (X := (TopologyByExample.Telophase)) (Y := (sp8)))
private theorem fact67 : FrechetUrysohnSpace (sp4) :=
  propLogic69 _ _ _ Shared02.fact244 fact15 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Telophase)) (Y := (sp8)))
private theorem fact68 : ¬(FirstCountableTopology (sp4)) :=
  propLogic71 _ _ _ fact17 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp8)))
private theorem fact69 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp8)) :=
  propLogic30 _ _ _ Shared02.fact96 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact70 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp4)) :=
  propLogic71 _ _ _ fact69 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.Telophase)) (Y := (sp8)))
private theorem fact71 : TopologyByExample.CountablyTightSpace (sp4) :=
  propLogic69 _ _ _ Shared02.fact232 fact20 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Telophase)) (Y := (sp8)))
private theorem fact72 : T1Space (sp5) :=
  propLogic69 _ _ _ Shared00.fact200 Shared00.fact145 («conditional_rule.sum-t1» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact73 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp5)) :=
  propLogic71 _ _ _ Shared00.fact147 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact74 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic71 _ _ _ Shared00.fact129 («conditional_rule.sum-kc-space» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact75 : ¬(TopologyByExample.KCSquare (sp5)) :=
  propLogic71 _ _ _ Shared00.fact132 («conditional_rule.sum-kc-square» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact76 : ¬(T2Space (sp5)) :=
  propLogic71 _ _ _ Shared00.fact146 («conditional_rule.sum-t2» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact77 : ¬(CompactSpace (sp5)) :=
  propLogic71 _ _ _ Shared00.fact112 («conditional_rule.sum-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact78 : CountablyCompactSpace (sp5) :=
  propLogic69 _ _ _ Shared00.fact214 Shared00.fact125 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact79 : ¬(TopologyByExample.AnticompactSpace (sp5)) :=
  propLogic71 _ _ _ Shared00.fact103 («conditional_rule.sum-anticompact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact80 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic70 _ _ _ Shared00.fact220 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact81 : TopologyByExample.CoherentSpace (sp5) :=
  propLogic69 _ _ _ Shared00.fact209 Shared00.fact110 («conditional_rule.sum-coherent» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact82 : SequentialSpace (sp5) :=
  propLogic69 _ _ _ Shared00.fact212 Shared00.fact140 («conditional_rule.sum-sequential» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact83 : FrechetUrysohnSpace (sp5) :=
  propLogic69 _ _ _ Shared00.fact211 Shared00.fact128 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact84 : ¬(FirstCountableTopology (sp5)) :=
  propLogic70 _ _ _ Shared00.fact203 («conditional_rule.sum-first-countable» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact85 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp5)) :=
  propLogic71 _ _ _ Shared00.fact143 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact86 : TopologyByExample.CountablyTightSpace (sp5) :=
  propLogic69 _ _ _ Shared00.fact213 Shared00.fact120 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact87 : T1Space (sp7) :=
  propLogic31 _ _ _ Shared02.fact247 Shared00.fact200 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact88 : T1Space (sp1) :=
  propLogic25 _ _ _ Shared03.fact191 fact87 («conditional_rule.sum-t1» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp7)))
private theorem fact89 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp7)) :=
  propLogic30 _ _ _ Shared02.fact253 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact90 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp1)) :=
  propLogic24 _ _ _ fact89 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp7)))
private theorem fact91 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic30 _ _ _ Shared02.fact239 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact92 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic24 _ _ _ fact91 («conditional_rule.sum-kc-space» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp7)))
private theorem fact93 : ¬(TopologyByExample.KCSquare (sp7)) :=
  propLogic30 _ _ _ Shared02.fact241 («conditional_rule.sum-kc-square» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact94 : ¬(TopologyByExample.KCSquare (sp1)) :=
  propLogic24 _ _ _ fact93 («conditional_rule.sum-kc-square» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp7)))
private theorem fact95 : ¬(T2Space (sp7)) :=
  propLogic30 _ _ _ Shared02.fact251 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact96 : ¬(T2Space (sp1)) :=
  propLogic24 _ _ _ fact95 («conditional_rule.sum-t2» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp7)))
private theorem fact97 : CompactSpace (sp7) :=
  propLogic31 _ _ _ Shared02.fact234 Shared00.fact201 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact98 : CompactSpace (sp1) :=
  propLogic25 _ _ _ Shared03.fact176 fact97 («conditional_rule.sum-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp7)))
private theorem fact99 : CountablyCompactSpace (sp7) :=
  propLogic31 _ _ _ Shared02.fact235 Shared00.fact214 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact100 : CountablyCompactSpace (sp1) :=
  propLogic25 _ _ _ Shared03.fact181 fact99 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp7)))
private theorem fact101 : ¬(TopologyByExample.AnticompactSpace (sp1)) :=
  propLogic26 _ _ _ Shared02.fact70 («conditional_rule.sum-anticompact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp7)))
private theorem fact102 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic29 _ _ _ Shared00.fact220 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact103 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic24 _ _ _ fact102 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp7)))
private theorem fact104 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic30 _ _ _ Shared02.fact228 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact105 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic24 _ _ _ fact104 («conditional_rule.sum-coherent» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp7)))
private theorem fact106 : SequentialSpace (sp7) :=
  propLogic31 _ _ _ Shared02.fact245 Shared00.fact212 («conditional_rule.sum-sequential» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact107 : SequentialSpace (sp1) :=
  propLogic25 _ _ _ Shared03.fact178 fact106 («conditional_rule.sum-sequential» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp7)))
private theorem fact108 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic26 _ _ _ Shared03.fact183 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp7)))
private theorem fact109 : ¬(FirstCountableTopology (sp1)) :=
  propLogic26 _ _ _ Shared03.fact184 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp7)))
private theorem fact110 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp1)) :=
  propLogic26 _ _ _ Shared02.fact87 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp7)))
private theorem fact111 : TopologyByExample.CountablyTightSpace (sp7) :=
  propLogic31 _ _ _ Shared02.fact232 Shared00.fact213 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact112 : TopologyByExample.CountablyTightSpace (sp1) :=
  propLogic25 _ _ _ Shared03.fact179 fact111 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp7)))
private theorem fact113 : ¬(TopologyByExample.AnticompactSpace (sp7)) :=
  propLogic30 _ _ _ Shared00.fact180 («conditional_rule.sum-anticompact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact114 : FrechetUrysohnSpace (sp7) :=
  propLogic31 _ _ _ Shared02.fact244 Shared00.fact211 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact115 : ¬(FirstCountableTopology (sp7)) :=
  propLogic29 _ _ _ Shared00.fact203 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact116 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp7)) :=
  propLogic30 _ _ _ Shared00.fact196 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact117 : T2Space TopologyByExample.WeakPPointDeletion := inferInstance
private theorem fact118 : T1Space TopologyByExample.WeakPPointDeletion :=
  propLogic0 _ _ fact117 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.WeakPPointDeletion)))
private theorem fact119 : T1Space (sp9) :=
  propLogic31 _ _ _ Shared01.fact32 fact118 («conditional_rule.sum-t1» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem fact120 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.WeakPPointDeletion := inferInstance
private theorem fact121 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.WeakPPointDeletion :=
  propLogic4 _ _ fact120 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-unique-sequential-limits» (X := (TopologyByExample.WeakPPointDeletion)))
private theorem fact122 : TopologyByExample.UniqueSequentialLimitsSpace (sp9) :=
  propLogic31 _ _ _ Shared01.fact41 fact121 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem fact123 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic30 _ _ _ Shared01.fact36 («conditional_rule.sum-kc-space» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem fact124 : ¬(TopologyByExample.KCSquare (sp9)) :=
  propLogic30 _ _ _ Shared01.fact37 («conditional_rule.sum-kc-square» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem fact125 : ¬(T2Space (sp9)) :=
  propLogic30 _ _ _ Shared01.fact40 («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem fact126 : ¬(CompactSpace TopologyByExample.WeakPPointDeletion) := TopologyByExample.WeakPPointDeletion.not_compactSpace
private theorem fact127 : ¬(CompactSpace (sp9)) :=
  propLogic29 _ _ _ fact126 («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem fact128 : ∀ s : Set TopologyByExample.WeakPPointDeletion, s.Countable → IsCompact (closure s) := TopologyByExample.WeakPPointDeletion.omegaBounded
private theorem fact129 : CountablyCompactSpace TopologyByExample.WeakPPointDeletion :=
  propLogic0 _ _ fact128 (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.WeakPPointDeletion)) (h1 := h1))
private theorem fact130 : CountablyCompactSpace (sp9) :=
  propLogic31 _ _ _ Shared01.fact31 fact129 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem fact131 : ¬(TopologyByExample.AnticompactSpace (sp9)) :=
  propLogic30 _ _ _ Shared01.fact26 («conditional_rule.sum-anticompact» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem fact132 : WeaklyLocallyCompactSpace TopologyByExample.WeakPPointDeletion := inferInstance
private theorem fact133 : RegularSpace TopologyByExample.WeakPPointDeletion :=
  propLogic12 _ _ _ fact117 fact132 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.WeakPPointDeletion)))
private theorem fact134 : LocallyCompactSpace TopologyByExample.WeakPPointDeletion :=
  propLogic12 _ _ _ fact133 fact132 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.WeakPPointDeletion)))
private theorem fact135 : LocallyCompactSpace (sp9) :=
  propLogic31 _ _ _ Shared01.fact38 fact134 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem fact136 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic30 _ _ _ Shared01.fact25 («conditional_rule.sum-coherent» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem fact137 : ¬(SequentialSpace (sp9)) :=
  propLogic30 _ _ _ Shared01.fact34 («conditional_rule.sum-sequential» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem fact138 : ¬(FrechetUrysohnSpace (sp9)) :=
  propLogic30 _ _ _ Shared01.fact35 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem fact139 : ¬(FirstCountableTopology (sp9)) :=
  propLogic30 _ _ _ Shared01.fact33 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem fact140 : TopologyByExample.SequentiallyDiscreteSpace (sp9) :=
  propLogic31 _ _ _ Shared01.fact39 fact120 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem fact141 : ¬(TopologyByExample.CountablyTightSpace (sp9)) :=
  propLogic30 _ _ _ Shared01.fact30 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem fact142 : T1Space (sp2) :=
  propLogic25 _ _ _ Shared03.fact191 fact52 («conditional_rule.sum-t1» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp8)))
private theorem fact143 : TopologyByExample.UniqueSequentialLimitsSpace (sp8) :=
  propLogic31 _ _ _ Shared02.fact109 Shared00.fact221 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact144 : TopologyByExample.UniqueSequentialLimitsSpace (sp2) :=
  propLogic25 _ _ _ Shared02.fact89 fact143 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp8)))
private theorem fact145 : TopologyByExample.KCSpace (sp8) :=
  propLogic31 _ _ _ Shared02.fact98 Shared00.fact208 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact146 : TopologyByExample.KCSpace (sp2) :=
  propLogic25 _ _ _ Shared03.fact173 fact145 («conditional_rule.sum-kc-space» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp8)))
private theorem fact147 : ¬(TopologyByExample.KCSquare (sp2)) :=
  propLogic24 _ _ _ fact56 («conditional_rule.sum-kc-square» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp8)))
private theorem fact148 : ¬(T2Space (sp2)) :=
  propLogic24 _ _ _ fact58 («conditional_rule.sum-t2» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp8)))
private theorem fact149 : ¬(CompactSpace (sp2)) :=
  propLogic24 _ _ _ fact5 («conditional_rule.sum-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp8)))
private theorem fact150 : CountablyCompactSpace (sp2) :=
  propLogic25 _ _ _ Shared03.fact181 fact7 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp8)))
private theorem fact151 : ¬(TopologyByExample.AnticompactSpace (sp2)) :=
  propLogic26 _ _ _ Shared02.fact70 («conditional_rule.sum-anticompact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp8)))
private theorem fact152 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic24 _ _ _ fact10 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp8)))
private theorem fact153 : TopologyByExample.CoherentSpace (sp8) :=
  propLogic31 _ _ _ Shared02.fact99 Shared00.fact209 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact154 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic25 _ _ _ Shared03.fact174 fact153 («conditional_rule.sum-coherent» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp8)))
private theorem fact155 : SequentialSpace (sp2) :=
  propLogic25 _ _ _ Shared03.fact178 fact13 («conditional_rule.sum-sequential» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp8)))
private theorem fact156 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic26 _ _ _ Shared03.fact183 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp8)))
private theorem fact157 : ¬(FirstCountableTopology (sp2)) :=
  propLogic26 _ _ _ Shared03.fact184 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp8)))
private theorem fact158 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp2)) :=
  propLogic26 _ _ _ Shared02.fact87 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp8)))
private theorem fact159 : TopologyByExample.CountablyTightSpace (sp2) :=
  propLogic25 _ _ _ Shared03.fact179 fact20 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp8)))
private theorem fact160 : T1Space (sp10) :=
  propLogic25 _ _ _ Shared00.fact88 fact118 («conditional_rule.sum-t1» (X := (Ultrafilter ℕ)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem fact161 : TopologyByExample.UniqueSequentialLimitsSpace (sp10) :=
  propLogic25 _ _ _ Shared00.fact98 fact121 («conditional_rule.sum-unique-sequential-limits» (X := (Ultrafilter ℕ)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem fact162 : TopologyByExample.KCSpace TopologyByExample.WeakPPointDeletion :=
  propLogic0 _ _ fact117 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.WeakPPointDeletion)))
private theorem fact163 : TopologyByExample.KCSpace (sp10) :=
  propLogic25 _ _ _ Shared00.fact78 fact162 («conditional_rule.sum-kc-space» (X := (Ultrafilter ℕ)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem fact164 : TopologyByExample.KCSquare TopologyByExample.WeakPPointDeletion :=
  propLogic0 _ _ fact117 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (TopologyByExample.WeakPPointDeletion)))
private theorem fact165 : TopologyByExample.KCSquare (sp10) :=
  propLogic25 _ _ _ Shared00.fact92 fact164 («conditional_rule.sum-kc-square» (X := (Ultrafilter ℕ)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem fact166 : T2Space (sp10) :=
  propLogic25 _ _ _ Shared00.fact77 fact117 («conditional_rule.sum-t2» (X := (Ultrafilter ℕ)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem fact167 : ¬(CompactSpace (sp10)) :=
  propLogic24 _ _ _ fact126 («conditional_rule.sum-compact» (X := (Ultrafilter ℕ)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem fact168 : CountablyCompactSpace (sp10) :=
  propLogic25 _ _ _ Shared00.fact85 fact129 («conditional_rule.sum-countably-compact» (X := (Ultrafilter ℕ)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem fact169 : ¬(TopologyByExample.AnticompactSpace (sp10)) :=
  propLogic26 _ _ _ Shared00.fact74 («conditional_rule.sum-anticompact» (X := (Ultrafilter ℕ)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem fact170 : LocallyCompactSpace (sp10) :=
  propLogic25 _ _ _ Shared00.fact95 fact134 («conditional_rule.sum-locally-compact» (X := (Ultrafilter ℕ)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem fact171 : TopologyByExample.CoherentSpace TopologyByExample.WeakPPointDeletion :=
  propLogic0 _ _ fact162 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.WeakPPointDeletion)))
private theorem fact172 : TopologyByExample.CoherentSpace (sp10) :=
  propLogic25 _ _ _ Shared00.fact79 fact171 («conditional_rule.sum-coherent» (X := (Ultrafilter ℕ)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem fact173 : ¬(SequentialSpace (sp10)) :=
  propLogic26 _ _ _ Shared00.fact97 («conditional_rule.sum-sequential» (X := (Ultrafilter ℕ)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem fact174 : ¬(FrechetUrysohnSpace (sp10)) :=
  propLogic26 _ _ _ Shared00.fact91 («conditional_rule.sum-frechet-urysohn» (X := (Ultrafilter ℕ)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem fact175 : ¬(FirstCountableTopology (sp10)) :=
  propLogic26 _ _ _ Shared00.fact89 («conditional_rule.sum-first-countable» (X := (Ultrafilter ℕ)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem fact176 : TopologyByExample.SequentiallyDiscreteSpace (sp10) :=
  propLogic25 _ _ _ Shared00.fact90 fact120 («conditional_rule.sum-sequentially-discrete» (X := (Ultrafilter ℕ)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem fact177 : ¬(TopologyByExample.CountablyTightSpace (sp10)) :=
  propLogic26 _ _ _ Shared00.fact84 («conditional_rule.sum-countable-tightness» (X := (Ultrafilter ℕ)) (Y := (TopologyByExample.WeakPPointDeletion)))
-- 000000100011001: sum(poset-two-zeros, sum(long-ray, van-douwen-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness24 : (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (CountablyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (SequentialSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) := ⟨fact0, fact1, fact2, fact3, fact4, fact6, fact8, fact9, fact11, fact12, fact14, fact16, fact18, fact19, fact21⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises24 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) = (fun i ↦ (19520 : Nat).testBit i.val) :=
  Core.mk_realises 19520 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact6) (dec_true fact8) (dec_false fact9) (dec_false fact11) (dec_false fact12) (dec_true fact14) (dec_true fact16) (dec_false fact18) (dec_false fact19) (dec_true fact21)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow24 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (19520 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))), inferInstance, realises24⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))), inferInstance, ?_⟩
    exact Core.mk_realises 19520 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact0)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact1)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact6)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact8)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact9)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact11)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact12)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact14)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact16)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact18)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact19)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact21))
-- 000001100010001: sum(franklin-compact, sum(poset-two-zeros, van-douwen-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness41 : (¬(T1Space ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(T2Space ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (CompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (CountablyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (SequentialSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) := ⟨fact23, fact25, fact27, fact29, fact31, fact33, fact35, fact36, fact38, fact40, fact42, fact43, fact44, fact45, fact47⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises41 : Core.studyRow ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) = (fun i ↦ (17504 : Nat).testBit i.val) :=
  Core.mk_realises 17504 (dec_false fact23) (dec_false fact25) (dec_false fact27) (dec_false fact29) (dec_false fact31) (dec_true fact33) (dec_true fact35) (dec_false fact36) (dec_false fact38) (dec_false fact40) (dec_true fact42) (dec_false fact43) (dec_false fact44) (dec_false fact45) (dec_true fact47)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow41 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17504 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))), inferInstance, realises41⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))), inferInstance, ?_⟩
    exact Core.mk_realises 17504 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact23)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact25)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact27)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact29)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact31)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact33)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact35)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact36)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact38)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact40)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact42)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact43)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact44)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact45)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact47))
-- 000001100011001: sum(poset-two-zeros, van-douwen-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness42 : (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (CountablyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (SequentialSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (FrechetUrysohnSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) := ⟨fact22, fact24, fact26, fact28, fact30, fact32, fact34, fact48, fact37, fact39, fact41, fact49, fact50, fact51, fact46⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises42 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) = (fun i ↦ (19552 : Nat).testBit i.val) :=
  Core.mk_realises 19552 (dec_false fact22) (dec_false fact24) (dec_false fact26) (dec_false fact28) (dec_false fact30) (dec_true fact32) (dec_true fact34) (dec_false fact48) (dec_false fact37) (dec_false fact39) (dec_true fact41) (dec_true fact49) (dec_false fact50) (dec_false fact51) (dec_true fact46)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow42 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (19552 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)), inferInstance, realises42⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)), inferInstance, ?_⟩
    exact Core.mk_realises 19552 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact22)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact24)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact26)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact28)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact30)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact32)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact34)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact48)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact37)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact39)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact41)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact49)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact50)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact51)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact46))
-- 100000100011001: sum(telophase, sum(long-ray, van-douwen-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness79 : (T1Space ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (CountablyCompactSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (SequentialSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) := ⟨fact53, fact54, fact55, fact57, fact59, fact60, fact61, fact63, fact64, fact65, fact66, fact67, fact68, fact70, fact71⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises79 : Core.studyRow ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) = (fun i ↦ (19521 : Nat).testBit i.val) :=
  Core.mk_realises 19521 (dec_true fact53) (dec_false fact54) (dec_false fact55) (dec_false fact57) (dec_false fact59) (dec_false fact60) (dec_true fact61) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_true fact66) (dec_true fact67) (dec_false fact68) (dec_false fact70) (dec_true fact71)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow79 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (19521 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))), inferInstance, realises79⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))), inferInstance, ?_⟩
    exact Core.mk_realises 19521 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact53)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact54)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact55)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact57)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact59)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact60)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact61)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact63)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact64)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact65)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact66)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact67)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact68)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact70)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact71))
-- 100000100111001: sum(van-douwen-space, sum(long-ray, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness84 : (T1Space ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (CountablyCompactSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (SequentialSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) := ⟨fact72, fact73, fact74, fact75, fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises84 : Core.studyRow ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (20033 : Nat).testBit i.val) :=
  Core.mk_realises 20033 (dec_true fact72) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_true fact78) (dec_false fact79) (dec_false fact80) (dec_true fact81) (dec_true fact82) (dec_true fact83) (dec_false fact84) (dec_false fact85) (dec_true fact86)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow84 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (20033 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))), inferInstance, realises84⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))), inferInstance, ?_⟩
    exact Core.mk_realises 20033 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact72)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact73)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact74)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact75)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact76)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact77)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact78)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact79)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact80)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact81)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact82)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact83)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact84)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact85)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact86))
-- 100001100010001: sum(franklin-compact, sum(telophase, van-douwen-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness96 : (T1Space ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.Telophase) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.Telophase) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.Telophase) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.Telophase) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(T2Space ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.Telophase) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (CompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.Telophase) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (CountablyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.Telophase) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.Telophase) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.Telophase) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.Telophase) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (SequentialSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.Telophase) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.Telophase) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.Telophase) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.Telophase) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.Telophase) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) := ⟨fact88, fact90, fact92, fact94, fact96, fact98, fact100, fact101, fact103, fact105, fact107, fact108, fact109, fact110, fact112⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises96 : Core.studyRow ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.Telophase) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) = (fun i ↦ (17505 : Nat).testBit i.val) :=
  Core.mk_realises 17505 (dec_true fact88) (dec_false fact90) (dec_false fact92) (dec_false fact94) (dec_false fact96) (dec_true fact98) (dec_true fact100) (dec_false fact101) (dec_false fact103) (dec_false fact105) (dec_true fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_true fact112)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow96 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17505 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.Telophase) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))), inferInstance, realises96⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.Telophase) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.Telophase) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))), inferInstance, ?_⟩
    exact Core.mk_realises 17505 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact88)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact90)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact92)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact94)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact96)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact98)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact100)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact101)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact103)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact105)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact107)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact108)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact109)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact110)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact112))
-- 100001100011001: sum(telophase, van-douwen-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness97 : (T1Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.Telophase) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (CompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (CountablyCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (SequentialSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (FrechetUrysohnSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) := ⟨fact87, fact89, fact91, fact93, fact95, fact97, fact99, fact113, fact102, fact104, fact106, fact114, fact115, fact116, fact111⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises97 : Core.studyRow ((TopologyByExample.Telophase) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) = (fun i ↦ (19553 : Nat).testBit i.val) :=
  Core.mk_realises 19553 (dec_true fact87) (dec_false fact89) (dec_false fact91) (dec_false fact93) (dec_false fact95) (dec_true fact97) (dec_true fact99) (dec_false fact113) (dec_false fact102) (dec_false fact104) (dec_true fact106) (dec_true fact114) (dec_false fact115) (dec_false fact116) (dec_true fact111)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow97 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (19553 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.Telophase) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)), inferInstance, realises97⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.Telophase) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.Telophase) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)), inferInstance, ?_⟩
    exact Core.mk_realises 19553 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact87)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact89)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact91)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact93)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact95)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact97)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact99)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact113)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact102)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact104)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact106)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact114)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact115)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact116)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact111))
-- 110000101000010: sum(double-ultrafilter, weak-p-point-deletion)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness117 : (T1Space ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.WeakPPointDeletion))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.WeakPPointDeletion))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.WeakPPointDeletion)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.WeakPPointDeletion)))) ∧ (¬(T2Space ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.WeakPPointDeletion)))) ∧ (¬(CompactSpace ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.WeakPPointDeletion)))) ∧ (CountablyCompactSpace ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.WeakPPointDeletion))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.WeakPPointDeletion)))) ∧ (LocallyCompactSpace ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.WeakPPointDeletion))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.WeakPPointDeletion)))) ∧ (¬(SequentialSpace ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.WeakPPointDeletion)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.WeakPPointDeletion)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.WeakPPointDeletion)))) ∧ (TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.WeakPPointDeletion))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.WeakPPointDeletion)))) := ⟨fact119, fact122, fact123, fact124, fact125, fact127, fact130, fact131, fact135, fact136, fact137, fact138, fact139, fact140, fact141⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises117 : Core.studyRow ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.WeakPPointDeletion)) = (fun i ↦ (8515 : Nat).testBit i.val) :=
  Core.mk_realises 8515 (dec_true fact119) (dec_true fact122) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_false fact127) (dec_true fact130) (dec_false fact131) (dec_true fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_true fact140) (dec_false fact141)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow117 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (8515 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.WeakPPointDeletion)), inferInstance, realises117⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.WeakPPointDeletion))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.WeakPPointDeletion)), inferInstance, ?_⟩
    exact Core.mk_realises 8515 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact119)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact122)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact123)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact124)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact125)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact127)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact130)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact131)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact135)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact136)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact137)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact138)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact139)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr fact140)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact141))
-- 111000100110001: sum(franklin-compact, sum(long-ray, van-douwen-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness126 : (T1Space ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(T2Space ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(CompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (CountablyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (SequentialSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) := ⟨fact142, fact144, fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact154, fact155, fact156, fact157, fact158, fact159⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises126 : Core.studyRow ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) = (fun i ↦ (17991 : Nat).testBit i.val) :=
  Core.mk_realises 17991 (dec_true fact142) (dec_true fact144) (dec_true fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_true fact150) (dec_false fact151) (dec_false fact152) (dec_true fact154) (dec_true fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_true fact159)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow126 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17991 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))), inferInstance, realises126⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))), inferInstance, ?_⟩
    exact Core.mk_realises 17991 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact142)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact144)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact146)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact147)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact148)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact149)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact150)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact151)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact152)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact154)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact155)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact156)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact157)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact158)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact159))
-- 111000100111001: sum(long-ray, van-douwen-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness127 : (T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (CountablyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (SequentialSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (FrechetUrysohnSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) := ⟨fact52, fact143, fact145, fact56, fact58, fact5, fact7, fact62, fact10, fact153, fact13, fact15, fact17, fact69, fact20⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises127 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) = (fun i ↦ (20039 : Nat).testBit i.val) :=
  Core.mk_realises 20039 (dec_true fact52) (dec_true fact143) (dec_true fact145) (dec_false fact56) (dec_false fact58) (dec_false fact5) (dec_true fact7) (dec_false fact62) (dec_false fact10) (dec_true fact153) (dec_true fact13) (dec_true fact15) (dec_false fact17) (dec_false fact69) (dec_true fact20)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow127 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (20039 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)), inferInstance, realises127⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)), inferInstance, ?_⟩
    exact Core.mk_realises 20039 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact52)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact143)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact145)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact56)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact58)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact5)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact62)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact10)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact153)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact13)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact15)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact17)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact69)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact20))
-- 111110101100010: sum(stone-cech-naturals, weak-p-point-deletion)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness156 : (T1Space ((Ultrafilter ℕ) ⊕ (TopologyByExample.WeakPPointDeletion))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((Ultrafilter ℕ) ⊕ (TopologyByExample.WeakPPointDeletion))) ∧ (TopologyByExample.KCSpace ((Ultrafilter ℕ) ⊕ (TopologyByExample.WeakPPointDeletion))) ∧ (TopologyByExample.KCSquare ((Ultrafilter ℕ) ⊕ (TopologyByExample.WeakPPointDeletion))) ∧ (T2Space ((Ultrafilter ℕ) ⊕ (TopologyByExample.WeakPPointDeletion))) ∧ (¬(CompactSpace ((Ultrafilter ℕ) ⊕ (TopologyByExample.WeakPPointDeletion)))) ∧ (CountablyCompactSpace ((Ultrafilter ℕ) ⊕ (TopologyByExample.WeakPPointDeletion))) ∧ (¬(TopologyByExample.AnticompactSpace ((Ultrafilter ℕ) ⊕ (TopologyByExample.WeakPPointDeletion)))) ∧ (LocallyCompactSpace ((Ultrafilter ℕ) ⊕ (TopologyByExample.WeakPPointDeletion))) ∧ (TopologyByExample.CoherentSpace ((Ultrafilter ℕ) ⊕ (TopologyByExample.WeakPPointDeletion))) ∧ (¬(SequentialSpace ((Ultrafilter ℕ) ⊕ (TopologyByExample.WeakPPointDeletion)))) ∧ (¬(FrechetUrysohnSpace ((Ultrafilter ℕ) ⊕ (TopologyByExample.WeakPPointDeletion)))) ∧ (¬(FirstCountableTopology ((Ultrafilter ℕ) ⊕ (TopologyByExample.WeakPPointDeletion)))) ∧ (TopologyByExample.SequentiallyDiscreteSpace ((Ultrafilter ℕ) ⊕ (TopologyByExample.WeakPPointDeletion))) ∧ (¬(TopologyByExample.CountablyTightSpace ((Ultrafilter ℕ) ⊕ (TopologyByExample.WeakPPointDeletion)))) := ⟨fact160, fact161, fact163, fact165, fact166, fact167, fact168, fact169, fact170, fact172, fact173, fact174, fact175, fact176, fact177⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises156 : Core.studyRow ((Ultrafilter ℕ) ⊕ (TopologyByExample.WeakPPointDeletion)) = (fun i ↦ (9055 : Nat).testBit i.val) :=
  Core.mk_realises 9055 (dec_true fact160) (dec_true fact161) (dec_true fact163) (dec_true fact165) (dec_true fact166) (dec_false fact167) (dec_true fact168) (dec_false fact169) (dec_true fact170) (dec_true fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_true fact176) (dec_false fact177)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow156 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (9055 : Nat).testBit i.val) := by
  first
  | exact ⟨((Ultrafilter ℕ) ⊕ (TopologyByExample.WeakPPointDeletion)), inferInstance, realises156⟩
  | let smallEquiv := (equivShrink.{0} ((Ultrafilter ℕ) ⊕ (TopologyByExample.WeakPPointDeletion))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((Ultrafilter ℕ) ⊕ (TopologyByExample.WeakPPointDeletion)), inferInstance, ?_⟩
    exact Core.mk_realises 9055 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact160)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact161)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact163)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact165)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr fact166)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact167)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact168)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact169)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact170)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact172)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact173)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact174)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact175)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr fact176)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact177))
end TopologyByExample.Slices.WeakSeparation.Witnesses
