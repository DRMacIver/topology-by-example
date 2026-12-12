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
public import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
import TopologyByExample.Spaces.DoubleEndpointUS
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.MultiFan
public import TopologyByExample.Spaces.NoetherianMAD
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakNotNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.NovakSpace
public import TopologyByExample.Spaces.OddEven
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePlusOneDoubledEndpoint
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.Telophase
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedRetracts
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
import TopologyByExample.Theorems.CoverMorePara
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
namespace TopologyByExample.Slices.WeakSeparation.Witnesses
open TopologyByExample.Slices.WeakSeparation.Witnesses.Core
private noncomputable abbrev sp0 := (TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)
private noncomputable abbrev sp1 := (TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)
private noncomputable abbrev sp2 := (TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space))
private noncomputable abbrev sp3 := (TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)
private noncomputable abbrev sp4 := (TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space))
private noncomputable abbrev sp5 := (TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp6 := (TopologyByExample.MultiFan) ⊕ (TopologyByExample.NovakSpace.Carrier)
private noncomputable abbrev sp7 := (ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space)
private noncomputable abbrev sp8 := (ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space)
private noncomputable abbrev sp9 := TopologyByExample.ClosedExtension TopologyByExample.OmegaOne
private noncomputable abbrev sp10 := (ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.Telophase)
private noncomputable abbrev sp11 := (ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.MultiFan)
private noncomputable abbrev sp12 := (ℝ × ℝ) ⊕ (TopologyByExample.NovakSpace.Carrier)
private theorem fact0 : ¬(T1Space (sp11)) :=
  propLogic40 _ _ _ Shared00.fact165 («conditional_rule.sum-t1» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.MultiFan)))
private theorem fact1 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp11)) :=
  propLogic39 _ _ _ Shared01.fact68 («conditional_rule.sum-unique-sequential-limits» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.MultiFan)))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic39 _ _ _ Shared01.fact62 («conditional_rule.sum-kc-space» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.MultiFan)))
private theorem fact3 : ¬(TopologyByExample.KCSquare (sp11)) :=
  propLogic39 _ _ _ Shared01.fact63 («conditional_rule.sum-kc-square» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.MultiFan)))
private theorem fact4 : ¬(T2Space (sp11)) :=
  propLogic39 _ _ _ Shared01.fact67 («conditional_rule.sum-t2» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.MultiFan)))
private theorem fact5 : ¬(CompactSpace (sp11)) :=
  propLogic40 _ _ _ Shared00.fact140 («conditional_rule.sum-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.MultiFan)))
private theorem fact6 : ¬(CountablyCompactSpace (sp11)) :=
  propLogic40 _ _ _ Shared00.fact144 («conditional_rule.sum-countably-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.MultiFan)))
private theorem fact7 : ¬(TopologyByExample.AnticompactSpace (sp11)) :=
  propLogic39 _ _ _ Shared01.fact51 («conditional_rule.sum-anticompact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.MultiFan)))
private theorem fact8 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic39 _ _ _ Shared01.fact58 («conditional_rule.sum-locally-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.MultiFan)))
private theorem fact9 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic39 _ _ _ Shared01.fact50 («conditional_rule.sum-coherent» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.MultiFan)))
private theorem fact10 : SequentialSpace (sp11) :=
  propLogic38 _ _ _ Shared00.fact159 Shared01.fact64 («conditional_rule.sum-sequential» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.MultiFan)))
private theorem fact11 : FrechetUrysohnSpace (sp11) :=
  propLogic38 _ _ _ Shared00.fact148 Shared01.fact61 («conditional_rule.sum-frechet-urysohn» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.MultiFan)))
private theorem fact12 : FirstCountableTopology (sp11) :=
  propLogic38 _ _ _ Shared00.fact147 Shared01.fact57 («conditional_rule.sum-first-countable» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.MultiFan)))
private theorem fact13 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp11)) :=
  propLogic39 _ _ _ Shared01.fact65 («conditional_rule.sum-sequentially-discrete» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.MultiFan)))
private theorem fact14 : TopologyByExample.CountablyTightSpace (sp11) :=
  propLogic38 _ _ _ Shared00.fact143 Shared01.fact55 («conditional_rule.sum-countable-tightness» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.MultiFan)))
private theorem fact15 : ¬(T1Space (sp8)) :=
  propLogic40 _ _ _ Shared00.fact165 («conditional_rule.sum-t1» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact16 : ¬(T1Space (sp4)) :=
  propLogic39 _ _ _ fact15 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (sp8)))
private theorem fact17 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp8)) :=
  propLogic39 _ _ _ Shared03.fact182 («conditional_rule.sum-unique-sequential-limits» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact18 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp4)) :=
  propLogic39 _ _ _ fact17 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.Telophase)) (Y := (sp8)))
private theorem fact19 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic39 _ _ _ Shared03.fact176 («conditional_rule.sum-kc-space» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact20 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic39 _ _ _ fact19 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp8)))
private theorem fact21 : ¬(TopologyByExample.KCSquare (sp8)) :=
  propLogic39 _ _ _ Shared03.fact178 («conditional_rule.sum-kc-square» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact22 : ¬(TopologyByExample.KCSquare (sp4)) :=
  propLogic39 _ _ _ fact21 («conditional_rule.sum-kc-square» (X := (TopologyByExample.Telophase)) (Y := (sp8)))
private theorem fact23 : ¬(T2Space (sp8)) :=
  propLogic39 _ _ _ Shared03.fact177 («conditional_rule.sum-t2» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact24 : ¬(T2Space (sp4)) :=
  propLogic39 _ _ _ fact23 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp8)))
private theorem fact25 : ¬(CompactSpace (sp8)) :=
  propLogic40 _ _ _ Shared00.fact140 («conditional_rule.sum-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact26 : ¬(CompactSpace (sp4)) :=
  propLogic39 _ _ _ fact25 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (sp8)))
private theorem fact27 : ¬(CountablyCompactSpace (sp8)) :=
  propLogic40 _ _ _ Shared00.fact144 («conditional_rule.sum-countably-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact28 : ¬(CountablyCompactSpace (sp4)) :=
  propLogic39 _ _ _ fact27 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Telophase)) (Y := (sp8)))
