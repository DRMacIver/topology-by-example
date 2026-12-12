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
public import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.DoubleNovak
public import TopologyByExample.Spaces.DoubleUltrafilter
public import TopologyByExample.Spaces.EitherOr
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MisraPart01
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.MultiFan
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakNotNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.NovakSpace
public import TopologyByExample.Spaces.OddEven
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.TightNovak
public import TopologyByExample.Spaces.Torus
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
Generated witness proof shard 04 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)
private noncomputable abbrev sp1 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.MultiFan)
private noncomputable abbrev sp2 := (TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DoubleUltrafilter.Space)
private noncomputable abbrev sp3 := (TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleUltrafilter.Space)
private noncomputable abbrev sp4 := (ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.DoubleUltrafilter.Space)
private noncomputable abbrev sp5 := (TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleNovak.Space)
private noncomputable abbrev sp6 := TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool
private noncomputable abbrev sp7 := (Circle × Circle) ⊕ (TopologyByExample.DoubleNovak.Space)
private noncomputable abbrev sp8 := (TopologyByExample.DoubleNovak.Space) ⊕ (Ultrafilter ℕ)
private noncomputable abbrev sp9 := (ℝ × ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)
private noncomputable abbrev sp10 := (ℝ × ℝ) ⊕ (TopologyByExample.DoubleNovak.Space)
private theorem fact0 : ¬(T1Space (sp4)) :=
  propLogic28 _ _ _ Shared01.fact178 («conditional_rule.sum-t1» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact1 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp4)) :=
  propLogic28 _ _ _ Shared01.fact184 («conditional_rule.sum-unique-sequential-limits» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic27 _ _ _ Shared03.fact51 («conditional_rule.sum-kc-space» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact3 : ¬(TopologyByExample.KCSquare (sp4)) :=
  propLogic27 _ _ _ Shared03.fact52 («conditional_rule.sum-kc-square» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact4 : ¬(T2Space (sp4)) :=
  propLogic27 _ _ _ Shared03.fact55 («conditional_rule.sum-t2» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact5 : ¬(CompactSpace (sp4)) :=
  propLogic28 _ _ _ Shared01.fact154 («conditional_rule.sum-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact6 : ¬(CountablyCompactSpace (sp4)) :=
  propLogic28 _ _ _ Shared01.fact158 («conditional_rule.sum-countably-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact7 : ¬(TopologyByExample.AnticompactSpace (sp4)) :=
  propLogic27 _ _ _ Shared03.fact41 («conditional_rule.sum-anticompact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact8 : LocallyCompactSpace (sp4) :=
  propLogic29 _ _ _ Shared01.fact171 Shared03.fact53 («conditional_rule.sum-locally-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact9 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic27 _ _ _ Shared03.fact40 («conditional_rule.sum-coherent» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact10 : ¬(SequentialSpace (sp4)) :=
  propLogic27 _ _ _ Shared03.fact49 («conditional_rule.sum-sequential» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact11 : ¬(FrechetUrysohnSpace (sp4)) :=
  propLogic27 _ _ _ Shared03.fact50 («conditional_rule.sum-frechet-urysohn» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact12 : ¬(FirstCountableTopology (sp4)) :=
  propLogic27 _ _ _ Shared03.fact48 («conditional_rule.sum-first-countable» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact13 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp4)) :=
  propLogic28 _ _ _ Shared01.fact177 («conditional_rule.sum-sequentially-discrete» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact14 : ¬(TopologyByExample.CountablyTightSpace (sp4)) :=
  propLogic27 _ _ _ Shared03.fact45 («conditional_rule.sum-countable-tightness» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact15 : ¬(T1Space (sp1)) :=
  propLogic28 _ _ _ Shared03.fact194 («conditional_rule.sum-t1» (X := (sp6)) (Y := (TopologyByExample.MultiFan)))
private theorem fact16 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp1)) :=
  propLogic28 _ _ _ Shared01.fact120 («conditional_rule.sum-unique-sequential-limits» (X := (sp6)) (Y := (TopologyByExample.MultiFan)))
private theorem fact17 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic28 _ _ _ Shared01.fact102 («conditional_rule.sum-kc-space» (X := (sp6)) (Y := (TopologyByExample.MultiFan)))
private theorem fact18 : ¬(TopologyByExample.KCSquare (sp1)) :=
  propLogic28 _ _ _ Shared01.fact106 («conditional_rule.sum-kc-square» (X := (sp6)) (Y := (TopologyByExample.MultiFan)))
private theorem fact19 : ¬(T2Space (sp1)) :=
  propLogic28 _ _ _ Shared01.fact119 («conditional_rule.sum-t2» (X := (sp6)) (Y := (TopologyByExample.MultiFan)))
private theorem fact20 : CompactSpace (sp1) :=
  propLogic29 _ _ _ Shared03.fact161 Shared02.fact61 («conditional_rule.sum-compact» (X := (sp6)) (Y := (TopologyByExample.MultiFan)))
private theorem fact21 : CountablyCompactSpace (sp1) :=
  propLogic29 _ _ _ Shared03.fact179 Shared02.fact66 («conditional_rule.sum-countably-compact» (X := (sp6)) (Y := (TopologyByExample.MultiFan)))
private theorem fact22 : ¬(TopologyByExample.AnticompactSpace (sp1)) :=
  propLogic28 _ _ _ Shared01.fact76 («conditional_rule.sum-anticompact» (X := (sp6)) (Y := (TopologyByExample.MultiFan)))
private theorem fact23 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic27 _ _ _ Shared02.fact69 («conditional_rule.sum-locally-compact» (X := (sp6)) (Y := (TopologyByExample.MultiFan)))
private theorem fact24 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic27 _ _ _ Shared02.fact59 («conditional_rule.sum-coherent» (X := (sp6)) (Y := (TopologyByExample.MultiFan)))
private theorem fact25 : SequentialSpace (sp1) :=
  propLogic29 _ _ _ Shared03.fact189 Shared02.fact64 («conditional_rule.sum-sequential» (X := (sp6)) (Y := (TopologyByExample.MultiFan)))
private theorem fact26 : FrechetUrysohnSpace (sp1) :=
  propLogic29 _ _ _ Shared01.fact96 Shared02.fact63 («conditional_rule.sum-frechet-urysohn» (X := (sp6)) (Y := (TopologyByExample.MultiFan)))
private theorem fact27 : FirstCountableTopology (sp6) :=
  propLogic41 _ _ _ Shared03.fact165 Shared03.fact186 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
private theorem fact28 : FirstCountableTopology (sp1) :=
  propLogic29 _ _ _ fact27 Shared02.fact62 («conditional_rule.sum-first-countable» (X := (sp6)) (Y := (TopologyByExample.MultiFan)))
private theorem fact29 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp1)) :=
  propLogic28 _ _ _ Shared01.fact117 («conditional_rule.sum-sequentially-discrete» (X := (sp6)) (Y := (TopologyByExample.MultiFan)))
private theorem fact30 : TopologyByExample.CountablyTightSpace (sp1) :=
  propLogic29 _ _ _ Shared03.fact173 Shared02.fact65 («conditional_rule.sum-countable-tightness» (X := (sp6)) (Y := (TopologyByExample.MultiFan)))
private theorem fact31 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp0)) :=
  propLogic28 _ _ _ Shared01.fact120 («conditional_rule.sum-unique-sequential-limits» (X := (sp6)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact32 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic28 _ _ _ Shared01.fact102 («conditional_rule.sum-kc-space» (X := (sp6)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact33 : ¬(TopologyByExample.KCSquare (sp0)) :=
  propLogic28 _ _ _ Shared01.fact106 («conditional_rule.sum-kc-square» (X := (sp6)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact34 : ¬(T2Space (sp0)) :=
  propLogic28 _ _ _ Shared01.fact119 («conditional_rule.sum-t2» (X := (sp6)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact35 : ¬(TopologyByExample.AnticompactSpace (sp0)) :=
  propLogic28 _ _ _ Shared01.fact76 («conditional_rule.sum-anticompact» (X := (sp6)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact36 : LocallyCompactSpace (sp0) :=
  propLogic29 _ _ _ Shared01.fact110 Shared02.fact53 («conditional_rule.sum-locally-compact» (X := (sp6)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact37 : TopologyByExample.CoherentSpace (sp0) :=
  propLogic29 _ _ _ Shared01.fact77 Shared02.fact42 («conditional_rule.sum-coherent» (X := (sp6)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact38 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp0)) :=
  propLogic28 _ _ _ Shared01.fact117 («conditional_rule.sum-sequentially-discrete» (X := (sp6)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact39 : T1Space (sp9) :=
  propLogic29 _ _ _ Shared01.fact273 Shared03.fact47 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact40 : TopologyByExample.UniqueSequentialLimitsSpace (sp9) :=
  propLogic29 _ _ _ Shared00.fact129 Shared03.fact56 («conditional_rule.sum-unique-sequential-limits» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact41 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic27 _ _ _ Shared03.fact51 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact42 : ¬(TopologyByExample.KCSquare (sp9)) :=
  propLogic27 _ _ _ Shared03.fact52 («conditional_rule.sum-kc-square» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact43 : ¬(T2Space (sp9)) :=
  propLogic27 _ _ _ Shared03.fact55 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact44 : ¬(CompactSpace (sp9)) :=
  propLogic28 _ _ _ Shared01.fact254 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact45 : ¬(CountablyCompactSpace (sp9)) :=
  propLogic28 _ _ _ Shared01.fact265 («conditional_rule.sum-countably-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact46 : ¬(TopologyByExample.AnticompactSpace (sp9)) :=
  propLogic27 _ _ _ Shared03.fact41 («conditional_rule.sum-anticompact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact47 : LocallyCompactSpace (sp9) :=
  propLogic29 _ _ _ Shared01.fact270 Shared03.fact53 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact48 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic27 _ _ _ Shared03.fact40 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact49 : ¬(SequentialSpace (sp9)) :=
  propLogic27 _ _ _ Shared03.fact49 («conditional_rule.sum-sequential» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact50 : ¬(FrechetUrysohnSpace (sp9)) :=
  propLogic27 _ _ _ Shared03.fact50 («conditional_rule.sum-frechet-urysohn» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact51 : ¬(FirstCountableTopology (sp9)) :=
  propLogic27 _ _ _ Shared03.fact48 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact52 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp9)) :=
  propLogic28 _ _ _ Shared00.fact126 («conditional_rule.sum-sequentially-discrete» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact53 : ¬(TopologyByExample.CountablyTightSpace (sp9)) :=
  propLogic27 _ _ _ Shared03.fact45 («conditional_rule.sum-countable-tightness» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact54 : T1Space (sp2) :=
  propLogic29 _ _ _ Shared02.fact90 Shared03.fact47 («conditional_rule.sum-t1» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact55 : TopologyByExample.UniqueSequentialLimitsSpace (sp2) :=
  propLogic29 _ _ _ Shared02.fact91 Shared03.fact56 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact56 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic27 _ _ _ Shared03.fact51 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact57 : ¬(TopologyByExample.KCSquare (sp2)) :=
  propLogic27 _ _ _ Shared03.fact52 («conditional_rule.sum-kc-square» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact58 : ¬(T2Space (sp2)) :=
  propLogic27 _ _ _ Shared03.fact55 («conditional_rule.sum-t2» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact59 : ¬(CompactSpace (sp2)) :=
  propLogic28 _ _ _ Shared02.fact77 («conditional_rule.sum-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact60 : CountablyCompactSpace (sp2) :=
  propLogic29 _ _ _ Shared02.fact79 Shared03.fact46 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact61 : ¬(TopologyByExample.AnticompactSpace (sp2)) :=
  propLogic27 _ _ _ Shared03.fact41 («conditional_rule.sum-anticompact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact62 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic28 _ _ _ Shared02.fact88 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact63 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic27 _ _ _ Shared03.fact40 («conditional_rule.sum-coherent» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact64 : ¬(SequentialSpace (sp2)) :=
  propLogic27 _ _ _ Shared03.fact49 («conditional_rule.sum-sequential» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact65 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic27 _ _ _ Shared03.fact50 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact66 : ¬(FirstCountableTopology (sp2)) :=
  propLogic27 _ _ _ Shared03.fact48 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact67 : TopologyByExample.SequentiallyDiscreteSpace (sp2) :=
  propLogic29 _ _ _ Shared02.fact89 Shared03.fact54 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact68 : ¬(TopologyByExample.CountablyTightSpace (sp2)) :=
  propLogic27 _ _ _ Shared03.fact45 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact69 : T1Space (sp3) :=
  propLogic29 _ _ _ Shared02.fact184 Shared03.fact47 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact70 : TopologyByExample.UniqueSequentialLimitsSpace (sp3) :=
  propLogic29 _ _ _ Shared00.fact88 Shared03.fact56 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact71 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic27 _ _ _ Shared03.fact51 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact72 : ¬(TopologyByExample.KCSquare (sp3)) :=
  propLogic27 _ _ _ Shared03.fact52 («conditional_rule.sum-kc-square» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact73 : ¬(T2Space (sp3)) :=
  propLogic27 _ _ _ Shared03.fact55 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact74 : ¬(CompactSpace (sp3)) :=
  propLogic28 _ _ _ Shared02.fact166 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact75 : CountablyCompactSpace (sp3) :=
  propLogic29 _ _ _ Shared02.fact174 Shared03.fact46 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact76 : ¬(TopologyByExample.AnticompactSpace (sp3)) :=
  propLogic27 _ _ _ Shared03.fact41 («conditional_rule.sum-anticompact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact77 : LocallyCompactSpace (sp3) :=
  propLogic29 _ _ _ Shared02.fact180 Shared03.fact53 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact78 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic27 _ _ _ Shared03.fact40 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact79 : ¬(SequentialSpace (sp3)) :=
  propLogic27 _ _ _ Shared03.fact49 («conditional_rule.sum-sequential» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact80 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic27 _ _ _ Shared03.fact50 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact81 : ¬(FirstCountableTopology (sp3)) :=
  propLogic27 _ _ _ Shared03.fact48 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact82 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp3)) :=
  propLogic28 _ _ _ Shared00.fact86 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact83 : ¬(TopologyByExample.CountablyTightSpace (sp3)) :=
  propLogic27 _ _ _ Shared03.fact45 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact84 : T1Space TopologyByExample.DoubleNovak.Space := TopologyByExample.DoubleNovak.t1Space
private theorem fact85 : T1Space (sp10) :=
  propLogic29 _ _ _ Shared01.fact273 fact84 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact86 : TopologyByExample.AnticompactSpace TopologyByExample.DoubleNovak.Space := TopologyByExample.DoubleNovak.anticompactSpace
private theorem fact87 : TopologyByExample.KCSpace TopologyByExample.DoubleNovak.Space :=
  propLogic26 _ _ _ fact86 fact84 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-space» (X := (TopologyByExample.DoubleNovak.Space)))
private theorem fact88 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.DoubleNovak.Space :=
  propLogic0 _ _ fact87 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.DoubleNovak.Space)))
private theorem fact89 : TopologyByExample.UniqueSequentialLimitsSpace (sp10) :=
  propLogic29 _ _ _ Shared00.fact129 fact88 («conditional_rule.sum-unique-sequential-limits» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact90 : TopologyByExample.KCSpace (sp10) :=
  propLogic29 _ _ _ Shared01.fact249 fact87 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact91 : TopologyByExample.KCSquare TopologyByExample.DoubleNovak.Space :=
  propLogic39 _ _ _ fact84 fact86 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-square» (X := (TopologyByExample.DoubleNovak.Space)))
private theorem fact92 : TopologyByExample.KCSquare (sp10) :=
  propLogic29 _ _ _ Shared00.fact118 fact91 («conditional_rule.sum-kc-square» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact93 : ¬(T2Space TopologyByExample.DoubleNovak.Space) := TopologyByExample.DoubleNovak.not_t2Space
private theorem fact94 : ¬(T2Space (sp10)) :=
  propLogic27 _ _ _ fact93 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact95 : ¬(CompactSpace TopologyByExample.DoubleNovak.Space) :=
  propLogic9 _ _ _ fact91 fact93 (fun _ _ ↦ «conditional_rule.compact-kc-square-implies-t2» (X := (TopologyByExample.DoubleNovak.Space)))
private theorem fact96 : ¬(CompactSpace (sp10)) :=
  propLogic27 _ _ _ fact95 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact97 : ¬(CountablyCompactSpace (sp10)) :=
  propLogic28 _ _ _ Shared01.fact265 («conditional_rule.sum-countably-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact98 : ¬(TopologyByExample.AnticompactSpace (sp10)) :=
  propLogic28 _ _ _ Shared00.fact98 («conditional_rule.sum-anticompact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact99 : TopologyByExample.WellFilteredSpace TopologyByExample.DoubleNovak.Space :=
  propLogic0 _ _ fact87 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.DoubleNovak.Space)))
private theorem fact100 : TopologyByExample.CoherentSpace TopologyByExample.DoubleNovak.Space :=
  propLogic0 _ _ fact86 (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.DoubleNovak.Space)))
private theorem fact101 : ¬(LocallyCompactSpace TopologyByExample.DoubleNovak.Space) :=
  propLogic7 _ _ _ _ _ fact84 fact99 fact100 fact93 (fun _ _ _ _ ↦ «conditional_rule.t1-well-filtered-coherent-locally-compact-implies-t2» (X := (TopologyByExample.DoubleNovak.Space)))
private theorem fact102 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic27 _ _ _ fact101 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact103 : TopologyByExample.CoherentSpace (sp10) :=
  propLogic29 _ _ _ Shared01.fact250 fact100 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact104 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.DoubleNovak.Space) := TopologyByExample.DoubleNovak.not_countablyTightSpace
private theorem fact105 : ¬(SequentialSpace TopologyByExample.DoubleNovak.Space) :=
  propLogic3 _ _ fact104 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.DoubleNovak.Space)))
private theorem fact106 : ¬(SequentialSpace (sp10)) :=
  propLogic27 _ _ _ fact105 («conditional_rule.sum-sequential» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact107 : ¬(FrechetUrysohnSpace TopologyByExample.DoubleNovak.Space) :=
  propLogic4 _ _ fact105 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.DoubleNovak.Space)))
private theorem fact108 : ¬(FrechetUrysohnSpace (sp10)) :=
  propLogic27 _ _ _ fact107 («conditional_rule.sum-frechet-urysohn» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact109 : ¬(FirstCountableTopology TopologyByExample.DoubleNovak.Space) :=
  propLogic4 _ _ fact107 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.DoubleNovak.Space)))
private theorem fact110 : ¬(FirstCountableTopology (sp10)) :=
  propLogic27 _ _ _ fact109 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact111 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp10)) :=
  propLogic28 _ _ _ Shared00.fact126 («conditional_rule.sum-sequentially-discrete» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact112 : ¬(TopologyByExample.CountablyTightSpace (sp10)) :=
  propLogic27 _ _ _ fact104 («conditional_rule.sum-countable-tightness» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact113 : T1Space (sp5) :=
  propLogic29 _ _ _ Shared03.fact97 fact84 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact114 : TopologyByExample.UniqueSequentialLimitsSpace (sp5) :=
  propLogic29 _ _ _ Shared03.fact99 fact88 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact115 : TopologyByExample.KCSpace (sp5) :=
  propLogic29 _ _ _ Shared03.fact91 fact87 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact116 : TopologyByExample.KCSquare (sp5) :=
  propLogic29 _ _ _ Shared03.fact95 fact91 («conditional_rule.sum-kc-square» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact117 : ¬(T2Space (sp5)) :=
  propLogic27 _ _ _ fact93 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact118 : ¬(CompactSpace (sp5)) :=
  propLogic27 _ _ _ fact95 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact119 : ¬(CountablyCompactSpace (sp5)) :=
  propLogic28 _ _ _ Shared03.fact94 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact120 : TopologyByExample.AnticompactSpace TopologyByExample.MisraE0 :=
  propLogic13 _ _ _ Shared03.fact96 Shared03.fact97 (fun _ _ ↦ «conditional_rule.p-space-t1-implies-anticompact» (X := (TopologyByExample.MisraE0)))
private theorem fact121 : TopologyByExample.AnticompactSpace (sp5) :=
  propLogic29 _ _ _ fact120 fact86 («conditional_rule.sum-anticompact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact122 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic27 _ _ _ fact101 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact123 : TopologyByExample.CoherentSpace (sp5) :=
  propLogic29 _ _ _ Shared03.fact92 fact100 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact124 : ¬(SequentialSpace (sp5)) :=
  propLogic27 _ _ _ fact105 («conditional_rule.sum-sequential» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact125 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic27 _ _ _ fact107 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact126 : ¬(FirstCountableTopology (sp5)) :=
  propLogic27 _ _ _ fact109 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact127 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DoubleNovak.Space :=
  propLogic26 _ _ _ fact86 fact84 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.DoubleNovak.Space)))
private theorem fact128 : TopologyByExample.SequentiallyDiscreteSpace (sp5) :=
  propLogic29 _ _ _ Shared03.fact98 fact127 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact129 : ¬(TopologyByExample.CountablyTightSpace (sp5)) :=
  propLogic27 _ _ _ fact104 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact130 : T1Space (sp7) :=
  propLogic33 _ _ _ Shared00.fact253 fact84 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact131 : TopologyByExample.UniqueSequentialLimitsSpace (sp7) :=
  propLogic33 _ _ _ Shared00.fact254 fact88 («conditional_rule.sum-unique-sequential-limits» (X := (Circle × Circle)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact132 : TopologyByExample.KCSpace (sp7) :=
  propLogic33 _ _ _ Shared00.fact233 fact87 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact133 : TopologyByExample.KCSquare (sp7) :=
  propLogic33 _ _ _ Shared00.fact243 fact91 («conditional_rule.sum-kc-square» (X := (Circle × Circle)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact134 : ¬(T2Space (sp7)) :=
  propLogic31 _ _ _ fact93 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact135 : ¬(CompactSpace (sp7)) :=
  propLogic31 _ _ _ fact95 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact136 : CountablyCompactSpace TopologyByExample.DoubleNovak.Space := TopologyByExample.DoubleNovak.countablyCompactSpace
private theorem fact137 : CountablyCompactSpace (sp7) :=
  propLogic33 _ _ _ Shared00.fact242 fact136 («conditional_rule.sum-countably-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact138 : ¬(TopologyByExample.AnticompactSpace (sp7)) :=
  propLogic32 _ _ _ Shared00.fact229 («conditional_rule.sum-anticompact» (X := (Circle × Circle)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact139 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic31 _ _ _ fact101 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact140 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic33 _ _ _ Shared00.fact234 fact100 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact141 : ¬(SequentialSpace (sp7)) :=
  propLogic31 _ _ _ fact105 («conditional_rule.sum-sequential» (X := (Circle × Circle)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact142 : ¬(FrechetUrysohnSpace (sp7)) :=
  propLogic31 _ _ _ fact107 («conditional_rule.sum-frechet-urysohn» (X := (Circle × Circle)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact143 : ¬(FirstCountableTopology (sp7)) :=
  propLogic31 _ _ _ fact109 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact144 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp7)) :=
  propLogic32 _ _ _ Shared00.fact251 («conditional_rule.sum-sequentially-discrete» (X := (Circle × Circle)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact145 : ¬(TopologyByExample.CountablyTightSpace (sp7)) :=
  propLogic31 _ _ _ fact104 («conditional_rule.sum-countable-tightness» (X := (Circle × Circle)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact146 : T1Space (sp8) :=
  propLogic33 _ _ _ fact84 Shared00.fact148 («conditional_rule.sum-t1» (X := (TopologyByExample.DoubleNovak.Space)) (Y := (Ultrafilter ℕ)))
private theorem fact147 : TopologyByExample.UniqueSequentialLimitsSpace (sp8) :=
  propLogic33 _ _ _ fact88 Shared00.fact158 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.DoubleNovak.Space)) (Y := (Ultrafilter ℕ)))
private theorem fact148 : TopologyByExample.KCSpace (sp8) :=
  propLogic33 _ _ _ fact87 Shared00.fact138 («conditional_rule.sum-kc-space» (X := (TopologyByExample.DoubleNovak.Space)) (Y := (Ultrafilter ℕ)))
private theorem fact149 : TopologyByExample.KCSquare (sp8) :=
  propLogic33 _ _ _ fact91 Shared00.fact152 («conditional_rule.sum-kc-square» (X := (TopologyByExample.DoubleNovak.Space)) (Y := (Ultrafilter ℕ)))
private theorem fact150 : ¬(T2Space (sp8)) :=
  propLogic32 _ _ _ fact93 («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleNovak.Space)) (Y := (Ultrafilter ℕ)))
private theorem fact151 : ¬(CompactSpace (sp8)) :=
  propLogic32 _ _ _ fact95 («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleNovak.Space)) (Y := (Ultrafilter ℕ)))
private theorem fact152 : CountablyCompactSpace (sp8) :=
  propLogic33 _ _ _ fact136 Shared00.fact145 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.DoubleNovak.Space)) (Y := (Ultrafilter ℕ)))
private theorem fact153 : ¬(TopologyByExample.AnticompactSpace (sp8)) :=
  propLogic31 _ _ _ Shared00.fact134 («conditional_rule.sum-anticompact» (X := (TopologyByExample.DoubleNovak.Space)) (Y := (Ultrafilter ℕ)))
private theorem fact154 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic32 _ _ _ fact101 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DoubleNovak.Space)) (Y := (Ultrafilter ℕ)))
private theorem fact155 : TopologyByExample.CoherentSpace (sp8) :=
  propLogic33 _ _ _ fact100 Shared00.fact139 («conditional_rule.sum-coherent» (X := (TopologyByExample.DoubleNovak.Space)) (Y := (Ultrafilter ℕ)))
private theorem fact156 : ¬(SequentialSpace (sp8)) :=
  propLogic32 _ _ _ fact105 («conditional_rule.sum-sequential» (X := (TopologyByExample.DoubleNovak.Space)) (Y := (Ultrafilter ℕ)))
private theorem fact157 : ¬(FrechetUrysohnSpace (sp8)) :=
  propLogic32 _ _ _ fact107 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.DoubleNovak.Space)) (Y := (Ultrafilter ℕ)))
private theorem fact158 : ¬(FirstCountableTopology (sp8)) :=
  propLogic32 _ _ _ fact109 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleNovak.Space)) (Y := (Ultrafilter ℕ)))
private theorem fact159 : TopologyByExample.SequentiallyDiscreteSpace (sp8) :=
  propLogic33 _ _ _ fact127 Shared00.fact150 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.DoubleNovak.Space)) (Y := (Ultrafilter ℕ)))
private theorem fact160 : ¬(TopologyByExample.CountablyTightSpace (sp8)) :=
  propLogic32 _ _ _ fact104 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.DoubleNovak.Space)) (Y := (Ultrafilter ℕ)))
private theorem fact161 : T1Space TopologyByExample.DoubleTightNovak.Space := TopologyByExample.DoubleTightNovak.t1Space
private theorem fact162 : TopologyByExample.AnticompactSpace TopologyByExample.DoubleTightNovak.Space := TopologyByExample.DoubleTightNovak.anticompactSpace
private theorem fact163 : TopologyByExample.KCSpace TopologyByExample.DoubleTightNovak.Space :=
  propLogic26 _ _ _ fact162 fact161 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-space» (X := (TopologyByExample.DoubleTightNovak.Space)))
private theorem fact164 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.DoubleTightNovak.Space :=
  propLogic0 _ _ fact163 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.DoubleTightNovak.Space)))
private theorem fact165 : TopologyByExample.KCSquare TopologyByExample.DoubleTightNovak.Space :=
  propLogic39 _ _ _ fact161 fact162 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-square» (X := (TopologyByExample.DoubleTightNovak.Space)))
private theorem fact166 : ¬(T2Space TopologyByExample.DoubleTightNovak.Space) := TopologyByExample.DoubleTightNovak.not_t2Space
private theorem fact167 : ¬(Finite TopologyByExample.DoubleTightNovak.Space) := TopologyByExample.DoubleTightNovak.not_finite
private theorem fact168 : ¬(CompactSpace TopologyByExample.DoubleTightNovak.Space) :=
  propLogic5 _ _ _ fact162 fact167 (fun _ _ ↦ «conditional_rule.anticompact-compact-implies-finite» (X := (TopologyByExample.DoubleTightNovak.Space)))
private theorem fact169 : CountablyCompactSpace TopologyByExample.DoubleTightNovak.Space := TopologyByExample.DoubleTightNovak.countablyCompactSpace
private theorem fact170 : TopologyByExample.WellFilteredSpace TopologyByExample.DoubleTightNovak.Space :=
  propLogic0 _ _ fact163 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.DoubleTightNovak.Space)))
