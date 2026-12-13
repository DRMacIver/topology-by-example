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
  propLogic44 _ _ _ Shared00.fact157 («conditional_rule.sum-t1» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact1 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp4)) :=
  propLogic44 _ _ _ Shared00.fact159 («conditional_rule.sum-unique-sequential-limits» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic53 _ _ _ Shared00.fact11 («conditional_rule.sum-kc-space» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact3 : ¬(TopologyByExample.KCSquare (sp4)) :=
  propLogic53 _ _ _ Shared00.fact12 («conditional_rule.sum-kc-square» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact4 : ¬(T2Space (sp4)) :=
  propLogic53 _ _ _ Shared00.fact15 («conditional_rule.sum-t2» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact5 : ¬(CompactSpace (sp4)) :=
  propLogic44 _ _ _ Shared00.fact111 («conditional_rule.sum-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact6 : ¬(CountablyCompactSpace (sp4)) :=
  propLogic44 _ _ _ Shared00.fact118 («conditional_rule.sum-countably-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact7 : ¬(TopologyByExample.AnticompactSpace (sp4)) :=
  propLogic53 _ _ _ Shared00.fact1 («conditional_rule.sum-anticompact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact8 : LocallyCompactSpace (sp4) :=
  propLogic42 _ _ _ Shared00.fact142 Shared00.fact13 («conditional_rule.sum-locally-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact9 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic53 _ _ _ Shared00.fact0 («conditional_rule.sum-coherent» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact10 : ¬(SequentialSpace (sp4)) :=
  propLogic53 _ _ _ Shared00.fact9 («conditional_rule.sum-sequential» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact11 : ¬(FrechetUrysohnSpace (sp4)) :=
  propLogic53 _ _ _ Shared00.fact10 («conditional_rule.sum-frechet-urysohn» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact12 : ¬(FirstCountableTopology (sp4)) :=
  propLogic53 _ _ _ Shared00.fact8 («conditional_rule.sum-first-countable» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact13 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp4)) :=
  propLogic44 _ _ _ Shared00.fact156 («conditional_rule.sum-sequentially-discrete» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact14 : ¬(TopologyByExample.CountablyTightSpace (sp4)) :=
  propLogic53 _ _ _ Shared00.fact5 («conditional_rule.sum-countable-tightness» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact15 : ¬(T1Space (sp1)) :=
  propLogic44 _ _ _ Shared02.fact182 («conditional_rule.sum-t1» (X := (sp6)) (Y := (TopologyByExample.MultiFan)))
private theorem fact16 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp1)) :=
  propLogic44 _ _ _ Shared01.fact104 («conditional_rule.sum-unique-sequential-limits» (X := (sp6)) (Y := (TopologyByExample.MultiFan)))
private theorem fact17 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic44 _ _ _ Shared01.fact87 («conditional_rule.sum-kc-space» (X := (sp6)) (Y := (TopologyByExample.MultiFan)))
private theorem fact18 : ¬(TopologyByExample.KCSquare (sp1)) :=
  propLogic44 _ _ _ Shared01.fact91 («conditional_rule.sum-kc-square» (X := (sp6)) (Y := (TopologyByExample.MultiFan)))
private theorem fact19 : ¬(T2Space (sp1)) :=
  propLogic44 _ _ _ Shared01.fact103 («conditional_rule.sum-t2» (X := (sp6)) (Y := (TopologyByExample.MultiFan)))
private theorem fact20 : CompactSpace (sp1) :=
  propLogic42 _ _ _ Shared02.fact166 Shared00.fact55 («conditional_rule.sum-compact» (X := (sp6)) (Y := (TopologyByExample.MultiFan)))
private theorem fact21 : CountablyCompactSpace (sp1) :=
  propLogic42 _ _ _ Shared02.fact173 Shared00.fact59 («conditional_rule.sum-countably-compact» (X := (sp6)) (Y := (TopologyByExample.MultiFan)))
private theorem fact22 : ¬(TopologyByExample.AnticompactSpace (sp1)) :=
  propLogic44 _ _ _ Shared01.fact59 («conditional_rule.sum-anticompact» (X := (sp6)) (Y := (TopologyByExample.MultiFan)))
private theorem fact23 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic53 _ _ _ Shared00.fact66 («conditional_rule.sum-locally-compact» (X := (sp6)) (Y := (TopologyByExample.MultiFan)))
private theorem fact24 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic53 _ _ _ Shared00.fact53 («conditional_rule.sum-coherent» (X := (sp6)) (Y := (TopologyByExample.MultiFan)))
private theorem fact25 : SequentialSpace (sp1) :=
  propLogic42 _ _ _ Shared02.fact180 Shared00.fact67 («conditional_rule.sum-sequential» (X := (sp6)) (Y := (TopologyByExample.MultiFan)))
private theorem fact26 : FrechetUrysohnSpace (sp1) :=
  propLogic42 _ _ _ Shared01.fact81 Shared00.fact63 («conditional_rule.sum-frechet-urysohn» (X := (sp6)) (Y := (TopologyByExample.MultiFan)))
private theorem fact27 : FirstCountableTopology (sp6) :=
  propLogic50 _ _ _ Shared02.fact63 Shared02.fact90 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
private theorem fact28 : FirstCountableTopology (sp1) :=
  propLogic42 _ _ _ fact27 Shared00.fact62 («conditional_rule.sum-first-countable» (X := (sp6)) (Y := (TopologyByExample.MultiFan)))
private theorem fact29 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp1)) :=
  propLogic44 _ _ _ Shared01.fact101 («conditional_rule.sum-sequentially-discrete» (X := (sp6)) (Y := (TopologyByExample.MultiFan)))
private theorem fact30 : TopologyByExample.CountablyTightSpace (sp1) :=
  propLogic42 _ _ _ Shared02.fact169 Shared00.fact58 («conditional_rule.sum-countable-tightness» (X := (sp6)) (Y := (TopologyByExample.MultiFan)))
private theorem fact31 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp0)) :=
  propLogic44 _ _ _ Shared01.fact104 («conditional_rule.sum-unique-sequential-limits» (X := (sp6)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact32 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic44 _ _ _ Shared01.fact87 («conditional_rule.sum-kc-space» (X := (sp6)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact33 : ¬(TopologyByExample.KCSquare (sp0)) :=
  propLogic44 _ _ _ Shared01.fact91 («conditional_rule.sum-kc-square» (X := (sp6)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact34 : ¬(T2Space (sp0)) :=
  propLogic44 _ _ _ Shared01.fact103 («conditional_rule.sum-t2» (X := (sp6)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact35 : ¬(TopologyByExample.AnticompactSpace (sp0)) :=
  propLogic44 _ _ _ Shared01.fact59 («conditional_rule.sum-anticompact» (X := (sp6)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact36 : LocallyCompactSpace (sp0) :=
  propLogic42 _ _ _ Shared01.fact95 Shared03.fact72 («conditional_rule.sum-locally-compact» (X := (sp6)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact37 : TopologyByExample.CoherentSpace (sp0) :=
  propLogic42 _ _ _ Shared01.fact60 Shared03.fact61 («conditional_rule.sum-coherent» (X := (sp6)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact38 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp0)) :=
  propLogic44 _ _ _ Shared01.fact101 («conditional_rule.sum-sequentially-discrete» (X := (sp6)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact39 : T1Space (sp9) :=
  propLogic42 _ _ _ Shared02.fact162 Shared00.fact7 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact40 : TopologyByExample.UniqueSequentialLimitsSpace (sp9) :=
  propLogic42 _ _ _ Shared02.fact165 Shared00.fact16 («conditional_rule.sum-unique-sequential-limits» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact41 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic53 _ _ _ Shared00.fact11 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact42 : ¬(TopologyByExample.KCSquare (sp9)) :=
  propLogic53 _ _ _ Shared00.fact12 («conditional_rule.sum-kc-square» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact43 : ¬(T2Space (sp9)) :=
  propLogic53 _ _ _ Shared00.fact15 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact44 : ¬(CompactSpace (sp9)) :=
  propLogic44 _ _ _ Shared02.fact137 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact45 : ¬(CountablyCompactSpace (sp9)) :=
  propLogic44 _ _ _ Shared02.fact146 («conditional_rule.sum-countably-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact46 : ¬(TopologyByExample.AnticompactSpace (sp9)) :=
  propLogic53 _ _ _ Shared00.fact1 («conditional_rule.sum-anticompact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact47 : LocallyCompactSpace (sp9) :=
  propLogic42 _ _ _ Shared02.fact156 Shared00.fact13 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact48 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic53 _ _ _ Shared00.fact0 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact49 : ¬(SequentialSpace (sp9)) :=
  propLogic53 _ _ _ Shared00.fact9 («conditional_rule.sum-sequential» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact50 : ¬(FrechetUrysohnSpace (sp9)) :=
  propLogic53 _ _ _ Shared00.fact10 («conditional_rule.sum-frechet-urysohn» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact51 : ¬(FirstCountableTopology (sp9)) :=
  propLogic53 _ _ _ Shared00.fact8 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact52 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp9)) :=
  propLogic44 _ _ _ Shared02.fact160 («conditional_rule.sum-sequentially-discrete» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact53 : ¬(TopologyByExample.CountablyTightSpace (sp9)) :=
  propLogic53 _ _ _ Shared00.fact5 («conditional_rule.sum-countable-tightness» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact54 : T1Space (sp2) :=
  propLogic42 _ _ _ Shared00.fact93 Shared00.fact7 («conditional_rule.sum-t1» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact55 : TopologyByExample.UniqueSequentialLimitsSpace (sp2) :=
  propLogic42 _ _ _ Shared00.fact94 Shared00.fact16 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact56 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic53 _ _ _ Shared00.fact11 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact57 : ¬(TopologyByExample.KCSquare (sp2)) :=
  propLogic53 _ _ _ Shared00.fact12 («conditional_rule.sum-kc-square» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact58 : ¬(T2Space (sp2)) :=
  propLogic53 _ _ _ Shared00.fact15 («conditional_rule.sum-t2» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact59 : ¬(CompactSpace (sp2)) :=
  propLogic44 _ _ _ Shared00.fact78 («conditional_rule.sum-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact60 : CountablyCompactSpace (sp2) :=
  propLogic42 _ _ _ Shared00.fact82 Shared00.fact6 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact61 : ¬(TopologyByExample.AnticompactSpace (sp2)) :=
  propLogic53 _ _ _ Shared00.fact1 («conditional_rule.sum-anticompact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact62 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic44 _ _ _ Shared00.fact91 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact63 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic53 _ _ _ Shared00.fact0 («conditional_rule.sum-coherent» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact64 : ¬(SequentialSpace (sp2)) :=
  propLogic53 _ _ _ Shared00.fact9 («conditional_rule.sum-sequential» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact65 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic53 _ _ _ Shared00.fact10 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact66 : ¬(FirstCountableTopology (sp2)) :=
  propLogic53 _ _ _ Shared00.fact8 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact67 : TopologyByExample.SequentiallyDiscreteSpace (sp2) :=
  propLogic42 _ _ _ Shared00.fact92 Shared00.fact14 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact68 : ¬(TopologyByExample.CountablyTightSpace (sp2)) :=
  propLogic53 _ _ _ Shared00.fact5 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact69 : T1Space (sp3) :=
  propLogic42 _ _ _ Shared03.fact96 Shared00.fact7 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact70 : TopologyByExample.UniqueSequentialLimitsSpace (sp3) :=
  propLogic42 _ _ _ Shared03.fact97 Shared00.fact16 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact71 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic53 _ _ _ Shared00.fact11 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact72 : ¬(TopologyByExample.KCSquare (sp3)) :=
  propLogic53 _ _ _ Shared00.fact12 («conditional_rule.sum-kc-square» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact73 : ¬(T2Space (sp3)) :=
  propLogic53 _ _ _ Shared00.fact15 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact74 : ¬(CompactSpace (sp3)) :=
  propLogic44 _ _ _ Shared03.fact79 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact75 : CountablyCompactSpace (sp3) :=
  propLogic42 _ _ _ Shared03.fact90 Shared00.fact6 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact76 : ¬(TopologyByExample.AnticompactSpace (sp3)) :=
  propLogic53 _ _ _ Shared00.fact1 («conditional_rule.sum-anticompact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact77 : LocallyCompactSpace (sp3) :=
  propLogic42 _ _ _ Shared03.fact94 Shared00.fact13 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact78 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic53 _ _ _ Shared00.fact0 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact79 : ¬(SequentialSpace (sp3)) :=
  propLogic53 _ _ _ Shared00.fact9 («conditional_rule.sum-sequential» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact80 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic53 _ _ _ Shared00.fact10 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact81 : ¬(FirstCountableTopology (sp3)) :=
  propLogic53 _ _ _ Shared00.fact8 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact82 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp3)) :=
  propLogic44 _ _ _ Shared03.fact95 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact83 : ¬(TopologyByExample.CountablyTightSpace (sp3)) :=
  propLogic53 _ _ _ Shared00.fact5 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact84 : T1Space TopologyByExample.DoubleNovak.Space := TopologyByExample.DoubleNovak.t1Space
private theorem fact85 : T1Space (sp10) :=
  propLogic42 _ _ _ Shared02.fact162 fact84 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact86 : TopologyByExample.AnticompactSpace TopologyByExample.DoubleNovak.Space := TopologyByExample.DoubleNovak.anticompactSpace
private theorem fact87 : TopologyByExample.KCSpace TopologyByExample.DoubleNovak.Space :=
  propLogic24 _ _ _ fact86 fact84 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-space» (X := (TopologyByExample.DoubleNovak.Space)))
private theorem fact88 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.DoubleNovak.Space :=
  propLogic3 _ _ fact87 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.DoubleNovak.Space)))
private theorem fact89 : TopologyByExample.UniqueSequentialLimitsSpace (sp10) :=
  propLogic42 _ _ _ Shared02.fact165 fact88 («conditional_rule.sum-unique-sequential-limits» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact90 : TopologyByExample.KCSpace (sp10) :=
  propLogic42 _ _ _ Shared02.fact134 fact87 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact91 : TopologyByExample.KCSquare TopologyByExample.DoubleNovak.Space :=
  propLogic17 _ _ _ fact84 fact86 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-square» (X := (TopologyByExample.DoubleNovak.Space)))
private theorem fact92 : TopologyByExample.KCSquare (sp10) :=
  propLogic42 _ _ _ Shared02.fact155 fact91 («conditional_rule.sum-kc-square» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact93 : ¬(T2Space TopologyByExample.DoubleNovak.Space) := TopologyByExample.DoubleNovak.not_t2Space
private theorem fact94 : ¬(T2Space (sp10)) :=
  propLogic53 _ _ _ fact93 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact95 : ¬(CompactSpace TopologyByExample.DoubleNovak.Space) :=
  propLogic37 _ _ _ fact91 fact93 (fun _ _ ↦ «conditional_rule.compact-kc-square-implies-t2» (X := (TopologyByExample.DoubleNovak.Space)))
private theorem fact96 : ¬(CompactSpace (sp10)) :=
  propLogic53 _ _ _ fact95 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact97 : ¬(CountablyCompactSpace (sp10)) :=
  propLogic44 _ _ _ Shared02.fact146 («conditional_rule.sum-countably-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact98 : ¬(TopologyByExample.AnticompactSpace (sp10)) :=
  propLogic44 _ _ _ Shared02.fact130 («conditional_rule.sum-anticompact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact99 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.DoubleNovak.Space) := TopologyByExample.MediumCluster8MainClosures.DoubleNovak.not_scatteredSpace
private theorem fact100 : ¬(DiscreteTopology TopologyByExample.DoubleNovak.Space) :=
  propLogic0 _ _ fact99 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.DoubleNovak.Space)))
private theorem fact101 : ¬(WeaklyLocallyCompactSpace TopologyByExample.DoubleNovak.Space) :=
  propLogic59 _ _ _ _ fact86 fact84 fact100 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (TopologyByExample.DoubleNovak.Space)))
private theorem fact102 : ¬(LocallyCompactSpace TopologyByExample.DoubleNovak.Space) :=
  propLogic0 _ _ fact101 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.DoubleNovak.Space)))
private theorem fact103 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic53 _ _ _ fact102 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact104 : TopologyByExample.CoherentSpace TopologyByExample.DoubleNovak.Space :=
  propLogic3 _ _ fact86 (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.DoubleNovak.Space)))
private theorem fact105 : TopologyByExample.CoherentSpace (sp10) :=
  propLogic42 _ _ _ Shared02.fact135 fact104 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact106 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.DoubleNovak.Space) := TopologyByExample.DoubleNovak.not_countablyTightSpace
private theorem fact107 : ¬(SequentialSpace TopologyByExample.DoubleNovak.Space) :=
  propLogic5 _ _ fact106 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.DoubleNovak.Space)))
private theorem fact108 : ¬(SequentialSpace (sp10)) :=
  propLogic53 _ _ _ fact107 («conditional_rule.sum-sequential» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact109 : ¬(FrechetUrysohnSpace TopologyByExample.DoubleNovak.Space) :=
  propLogic0 _ _ fact107 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.DoubleNovak.Space)))
private theorem fact110 : ¬(FrechetUrysohnSpace (sp10)) :=
  propLogic53 _ _ _ fact109 («conditional_rule.sum-frechet-urysohn» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact111 : ¬(FirstCountableTopology TopologyByExample.DoubleNovak.Space) :=
  propLogic0 _ _ fact109 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.DoubleNovak.Space)))
private theorem fact112 : ¬(FirstCountableTopology (sp10)) :=
  propLogic53 _ _ _ fact111 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact113 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp10)) :=
  propLogic44 _ _ _ Shared02.fact160 («conditional_rule.sum-sequentially-discrete» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact114 : ¬(TopologyByExample.CountablyTightSpace (sp10)) :=
  propLogic53 _ _ _ fact106 («conditional_rule.sum-countable-tightness» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact115 : T1Space (sp5) :=
  propLogic42 _ _ _ Shared02.fact100 fact84 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact116 : TopologyByExample.UniqueSequentialLimitsSpace (sp5) :=
  propLogic42 _ _ _ Shared02.fact102 fact88 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact117 : TopologyByExample.KCSpace (sp5) :=
  propLogic42 _ _ _ Shared02.fact94 fact87 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact118 : TopologyByExample.KCSquare (sp5) :=
  propLogic42 _ _ _ Shared02.fact98 fact91 («conditional_rule.sum-kc-square» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact119 : ¬(T2Space (sp5)) :=
  propLogic53 _ _ _ fact93 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact120 : ¬(CompactSpace (sp5)) :=
  propLogic53 _ _ _ fact95 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact121 : ¬(CountablyCompactSpace (sp5)) :=
  propLogic44 _ _ _ Shared02.fact97 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact122 : TopologyByExample.AnticompactSpace TopologyByExample.MisraE0 :=
  propLogic12 _ _ _ Shared02.fact99 Shared02.fact100 (fun _ _ ↦ «conditional_rule.p-space-t1-implies-anticompact» (X := (TopologyByExample.MisraE0)))
private theorem fact123 : TopologyByExample.AnticompactSpace (sp5) :=
  propLogic42 _ _ _ fact122 fact86 («conditional_rule.sum-anticompact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact124 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic53 _ _ _ fact102 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact125 : TopologyByExample.CoherentSpace (sp5) :=
  propLogic42 _ _ _ Shared02.fact95 fact104 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact126 : ¬(SequentialSpace (sp5)) :=
  propLogic53 _ _ _ fact107 («conditional_rule.sum-sequential» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact127 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic53 _ _ _ fact109 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact128 : ¬(FirstCountableTopology (sp5)) :=
  propLogic53 _ _ _ fact111 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact129 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DoubleNovak.Space :=
  propLogic24 _ _ _ fact86 fact84 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.DoubleNovak.Space)))
private theorem fact130 : TopologyByExample.SequentiallyDiscreteSpace (sp5) :=
  propLogic42 _ _ _ Shared02.fact101 fact129 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact131 : ¬(TopologyByExample.CountablyTightSpace (sp5)) :=
  propLogic53 _ _ _ fact106 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact132 : T1Space (sp7) :=
  propLogic66 _ _ _ Shared02.fact210 fact84 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact133 : TopologyByExample.UniqueSequentialLimitsSpace (sp7) :=
  propLogic66 _ _ _ Shared02.fact213 fact88 («conditional_rule.sum-unique-sequential-limits» (X := (Circle × Circle)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact134 : TopologyByExample.KCSpace (sp7) :=
  propLogic66 _ _ _ Shared02.fact192 fact87 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact135 : TopologyByExample.KCSquare (sp7) :=
  propLogic66 _ _ _ Shared02.fact202 fact91 («conditional_rule.sum-kc-square» (X := (Circle × Circle)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact136 : ¬(T2Space (sp7)) :=
  propLogic64 _ _ _ fact93 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact137 : ¬(CompactSpace (sp7)) :=
  propLogic64 _ _ _ fact95 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact138 : CountablyCompactSpace TopologyByExample.DoubleNovak.Space := TopologyByExample.DoubleNovak.countablyCompactSpace
private theorem fact139 : CountablyCompactSpace (sp7) :=
  propLogic66 _ _ _ Shared02.fact200 fact138 («conditional_rule.sum-countably-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact140 : ¬(TopologyByExample.AnticompactSpace (sp7)) :=
  propLogic65 _ _ _ Shared02.fact188 («conditional_rule.sum-anticompact» (X := (Circle × Circle)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact141 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic64 _ _ _ fact102 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact142 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic66 _ _ _ Shared02.fact193 fact104 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact143 : ¬(SequentialSpace (sp7)) :=
  propLogic64 _ _ _ fact107 («conditional_rule.sum-sequential» (X := (Circle × Circle)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact144 : ¬(FrechetUrysohnSpace (sp7)) :=
  propLogic64 _ _ _ fact109 («conditional_rule.sum-frechet-urysohn» (X := (Circle × Circle)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact145 : ¬(FirstCountableTopology (sp7)) :=
  propLogic64 _ _ _ fact111 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact146 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp7)) :=
  propLogic65 _ _ _ Shared02.fact208 («conditional_rule.sum-sequentially-discrete» (X := (Circle × Circle)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact147 : ¬(TopologyByExample.CountablyTightSpace (sp7)) :=
  propLogic64 _ _ _ fact106 («conditional_rule.sum-countable-tightness» (X := (Circle × Circle)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact148 : T1Space (sp8) :=
  propLogic66 _ _ _ fact84 Shared00.fact201 («conditional_rule.sum-t1» (X := (TopologyByExample.DoubleNovak.Space)) (Y := (Ultrafilter ℕ)))
private theorem fact149 : TopologyByExample.UniqueSequentialLimitsSpace (sp8) :=
  propLogic66 _ _ _ fact88 Shared00.fact211 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.DoubleNovak.Space)) (Y := (Ultrafilter ℕ)))
private theorem fact150 : TopologyByExample.KCSpace (sp8) :=
  propLogic66 _ _ _ fact87 Shared00.fact191 («conditional_rule.sum-kc-space» (X := (TopologyByExample.DoubleNovak.Space)) (Y := (Ultrafilter ℕ)))
private theorem fact151 : TopologyByExample.KCSquare (sp8) :=
  propLogic66 _ _ _ fact91 Shared00.fact205 («conditional_rule.sum-kc-square» (X := (TopologyByExample.DoubleNovak.Space)) (Y := (Ultrafilter ℕ)))
private theorem fact152 : ¬(T2Space (sp8)) :=
  propLogic65 _ _ _ fact93 («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleNovak.Space)) (Y := (Ultrafilter ℕ)))
private theorem fact153 : ¬(CompactSpace (sp8)) :=
  propLogic65 _ _ _ fact95 («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleNovak.Space)) (Y := (Ultrafilter ℕ)))
private theorem fact154 : CountablyCompactSpace (sp8) :=
  propLogic66 _ _ _ fact138 Shared00.fact198 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.DoubleNovak.Space)) (Y := (Ultrafilter ℕ)))
private theorem fact155 : ¬(TopologyByExample.AnticompactSpace (sp8)) :=
  propLogic64 _ _ _ Shared00.fact187 («conditional_rule.sum-anticompact» (X := (TopologyByExample.DoubleNovak.Space)) (Y := (Ultrafilter ℕ)))
private theorem fact156 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic65 _ _ _ fact102 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DoubleNovak.Space)) (Y := (Ultrafilter ℕ)))
private theorem fact157 : TopologyByExample.CoherentSpace (sp8) :=
  propLogic66 _ _ _ fact104 Shared00.fact192 («conditional_rule.sum-coherent» (X := (TopologyByExample.DoubleNovak.Space)) (Y := (Ultrafilter ℕ)))
private theorem fact158 : ¬(SequentialSpace (sp8)) :=
  propLogic65 _ _ _ fact107 («conditional_rule.sum-sequential» (X := (TopologyByExample.DoubleNovak.Space)) (Y := (Ultrafilter ℕ)))
private theorem fact159 : ¬(FrechetUrysohnSpace (sp8)) :=
  propLogic65 _ _ _ fact109 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.DoubleNovak.Space)) (Y := (Ultrafilter ℕ)))
private theorem fact160 : ¬(FirstCountableTopology (sp8)) :=
  propLogic65 _ _ _ fact111 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleNovak.Space)) (Y := (Ultrafilter ℕ)))
private theorem fact161 : TopologyByExample.SequentiallyDiscreteSpace (sp8) :=
  propLogic66 _ _ _ fact129 Shared00.fact203 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.DoubleNovak.Space)) (Y := (Ultrafilter ℕ)))
private theorem fact162 : ¬(TopologyByExample.CountablyTightSpace (sp8)) :=
  propLogic65 _ _ _ fact106 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.DoubleNovak.Space)) (Y := (Ultrafilter ℕ)))
private theorem fact163 : T1Space TopologyByExample.DoubleTightNovak.Space := TopologyByExample.DoubleTightNovak.t1Space
private theorem fact164 : TopologyByExample.AnticompactSpace TopologyByExample.DoubleTightNovak.Space := TopologyByExample.DoubleTightNovak.anticompactSpace
private theorem fact165 : TopologyByExample.KCSpace TopologyByExample.DoubleTightNovak.Space :=
  propLogic24 _ _ _ fact164 fact163 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-space» (X := (TopologyByExample.DoubleTightNovak.Space)))
private theorem fact166 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.DoubleTightNovak.Space :=
  propLogic3 _ _ fact165 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.DoubleTightNovak.Space)))