private theorem fact29 : ¬(TopologyByExample.AnticompactSpace (sp8)) :=
  propLogic39 _ _ _ Shared03.fact164 («conditional_rule.sum-anticompact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact30 : ¬(TopologyByExample.AnticompactSpace (sp4)) :=
  propLogic39 _ _ _ fact29 («conditional_rule.sum-anticompact» (X := (TopologyByExample.Telophase)) (Y := (sp8)))
private theorem fact31 : LocallyCompactSpace (sp8) :=
  propLogic38 _ _ _ Shared00.fact157 Shared03.fact179 («conditional_rule.sum-locally-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact32 : LocallyCompactSpace (sp4) :=
  propLogic38 _ _ _ Shared02.fact210 fact31 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp8)))
private theorem fact33 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic40 _ _ _ Shared02.fact198 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp8)))
private theorem fact34 : ¬(SequentialSpace (sp8)) :=
  propLogic39 _ _ _ Shared03.fact161 («conditional_rule.sum-sequential» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact35 : ¬(SequentialSpace (sp4)) :=
  propLogic39 _ _ _ fact34 («conditional_rule.sum-sequential» (X := (TopologyByExample.Telophase)) (Y := (sp8)))
private theorem fact36 : ¬(FrechetUrysohnSpace (sp8)) :=
  propLogic39 _ _ _ Shared03.fact173 («conditional_rule.sum-frechet-urysohn» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact37 : ¬(FrechetUrysohnSpace (sp4)) :=
  propLogic39 _ _ _ fact36 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Telophase)) (Y := (sp8)))
private theorem fact38 : ¬(FirstCountableTopology (sp8)) :=
  propLogic39 _ _ _ Shared03.fact174 («conditional_rule.sum-first-countable» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact39 : ¬(FirstCountableTopology (sp4)) :=
  propLogic39 _ _ _ fact38 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp8)))
private theorem fact40 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp8)) :=
  propLogic39 _ _ _ Shared03.fact181 («conditional_rule.sum-sequentially-discrete» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact41 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp4)) :=
  propLogic39 _ _ _ fact40 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.Telophase)) (Y := (sp8)))
private theorem fact42 : TopologyByExample.CountablyTightSpace (sp8) :=
  propLogic38 _ _ _ Shared00.fact143 Shared03.fact169 («conditional_rule.sum-countable-tightness» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact43 : TopologyByExample.CountablyTightSpace (sp4) :=
  propLogic38 _ _ _ Shared02.fact204 fact42 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Telophase)) (Y := (sp8)))
private theorem fact44 : ¬(T1Space (sp7)) :=
  propLogic40 _ _ _ Shared00.fact165 («conditional_rule.sum-t1» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact45 : ¬(T1Space (sp2)) :=
  propLogic39 _ _ _ fact44 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (sp7)))
private theorem fact46 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp7)) :=
  propLogic40 _ _ _ Shared00.fact171 («conditional_rule.sum-unique-sequential-limits» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact47 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp2)) :=
  propLogic39 _ _ _ fact46 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.Telophase)) (Y := (sp7)))
private theorem fact48 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic40 _ _ _ Shared00.fact152 («conditional_rule.sum-kc-space» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact49 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic39 _ _ _ fact48 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp7)))
private theorem fact50 : ¬(TopologyByExample.KCSquare (sp7)) :=
  propLogic40 _ _ _ Shared00.fact153 («conditional_rule.sum-kc-square» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact51 : ¬(TopologyByExample.KCSquare (sp2)) :=
  propLogic39 _ _ _ fact50 («conditional_rule.sum-kc-square» (X := (TopologyByExample.Telophase)) (Y := (sp7)))
private theorem fact52 : ¬(T2Space (sp7)) :=
  propLogic40 _ _ _ Shared00.fact170 («conditional_rule.sum-t2» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact53 : ¬(T2Space (sp2)) :=
  propLogic39 _ _ _ fact52 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp7)))
private theorem fact54 : ¬(CompactSpace (sp7)) :=
  propLogic40 _ _ _ Shared00.fact140 («conditional_rule.sum-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact55 : ¬(CompactSpace (sp2)) :=
  propLogic39 _ _ _ fact54 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (sp7)))
private theorem fact56 : ¬(CountablyCompactSpace (sp7)) :=
  propLogic40 _ _ _ Shared00.fact144 («conditional_rule.sum-countably-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact57 : ¬(CountablyCompactSpace (sp2)) :=
  propLogic39 _ _ _ fact56 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Telophase)) (Y := (sp7)))
private theorem fact58 : ¬(TopologyByExample.AnticompactSpace (sp7)) :=
  propLogic39 _ _ _ Shared03.fact94 («conditional_rule.sum-anticompact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact59 : ¬(TopologyByExample.AnticompactSpace (sp2)) :=
  propLogic39 _ _ _ fact58 («conditional_rule.sum-anticompact» (X := (TopologyByExample.Telophase)) (Y := (sp7)))
private theorem fact60 : LocallyCompactSpace (sp7) :=
  propLogic38 _ _ _ Shared00.fact157 Shared03.fact108 («conditional_rule.sum-locally-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact61 : LocallyCompactSpace (sp2) :=
  propLogic38 _ _ _ Shared02.fact210 fact60 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp7)))
private theorem fact62 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic40 _ _ _ Shared02.fact198 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp7)))
private theorem fact63 : SequentialSpace (sp7) :=
  propLogic38 _ _ _ Shared00.fact159 Shared03.fact98 («conditional_rule.sum-sequential» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact64 : SequentialSpace (sp2) :=
  propLogic38 _ _ _ Shared02.fact212 fact63 («conditional_rule.sum-sequential» (X := (TopologyByExample.Telophase)) (Y := (sp7)))
private theorem fact65 : ¬(FrechetUrysohnSpace (sp7)) :=
  propLogic39 _ _ _ Shared03.fact103 («conditional_rule.sum-frechet-urysohn» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact66 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic39 _ _ _ fact65 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Telophase)) (Y := (sp7)))
private theorem fact67 : ¬(FirstCountableTopology (sp7)) :=
  propLogic39 _ _ _ Shared03.fact104 («conditional_rule.sum-first-countable» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact68 : ¬(FirstCountableTopology (sp2)) :=
  propLogic39 _ _ _ fact67 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp7)))
private theorem fact69 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp7)) :=
  propLogic39 _ _ _ Shared03.fact111 («conditional_rule.sum-sequentially-discrete» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact70 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp2)) :=
  propLogic39 _ _ _ fact69 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.Telophase)) (Y := (sp7)))
private theorem fact71 : TopologyByExample.CountablyTightSpace (sp7) :=
  propLogic38 _ _ _ Shared00.fact143 Shared03.fact99 («conditional_rule.sum-countable-tightness» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact72 : TopologyByExample.CountablyTightSpace (sp2) :=
  propLogic38 _ _ _ Shared02.fact204 fact71 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Telophase)) (Y := (sp7)))