private theorem fact171 : TopologyByExample.CoherentSpace TopologyByExample.DoubleTightNovak.Space :=
  propLogic0 _ _ fact162 (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.DoubleTightNovak.Space)))
private theorem fact172 : ¬(LocallyCompactSpace TopologyByExample.DoubleTightNovak.Space) :=
  propLogic7 _ _ _ _ _ fact161 fact170 fact171 fact166 (fun _ _ _ _ ↦ «conditional_rule.t1-well-filtered-coherent-locally-compact-implies-t2» (X := (TopologyByExample.DoubleTightNovak.Space)))
private theorem fact173 : ¬(SeqCompactSpace TopologyByExample.DoubleTightNovak.Space) :=
  propLogic10 _ _ _ fact162 fact167 (fun _ _ ↦ «conditional_rule.anticompact-sequentially-compact-implies-finite» (X := (TopologyByExample.DoubleTightNovak.Space)))
private theorem fact174 : ¬(SequentialSpace TopologyByExample.DoubleTightNovak.Space) :=
  propLogic15 _ _ _ fact169 fact173 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.DoubleTightNovak.Space)))
private theorem fact175 : ¬(FrechetUrysohnSpace TopologyByExample.DoubleTightNovak.Space) :=
  propLogic4 _ _ fact174 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.DoubleTightNovak.Space)))
