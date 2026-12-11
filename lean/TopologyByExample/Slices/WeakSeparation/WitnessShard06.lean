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
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.Telophase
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
namespace TopologyByExample.Slices.WeakSeparation.Witnesses
open TopologyByExample.Slices.WeakSeparation.Witnesses.Core
private noncomputable abbrev sp0 := (TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))
private noncomputable abbrev sp1 := (TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp2 := (OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp3 := (TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.OpenLongRay)
private noncomputable abbrev sp4 := (TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)
private noncomputable abbrev sp5 := (TopologyByExample.LongRay) ⊕ (TopologyByExample.Telophase)
private noncomputable abbrev sp6 := (TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp7 := OnePoint TopologyByExample.OpenLongRay
private theorem fact0 : ¬(T1Space (sp2)) :=
  propLogic29 _ _ _ Shared03.fact156 («conditional_rule.sum-t1» (X := (sp7)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp2)) :=
  propLogic29 _ _ _ Shared03.fact158 («conditional_rule.sum-unique-sequential-limits» (X := (sp7)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic29 _ _ _ Shared03.fact147 («conditional_rule.sum-kc-space» (X := (sp7)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact3 : ¬(TopologyByExample.KCSquare (sp2)) :=
  propLogic29 _ _ _ Shared03.fact148 («conditional_rule.sum-kc-square» (X := (sp7)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact4 : ¬(T2Space (sp2)) :=
  propLogic29 _ _ _ Shared03.fact157 («conditional_rule.sum-t2» (X := (sp7)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact5 : CompactSpace (sp2) :=
  propLogic31 _ _ _ Shared03.fact63 Shared03.fact138 («conditional_rule.sum-compact» (X := (sp7)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact6 : CountablyCompactSpace (sp2) :=
  propLogic31 _ _ _ Shared03.fact73 Shared03.fact143 («conditional_rule.sum-countably-compact» (X := (sp7)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact7 : ¬(TopologyByExample.AnticompactSpace (sp2)) :=
  propLogic30 _ _ _ Shared03.fact68 («conditional_rule.sum-anticompact» (X := (sp7)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact8 : LocallyCompactSpace (sp2) :=
  propLogic31 _ _ _ Shared03.fact88 Shared03.fact149 («conditional_rule.sum-locally-compact» (X := (sp7)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact9 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic29 _ _ _ Shared03.fact136 («conditional_rule.sum-coherent» (X := (sp7)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact10 : ¬(SequentialSpace (sp2)) :=
  propLogic30 _ _ _ Shared03.fact79 («conditional_rule.sum-sequential» (X := (sp7)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact11 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic30 _ _ _ Shared03.fact80 («conditional_rule.sum-frechet-urysohn» (X := (sp7)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact12 : ¬(FirstCountableTopology (sp2)) :=
  propLogic30 _ _ _ Shared03.fact78 («conditional_rule.sum-first-countable» (X := (sp7)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact13 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp2)) :=
  propLogic30 _ _ _ Shared03.fact95 («conditional_rule.sum-sequentially-discrete» (X := (sp7)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact14 : ¬(TopologyByExample.CountablyTightSpace (sp2)) :=
  propLogic30 _ _ _ Shared03.fact72 («conditional_rule.sum-countable-tightness» (X := (sp7)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact15 : T1Space (sp4) :=
  propLogic25 _ _ _ Shared02.fact92 Shared03.fact191 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact16 : T1Space (sp0) :=
  propLogic69 _ _ _ Shared02.fact247 fact15 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (sp4)))
private theorem fact17 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp0)) :=
  propLogic70 _ _ _ Shared02.fact253 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.Telophase)) (Y := (sp4)))
private theorem fact18 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic70 _ _ _ Shared02.fact239 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp4)))
private theorem fact19 : ¬(TopologyByExample.KCSquare (sp0)) :=
  propLogic70 _ _ _ Shared02.fact241 («conditional_rule.sum-kc-square» (X := (TopologyByExample.Telophase)) (Y := (sp4)))
private theorem fact20 : ¬(T2Space (sp0)) :=
  propLogic70 _ _ _ Shared02.fact251 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp4)))
private theorem fact21 : ¬(CompactSpace (sp0)) :=
  propLogic71 _ _ _ Shared03.fact196 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (sp4)))
private theorem fact22 : CountablyCompactSpace (sp0) :=
  propLogic69 _ _ _ Shared02.fact235 Shared03.fact204 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Telophase)) (Y := (sp4)))
private theorem fact23 : ¬(TopologyByExample.AnticompactSpace (sp4)) :=
  propLogic24 _ _ _ Shared02.fact70 («conditional_rule.sum-anticompact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact24 : ¬(TopologyByExample.AnticompactSpace (sp0)) :=
  propLogic71 _ _ _ fact23 («conditional_rule.sum-anticompact» (X := (TopologyByExample.Telophase)) (Y := (sp4)))
private theorem fact25 : LocallyCompactSpace (sp0) :=
  propLogic69 _ _ _ Shared00.fact191 Shared03.fact215 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp4)))
private theorem fact26 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic70 _ _ _ Shared02.fact228 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp4)))
private theorem fact27 : SequentialSpace (sp0) :=
  propLogic69 _ _ _ Shared02.fact245 Shared03.fact216 («conditional_rule.sum-sequential» (X := (TopologyByExample.Telophase)) (Y := (sp4)))
private theorem fact28 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic71 _ _ _ Shared03.fact206 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Telophase)) (Y := (sp4)))
private theorem fact29 : ¬(FirstCountableTopology (sp0)) :=
  propLogic71 _ _ _ Shared03.fact205 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp4)))