private theorem fact167 : TopologyByExample.KCSquare TopologyByExample.DoubleTightNovak.Space :=
  propLogic17 _ _ _ fact163 fact164 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-square» (X := (TopologyByExample.DoubleTightNovak.Space)))
private theorem fact168 : ¬(T2Space TopologyByExample.DoubleTightNovak.Space) := TopologyByExample.DoubleTightNovak.not_t2Space
private theorem fact169 : ¬(Finite TopologyByExample.DoubleTightNovak.Space) := TopologyByExample.DoubleTightNovak.not_finite
private theorem fact170 : ¬(CompactSpace TopologyByExample.DoubleTightNovak.Space) :=
  propLogic33 _ _ _ fact164 fact169 (fun _ _ ↦ «conditional_rule.anticompact-compact-implies-finite» (X := (TopologyByExample.DoubleTightNovak.Space)))
private theorem fact171 : CountablyCompactSpace TopologyByExample.DoubleTightNovak.Space := TopologyByExample.DoubleTightNovak.countablyCompactSpace
private theorem fact172 : TopologyByExample.WellFilteredSpace TopologyByExample.DoubleTightNovak.Space :=
  propLogic3 _ _ fact165 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.DoubleTightNovak.Space)))
private theorem fact173 : TopologyByExample.CoherentSpace TopologyByExample.DoubleTightNovak.Space :=
  propLogic3 _ _ fact164 (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.DoubleTightNovak.Space)))