private theorem fact176 : ¬(FirstCountableTopology TopologyByExample.DoubleTightNovak.Space) :=
  propLogic2 _ _ _ fact164 fact166 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (TopologyByExample.DoubleTightNovak.Space)))
private theorem fact177 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DoubleTightNovak.Space :=
  propLogic26 _ _ _ fact162 fact161 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.DoubleTightNovak.Space)))
private theorem fact178 : TopologyByExample.CountablyTightSpace TopologyByExample.DoubleTightNovak.Space := TopologyByExample.DoubleTightNovak.countablyTightSpace
-- 000000001000000: sum(odd-even, double-ultrafilter)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness10 : (¬(T1Space ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.KCSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.KCSquare ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(T2Space ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(CompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(CountablyCompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (LocallyCompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (¬(TopologyByExample.CoherentSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(SequentialSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(FrechetUrysohnSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(FirstCountableTopology ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises10 : Core.studyRow ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.DoubleUltrafilter.Space)) = (fun i ↦ (256 : Nat).testBit i.val) :=
  Core.mk_realises 256 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_true fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact14)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow10 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (256 : Nat).testBit i.val) := by
  first
  | exact ⟨((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.DoubleUltrafilter.Space)), inferInstance, realises10⟩
  | let smallEquiv := (equivShrink.{0} ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.DoubleUltrafilter.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.DoubleUltrafilter.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 256 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact0)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact1)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact7)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact8)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact9)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact10)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact11)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact12)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact13)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact14))