private theorem fact30 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp4)) :=
  propLogic24 _ _ _ Shared02.fact87 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact31 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp0)) :=
  propLogic71 _ _ _ fact30 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.Telophase)) (Y := (sp4)))
private theorem fact32 : TopologyByExample.CountablyTightSpace (sp0) :=
  propLogic69 _ _ _ Shared02.fact232 Shared03.fact201 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Telophase)) (Y := (sp4)))
private theorem fact33 : T1Space (sp5) :=
  propLogic31 _ _ _ Shared02.fact92 Shared02.fact247 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.Telophase)))
private theorem fact34 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp5)) :=
  propLogic29 _ _ _ Shared02.fact253 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.Telophase)))
private theorem fact35 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic29 _ _ _ Shared02.fact239 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.Telophase)))
private theorem fact36 : ¬(TopologyByExample.KCSquare (sp5)) :=
  propLogic29 _ _ _ Shared02.fact241 («conditional_rule.sum-kc-square» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.Telophase)))
private theorem fact37 : ¬(T2Space (sp5)) :=
  propLogic29 _ _ _ Shared02.fact251 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.Telophase)))
private theorem fact38 : ¬(CompactSpace (sp5)) :=
  propLogic30 _ _ _ Shared03.fact195 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.Telophase)))
private theorem fact39 : CountablyCompactSpace (sp5) :=
  propLogic31 _ _ _ Shared03.fact203 Shared02.fact235 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.Telophase)))
private theorem fact40 : ¬(TopologyByExample.AnticompactSpace (sp5)) :=
  propLogic30 _ _ _ Shared02.fact97 («conditional_rule.sum-anticompact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.Telophase)))
private theorem fact41 : LocallyCompactSpace (sp5) :=
  propLogic31 _ _ _ Shared03.fact211 Shared00.fact191 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.Telophase)))
private theorem fact42 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic29 _ _ _ Shared02.fact228 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.Telophase)))
private theorem fact43 : SequentialSpace (sp5) :=
  propLogic31 _ _ _ Shared03.fact199 Shared02.fact245 («conditional_rule.sum-sequential» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.Telophase)))
private theorem fact44 : FrechetUrysohnSpace (sp5) :=
  propLogic31 _ _ _ Shared03.fact198 Shared02.fact244 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.Telophase)))
private theorem fact45 : FirstCountableTopology (sp5) :=
  propLogic31 _ _ _ Shared03.fact197 Shared02.fact243 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.Telophase)))
private theorem fact46 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp5)) :=
  propLogic30 _ _ _ Shared02.fact96 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.Telophase)))