private theorem fact174 : ¬(LocallyCompactSpace TopologyByExample.DoubleTightNovak.Space) :=
  propLogic49 _ _ _ _ _ fact163 fact172 fact173 fact168 (fun _ _ _ _ ↦ «conditional_rule.t1-well-filtered-coherent-locally-compact-implies-t2» (X := (TopologyByExample.DoubleTightNovak.Space)))
private theorem fact175 : ¬(SeqCompactSpace TopologyByExample.DoubleTightNovak.Space) :=
  propLogic21 _ _ _ fact164 fact169 (fun _ _ ↦ «conditional_rule.anticompact-sequentially-compact-implies-finite» (X := (TopologyByExample.DoubleTightNovak.Space)))
private theorem fact176 : ¬(SequentialSpace TopologyByExample.DoubleTightNovak.Space) :=
  propLogic14 _ _ _ fact171 fact175 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.DoubleTightNovak.Space)))
private theorem fact177 : ¬(FrechetUrysohnSpace TopologyByExample.DoubleTightNovak.Space) :=
  propLogic0 _ _ fact176 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.DoubleTightNovak.Space)))
private theorem fact178 : ¬(FirstCountableTopology TopologyByExample.DoubleTightNovak.Space) :=
  propLogic38 _ _ _ fact166 fact168 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (TopologyByExample.DoubleTightNovak.Space)))