-- 000001100011101: sum(either-or, multi-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness49 : (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.MultiFan)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.MultiFan)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.MultiFan)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.MultiFan)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.MultiFan)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.MultiFan))) ∧ (CountablyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.MultiFan))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.MultiFan)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.MultiFan)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.MultiFan)))) ∧ (SequentialSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.MultiFan))) ∧ (FrechetUrysohnSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.MultiFan))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.MultiFan))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.MultiFan)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.MultiFan))) := ⟨fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22, fact23, fact24, fact25, fact26, fact28, fact29, fact30⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises49 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.MultiFan)) = (fun i ↦ (23648 : Nat).testBit i.val) :=
  Core.mk_realises 23648 (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_true fact20) (dec_true fact21) (dec_false fact22) (dec_false fact23) (dec_false fact24) (dec_true fact25) (dec_true fact26) (dec_true fact28) (dec_false fact29) (dec_true fact30)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow49 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (23648 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.MultiFan)), inferInstance, realises49⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.MultiFan))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.MultiFan)), inferInstance, ?_⟩
    exact Core.mk_realises 23648 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact15)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact16)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact17)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact18)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact19)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact20)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact21)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact22)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact23)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact24)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact25)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact26)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr fact28)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact29)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact30))
-- 000001101110001: sum(either-or, franklin-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness62 : (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (CountablyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (SequentialSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))) := ⟨Shared03.fact195, fact31, fact32, fact33, fact34, Shared03.fact163, Shared03.fact181, fact35, fact36, fact37, Shared03.fact190, Shared03.fact185, Shared03.fact184, fact38, Shared03.fact176⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises62 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (18272 : Nat).testBit i.val) :=
  Core.mk_realises 18272 (dec_false Shared03.fact195) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_true Shared03.fact163) (dec_true Shared03.fact181) (dec_false fact35) (dec_true fact36) (dec_true fact37) (dec_true Shared03.fact190) (dec_false Shared03.fact185) (dec_false Shared03.fact184) (dec_false fact38) (dec_true Shared03.fact176)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow62 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (18272 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, realises62⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 18272 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr Shared03.fact195)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact31)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact32)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact33)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact34)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared03.fact163)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared03.fact181)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact35)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact36)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact37)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr Shared03.fact190)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact185)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr Shared03.fact184)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact38)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared03.fact176))