private theorem fact47 : TopologyByExample.CountablyTightSpace (sp5) :=
  propLogic31 _ _ _ Shared03.fact200 Shared02.fact232 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.Telophase)))
private theorem fact48 : T1Space (sp1) :=
  propLogic25 _ _ _ Shared03.fact191 Shared00.fact145 («conditional_rule.sum-t1» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp6)))
private theorem fact49 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp1)) :=
  propLogic24 _ _ _ Shared00.fact147 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp6)))
private theorem fact50 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic24 _ _ _ Shared00.fact129 («conditional_rule.sum-kc-space» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp6)))
private theorem fact51 : ¬(TopologyByExample.KCSquare (sp1)) :=
  propLogic24 _ _ _ Shared00.fact132 («conditional_rule.sum-kc-square» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp6)))
private theorem fact52 : ¬(T2Space (sp1)) :=
  propLogic24 _ _ _ Shared00.fact146 («conditional_rule.sum-t2» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp6)))
private theorem fact53 : ¬(CompactSpace (sp1)) :=
  propLogic24 _ _ _ Shared00.fact112 («conditional_rule.sum-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp6)))
private theorem fact54 : CountablyCompactSpace (sp1) :=
  propLogic25 _ _ _ Shared03.fact181 Shared00.fact125 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp6)))
private theorem fact55 : ¬(TopologyByExample.AnticompactSpace (sp1)) :=
  propLogic26 _ _ _ Shared02.fact70 («conditional_rule.sum-anticompact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp6)))
private theorem fact56 : LocallyCompactSpace (sp1) :=
  propLogic25 _ _ _ Shared03.fact214 Shared00.fact138 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp6)))
private theorem fact57 : TopologyByExample.CoherentSpace (sp1) :=
  propLogic25 _ _ _ Shared03.fact174 Shared00.fact110 («conditional_rule.sum-coherent» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp6)))
private theorem fact58 : SequentialSpace (sp1) :=
  propLogic25 _ _ _ Shared03.fact178 Shared00.fact140 («conditional_rule.sum-sequential» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp6)))
private theorem fact59 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic26 _ _ _ Shared03.fact183 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp6)))
private theorem fact60 : ¬(FirstCountableTopology (sp1)) :=
  propLogic26 _ _ _ Shared03.fact184 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp6)))
private theorem fact61 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp1)) :=
  propLogic26 _ _ _ Shared02.fact87 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp6)))
private theorem fact62 : TopologyByExample.CountablyTightSpace (sp1) :=
  propLogic25 _ _ _ Shared03.fact179 Shared00.fact120 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp6)))
private theorem fact63 : FirstCountableTopology (sp6) :=
  propLogic25 _ _ _ Shared03.fact197 Shared03.fact33 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact64 : T1Space (sp3) :=
  propLogic25 _ _ _ Shared02.fact247 Shared03.fact96 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (sp7)))
private theorem fact65 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp3)) :=
  propLogic26 _ _ _ Shared02.fact253 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.Telophase)) (Y := (sp7)))
private theorem fact66 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic26 _ _ _ Shared02.fact239 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp7)))
private theorem fact67 : ¬(TopologyByExample.KCSquare (sp3)) :=
  propLogic26 _ _ _ Shared02.fact241 («conditional_rule.sum-kc-square» (X := (TopologyByExample.Telophase)) (Y := (sp7)))
private theorem fact68 : ¬(T2Space (sp3)) :=
  propLogic26 _ _ _ Shared02.fact251 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp7)))
private theorem fact69 : CompactSpace (sp3) :=
  propLogic25 _ _ _ Shared02.fact234 Shared03.fact63 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (sp7)))
private theorem fact70 : CountablyCompactSpace (sp3) :=
  propLogic25 _ _ _ Shared02.fact235 Shared03.fact73 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Telophase)) (Y := (sp7)))
private theorem fact71 : ¬(TopologyByExample.AnticompactSpace (sp3)) :=
  propLogic24 _ _ _ Shared03.fact68 («conditional_rule.sum-anticompact» (X := (TopologyByExample.Telophase)) (Y := (sp7)))