private theorem fact73 : ¬(T1Space (sp10)) :=
  propLogic40 _ _ _ Shared00.fact165 («conditional_rule.sum-t1» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.Telophase)))
private theorem fact74 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp10)) :=
  propLogic40 _ _ _ Shared00.fact171 («conditional_rule.sum-unique-sequential-limits» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.Telophase)))
private theorem fact75 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic40 _ _ _ Shared00.fact152 («conditional_rule.sum-kc-space» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.Telophase)))
private theorem fact76 : ¬(TopologyByExample.KCSquare (sp10)) :=
  propLogic40 _ _ _ Shared00.fact153 («conditional_rule.sum-kc-square» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.Telophase)))
private theorem fact77 : ¬(T2Space (sp10)) :=
  propLogic40 _ _ _ Shared00.fact170 («conditional_rule.sum-t2» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.Telophase)))
private theorem fact78 : ¬(CompactSpace (sp10)) :=
  propLogic40 _ _ _ Shared00.fact140 («conditional_rule.sum-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.Telophase)))
private theorem fact79 : ¬(CountablyCompactSpace (sp10)) :=
  propLogic40 _ _ _ Shared00.fact144 («conditional_rule.sum-countably-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.Telophase)))
private theorem fact80 : ¬(TopologyByExample.AnticompactSpace (sp10)) :=
  propLogic39 _ _ _ Shared02.fact199 («conditional_rule.sum-anticompact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.Telophase)))
private theorem fact81 : LocallyCompactSpace (sp10) :=
  propLogic38 _ _ _ Shared00.fact157 Shared02.fact210 («conditional_rule.sum-locally-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.Telophase)))
private theorem fact82 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic39 _ _ _ Shared02.fact198 («conditional_rule.sum-coherent» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.Telophase)))
private theorem fact83 : SequentialSpace (sp10) :=
  propLogic38 _ _ _ Shared00.fact159 Shared02.fact212 («conditional_rule.sum-sequential» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.Telophase)))
private theorem fact84 : FrechetUrysohnSpace (sp10) :=
  propLogic38 _ _ _ Shared00.fact148 Shared02.fact207 («conditional_rule.sum-frechet-urysohn» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.Telophase)))
private theorem fact85 : FirstCountableTopology (sp10) :=
  propLogic38 _ _ _ Shared00.fact147 Shared02.fact206 («conditional_rule.sum-first-countable» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.Telophase)))
private theorem fact86 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp10)) :=
  propLogic40 _ _ _ Shared00.fact164 («conditional_rule.sum-sequentially-discrete» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.Telophase)))
private theorem fact87 : TopologyByExample.CountablyTightSpace (sp10) :=
  propLogic38 _ _ _ Shared00.fact143 Shared02.fact204 («conditional_rule.sum-countable-tightness» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.Telophase)))
private theorem fact88 : TopologyByExample.CoherentSpace (sp8) :=
  propLogic38 _ _ _ Shared00.fact139 Shared03.fact165 («conditional_rule.sum-coherent» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact89 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic38 _ _ _ Shared00.fact139 Shared03.fact97 («conditional_rule.sum-coherent» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact90 : ¬(T1Space (sp5)) :=
  propLogic65 _ _ _ Shared03.fact252 («conditional_rule.sum-t1» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact91 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp5)) :=
  propLogic65 _ _ _ Shared03.fact256 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact92 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic65 _ _ _ Shared03.fact242 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact93 : ¬(TopologyByExample.KCSquare (sp5)) :=
  propLogic65 _ _ _ Shared03.fact244 («conditional_rule.sum-kc-square» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact94 : ¬(T2Space (sp5)) :=
  propLogic65 _ _ _ Shared03.fact254 («conditional_rule.sum-t2» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact95 : ¬(CompactSpace (sp5)) :=
  propLogic66 _ _ _ Shared01.fact75 («conditional_rule.sum-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact96 : CountablyCompactSpace (sp5) :=
  propLogic67 _ _ _ Shared01.fact79 Shared03.fact236 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact97 : ¬(TopologyByExample.AnticompactSpace (sp5)) :=
  propLogic65 _ _ _ Shared01.fact137 («conditional_rule.sum-anticompact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact98 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic66 _ _ _ Shared01.fact88 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact99 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic65 _ _ _ Shared03.fact228 («conditional_rule.sum-coherent» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact100 : ¬(SequentialSpace (sp5)) :=
  propLogic66 _ _ _ Shared01.fact83 («conditional_rule.sum-sequential» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact101 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic66 _ _ _ Shared01.fact84 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact102 : ¬(FirstCountableTopology (sp5)) :=
  propLogic66 _ _ _ Shared01.fact82 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact103 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp5)) :=
  propLogic65 _ _ _ Shared01.fact153 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact104 : ¬(TopologyByExample.CountablyTightSpace (sp5)) :=
  propLogic66 _ _ _ Shared01.fact78 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.PosetTwoZeros)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition105 : Nonempty TopologyByExample.OmegaOne := by
  have h213 : Nonempty TopologyByExample.OmegaOne := inferInstance
  exact h213
private theorem fact106 : ¬(T1Space (sp9)) :=
  have _h214 : Nonempty TopologyByExample.OmegaOne := condition105
  propLogic80 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.OmegaOne)))
private theorem fact107 : ¬(T1Space (sp1)) :=
  propLogic39 _ _ _ fact106 («conditional_rule.sum-t1» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (sp9)))
private theorem fact108 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp1)) :=
  propLogic40 _ _ _ Shared03.fact182 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (sp9)))
private theorem fact109 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic40 _ _ _ Shared03.fact176 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (sp9)))
private theorem fact110 : ¬(TopologyByExample.KCSquare (sp1)) :=
  propLogic40 _ _ _ Shared03.fact178 («conditional_rule.sum-kc-square» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (sp9)))
private theorem fact111 : ¬(T2Space (sp1)) :=
  propLogic40 _ _ _ Shared03.fact177 («conditional_rule.sum-t2» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (sp9)))
private theorem fact112 : ¬(CompactSpace (sp9)) :=
  propLogic81 _ _ Shared02.fact92 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact113 : ¬(CompactSpace (sp1)) :=
  propLogic39 _ _ _ fact112 («conditional_rule.sum-compact» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (sp9)))