-- 000001101111101: either-or
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness64 : (¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(TopologyByExample.KCSquare (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (CountablyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (¬(TopologyByExample.AnticompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (SequentialSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (FrechetUrysohnSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) := ⟨Shared03.fact194, Shared01.fact120, Shared01.fact102, Shared01.fact106, Shared01.fact119, Shared03.fact161, Shared03.fact179, Shared01.fact76, Shared01.fact110, Shared01.fact77, Shared03.fact189, Shared01.fact96, fact27, Shared01.fact117, Shared03.fact173⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises64 : Core.studyRow (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) = (fun i ↦ (24416 : Nat).testBit i.val) :=
  Core.mk_realises 24416 (dec_false Shared03.fact194) (dec_false Shared01.fact120) (dec_false Shared01.fact102) (dec_false Shared01.fact106) (dec_false Shared01.fact119) (dec_true Shared03.fact161) (dec_true Shared03.fact179) (dec_false Shared01.fact76) (dec_true Shared01.fact110) (dec_true Shared01.fact77) (dec_true Shared03.fact189) (dec_true Shared01.fact96) (dec_true fact27) (dec_false Shared01.fact117) (dec_true Shared03.fact173)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow64 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (24416 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool), inferInstance, realises64⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool), inferInstance, ?_⟩
    exact Core.mk_realises 24416 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr Shared03.fact194)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact120)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact102)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr Shared01.fact106)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr Shared01.fact119)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared03.fact161)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared03.fact179)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact76)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr Shared01.fact110)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared01.fact77)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr Shared03.fact189)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr Shared01.fact96)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr fact27)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact117)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared03.fact173))