private theorem fact72 : LocallyCompactSpace (sp3) :=
  propLogic25 _ _ _ Shared00.fact191 Shared03.fact88 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp7)))
private theorem fact73 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic26 _ _ _ Shared02.fact228 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp7)))
private theorem fact74 : ¬(SequentialSpace (sp3)) :=
  propLogic24 _ _ _ Shared03.fact79 («conditional_rule.sum-sequential» (X := (TopologyByExample.Telophase)) (Y := (sp7)))
private theorem fact75 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic24 _ _ _ Shared03.fact80 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Telophase)) (Y := (sp7)))
private theorem fact76 : ¬(FirstCountableTopology (sp3)) :=
  propLogic24 _ _ _ Shared03.fact78 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp7)))
private theorem fact77 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp3)) :=
  propLogic24 _ _ _ Shared03.fact95 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.Telophase)) (Y := (sp7)))
private theorem fact78 : ¬(TopologyByExample.CountablyTightSpace (sp3)) :=
  propLogic24 _ _ _ Shared03.fact72 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Telophase)) (Y := (sp7)))
private theorem fact79 : LocallyCompactSpace ((sp7) ⊕ (CofiniteTopology ℕ)) :=
  propLogic25 _ _ _ Shared03.fact88 Shared03.fact37 («conditional_rule.sum-locally-compact» (X := (sp7)) (Y := (CofiniteTopology ℕ)))
private theorem fact80 : ¬(FirstCountableTopology ((sp7) ⊕ (CofiniteTopology ℕ))) :=
  propLogic26 _ _ _ Shared03.fact78 («conditional_rule.sum-first-countable» (X := (sp7)) (Y := (CofiniteTopology ℕ)))
private theorem fact81 : TopologyByExample.UniqueSequentialLimitsSpace (sp4) :=
  propLogic25 _ _ _ Shared02.fact109 Shared02.fact89 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact82 : TopologyByExample.KCSpace (sp4) :=
  propLogic25 _ _ _ Shared02.fact98 Shared03.fact173 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact83 : TopologyByExample.KCSquare (sp4) :=
  propLogic25 _ _ _ Shared02.fact105 Shared02.fact81 («conditional_rule.sum-kc-square» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact84 : T2Space (sp4) :=
  propLogic25 _ _ _ Shared03.fact208 Shared03.fact172 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact85 : TopologyByExample.CoherentSpace (sp4) :=
  propLogic25 _ _ _ Shared02.fact99 Shared03.fact174 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
-- 000001101000000: sum(long-circle, poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness49 : (¬(T1Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSquare ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (CompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (CountablyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.AnticompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (LocallyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(SequentialSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(FrechetUrysohnSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises49 : Core.studyRow ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (352 : Nat).testBit i.val) :=
  Core.mk_realises 352 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_true fact5) (dec_true fact6) (dec_false fact7) (dec_true fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact14)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow49 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (352 : Nat).testBit i.val) := by
  first
  | exact ⟨((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, realises49⟩
  | let smallEquiv := (equivShrink.{0} ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.PosetTwoZeros))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, ?_⟩
    exact Core.mk_realises 352 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact0)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact1)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact4)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact5)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact7)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact8)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact9)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact10)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact11)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact12)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact13)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact14))
-- 100000101010001: sum(telophase, sum(long-ray, franklin-compact))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness87 : (T1Space ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (CountablyCompactSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (SequentialSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))) := ⟨fact16, fact17, fact18, fact19, fact20, fact21, fact22, fact24, fact25, fact26, fact27, fact28, fact29, fact31, fact32⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises87 : Core.studyRow ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))) = (fun i ↦ (17729 : Nat).testBit i.val) :=
  Core.mk_realises 17729 (dec_true fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_true fact22) (dec_false fact24) (dec_true fact25) (dec_false fact26) (dec_true fact27) (dec_false fact28) (dec_false fact29) (dec_false fact31) (dec_true fact32)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow87 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17729 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))), inferInstance, realises87⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))), inferInstance, ?_⟩
    exact Core.mk_realises 17729 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact16)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact17)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact18)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact19)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact20)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact21)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact22)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact24)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact25)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact26)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact27)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact28)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact29)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact31)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact32))