private theorem fact114 : CountablyCompactSpace (sp9) :=
  propLogic26 _ _ Shared02.fact96 («conditional_rule.closed-extension-countably-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact115 : CountablyCompactSpace (sp1) :=
  propLogic38 _ _ _ Shared03.fact170 fact114 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (sp9)))
private theorem fact116 : ¬(TopologyByExample.AnticompactSpace (sp1)) :=
  propLogic40 _ _ _ Shared03.fact164 («conditional_rule.sum-anticompact» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (sp9)))
private theorem fact117 : LocallyCompactSpace (sp9) :=
  propLogic26 _ _ Shared02.fact101 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact118 : LocallyCompactSpace (sp1) :=
  propLogic38 _ _ _ Shared03.fact179 fact117 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (sp9)))
private theorem fact119 : TopologyByExample.CoherentSpace TopologyByExample.OmegaOne :=
  propLogic0 _ _ Shared02.fact98 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.OmegaOne)))
private theorem fact120 : TopologyByExample.CoherentSpace (sp9) :=
  propLogic26 _ _ fact119 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.OmegaOne)))
private theorem fact121 : TopologyByExample.CoherentSpace (sp1) :=
  propLogic38 _ _ _ Shared03.fact165 fact120 («conditional_rule.sum-coherent» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (sp9)))
private theorem fact122 : ¬(SequentialSpace (sp1)) :=
  propLogic40 _ _ _ Shared03.fact161 («conditional_rule.sum-sequential» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (sp9)))
private theorem fact123 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic40 _ _ _ Shared03.fact173 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (sp9)))
private theorem fact124 : ¬(FirstCountableTopology (sp1)) :=
  propLogic40 _ _ _ Shared03.fact174 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (sp9)))
private theorem fact125 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp1)) :=
  propLogic40 _ _ _ Shared03.fact181 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (sp9)))
private theorem fact126 : SequentialSpace TopologyByExample.OmegaOne :=
  propLogic1 _ _ Shared02.fact87 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.OmegaOne)))
private theorem fact127 : TopologyByExample.CountablyTightSpace TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact126 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.OmegaOne)))
private theorem fact128 : TopologyByExample.CountablyTightSpace (sp9) :=
  propLogic82 _ _ fact127 («conditional_rule.closed-extension-countable-tightness» (X := (TopologyByExample.OmegaOne)))
private theorem fact129 : TopologyByExample.CountablyTightSpace (sp1) :=
  propLogic38 _ _ _ Shared03.fact169 fact128 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (sp9)))
private theorem fact130 : ¬(T1Space (sp0)) :=
  propLogic39 _ _ _ fact106 («conditional_rule.sum-t1» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact131 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp9)) :=
  propLogic12 _ _ fact106 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (sp9)))
private theorem fact132 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp0)) :=
  propLogic39 _ _ _ fact131 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact133 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have _h269 : Nonempty TopologyByExample.OmegaOne := condition105
  propLogic80 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.OmegaOne)))
private theorem fact134 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic39 _ _ _ fact133 («conditional_rule.sum-kc-space» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact135 : ¬(TopologyByExample.KCSquare (sp9)) :=
  propLogic12 _ _ fact133 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (sp9)))
private theorem fact136 : ¬(TopologyByExample.KCSquare (sp0)) :=
  propLogic39 _ _ _ fact135 («conditional_rule.sum-kc-square» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact137 : ¬(T2Space (sp9)) :=
  have _h278 : Nonempty TopologyByExample.OmegaOne := condition105
  propLogic80 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.OmegaOne)))
private theorem fact138 : ¬(T2Space (sp0)) :=
  propLogic39 _ _ _ fact137 («conditional_rule.sum-t2» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact139 : ¬(CompactSpace (sp0)) :=
  propLogic39 _ _ _ fact112 («conditional_rule.sum-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact140 : CountablyCompactSpace (sp0) :=
  propLogic38 _ _ _ Shared03.fact100 fact114 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact141 : ¬(TopologyByExample.AnticompactSpace (sp0)) :=
  propLogic40 _ _ _ Shared03.fact94 («conditional_rule.sum-anticompact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact142 : LocallyCompactSpace (sp0) :=
  propLogic38 _ _ _ Shared03.fact108 fact117 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact143 : TopologyByExample.CoherentSpace (sp0) :=
  propLogic38 _ _ _ Shared03.fact97 fact120 («conditional_rule.sum-coherent» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact144 : SequentialSpace (sp9) :=
  propLogic82 _ _ fact126 («conditional_rule.closed-extension-sequential» (X := (TopologyByExample.OmegaOne)))
private theorem fact145 : SequentialSpace (sp0) :=
  propLogic38 _ _ _ Shared03.fact98 fact144 («conditional_rule.sum-sequential» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact146 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic40 _ _ _ Shared03.fact103 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact147 : ¬(FirstCountableTopology (sp0)) :=
  propLogic40 _ _ _ Shared03.fact104 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact148 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp0)) :=
  propLogic40 _ _ _ Shared03.fact111 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact149 : TopologyByExample.CountablyTightSpace (sp0) :=
  propLogic38 _ _ _ Shared03.fact99 fact128 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact150 : ¬(T1Space (sp3)) :=
  propLogic39 _ _ _ fact106 («conditional_rule.sum-t1» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp9)))
private theorem fact151 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp3)) :=
  propLogic39 _ _ _ fact131 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp9)))
private theorem fact152 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic39 _ _ _ fact133 («conditional_rule.sum-kc-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp9)))
private theorem fact153 : ¬(TopologyByExample.KCSquare (sp3)) :=
  propLogic39 _ _ _ fact135 («conditional_rule.sum-kc-square» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp9)))
private theorem fact154 : ¬(T2Space (sp3)) :=
  propLogic39 _ _ _ fact137 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp9)))
private theorem fact155 : ¬(CompactSpace (sp3)) :=
  propLogic39 _ _ _ fact112 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp9)))
private theorem fact156 : CountablyCompactSpace (sp3) :=
  propLogic38 _ _ _ Shared02.fact72 fact114 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp9)))
private theorem fact157 : ¬(TopologyByExample.AnticompactSpace (sp3)) :=
  propLogic40 _ _ _ Shared02.fact62 («conditional_rule.sum-anticompact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp9)))
private theorem fact158 : LocallyCompactSpace (sp3) :=
  propLogic38 _ _ _ Shared02.fact79 fact117 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp9)))
private theorem fact159 : TopologyByExample.CoherentSpace (sp3) :=
  propLogic38 _ _ _ Shared02.fact65 fact120 («conditional_rule.sum-coherent» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp9)))