private theorem fact179 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DoubleTightNovak.Space :=
  propLogic24 _ _ _ fact164 fact163 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.DoubleTightNovak.Space)))
private theorem fact180 : TopologyByExample.CountablyTightSpace TopologyByExample.DoubleTightNovak.Space := TopologyByExample.DoubleTightNovak.countablyTightSpace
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
theorem witness62 : (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (CountablyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (SequentialSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))) := ⟨Shared02.fact183, fact31, fact32, fact33, fact34, Shared02.fact168, Shared02.fact175, fact35, fact36, fact37, Shared02.fact181, Shared02.fact179, Shared02.fact178, fact38, Shared02.fact172⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises62 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (18272 : Nat).testBit i.val) :=
  Core.mk_realises 18272 (dec_false Shared02.fact183) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_true Shared02.fact168) (dec_true Shared02.fact175) (dec_false fact35) (dec_true fact36) (dec_true fact37) (dec_true Shared02.fact181) (dec_false Shared02.fact179) (dec_false Shared02.fact178) (dec_false fact38) (dec_true Shared02.fact172)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow62 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (18272 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, realises62⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 18272 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr Shared02.fact183)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact31)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact32)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact33)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact34)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared02.fact168)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared02.fact175)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact35)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact36)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact37)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr Shared02.fact181)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact179)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr Shared02.fact178)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact38)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared02.fact172))