-- 100000101011101: sum(long-ray, telophase)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness89 : (T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.Telophase))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.LongRay) ⊕ (TopologyByExample.Telophase)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.Telophase)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.Telophase)))) ∧ (CountablyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.Telophase))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.Telophase)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.Telophase))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.Telophase)))) ∧ (SequentialSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.Telophase))) ∧ (FrechetUrysohnSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.Telophase))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.Telophase))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.Telophase)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.Telophase))) := ⟨fact33, fact34, fact35, fact36, fact37, fact38, fact39, fact40, fact41, fact42, fact43, fact44, fact45, fact46, fact47⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises89 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.Telophase)) = (fun i ↦ (23873 : Nat).testBit i.val) :=
  Core.mk_realises 23873 (dec_true fact33) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_true fact39) (dec_false fact40) (dec_true fact41) (dec_false fact42) (dec_true fact43) (dec_true fact44) (dec_true fact45) (dec_false fact46) (dec_true fact47)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow89 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (23873 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.Telophase)), inferInstance, realises89⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.LongRay) ⊕ (TopologyByExample.Telophase))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.LongRay) ⊕ (TopologyByExample.Telophase)), inferInstance, ?_⟩
    exact Core.mk_realises 23873 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact33)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact34)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact35)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact36)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact37)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact38)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact39)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact40)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact41)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact42)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact43)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact44)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr fact45)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact46)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact47))
-- 100000101110001: sum(franklin-compact, sum(long-ray, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness91 : (T1Space ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (CountablyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (SequentialSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) := ⟨fact48, fact49, fact50, fact51, fact52, fact53, fact54, fact55, fact56, fact57, fact58, fact59, fact60, fact61, fact62⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises91 : Core.studyRow ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (18241 : Nat).testBit i.val) :=
  Core.mk_realises 18241 (dec_true fact48) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_true fact54) (dec_false fact55) (dec_true fact56) (dec_true fact57) (dec_true fact58) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_true fact62)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow91 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (18241 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))), inferInstance, realises91⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))), inferInstance, ?_⟩
    exact Core.mk_realises 18241 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact48)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact49)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact50)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact51)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact52)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact53)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact54)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact55)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact56)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact57)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact58)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact59)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact60)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact61)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact62))
-- 100000101111101: sum(long-ray, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness93 : (T1Space ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (CountablyCompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (SequentialSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (FrechetUrysohnSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) := ⟨Shared00.fact145, Shared00.fact147, Shared00.fact129, Shared00.fact132, Shared00.fact146, Shared00.fact112, Shared00.fact125, Shared00.fact103, Shared00.fact138, Shared00.fact110, Shared00.fact140, Shared00.fact128, fact63, Shared00.fact143, Shared00.fact120⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises93 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (24385 : Nat).testBit i.val) :=
  Core.mk_realises 24385 (dec_true Shared00.fact145) (dec_false Shared00.fact147) (dec_false Shared00.fact129) (dec_false Shared00.fact132) (dec_false Shared00.fact146) (dec_false Shared00.fact112) (dec_true Shared00.fact125) (dec_false Shared00.fact103) (dec_true Shared00.fact138) (dec_true Shared00.fact110) (dec_true Shared00.fact140) (dec_true Shared00.fact128) (dec_true fact63) (dec_false Shared00.fact143) (dec_true Shared00.fact120)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow93 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (24385 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)), inferInstance, realises93⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)), inferInstance, ?_⟩
    exact Core.mk_realises 24385 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared00.fact145)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact147)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact129)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr Shared00.fact132)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr Shared00.fact146)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact112)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared00.fact125)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact103)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr Shared00.fact138)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared00.fact110)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr Shared00.fact140)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr Shared00.fact128)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr fact63)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact143)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared00.fact120))