private theorem fact160 : SequentialSpace (sp3) :=
  propLogic38 _ _ _ Shared02.fact70 fact144 («conditional_rule.sum-sequential» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp9)))
private theorem fact161 : FrechetUrysohnSpace (sp9) :=
  propLogic82 _ _ Shared02.fact87 («conditional_rule.closed-extension-frechet-urysohn» (X := (TopologyByExample.OmegaOne)))
private theorem fact162 : FrechetUrysohnSpace (sp3) :=
  propLogic38 _ _ _ Shared02.fact69 fact161 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp9)))
private theorem fact163 : ¬(FirstCountableTopology (sp3)) :=
  propLogic40 _ _ _ Shared02.fact75 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp9)))
private theorem fact164 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp3)) :=
  propLogic40 _ _ _ Shared02.fact80 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp9)))
private theorem fact165 : TopologyByExample.CountablyTightSpace (sp3) :=
  propLogic38 _ _ _ Shared02.fact71 fact128 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp9)))
private theorem fact166 : ¬(TopologyByExample.AnticompactSpace (sp9)) :=
  propLogic81 _ _ Shared02.fact91 («conditional_rule.closed-extension-anticompact» (X := (TopologyByExample.OmegaOne)))
private theorem fact167 : FirstCountableTopology (sp9) :=
  propLogic26 _ _ Shared02.fact86 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.OmegaOne)))
private theorem fact168 : TopologyByExample.HasNontrivialConvergentSequence (sp9) :=
  propLogic82 _ _ Shared02.fact97 («conditional_rule.closed-extension-has-nontrivial-convergent-sequence» (X := (TopologyByExample.OmegaOne)))
private theorem fact169 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp9)) :=
  propLogic48 _ _ fact168 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (sp9)))
private theorem fact170 : T1Space (sp6) :=
  propLogic67 _ _ _ Shared01.fact66 Shared01.fact90 («conditional_rule.sum-t1» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact171 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp6)) :=
  propLogic66 _ _ _ Shared01.fact68 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact172 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic66 _ _ _ Shared01.fact62 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact173 : ¬(TopologyByExample.KCSquare (sp6)) :=
  propLogic66 _ _ _ Shared01.fact63 («conditional_rule.sum-kc-square» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact174 : ¬(T2Space (sp6)) :=
  propLogic66 _ _ _ Shared01.fact67 («conditional_rule.sum-t2» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact175 : ¬(CompactSpace (sp6)) :=
  propLogic65 _ _ _ Shared01.fact75 («conditional_rule.sum-compact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact176 : CountablyCompactSpace (sp6) :=
  propLogic67 _ _ _ Shared01.fact56 Shared01.fact79 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact177 : ¬(TopologyByExample.AnticompactSpace (sp6)) :=
  propLogic66 _ _ _ Shared01.fact51 («conditional_rule.sum-anticompact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact178 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic66 _ _ _ Shared01.fact58 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact179 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic66 _ _ _ Shared01.fact50 («conditional_rule.sum-coherent» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact180 : ¬(SequentialSpace (sp6)) :=
  propLogic65 _ _ _ Shared01.fact83 («conditional_rule.sum-sequential» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact181 : ¬(FrechetUrysohnSpace (sp6)) :=
  propLogic65 _ _ _ Shared01.fact84 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact182 : ¬(FirstCountableTopology (sp6)) :=
  propLogic65 _ _ _ Shared01.fact82 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact183 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp6)) :=
  propLogic66 _ _ _ Shared01.fact65 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact184 : ¬(TopologyByExample.CountablyTightSpace (sp6)) :=
  propLogic65 _ _ _ Shared01.fact78 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact185 : T1Space TopologyByExample.OmegaOnePlusOneDoubledEndpoint := TopologyByExample.OmegaOnePlusOneDoubledEndpoint.t1Space
private theorem fact186 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint := TopologyByExample.OmegaOnePlusOneDoubledEndpoint.uniqueSequentialLimitsSpace
private theorem fact187 : ¬(TopologyByExample.CoherentSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint) := TopologyByExample.OmegaOnePlusOneDoubledEndpoint.not_coherentSpace
private theorem fact188 : ¬(TopologyByExample.KCSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint) :=
  propLogic12 _ _ fact187 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.OmegaOnePlusOneDoubledEndpoint)))
private theorem fact189 : ¬(TopologyByExample.KCSquare TopologyByExample.OmegaOnePlusOneDoubledEndpoint) :=
  propLogic12 _ _ fact188 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.OmegaOnePlusOneDoubledEndpoint)))
private theorem fact190 : ¬(TopologyByExample.ClosedRetracts TopologyByExample.OmegaOnePlusOneDoubledEndpoint) := TopologyByExample.WithOrigins.not_closedRetracts
private theorem fact191 : ¬(T2Space TopologyByExample.OmegaOnePlusOneDoubledEndpoint) :=
  propLogic12 _ _ fact190 (fun _ ↦ «conditional_rule.t2-implies-closed-retracts» (X := (TopologyByExample.OmegaOnePlusOneDoubledEndpoint)))
private theorem fact192 : CompactSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint := TopologyByExample.OmegaOnePlusOneDoubledEndpoint.compactSpace
private theorem fact193 : CountablyCompactSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint :=
  propLogic1 _ _ fact192 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OmegaOnePlusOneDoubledEndpoint)))
private theorem fact194 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint) :=
  propLogic2 _ _ fact187 (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.OmegaOnePlusOneDoubledEndpoint)))
private theorem fact195 : LocallyCompactSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint := TopologyByExample.OmegaOnePlusOneDoubledEndpoint.locallyCompactSpace
private theorem fact196 : ¬(SequentialSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint) := TopologyByExample.OmegaOnePlusOneDoubledEndpoint.not_sequentialSpace
private theorem fact197 : ¬(FrechetUrysohnSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint) :=
  propLogic2 _ _ fact196 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.OmegaOnePlusOneDoubledEndpoint)))
private theorem fact198 : ¬(FirstCountableTopology TopologyByExample.OmegaOnePlusOneDoubledEndpoint) :=
  propLogic2 _ _ fact197 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.OmegaOnePlusOneDoubledEndpoint)))
private theorem fact199 : SeqCompactSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint := TopologyByExample.OmegaOnePlusOneDoubledEndpoint.seqCompactSpace
private theorem fact200 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint) := TopologyByExample.CoverMore.endpoint
private theorem fact201 : ¬(Finite TopologyByExample.OmegaOnePlusOneDoubledEndpoint) :=
  propLogic2 _ _ fact200 (fun _ ↦ «conditional_rule.finite-implies-hereditarily-paracompact» (X := (TopologyByExample.OmegaOnePlusOneDoubledEndpoint)))