-- 000001101111101: either-or
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness64 : (¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(TopologyByExample.KCSquare (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (CountablyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (¬(TopologyByExample.AnticompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (SequentialSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (FrechetUrysohnSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) := ⟨Shared02.fact182, Shared01.fact104, Shared01.fact87, Shared01.fact91, Shared01.fact103, Shared02.fact166, Shared02.fact173, Shared01.fact59, Shared01.fact95, Shared01.fact60, Shared02.fact180, Shared01.fact81, fact27, Shared01.fact101, Shared02.fact169⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises64 : Core.studyRow (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) = (fun i ↦ (24416 : Nat).testBit i.val) :=
  Core.mk_realises 24416 (dec_false Shared02.fact182) (dec_false Shared01.fact104) (dec_false Shared01.fact87) (dec_false Shared01.fact91) (dec_false Shared01.fact103) (dec_true Shared02.fact166) (dec_true Shared02.fact173) (dec_false Shared01.fact59) (dec_true Shared01.fact95) (dec_true Shared01.fact60) (dec_true Shared02.fact180) (dec_true Shared01.fact81) (dec_true fact27) (dec_false Shared01.fact101) (dec_true Shared02.fact169)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow64 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (24416 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool), inferInstance, realises64⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool), inferInstance, ?_⟩
    exact Core.mk_realises 24416 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr Shared02.fact182)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact104)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact87)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr Shared01.fact91)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr Shared01.fact103)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared02.fact166)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared02.fact173)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact59)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr Shared01.fact95)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared01.fact60)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr Shared02.fact180)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr Shared01.fact81)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr fact27)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact101)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared02.fact169))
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
theorem witness153 : (T1Space TopologyByExample.DoubleUltrafilter.Space) ∧ (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.DoubleUltrafilter.Space) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.DoubleUltrafilter.Space)) ∧ (¬(TopologyByExample.KCSquare TopologyByExample.DoubleUltrafilter.Space)) ∧ (¬(T2Space TopologyByExample.DoubleUltrafilter.Space)) ∧ (CompactSpace TopologyByExample.DoubleUltrafilter.Space) ∧ (CountablyCompactSpace TopologyByExample.DoubleUltrafilter.Space) ∧ (¬(TopologyByExample.AnticompactSpace TopologyByExample.DoubleUltrafilter.Space)) ∧ (LocallyCompactSpace TopologyByExample.DoubleUltrafilter.Space) ∧ (¬(TopologyByExample.CoherentSpace TopologyByExample.DoubleUltrafilter.Space)) ∧ (¬(SequentialSpace TopologyByExample.DoubleUltrafilter.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.DoubleUltrafilter.Space)) ∧ (¬(FirstCountableTopology TopologyByExample.DoubleUltrafilter.Space)) ∧ (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DoubleUltrafilter.Space) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.DoubleUltrafilter.Space)) := ⟨Shared00.fact7, Shared00.fact16, Shared00.fact11, Shared00.fact12, Shared00.fact15, Shared00.fact4, Shared00.fact6, Shared00.fact1, Shared00.fact13, Shared00.fact0, Shared00.fact9, Shared00.fact10, Shared00.fact8, Shared00.fact14, Shared00.fact5⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises153 : Core.studyRow (TopologyByExample.DoubleUltrafilter.Space) = (fun i ↦ (8547 : Nat).testBit i.val) :=
  Core.mk_realises 8547 (dec_true Shared00.fact7) (dec_true Shared00.fact16) (dec_false Shared00.fact11) (dec_false Shared00.fact12) (dec_false Shared00.fact15) (dec_true Shared00.fact4) (dec_true Shared00.fact6) (dec_false Shared00.fact1) (dec_true Shared00.fact13) (dec_false Shared00.fact0) (dec_false Shared00.fact9) (dec_false Shared00.fact10) (dec_false Shared00.fact8) (dec_true Shared00.fact14) (dec_false Shared00.fact5)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow153 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (8547 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.DoubleUltrafilter.Space), inferInstance, realises153⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.DoubleUltrafilter.Space)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.DoubleUltrafilter.Space), inferInstance, ?_⟩
    exact Core.mk_realises 8547 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared00.fact7)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr Shared00.fact16)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact11)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr Shared00.fact12)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr Shared00.fact15)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared00.fact4)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared00.fact6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact1)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr Shared00.fact13)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact0)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact9)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact10)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr Shared00.fact8)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr Shared00.fact14)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact5))