-- 110000001000000: sum(plane, double-ultrafilter)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness132 : (T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.KCSquare ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(CountablyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (¬(TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(SequentialSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(FrechetUrysohnSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) := ⟨fact39, fact40, fact41, fact42, fact43, fact44, fact45, fact46, fact47, fact48, fact49, fact50, fact51, fact52, fact53⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises132 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)) = (fun i ↦ (259 : Nat).testBit i.val) :=
  Core.mk_realises 259 (dec_true fact39) (dec_true fact40) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_true fact47) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact53)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow132 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (259 : Nat).testBit i.val) := by
  first
  | exact ⟨((ℝ × ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)), inferInstance, realises132⟩
  | let smallEquiv := (equivShrink.{0} ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 259 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact39)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact40)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact41)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact42)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact43)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact44)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact45)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact46)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact47)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact48)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact49)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact50)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact51)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact52)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact53))
-- 110000100000010: sum(novak-space, double-ultrafilter)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness138 : (T1Space ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(T2Space ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(CompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (CountablyCompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) := ⟨fact54, fact55, fact56, fact57, fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises138 : Core.studyRow ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DoubleUltrafilter.Space)) = (fun i ↦ (8259 : Nat).testBit i.val) :=
  Core.mk_realises 8259 (dec_true fact54) (dec_true fact55) (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_true fact60) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_true fact67) (dec_false fact68)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow138 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (8259 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DoubleUltrafilter.Space)), inferInstance, realises138⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DoubleUltrafilter.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DoubleUltrafilter.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 8259 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact54)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact55)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact56)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact57)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact58)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact59)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact60)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact61)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact62)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact63)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact64)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact65)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact66)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr fact67)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact68))
-- 110000101000000: sum(long-ray, double-ultrafilter)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness142 : (T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (CountablyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) := ⟨fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact83⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises142 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleUltrafilter.Space)) = (fun i ↦ (323 : Nat).testBit i.val) :=
  Core.mk_realises 323 (dec_true fact69) (dec_true fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_false fact74) (dec_true fact75) (dec_false fact76) (dec_true fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow142 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (323 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleUltrafilter.Space)), inferInstance, realises142⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleUltrafilter.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleUltrafilter.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 323 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact69)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact70)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact71)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact72)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact73)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact74)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact75)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact76)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact77)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact78)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact79)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact80)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact81)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact82)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact83))