private theorem fact202 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint) :=
  propLogic3 _ _ _ fact199 fact201 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.OmegaOnePlusOneDoubledEndpoint)))
private theorem fact203 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint) := TopologyByExample.OmegaOnePlusOneDoubledEndpoint.not_countablyTightSpace
private theorem fact204 : T1Space (sp12) :=
  propLogic38 _ _ _ Shared01.fact131 Shared01.fact90 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact205 : TopologyByExample.UniqueSequentialLimitsSpace (sp12) :=
  propLogic38 _ _ _ Shared01.fact134 Shared01.fact91 («conditional_rule.sum-unique-sequential-limits» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact206 : TopologyByExample.KCSpace (sp12) :=
  propLogic38 _ _ _ Shared01.fact104 Shared01.fact85 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact207 : TopologyByExample.KCSquare (sp12) :=
  propLogic38 _ _ _ Shared01.fact124 Shared01.fact86 («conditional_rule.sum-kc-square» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact208 : T2Space (sp12) :=
  propLogic38 _ _ _ Shared01.fact103 Shared01.fact81 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact209 : ¬(CompactSpace (sp12)) :=
  propLogic39 _ _ _ Shared01.fact75 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact210 : ¬(CountablyCompactSpace (sp12)) :=
  propLogic40 _ _ _ Shared01.fact116 («conditional_rule.sum-countably-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact211 : ¬(TopologyByExample.AnticompactSpace (sp12)) :=
  propLogic40 _ _ _ Shared01.fact100 («conditional_rule.sum-anticompact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact212 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic39 _ _ _ Shared01.fact88 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact213 : TopologyByExample.CoherentSpace (sp12) :=
  propLogic38 _ _ _ Shared01.fact105 Shared01.fact73 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact214 : ¬(SequentialSpace (sp12)) :=
  propLogic39 _ _ _ Shared01.fact83 («conditional_rule.sum-sequential» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact215 : ¬(FrechetUrysohnSpace (sp12)) :=
  propLogic39 _ _ _ Shared01.fact84 («conditional_rule.sum-frechet-urysohn» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact216 : ¬(FirstCountableTopology (sp12)) :=
  propLogic39 _ _ _ Shared01.fact82 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact217 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp12)) :=
  propLogic40 _ _ _ Shared01.fact129 («conditional_rule.sum-sequentially-discrete» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact218 : ¬(TopologyByExample.CountablyTightSpace (sp12)) :=
  propLogic39 _ _ _ Shared01.fact78 («conditional_rule.sum-countable-tightness» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NovakSpace.Carrier)))
-- 000000000011101: sum(odd-even, multi-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness4 : (¬(T1Space ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.MultiFan)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.MultiFan)))) ∧ (¬(TopologyByExample.KCSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.MultiFan)))) ∧ (¬(TopologyByExample.KCSquare ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.MultiFan)))) ∧ (¬(T2Space ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.MultiFan)))) ∧ (¬(CompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.MultiFan)))) ∧ (¬(CountablyCompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.MultiFan)))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.MultiFan)))) ∧ (¬(LocallyCompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.MultiFan)))) ∧ (¬(TopologyByExample.CoherentSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.MultiFan)))) ∧ (SequentialSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.MultiFan))) ∧ (FrechetUrysohnSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.MultiFan))) ∧ (FirstCountableTopology ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.MultiFan))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.MultiFan)))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.MultiFan))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises4 : Core.studyRow ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.MultiFan)) = (fun i ↦ (23552 : Nat).testBit i.val) :=
  Core.mk_realises 23552 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_true fact10) (dec_true fact11) (dec_true fact12) (dec_false fact13) (dec_true fact14)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow4 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (23552 : Nat).testBit i.val) := by
  first
  | exact ⟨((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.MultiFan)), inferInstance, realises4⟩
  | let smallEquiv := (equivShrink.{0} ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.MultiFan))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.MultiFan)), inferInstance, ?_⟩
    exact Core.mk_realises 23552 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact0)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact1)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact8)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact9)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact10)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact11)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr fact12)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact13)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact14))
-- 000000001000001: sum(telophase, sum(odd-even, noetherian-mad))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness11 : (¬(T1Space ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space))))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space))))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space))))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space))))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space))))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space))))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space))))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space))))) ∧ (¬(SequentialSpace ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space))))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space))))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space))))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space)))) := ⟨fact16, fact18, fact20, fact22, fact24, fact26, fact28, fact30, fact32, fact33, fact35, fact37, fact39, fact41, fact43⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises11 : Core.studyRow ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space))) = (fun i ↦ (16640 : Nat).testBit i.val) :=
  Core.mk_realises 16640 (dec_false fact16) (dec_false fact18) (dec_false fact20) (dec_false fact22) (dec_false fact24) (dec_false fact26) (dec_false fact28) (dec_false fact30) (dec_true fact32) (dec_false fact33) (dec_false fact35) (dec_false fact37) (dec_false fact39) (dec_false fact41) (dec_true fact43)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow11 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16640 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space))), inferInstance, realises11⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space)))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space))), inferInstance, ?_⟩
    exact Core.mk_realises 16640 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact16)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact18)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact20)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact22)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact24)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact26)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact28)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact30)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact32)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact33)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact35)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact37)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact39)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact41)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact43))
-- 000000001010001: sum(telophase, sum(odd-even, franklin-compact))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness12 : (¬(T1Space ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (SequentialSpace ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space)))) := ⟨fact45, fact47, fact49, fact51, fact53, fact55, fact57, fact59, fact61, fact62, fact64, fact66, fact68, fact70, fact72⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises12 : Core.studyRow ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space))) = (fun i ↦ (17664 : Nat).testBit i.val) :=
  Core.mk_realises 17664 (dec_false fact45) (dec_false fact47) (dec_false fact49) (dec_false fact51) (dec_false fact53) (dec_false fact55) (dec_false fact57) (dec_false fact59) (dec_true fact61) (dec_false fact62) (dec_true fact64) (dec_false fact66) (dec_false fact68) (dec_false fact70) (dec_true fact72)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow12 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17664 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space))), inferInstance, realises12⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space)))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space))), inferInstance, ?_⟩
    exact Core.mk_realises 17664 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact45)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact47)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact49)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact51)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact53)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact55)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact57)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact59)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact61)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact62)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact64)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact66)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact68)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact70)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact72))