-- 111100000100000: sum(plane, double-novak)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness171 : (T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleNovak.Space))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleNovak.Space))) ∧ (TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleNovak.Space))) ∧ (TopologyByExample.KCSquare ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleNovak.Space))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (¬(CountablyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleNovak.Space))) ∧ (¬(SequentialSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (¬(FrechetUrysohnSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleNovak.Space)))) := ⟨fact85, fact89, fact90, fact92, fact94, fact96, fact97, fact98, fact103, fact105, fact108, fact110, fact112, fact113, fact114⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises171 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleNovak.Space)) = (fun i ↦ (527 : Nat).testBit i.val) :=
  Core.mk_realises 527 (dec_true fact85) (dec_true fact89) (dec_true fact90) (dec_true fact92) (dec_false fact94) (dec_false fact96) (dec_false fact97) (dec_false fact98) (dec_false fact103) (dec_true fact105) (dec_false fact108) (dec_false fact110) (dec_false fact112) (dec_false fact113) (dec_false fact114)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow171 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (527 : Nat).testBit i.val) := by
  first
  | exact ⟨((ℝ × ℝ) ⊕ (TopologyByExample.DoubleNovak.Space)), inferInstance, realises171⟩
  | let smallEquiv := (equivShrink.{0} ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleNovak.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleNovak.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 527 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact85)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact89)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact90)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact92)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact94)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact96)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact97)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact98)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact103)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact105)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact108)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact110)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact112)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact113)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact114))