-- 110001101000010: double-ultrafilter
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness153 : (T1Space TopologyByExample.DoubleUltrafilter.Space) ∧ (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.DoubleUltrafilter.Space) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.DoubleUltrafilter.Space)) ∧ (¬(TopologyByExample.KCSquare TopologyByExample.DoubleUltrafilter.Space)) ∧ (¬(T2Space TopologyByExample.DoubleUltrafilter.Space)) ∧ (CompactSpace TopologyByExample.DoubleUltrafilter.Space) ∧ (CountablyCompactSpace TopologyByExample.DoubleUltrafilter.Space) ∧ (¬(TopologyByExample.AnticompactSpace TopologyByExample.DoubleUltrafilter.Space)) ∧ (LocallyCompactSpace TopologyByExample.DoubleUltrafilter.Space) ∧ (¬(TopologyByExample.CoherentSpace TopologyByExample.DoubleUltrafilter.Space)) ∧ (¬(SequentialSpace TopologyByExample.DoubleUltrafilter.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.DoubleUltrafilter.Space)) ∧ (¬(FirstCountableTopology TopologyByExample.DoubleUltrafilter.Space)) ∧ (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DoubleUltrafilter.Space) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.DoubleUltrafilter.Space)) := ⟨Shared03.fact47, Shared03.fact56, Shared03.fact51, Shared03.fact52, Shared03.fact55, Shared03.fact44, Shared03.fact46, Shared03.fact41, Shared03.fact53, Shared03.fact40, Shared03.fact49, Shared03.fact50, Shared03.fact48, Shared03.fact54, Shared03.fact45⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises153 : Core.studyRow (TopologyByExample.DoubleUltrafilter.Space) = (fun i ↦ (8547 : Nat).testBit i.val) :=
  Core.mk_realises 8547 (dec_true Shared03.fact47) (dec_true Shared03.fact56) (dec_false Shared03.fact51) (dec_false Shared03.fact52) (dec_false Shared03.fact55) (dec_true Shared03.fact44) (dec_true Shared03.fact46) (dec_false Shared03.fact41) (dec_true Shared03.fact53) (dec_false Shared03.fact40) (dec_false Shared03.fact49) (dec_false Shared03.fact50) (dec_false Shared03.fact48) (dec_true Shared03.fact54) (dec_false Shared03.fact45)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow153 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (8547 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.DoubleUltrafilter.Space), inferInstance, realises153⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.DoubleUltrafilter.Space)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.DoubleUltrafilter.Space), inferInstance, ?_⟩
    exact Core.mk_realises 8547 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared03.fact47)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr Shared03.fact56)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact51)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr Shared03.fact52)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr Shared03.fact55)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared03.fact44)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared03.fact46)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact41)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr Shared03.fact53)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact40)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact49)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact50)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr Shared03.fact48)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr Shared03.fact54)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact45))
-- 111100000100000: sum(plane, double-novak)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness171 : (T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleNovak.Space))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleNovak.Space))) ∧ (TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleNovak.Space))) ∧ (TopologyByExample.KCSquare ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleNovak.Space))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (¬(CountablyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleNovak.Space))) ∧ (¬(SequentialSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (¬(FrechetUrysohnSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleNovak.Space)))) := ⟨fact85, fact89, fact90, fact92, fact94, fact96, fact97, fact98, fact102, fact103, fact106, fact108, fact110, fact111, fact112⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises171 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleNovak.Space)) = (fun i ↦ (527 : Nat).testBit i.val) :=
  Core.mk_realises 527 (dec_true fact85) (dec_true fact89) (dec_true fact90) (dec_true fact92) (dec_false fact94) (dec_false fact96) (dec_false fact97) (dec_false fact98) (dec_false fact102) (dec_true fact103) (dec_false fact106) (dec_false fact108) (dec_false fact110) (dec_false fact111) (dec_false fact112)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow171 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (527 : Nat).testBit i.val) := by
  first
  | exact ⟨((ℝ × ℝ) ⊕ (TopologyByExample.DoubleNovak.Space)), inferInstance, realises171⟩
  | let smallEquiv := (equivShrink.{0} ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleNovak.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleNovak.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 527 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact85)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact89)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact90)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact92)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact94)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact96)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact97)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact98)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact102)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact103)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact106)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact108)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact110)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact111)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact112))
-- 111100010100010: sum(misra-e0, double-novak)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness176 : (T1Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleNovak.Space))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleNovak.Space))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleNovak.Space))) ∧ (TopologyByExample.KCSquare ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleNovak.Space))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (TopologyByExample.AnticompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleNovak.Space))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleNovak.Space))) ∧ (¬(SequentialSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleNovak.Space))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleNovak.Space)))) := ⟨fact113, fact114, fact115, fact116, fact117, fact118, fact119, fact121, fact122, fact123, fact124, fact125, fact126, fact128, fact129⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises176 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleNovak.Space)) = (fun i ↦ (8847 : Nat).testBit i.val) :=
  Core.mk_realises 8847 (dec_true fact113) (dec_true fact114) (dec_true fact115) (dec_true fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_true fact121) (dec_false fact122) (dec_true fact123) (dec_false fact124) (dec_false fact125) (dec_false fact126) (dec_true fact128) (dec_false fact129)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow176 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (8847 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleNovak.Space)), inferInstance, realises176⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleNovak.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleNovak.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 8847 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact113)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact114)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact115)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact116)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact117)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact118)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact119)) (dec_true ((TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph).mpr fact121)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact122)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact123)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact124)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact125)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact126)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr fact128)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact129))
-- 111100100100000: sum(torus, double-novak)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness178 : (T1Space ((Circle × Circle) ⊕ (TopologyByExample.DoubleNovak.Space))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((Circle × Circle) ⊕ (TopologyByExample.DoubleNovak.Space))) ∧ (TopologyByExample.KCSpace ((Circle × Circle) ⊕ (TopologyByExample.DoubleNovak.Space))) ∧ (TopologyByExample.KCSquare ((Circle × Circle) ⊕ (TopologyByExample.DoubleNovak.Space))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (¬(CompactSpace ((Circle × Circle) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (CountablyCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.DoubleNovak.Space))) ∧ (¬(TopologyByExample.AnticompactSpace ((Circle × Circle) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (¬(LocallyCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (TopologyByExample.DoubleNovak.Space))) ∧ (¬(SequentialSpace ((Circle × Circle) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (¬(FrechetUrysohnSpace ((Circle × Circle) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((Circle × Circle) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((Circle × Circle) ⊕ (TopologyByExample.DoubleNovak.Space)))) := ⟨fact130, fact131, fact132, fact133, fact134, fact135, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises178 : Core.studyRow ((Circle × Circle) ⊕ (TopologyByExample.DoubleNovak.Space)) = (fun i ↦ (591 : Nat).testBit i.val) :=
  Core.mk_realises 591 (dec_true fact130) (dec_true fact131) (dec_true fact132) (dec_true fact133) (dec_false fact134) (dec_false fact135) (dec_true fact137) (dec_false fact138) (dec_false fact139) (dec_true fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow178 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (591 : Nat).testBit i.val) := by
  first
  | exact ⟨((Circle × Circle) ⊕ (TopologyByExample.DoubleNovak.Space)), inferInstance, realises178⟩
  | let smallEquiv := (equivShrink.{0} ((Circle × Circle) ⊕ (TopologyByExample.DoubleNovak.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((Circle × Circle) ⊕ (TopologyByExample.DoubleNovak.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 591 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact130)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact131)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact132)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact133)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact134)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact135)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact137)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact138)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact139)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact140)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact141)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact142)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact143)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact144)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact145))