-- 000000001011101: sum(odd-even, telophase)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness14 : (¬(T1Space ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.KCSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.KCSquare ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.Telophase)))) ∧ (¬(T2Space ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.Telophase)))) ∧ (¬(CompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.Telophase)))) ∧ (¬(CountablyCompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.Telophase)))) ∧ (LocallyCompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.Telophase))) ∧ (¬(TopologyByExample.CoherentSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.Telophase)))) ∧ (SequentialSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.Telophase))) ∧ (FrechetUrysohnSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.Telophase))) ∧ (FirstCountableTopology ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.Telophase))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.Telophase)))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.Telophase))) := ⟨fact73, fact74, fact75, fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises14 : Core.studyRow ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.Telophase)) = (fun i ↦ (23808 : Nat).testBit i.val) :=
  Core.mk_realises 23808 (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_true fact81) (dec_false fact82) (dec_true fact83) (dec_true fact84) (dec_true fact85) (dec_false fact86) (dec_true fact87)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow14 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (23808 : Nat).testBit i.val) := by
  first
  | exact ⟨((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.Telophase)), inferInstance, realises14⟩
  | let smallEquiv := (equivShrink.{0} ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.Telophase))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.Telophase)), inferInstance, ?_⟩
    exact Core.mk_realises 23808 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact73)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact74)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact75)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact76)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact77)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact78)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact79)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact80)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact81)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact82)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact83)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact84)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr fact85)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact86)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact87))
-- 000000001100001: sum(odd-even, noetherian-mad)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness16 : (¬(T1Space ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(TopologyByExample.KCSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(TopologyByExample.KCSquare ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(T2Space ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(CompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(CountablyCompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (LocallyCompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space))) ∧ (TopologyByExample.CoherentSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space))) ∧ (¬(SequentialSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(FrechetUrysohnSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(FirstCountableTopology ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space))) := ⟨fact15, fact17, fact19, fact21, fact23, fact25, fact27, fact29, fact31, fact88, fact34, fact36, fact38, fact40, fact42⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises16 : Core.studyRow ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space)) = (fun i ↦ (17152 : Nat).testBit i.val) :=
  Core.mk_realises 17152 (dec_false fact15) (dec_false fact17) (dec_false fact19) (dec_false fact21) (dec_false fact23) (dec_false fact25) (dec_false fact27) (dec_false fact29) (dec_true fact31) (dec_true fact88) (dec_false fact34) (dec_false fact36) (dec_false fact38) (dec_false fact40) (dec_true fact42)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow16 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17152 : Nat).testBit i.val) := by
  first
  | exact ⟨((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space)), inferInstance, realises16⟩
  | let smallEquiv := (equivShrink.{0} ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 17152 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact15)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact17)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact19)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact21)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact23)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact25)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact27)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact29)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact31)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact88)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact34)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact36)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact38)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact40)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact42))
-- 000000001110001: sum(odd-even, franklin-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness17 : (¬(T1Space ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.KCSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.KCSquare ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(T2Space ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(CompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(CountablyCompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (LocallyCompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.CoherentSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (SequentialSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(FrechetUrysohnSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FirstCountableTopology ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space))) := ⟨fact44, fact46, fact48, fact50, fact52, fact54, fact56, fact58, fact60, fact89, fact63, fact65, fact67, fact69, fact71⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises17 : Core.studyRow ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (18176 : Nat).testBit i.val) :=
  Core.mk_realises 18176 (dec_false fact44) (dec_false fact46) (dec_false fact48) (dec_false fact50) (dec_false fact52) (dec_false fact54) (dec_false fact56) (dec_false fact58) (dec_true fact60) (dec_true fact89) (dec_true fact63) (dec_false fact65) (dec_false fact67) (dec_false fact69) (dec_true fact71)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow17 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (18176 : Nat).testBit i.val) := by
  first
  | exact ⟨((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, realises17⟩
  | let smallEquiv := (equivShrink.{0} ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 18176 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact44)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact46)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact48)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact50)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact52)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact54)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact56)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact58)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact60)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact89)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact63)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact65)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact67)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact69)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact71))
-- 000000100000000: sum(novak-space, poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness23 : (¬(T1Space ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(CompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (CountablyCompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(SequentialSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact90, fact91, fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact104⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises23 : Core.studyRow ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (64 : Nat).testBit i.val) :=
  Core.mk_realises 64 (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_true fact96) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact104)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow23 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (64 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, realises23⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.PosetTwoZeros))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, ?_⟩
    exact Core.mk_realises 64 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact90)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact91)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact92)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact93)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact94)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact95)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact96)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact97)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact98)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact99)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact100)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact101)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact102)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact103)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact104))
-- 000000101100001: sum(noetherian-mad, omega-one-closed-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness39 : (¬(T1Space ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(CompactSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (CountablyCompactSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (LocallyCompactSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (¬(SequentialSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) := ⟨fact107, fact108, fact109, fact110, fact111, fact113, fact115, fact116, fact118, fact121, fact122, fact123, fact124, fact125, fact129⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises39 : Core.studyRow ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) = (fun i ↦ (17216 : Nat).testBit i.val) :=
  Core.mk_realises 17216 (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_false fact113) (dec_true fact115) (dec_false fact116) (dec_true fact118) (dec_true fact121) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_true fact129)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow39 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17216 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)), inferInstance, realises39⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)), inferInstance, ?_⟩
    exact Core.mk_realises 17216 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact107)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact108)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact109)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact110)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact111)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact113)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact115)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact116)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact118)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact121)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact122)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact123)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact124)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact125)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact129))
-- 000000101110001: sum(franklin-compact, omega-one-closed-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness40 : (¬(T1Space ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(CompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (CountablyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (LocallyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (SequentialSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) := ⟨fact130, fact132, fact134, fact136, fact138, fact139, fact140, fact141, fact142, fact143, fact145, fact146, fact147, fact148, fact149⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises40 : Core.studyRow ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) = (fun i ↦ (18240 : Nat).testBit i.val) :=
  Core.mk_realises 18240 (dec_false fact130) (dec_false fact132) (dec_false fact134) (dec_false fact136) (dec_false fact138) (dec_false fact139) (dec_true fact140) (dec_false fact141) (dec_true fact142) (dec_true fact143) (dec_true fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_true fact149)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow40 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (18240 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)), inferInstance, realises40⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)), inferInstance, ?_⟩
    exact Core.mk_realises 18240 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact130)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact132)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact134)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact136)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact138)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact139)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact140)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact141)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact142)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact143)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact145)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact146)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact147)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact148)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact149))