-- 111100010100010: sum(misra-e0, double-novak)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness176 : (T1Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleNovak.Space))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleNovak.Space))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleNovak.Space))) ∧ (TopologyByExample.KCSquare ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleNovak.Space))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (TopologyByExample.AnticompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleNovak.Space))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleNovak.Space))) ∧ (¬(SequentialSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleNovak.Space))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleNovak.Space)))) := ⟨fact115, fact116, fact117, fact118, fact119, fact120, fact121, fact123, fact124, fact125, fact126, fact127, fact128, fact130, fact131⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises176 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleNovak.Space)) = (fun i ↦ (8847 : Nat).testBit i.val) :=
  Core.mk_realises 8847 (dec_true fact115) (dec_true fact116) (dec_true fact117) (dec_true fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_true fact123) (dec_false fact124) (dec_true fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_true fact130) (dec_false fact131)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow176 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (8847 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleNovak.Space)), inferInstance, realises176⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleNovak.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleNovak.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 8847 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact115)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact116)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact117)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact118)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact119)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact120)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact121)) (dec_true ((TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph).mpr fact123)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact124)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact125)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact126)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact127)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact128)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr fact130)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact131))
-- 111100100100000: sum(torus, double-novak)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness178 : (T1Space ((Circle × Circle) ⊕ (TopologyByExample.DoubleNovak.Space))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((Circle × Circle) ⊕ (TopologyByExample.DoubleNovak.Space))) ∧ (TopologyByExample.KCSpace ((Circle × Circle) ⊕ (TopologyByExample.DoubleNovak.Space))) ∧ (TopologyByExample.KCSquare ((Circle × Circle) ⊕ (TopologyByExample.DoubleNovak.Space))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (¬(CompactSpace ((Circle × Circle) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (CountablyCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.DoubleNovak.Space))) ∧ (¬(TopologyByExample.AnticompactSpace ((Circle × Circle) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (¬(LocallyCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (TopologyByExample.DoubleNovak.Space))) ∧ (¬(SequentialSpace ((Circle × Circle) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (¬(FrechetUrysohnSpace ((Circle × Circle) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((Circle × Circle) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((Circle × Circle) ⊕ (TopologyByExample.DoubleNovak.Space)))) := ⟨fact132, fact133, fact134, fact135, fact136, fact137, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises178 : Core.studyRow ((Circle × Circle) ⊕ (TopologyByExample.DoubleNovak.Space)) = (fun i ↦ (591 : Nat).testBit i.val) :=
  Core.mk_realises 591 (dec_true fact132) (dec_true fact133) (dec_true fact134) (dec_true fact135) (dec_false fact136) (dec_false fact137) (dec_true fact139) (dec_false fact140) (dec_false fact141) (dec_true fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow178 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (591 : Nat).testBit i.val) := by
  first
  | exact ⟨((Circle × Circle) ⊕ (TopologyByExample.DoubleNovak.Space)), inferInstance, realises178⟩
  | let smallEquiv := (equivShrink.{0} ((Circle × Circle) ⊕ (TopologyByExample.DoubleNovak.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((Circle × Circle) ⊕ (TopologyByExample.DoubleNovak.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 591 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact132)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact133)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact134)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact135)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact136)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact137)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact139)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact140)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact141)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact142)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact143)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact144)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact145)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact146)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact147))