-- 100001101000000: sum(telophase, long-circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness102 : (T1Space ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (CompactSpace ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (CountablyCompactSpace ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(SequentialSpace ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) := ⟨fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact76, fact77, fact78⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises102 : Core.studyRow ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.OpenLongRay)) = (fun i ↦ (353 : Nat).testBit i.val) :=
  Core.mk_realises 353 (dec_true fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_true fact69) (dec_true fact70) (dec_false fact71) (dec_true fact72) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_false fact78)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow102 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (353 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.OpenLongRay)), inferInstance, realises102⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.OpenLongRay))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.OpenLongRay)), inferInstance, ?_⟩
    exact Core.mk_realises 353 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact64)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact65)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact66)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact67)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact68)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact69)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact70)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact71)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact72)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact73)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact74)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact75)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact76)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact77)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact78))
-- 100001101100000: sum(long-circle, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness106 : (T1Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSquare ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))) ∧ (CountablyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.AnticompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SequentialSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(FrechetUrysohnSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ)))) := ⟨Shared01.fact237, Shared01.fact239, Shared01.fact225, Shared01.fact228, Shared01.fact238, Shared01.fact216, Shared01.fact221, Shared01.fact207, fact79, Shared01.fact213, Shared01.fact229, Shared01.fact224, fact80, Shared01.fact234, Shared01.fact218⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises106 : Core.studyRow ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (865 : Nat).testBit i.val) :=
  Core.mk_realises 865 (dec_true Shared01.fact237) (dec_false Shared01.fact239) (dec_false Shared01.fact225) (dec_false Shared01.fact228) (dec_false Shared01.fact238) (dec_true Shared01.fact216) (dec_true Shared01.fact221) (dec_false Shared01.fact207) (dec_true fact79) (dec_true Shared01.fact213) (dec_false Shared01.fact229) (dec_false Shared01.fact224) (dec_false fact80) (dec_false Shared01.fact234) (dec_false Shared01.fact218)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow106 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (865 : Nat).testBit i.val) := by
  first
  | exact ⟨((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ)), inferInstance, realises106⟩
  | let smallEquiv := (equivShrink.{0} ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ)), inferInstance, ?_⟩
    exact Core.mk_realises 865 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared01.fact237)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact239)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact225)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr Shared01.fact228)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr Shared01.fact238)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared01.fact216)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared01.fact221)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact207)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact79)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared01.fact213)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact229)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact224)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact80)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact234)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact218))
-- 111110101110001: sum(long-ray, franklin-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness157 : (T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.KCSquare ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (CountablyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (SequentialSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))) := ⟨fact15, fact81, fact82, fact83, fact84, Shared03.fact196, Shared03.fact204, fact23, Shared03.fact215, fact85, Shared03.fact216, Shared03.fact206, Shared03.fact205, fact30, Shared03.fact201⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises157 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (18271 : Nat).testBit i.val) :=
  Core.mk_realises 18271 (dec_true fact15) (dec_true fact81) (dec_true fact82) (dec_true fact83) (dec_true fact84) (dec_false Shared03.fact196) (dec_true Shared03.fact204) (dec_false fact23) (dec_true Shared03.fact215) (dec_true fact85) (dec_true Shared03.fact216) (dec_false Shared03.fact206) (dec_false Shared03.fact205) (dec_false fact30) (dec_true Shared03.fact201)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow157 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (18271 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, realises157⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 18271 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact15)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact81)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact82)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact83)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr fact84)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact196)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared03.fact204)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact23)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr Shared03.fact215)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact85)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr Shared03.fact216)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact206)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr Shared03.fact205)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact30)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared03.fact201))