-- 000000101111001: sum(fort-two-to-c, omega-one-closed-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness41 : (¬(T1Space ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(CompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (CountablyCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (LocallyCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (SequentialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) := ⟨fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact162, fact163, fact164, fact165⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises41 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) = (fun i ↦ (20288 : Nat).testBit i.val) :=
  Core.mk_realises 20288 (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_true fact156) (dec_false fact157) (dec_true fact158) (dec_true fact159) (dec_true fact160) (dec_true fact162) (dec_false fact163) (dec_false fact164) (dec_true fact165)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow41 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (20288 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)), inferInstance, realises41⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)), inferInstance, ?_⟩
    exact Core.mk_realises 20288 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact150)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact151)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact152)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact153)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact154)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact155)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact156)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact157)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact158)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact159)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact160)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact162)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact163)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact164)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact165))
-- 000000101111101: omega-one-closed-extension
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness42 : (¬(T1Space (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.KCSquare (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (CountablyCompactSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) ∧ (¬(TopologyByExample.AnticompactSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) ∧ (SequentialSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) ∧ (FrechetUrysohnSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) := ⟨fact106, fact131, fact133, fact135, fact137, fact112, fact114, fact166, fact117, fact120, fact144, fact161, fact167, fact169, fact128⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises42 : Core.studyRow (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) = (fun i ↦ (24384 : Nat).testBit i.val) :=
  Core.mk_realises 24384 (dec_false fact106) (dec_false fact131) (dec_false fact133) (dec_false fact135) (dec_false fact137) (dec_false fact112) (dec_true fact114) (dec_false fact166) (dec_true fact117) (dec_true fact120) (dec_true fact144) (dec_true fact161) (dec_true fact167) (dec_false fact169) (dec_true fact128)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow42 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (24384 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.ClosedExtension TopologyByExample.OmegaOne), inferInstance, realises42⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne), inferInstance, ?_⟩
    exact Core.mk_realises 24384 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact106)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact131)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact133)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact135)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact137)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact112)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact114)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact166)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact117)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact120)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact144)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact161)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr fact167)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact169)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact128))
-- 100000100000000: sum(multi-fan, novak-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness86 : (T1Space ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NovakSpace.Carrier))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(T2Space ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(CompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (CountablyCompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NovakSpace.Carrier))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(SequentialSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NovakSpace.Carrier)))) := ⟨fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises86 : Core.studyRow ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NovakSpace.Carrier)) = (fun i ↦ (65 : Nat).testBit i.val) :=
  Core.mk_realises 65 (dec_true fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_true fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow86 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (65 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NovakSpace.Carrier)), inferInstance, realises86⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NovakSpace.Carrier))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NovakSpace.Carrier)), inferInstance, ?_⟩
    exact Core.mk_realises 65 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact170)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact171)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact172)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact173)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact174)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact175)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact176)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact177)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact178)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact179)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact180)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact181)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact182)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact183)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact184))
-- 110001101000000: omega-one-plus-one-doubled-endpoint
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness152 : (T1Space TopologyByExample.OmegaOnePlusOneDoubledEndpoint) ∧ (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint)) ∧ (¬(TopologyByExample.KCSquare TopologyByExample.OmegaOnePlusOneDoubledEndpoint)) ∧ (¬(T2Space TopologyByExample.OmegaOnePlusOneDoubledEndpoint)) ∧ (CompactSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint) ∧ (CountablyCompactSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint) ∧ (¬(TopologyByExample.AnticompactSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint)) ∧ (LocallyCompactSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint) ∧ (¬(TopologyByExample.CoherentSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint)) ∧ (¬(SequentialSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint)) ∧ (¬(FirstCountableTopology TopologyByExample.OmegaOnePlusOneDoubledEndpoint)) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint)) := ⟨fact185, fact186, fact188, fact189, fact191, fact192, fact193, fact194, fact195, fact187, fact196, fact197, fact198, fact202, fact203⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises152 : Core.studyRow (TopologyByExample.OmegaOnePlusOneDoubledEndpoint) = (fun i ↦ (355 : Nat).testBit i.val) :=
  Core.mk_realises 355 (dec_true fact185) (dec_true fact186) (dec_false fact188) (dec_false fact189) (dec_false fact191) (dec_true fact192) (dec_true fact193) (dec_false fact194) (dec_true fact195) (dec_false fact187) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact202) (dec_false fact203)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow152 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (355 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.OmegaOnePlusOneDoubledEndpoint), inferInstance, realises152⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.OmegaOnePlusOneDoubledEndpoint)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.OmegaOnePlusOneDoubledEndpoint), inferInstance, ?_⟩
    exact Core.mk_realises 355 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact185)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact186)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact188)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact189)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact191)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact192)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact193)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact194)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact195)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact187)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact196)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact197)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact198)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact202)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact203))
-- 111110000100000: sum(plane, novak-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness185 : (T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.NovakSpace.Carrier))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NovakSpace.Carrier))) ∧ (TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NovakSpace.Carrier))) ∧ (TopologyByExample.KCSquare ((ℝ × ℝ) ⊕ (TopologyByExample.NovakSpace.Carrier))) ∧ (T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.NovakSpace.Carrier))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(CountablyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NovakSpace.Carrier))) ∧ (¬(SequentialSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(FrechetUrysohnSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NovakSpace.Carrier)))) := ⟨fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises185 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.NovakSpace.Carrier)) = (fun i ↦ (543 : Nat).testBit i.val) :=
  Core.mk_realises 543 (dec_true fact204) (dec_true fact205) (dec_true fact206) (dec_true fact207) (dec_true fact208) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_true fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_false fact218)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow185 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (543 : Nat).testBit i.val) := by
  first
  | exact ⟨((ℝ × ℝ) ⊕ (TopologyByExample.NovakSpace.Carrier)), inferInstance, realises185⟩
  | let smallEquiv := (equivShrink.{0} ((ℝ × ℝ) ⊕ (TopologyByExample.NovakSpace.Carrier))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((ℝ × ℝ) ⊕ (TopologyByExample.NovakSpace.Carrier)), inferInstance, ?_⟩
    exact Core.mk_realises 543 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact204)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact205)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact206)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact207)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr fact208)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact209)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact210)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact211)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact212)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact213)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact214)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact215)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact216)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact217)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact218))
end TopologyByExample.Slices.WeakSeparation.Witnesses