-- 111100100100010: sum(double-novak, stone-cech-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness180 : (T1Space ((TopologyByExample.DoubleNovak.Space) ⊕ (Ultrafilter ℕ))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.DoubleNovak.Space) ⊕ (Ultrafilter ℕ))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.DoubleNovak.Space) ⊕ (Ultrafilter ℕ))) ∧ (TopologyByExample.KCSquare ((TopologyByExample.DoubleNovak.Space) ⊕ (Ultrafilter ℕ))) ∧ (¬(T2Space ((TopologyByExample.DoubleNovak.Space) ⊕ (Ultrafilter ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.DoubleNovak.Space) ⊕ (Ultrafilter ℕ)))) ∧ (CountablyCompactSpace ((TopologyByExample.DoubleNovak.Space) ⊕ (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.DoubleNovak.Space) ⊕ (Ultrafilter ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.DoubleNovak.Space) ⊕ (Ultrafilter ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.DoubleNovak.Space) ⊕ (Ultrafilter ℕ))) ∧ (¬(SequentialSpace ((TopologyByExample.DoubleNovak.Space) ⊕ (Ultrafilter ℕ)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.DoubleNovak.Space) ⊕ (Ultrafilter ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.DoubleNovak.Space) ⊕ (Ultrafilter ℕ)))) ∧ (TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.DoubleNovak.Space) ⊕ (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.DoubleNovak.Space) ⊕ (Ultrafilter ℕ)))) := ⟨fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises180 : Core.studyRow ((TopologyByExample.DoubleNovak.Space) ⊕ (Ultrafilter ℕ)) = (fun i ↦ (8783 : Nat).testBit i.val) :=
  Core.mk_realises 8783 (dec_true fact148) (dec_true fact149) (dec_true fact150) (dec_true fact151) (dec_false fact152) (dec_false fact153) (dec_true fact154) (dec_false fact155) (dec_false fact156) (dec_true fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_true fact161) (dec_false fact162)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow180 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (8783 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.DoubleNovak.Space) ⊕ (Ultrafilter ℕ)), inferInstance, realises180⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.DoubleNovak.Space) ⊕ (Ultrafilter ℕ))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.DoubleNovak.Space) ⊕ (Ultrafilter ℕ)), inferInstance, ?_⟩
    exact Core.mk_realises 8783 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact148)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact149)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact150)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact151)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact152)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact153)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact154)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact155)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact156)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact157)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact158)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact159)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact160)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr fact161)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact162))
-- 111100110100010: double-novak
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness183 : (T1Space TopologyByExample.DoubleNovak.Space) ∧ (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.DoubleNovak.Space) ∧ (TopologyByExample.KCSpace TopologyByExample.DoubleNovak.Space) ∧ (TopologyByExample.KCSquare TopologyByExample.DoubleNovak.Space) ∧ (¬(T2Space TopologyByExample.DoubleNovak.Space)) ∧ (¬(CompactSpace TopologyByExample.DoubleNovak.Space)) ∧ (CountablyCompactSpace TopologyByExample.DoubleNovak.Space) ∧ (TopologyByExample.AnticompactSpace TopologyByExample.DoubleNovak.Space) ∧ (¬(LocallyCompactSpace TopologyByExample.DoubleNovak.Space)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.DoubleNovak.Space) ∧ (¬(SequentialSpace TopologyByExample.DoubleNovak.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.DoubleNovak.Space)) ∧ (¬(FirstCountableTopology TopologyByExample.DoubleNovak.Space)) ∧ (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DoubleNovak.Space) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.DoubleNovak.Space)) := ⟨fact84, fact88, fact87, fact91, fact93, fact95, fact138, fact86, fact102, fact104, fact107, fact109, fact111, fact129, fact106⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises183 : Core.studyRow (TopologyByExample.DoubleNovak.Space) = (fun i ↦ (8911 : Nat).testBit i.val) :=
  Core.mk_realises 8911 (dec_true fact84) (dec_true fact88) (dec_true fact87) (dec_true fact91) (dec_false fact93) (dec_false fact95) (dec_true fact138) (dec_true fact86) (dec_false fact102) (dec_true fact104) (dec_false fact107) (dec_false fact109) (dec_false fact111) (dec_true fact129) (dec_false fact106)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow183 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (8911 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.DoubleNovak.Space), inferInstance, realises183⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.DoubleNovak.Space)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.DoubleNovak.Space), inferInstance, ?_⟩
    exact Core.mk_realises 8911 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact84)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact88)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact87)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact91)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact93)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact95)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact138)) (dec_true ((TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph).mpr fact86)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact102)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact104)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact107)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact109)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact111)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr fact129)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact106))
-- 111100110100011: double-tight-novak
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness184 : (T1Space TopologyByExample.DoubleTightNovak.Space) ∧ (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.DoubleTightNovak.Space) ∧ (TopologyByExample.KCSpace TopologyByExample.DoubleTightNovak.Space) ∧ (TopologyByExample.KCSquare TopologyByExample.DoubleTightNovak.Space) ∧ (¬(T2Space TopologyByExample.DoubleTightNovak.Space)) ∧ (¬(CompactSpace TopologyByExample.DoubleTightNovak.Space)) ∧ (CountablyCompactSpace TopologyByExample.DoubleTightNovak.Space) ∧ (TopologyByExample.AnticompactSpace TopologyByExample.DoubleTightNovak.Space) ∧ (¬(LocallyCompactSpace TopologyByExample.DoubleTightNovak.Space)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.DoubleTightNovak.Space) ∧ (¬(SequentialSpace TopologyByExample.DoubleTightNovak.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.DoubleTightNovak.Space)) ∧ (¬(FirstCountableTopology TopologyByExample.DoubleTightNovak.Space)) ∧ (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DoubleTightNovak.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.DoubleTightNovak.Space) := ⟨fact163, fact166, fact165, fact167, fact168, fact170, fact171, fact164, fact174, fact173, fact176, fact177, fact178, fact179, fact180⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises184 : Core.studyRow (TopologyByExample.DoubleTightNovak.Space) = (fun i ↦ (25295 : Nat).testBit i.val) :=
  Core.mk_realises 25295 (dec_true fact163) (dec_true fact166) (dec_true fact165) (dec_true fact167) (dec_false fact168) (dec_false fact170) (dec_true fact171) (dec_true fact164) (dec_false fact174) (dec_true fact173) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_true fact179) (dec_true fact180)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow184 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (25295 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.DoubleTightNovak.Space), inferInstance, realises184⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.DoubleTightNovak.Space)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.DoubleTightNovak.Space), inferInstance, ?_⟩
    exact Core.mk_realises 25295 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact163)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact166)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact165)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact167)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact168)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact170)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact171)) (dec_true ((TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph).mpr fact164)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact174)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact173)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact176)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact177)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact178)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr fact179)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact180))
end TopologyByExample.Slices.WeakSeparation.Witnesses