-- 111110101111101: long-ray
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness159 : (T1Space TopologyByExample.LongRay) ∧ (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.LongRay) ∧ (TopologyByExample.KCSpace TopologyByExample.LongRay) ∧ (TopologyByExample.KCSquare TopologyByExample.LongRay) ∧ (T2Space TopologyByExample.LongRay) ∧ (¬(CompactSpace TopologyByExample.LongRay)) ∧ (CountablyCompactSpace TopologyByExample.LongRay) ∧ (¬(TopologyByExample.AnticompactSpace TopologyByExample.LongRay)) ∧ (LocallyCompactSpace TopologyByExample.LongRay) ∧ (TopologyByExample.CoherentSpace TopologyByExample.LongRay) ∧ (SequentialSpace TopologyByExample.LongRay) ∧ (FrechetUrysohnSpace TopologyByExample.LongRay) ∧ (FirstCountableTopology TopologyByExample.LongRay) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LongRay)) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.LongRay) := ⟨Shared02.fact92, Shared02.fact109, Shared02.fact98, Shared02.fact105, Shared03.fact208, Shared03.fact195, Shared03.fact203, Shared02.fact97, Shared03.fact211, Shared02.fact99, Shared03.fact199, Shared03.fact198, Shared03.fact197, Shared02.fact96, Shared03.fact200⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises159 : Core.studyRow (TopologyByExample.LongRay) = (fun i ↦ (24415 : Nat).testBit i.val) :=
  Core.mk_realises 24415 (dec_true Shared02.fact92) (dec_true Shared02.fact109) (dec_true Shared02.fact98) (dec_true Shared02.fact105) (dec_true Shared03.fact208) (dec_false Shared03.fact195) (dec_true Shared03.fact203) (dec_false Shared02.fact97) (dec_true Shared03.fact211) (dec_true Shared02.fact99) (dec_true Shared03.fact199) (dec_true Shared03.fact198) (dec_true Shared03.fact197) (dec_false Shared02.fact96) (dec_true Shared03.fact200)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow159 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (24415 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.LongRay), inferInstance, realises159⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.LongRay)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.LongRay), inferInstance, ?_⟩
    exact Core.mk_realises 24415 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared02.fact92)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr Shared02.fact109)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr Shared02.fact98)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr Shared02.fact105)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr Shared03.fact208)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact195)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared03.fact203)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact97)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr Shared03.fact211)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared02.fact99)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr Shared03.fact199)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr Shared03.fact198)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr Shared03.fact197)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact96)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared03.fact200))
-- 111111101100000: long-circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness160 : (T1Space (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.UniqueSequentialLimitsSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.KCSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.KCSquare (OnePoint TopologyByExample.OpenLongRay)) ∧ (T2Space (OnePoint TopologyByExample.OpenLongRay)) ∧ (CompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (CountablyCompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(TopologyByExample.AnticompactSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (LocallyCompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.CoherentSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(SequentialSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OpenLongRay))) := ⟨Shared03.fact96, Shared03.fact97, Shared03.fact82, Shared03.fact85, Shared03.fact84, Shared03.fact63, Shared03.fact73, Shared03.fact68, Shared03.fact88, Shared03.fact71, Shared03.fact79, Shared03.fact80, Shared03.fact78, Shared03.fact95, Shared03.fact72⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises160 : Core.studyRow (OnePoint TopologyByExample.OpenLongRay) = (fun i ↦ (895 : Nat).testBit i.val) :=
  Core.mk_realises 895 (dec_true Shared03.fact96) (dec_true Shared03.fact97) (dec_true Shared03.fact82) (dec_true Shared03.fact85) (dec_true Shared03.fact84) (dec_true Shared03.fact63) (dec_true Shared03.fact73) (dec_false Shared03.fact68) (dec_true Shared03.fact88) (dec_true Shared03.fact71) (dec_false Shared03.fact79) (dec_false Shared03.fact80) (dec_false Shared03.fact78) (dec_false Shared03.fact95) (dec_false Shared03.fact72)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow160 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (895 : Nat).testBit i.val) := by
  first
  | exact ⟨(OnePoint TopologyByExample.OpenLongRay), inferInstance, realises160⟩
  | let smallEquiv := (equivShrink.{0} (OnePoint TopologyByExample.OpenLongRay)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (OnePoint TopologyByExample.OpenLongRay), inferInstance, ?_⟩
    exact Core.mk_realises 895 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared03.fact96)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr Shared03.fact97)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr Shared03.fact82)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr Shared03.fact85)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr Shared03.fact84)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared03.fact63)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared03.fact73)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact68)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr Shared03.fact88)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared03.fact71)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact79)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact80)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr Shared03.fact78)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact95)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact72))
end TopologyByExample.Slices.WeakSeparation.Witnesses