-- 111100100100010: sum(double-novak, stone-cech-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness180 : (T1Space ((TopologyByExample.DoubleNovak.Space) ⊕ (Ultrafilter ℕ))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.DoubleNovak.Space) ⊕ (Ultrafilter ℕ))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.DoubleNovak.Space) ⊕ (Ultrafilter ℕ))) ∧ (TopologyByExample.KCSquare ((TopologyByExample.DoubleNovak.Space) ⊕ (Ultrafilter ℕ))) ∧ (¬(T2Space ((TopologyByExample.DoubleNovak.Space) ⊕ (Ultrafilter ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.DoubleNovak.Space) ⊕ (Ultrafilter ℕ)))) ∧ (CountablyCompactSpace ((TopologyByExample.DoubleNovak.Space) ⊕ (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.DoubleNovak.Space) ⊕ (Ultrafilter ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.DoubleNovak.Space) ⊕ (Ultrafilter ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.DoubleNovak.Space) ⊕ (Ultrafilter ℕ))) ∧ (¬(SequentialSpace ((TopologyByExample.DoubleNovak.Space) ⊕ (Ultrafilter ℕ)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.DoubleNovak.Space) ⊕ (Ultrafilter ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.DoubleNovak.Space) ⊕ (Ultrafilter ℕ)))) ∧ (TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.DoubleNovak.Space) ⊕ (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.DoubleNovak.Space) ⊕ (Ultrafilter ℕ)))) := ⟨fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises180 : Core.studyRow ((TopologyByExample.DoubleNovak.Space) ⊕ (Ultrafilter ℕ)) = (fun i ↦ (8783 : Nat).testBit i.val) :=
  Core.mk_realises 8783 (dec_true fact146) (dec_true fact147) (dec_true fact148) (dec_true fact149) (dec_false fact150) (dec_false fact151) (dec_true fact152) (dec_false fact153) (dec_false fact154) (dec_true fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_true fact159) (dec_false fact160)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow180 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (8783 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.DoubleNovak.Space) ⊕ (Ultrafilter ℕ)), inferInstance, realises180⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.DoubleNovak.Space) ⊕ (Ultrafilter ℕ))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.DoubleNovak.Space) ⊕ (Ultrafilter ℕ)), inferInstance, ?_⟩
    exact Core.mk_realises 8783 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact146)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact147)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact148)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact149)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact150)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact151)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact152)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact153)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact154)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact155)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact156)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact157)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact158)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr fact159)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact160))
-- 111100110100010: double-novak
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness183 : (T1Space TopologyByExample.DoubleNovak.Space) ∧ (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.DoubleNovak.Space) ∧ (TopologyByExample.KCSpace TopologyByExample.DoubleNovak.Space) ∧ (TopologyByExample.KCSquare TopologyByExample.DoubleNovak.Space) ∧ (¬(T2Space TopologyByExample.DoubleNovak.Space)) ∧ (¬(CompactSpace TopologyByExample.DoubleNovak.Space)) ∧ (CountablyCompactSpace TopologyByExample.DoubleNovak.Space) ∧ (TopologyByExample.AnticompactSpace TopologyByExample.DoubleNovak.Space) ∧ (¬(LocallyCompactSpace TopologyByExample.DoubleNovak.Space)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.DoubleNovak.Space) ∧ (¬(SequentialSpace TopologyByExample.DoubleNovak.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.DoubleNovak.Space)) ∧ (¬(FirstCountableTopology TopologyByExample.DoubleNovak.Space)) ∧ (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DoubleNovak.Space) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.DoubleNovak.Space)) := ⟨fact84, fact88, fact87, fact91, fact93, fact95, fact136, fact86, fact101, fact100, fact105, fact107, fact109, fact127, fact104⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises183 : Core.studyRow (TopologyByExample.DoubleNovak.Space) = (fun i ↦ (8911 : Nat).testBit i.val) :=
  Core.mk_realises 8911 (dec_true fact84) (dec_true fact88) (dec_true fact87) (dec_true fact91) (dec_false fact93) (dec_false fact95) (dec_true fact136) (dec_true fact86) (dec_false fact101) (dec_true fact100) (dec_false fact105) (dec_false fact107) (dec_false fact109) (dec_true fact127) (dec_false fact104)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow183 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (8911 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.DoubleNovak.Space), inferInstance, realises183⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.DoubleNovak.Space)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.DoubleNovak.Space), inferInstance, ?_⟩
    exact Core.mk_realises 8911 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact84)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact88)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact87)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact91)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact93)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact95)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact136)) (dec_true ((TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph).mpr fact86)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact101)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact100)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact105)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact107)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact109)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr fact127)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact104))
-- 111100110100011: double-tight-novak
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness184 : (T1Space TopologyByExample.DoubleTightNovak.Space) ∧ (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.DoubleTightNovak.Space) ∧ (TopologyByExample.KCSpace TopologyByExample.DoubleTightNovak.Space) ∧ (TopologyByExample.KCSquare TopologyByExample.DoubleTightNovak.Space) ∧ (¬(T2Space TopologyByExample.DoubleTightNovak.Space)) ∧ (¬(CompactSpace TopologyByExample.DoubleTightNovak.Space)) ∧ (CountablyCompactSpace TopologyByExample.DoubleTightNovak.Space) ∧ (TopologyByExample.AnticompactSpace TopologyByExample.DoubleTightNovak.Space) ∧ (¬(LocallyCompactSpace TopologyByExample.DoubleTightNovak.Space)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.DoubleTightNovak.Space) ∧ (¬(SequentialSpace TopologyByExample.DoubleTightNovak.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.DoubleTightNovak.Space)) ∧ (¬(FirstCountableTopology TopologyByExample.DoubleTightNovak.Space)) ∧ (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DoubleTightNovak.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.DoubleTightNovak.Space) := ⟨fact161, fact164, fact163, fact165, fact166, fact168, fact169, fact162, fact172, fact171, fact174, fact175, fact176, fact177, fact178⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises184 : Core.studyRow (TopologyByExample.DoubleTightNovak.Space) = (fun i ↦ (25295 : Nat).testBit i.val) :=
  Core.mk_realises 25295 (dec_true fact161) (dec_true fact164) (dec_true fact163) (dec_true fact165) (dec_false fact166) (dec_false fact168) (dec_true fact169) (dec_true fact162) (dec_false fact172) (dec_true fact171) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_true fact177) (dec_true fact178)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow184 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (25295 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.DoubleTightNovak.Space), inferInstance, realises184⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.DoubleTightNovak.Space)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.DoubleTightNovak.Space), inferInstance, ?_⟩
    exact Core.mk_realises 25295 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact161)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact164)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact163)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact165)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact166)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact168)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact169)) (dec_true ((TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph).mpr fact162)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact172)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact171)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact174)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact175)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact176)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr fact177)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact178))
end TopologyByExample.Slices.WeakSeparation.Witnesses
