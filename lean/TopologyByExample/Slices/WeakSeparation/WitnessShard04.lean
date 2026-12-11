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
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.DoubleUltrafilter
public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Spaces.HalfDisc
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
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
import TopologyByExample.Theorems.DomainTheorySeedValues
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
private noncomputable abbrev sp0 := (TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))
private noncomputable abbrev sp1 := (TopologyByExample.HalfDisc) ⊕ (TopologyByExample.DoubleUltrafilter.Space)
private noncomputable abbrev sp2 := (TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space)
private noncomputable abbrev sp3 := (TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp4 := (ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp5 := (TopologyByExample.Telophase) ⊕ (TopologyByExample.FortTwoToC.Space)
private noncomputable abbrev sp6 := TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)
private noncomputable abbrev sp7 := (TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)
private theorem fact0 : ¬(T1Space (sp0)) :=
  propLogic24 _ _ _ Shared00.fact174 («conditional_rule.sum-t1» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact1 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp0)) :=
  propLogic24 _ _ _ Shared00.fact178 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic24 _ _ _ Shared00.fact163 («conditional_rule.sum-kc-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact3 : ¬(TopologyByExample.KCSquare (sp0)) :=
  propLogic24 _ _ _ Shared00.fact165 («conditional_rule.sum-kc-square» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact4 : ¬(T2Space (sp0)) :=
  propLogic24 _ _ _ Shared00.fact176 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact5 : ¬(CompactSpace (sp0)) :=
  propLogic24 _ _ _ Shared00.fact150 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact6 : CountablyCompactSpace (sp0) :=
  propLogic25 _ _ _ Shared03.fact55 Shared00.fact157 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact7 : ¬(TopologyByExample.AnticompactSpace (sp0)) :=
  propLogic26 _ _ _ Shared03.fact47 («conditional_rule.sum-anticompact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact8 : LocallyCompactSpace (sp0) :=
  propLogic25 _ _ _ Shared03.fact61 Shared00.fact167 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact9 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic24 _ _ _ Shared00.fact149 («conditional_rule.sum-coherent» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact10 : SequentialSpace (sp0) :=
  propLogic25 _ _ _ Shared03.fact53 Shared00.fact169 («conditional_rule.sum-sequential» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact11 : FrechetUrysohnSpace (sp0) :=
  propLogic25 _ _ _ Shared03.fact52 Shared00.fact161 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact12 : ¬(FirstCountableTopology (sp0)) :=
  propLogic26 _ _ _ Shared03.fact58 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact13 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp0)) :=
  propLogic26 _ _ _ Shared03.fact62 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact14 : TopologyByExample.CountablyTightSpace (sp0) :=
  propLogic25 _ _ _ Shared03.fact54 Shared00.fact154 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact15 : ¬(T1Space (sp3)) :=
  propLogic29 _ _ _ Shared03.fact156 («conditional_rule.sum-t1» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact16 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp3)) :=
  propLogic29 _ _ _ Shared03.fact158 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact17 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic29 _ _ _ Shared03.fact147 («conditional_rule.sum-kc-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact18 : ¬(TopologyByExample.KCSquare (sp3)) :=
  propLogic29 _ _ _ Shared03.fact148 («conditional_rule.sum-kc-square» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact19 : ¬(T2Space (sp3)) :=
  propLogic29 _ _ _ Shared03.fact157 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact20 : CompactSpace (sp3) :=
  propLogic31 _ _ _ Shared03.fact43 Shared03.fact138 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact21 : CountablyCompactSpace (sp3) :=
  propLogic31 _ _ _ Shared03.fact55 Shared03.fact143 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact22 : ¬(TopologyByExample.AnticompactSpace (sp3)) :=
  propLogic30 _ _ _ Shared03.fact47 («conditional_rule.sum-anticompact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact23 : LocallyCompactSpace (sp3) :=
  propLogic31 _ _ _ Shared03.fact61 Shared03.fact149 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact24 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic29 _ _ _ Shared03.fact136 («conditional_rule.sum-coherent» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact25 : SequentialSpace (sp3) :=
  propLogic31 _ _ _ Shared03.fact53 Shared03.fact153 («conditional_rule.sum-sequential» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact26 : FrechetUrysohnSpace (sp3) :=
  propLogic31 _ _ _ Shared03.fact52 Shared03.fact146 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact27 : ¬(FirstCountableTopology (sp3)) :=
  propLogic30 _ _ _ Shared03.fact58 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact28 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp3)) :=
  propLogic30 _ _ _ Shared03.fact62 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact29 : TopologyByExample.CountablyTightSpace (sp3) :=
  propLogic31 _ _ _ Shared03.fact54 Shared03.fact142 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact30 : T1Space (sp7) :=
  propLogic25 _ _ _ Shared01.fact58 Shared03.fact21 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact31 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp7)) :=
  propLogic24 _ _ _ Shared03.fact39 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact32 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic24 _ _ _ Shared03.fact23 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact33 : ¬(TopologyByExample.KCSquare (sp7)) :=
  propLogic24 _ _ _ Shared03.fact36 («conditional_rule.sum-kc-square» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact34 : ¬(T2Space (sp7)) :=
  propLogic24 _ _ _ Shared03.fact35 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact35 : ¬(CompactSpace (sp7)) :=
  propLogic26 _ _ _ Shared01.fact71 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact36 : ¬(CountablyCompactSpace (sp7)) :=
  propLogic26 _ _ _ Shared01.fact70 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact37 : ¬(TopologyByExample.AnticompactSpace (sp7)) :=
  propLogic24 _ _ _ Shared03.fact24 («conditional_rule.sum-anticompact» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact38 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic26 _ _ _ Shared01.fact75 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact39 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic25 _ _ _ Shared01.fact68 Shared03.fact26 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact40 : SequentialSpace (sp7) :=
  propLogic25 _ _ _ Shared01.fact72 Shared03.fact38 («conditional_rule.sum-sequential» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact41 : FrechetUrysohnSpace (sp7) :=
  propLogic25 _ _ _ Shared01.fact60 Shared03.fact34 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact42 : FirstCountableTopology (sp7) :=
  propLogic25 _ _ _ Shared01.fact59 Shared03.fact33 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact43 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp7)) :=
  propLogic24 _ _ _ Shared03.fact40 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact44 : TopologyByExample.CountablyTightSpace (sp7) :=
  propLogic25 _ _ _ Shared01.fact73 Shared03.fact31 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact45 : CompactSpace (sp2) :=
  propLogic25 _ _ _ Shared02.fact234 Shared03.fact176 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact46 : ¬(TopologyByExample.AnticompactSpace (sp2)) :=
  propLogic24 _ _ _ Shared02.fact70 («conditional_rule.sum-anticompact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact47 : LocallyCompactSpace (sp2) :=
  propLogic25 _ _ _ Shared00.fact191 Shared03.fact214 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact48 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp2)) :=
  propLogic24 _ _ _ Shared02.fact87 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact49 : T1Space (sp5) :=
  propLogic25 _ _ _ Shared02.fact247 Shared03.fact57 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact50 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp5)) :=
  propLogic26 _ _ _ Shared02.fact253 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact51 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic26 _ _ _ Shared02.fact239 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact52 : ¬(TopologyByExample.KCSquare (sp5)) :=
  propLogic26 _ _ _ Shared02.fact241 («conditional_rule.sum-kc-square» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact53 : ¬(T2Space (sp5)) :=
  propLogic26 _ _ _ Shared02.fact251 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact54 : CompactSpace (sp5) :=
  propLogic25 _ _ _ Shared02.fact234 Shared03.fact43 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact55 : CountablyCompactSpace (sp5) :=
  propLogic25 _ _ _ Shared02.fact235 Shared03.fact55 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact56 : ¬(TopologyByExample.AnticompactSpace (sp5)) :=
  propLogic24 _ _ _ Shared03.fact47 («conditional_rule.sum-anticompact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact57 : LocallyCompactSpace (sp5) :=
  propLogic25 _ _ _ Shared00.fact191 Shared03.fact61 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact58 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic26 _ _ _ Shared02.fact228 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact59 : SequentialSpace (sp5) :=
  propLogic25 _ _ _ Shared02.fact245 Shared03.fact53 («conditional_rule.sum-sequential» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact60 : FrechetUrysohnSpace (sp5) :=
  propLogic25 _ _ _ Shared02.fact244 Shared03.fact52 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact61 : ¬(FirstCountableTopology (sp5)) :=
  propLogic24 _ _ _ Shared03.fact58 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact62 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp5)) :=
  propLogic24 _ _ _ Shared03.fact62 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact63 : TopologyByExample.CountablyTightSpace (sp5) :=
  propLogic25 _ _ _ Shared02.fact232 Shared03.fact54 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact64 : T1Space (sp1) :=
  propLogic25 _ _ _ Shared01.fact58 Shared01.fact32 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact65 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.HalfDisc :=
  propLogic4 _ _ Shared01.fact67 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.HalfDisc)))
private theorem fact66 : TopologyByExample.UniqueSequentialLimitsSpace (sp1) :=
  propLogic25 _ _ _ fact65 Shared01.fact41 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact67 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic24 _ _ _ Shared01.fact36 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact68 : ¬(TopologyByExample.KCSquare (sp1)) :=
  propLogic24 _ _ _ Shared01.fact37 («conditional_rule.sum-kc-square» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact69 : ¬(T2Space (sp1)) :=
  propLogic24 _ _ _ Shared01.fact40 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact70 : ¬(CompactSpace (sp1)) :=
  propLogic26 _ _ _ Shared01.fact71 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact71 : ¬(CountablyCompactSpace (sp1)) :=
  propLogic26 _ _ _ Shared01.fact70 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact72 : ¬(TopologyByExample.AnticompactSpace (sp1)) :=
  propLogic24 _ _ _ Shared01.fact26 («conditional_rule.sum-anticompact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact73 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic26 _ _ _ Shared01.fact75 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact74 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic24 _ _ _ Shared01.fact25 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact75 : ¬(SequentialSpace (sp1)) :=
  propLogic24 _ _ _ Shared01.fact34 («conditional_rule.sum-sequential» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact76 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic24 _ _ _ Shared01.fact35 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact77 : ¬(FirstCountableTopology (sp1)) :=
  propLogic24 _ _ _ Shared01.fact33 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact78 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp1)) :=
  propLogic26 _ _ _ Shared01.fact65 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact79 : ¬(TopologyByExample.CountablyTightSpace (sp1)) :=
  propLogic24 _ _ _ Shared01.fact30 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact80 : T1Space (sp6) := TopologyByExample.UltrafilterTopology.t1Space_hyperfilter
private theorem fact81 : T1Space (sp4) :=
  propLogic25 _ _ _ Shared01.fact201 fact80 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (sp6)))
private theorem fact82 : TopologyByExample.AnticompactSpace (sp6) := TopologyByExample.UltrafilterTopology.anticompactSpace_hyperfilter
private theorem fact83 : TopologyByExample.KCSpace (sp6) :=
  propLogic22 _ _ _ fact82 fact80 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-space» (X := (sp6)))
private theorem fact84 : TopologyByExample.UniqueSequentialLimitsSpace (sp6) :=
  propLogic4 _ _ fact83 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp6)))
private theorem fact85 : TopologyByExample.UniqueSequentialLimitsSpace (sp4) :=
  propLogic25 _ _ _ Shared01.fact202 fact84 («conditional_rule.sum-unique-sequential-limits» (X := (ℝ × ℝ)) (Y := (sp6)))
private theorem fact86 : TopologyByExample.KCSpace (sp4) :=
  propLogic25 _ _ _ Shared01.fact175 fact83 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (sp6)))
private theorem fact87 : TopologyByExample.KCSquare (sp6) :=
  propLogic6 _ _ _ fact80 fact82 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-square» (X := (sp6)))
private theorem fact88 : TopologyByExample.KCSquare (sp4) :=
  propLogic25 _ _ _ Shared01.fact191 fact87 («conditional_rule.sum-kc-square» (X := (ℝ × ℝ)) (Y := (sp6)))
private theorem fact89 : ¬(TopologyByExample.SoberSpace (sp6)) := TopologyByExample.DomainTheorySeedValues.freeUltrafilterTopology_not_soberSpace
private theorem fact90 : ¬(T2Space (sp6)) :=
  propLogic3 _ _ fact89 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (sp6)))
private theorem fact91 : ¬(T2Space (sp4)) :=
  propLogic24 _ _ _ fact90 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (sp6)))
private theorem fact92 : ¬(WeaklyLocallyCompactSpace (sp6)) := TopologyByExample.UltrafilterTopology.not_weaklyLocallyCompactSpace_hyperfilter
private theorem fact93 : ¬(CompactSpace (sp6)) :=
  propLogic1 _ _ fact92 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (sp6)))
private theorem fact94 : ¬(CompactSpace (sp4)) :=
  propLogic24 _ _ _ fact93 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (sp6)))
private theorem fact95 : Countable (sp6) := inferInstance
private theorem fact96 : LindelofSpace (sp6) :=
  propLogic4 _ _ fact95 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (sp6)))
private theorem fact97 : ¬(CountablyCompactSpace (sp6)) :=
  propLogic9 _ _ _ fact96 fact93 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (sp6)))
private theorem fact98 : ¬(CountablyCompactSpace (sp4)) :=
  propLogic24 _ _ _ fact97 («conditional_rule.sum-countably-compact» (X := (ℝ × ℝ)) (Y := (sp6)))
private theorem fact99 : ¬(TopologyByExample.AnticompactSpace (sp4)) :=
  propLogic26 _ _ _ Shared01.fact171 («conditional_rule.sum-anticompact» (X := (ℝ × ℝ)) (Y := (sp6)))
private theorem fact100 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic1 _ _ fact92 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp6)))
private theorem fact101 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic24 _ _ _ fact100 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (sp6)))
private theorem fact102 : TopologyByExample.CoherentSpace (sp6) :=
  propLogic4 _ _ fact82 (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (sp6)))
private theorem fact103 : TopologyByExample.CoherentSpace (sp4) :=
  propLogic25 _ _ _ Shared01.fact176 fact102 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (sp6)))
private theorem fact104 : TopologyByExample.SequentiallyDiscreteSpace (sp6) :=
  propLogic22 _ _ _ fact82 fact80 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (sp6)))
private theorem fact105 : ¬(DiscreteTopology (sp6)) :=
  propLogic1 _ _ fact92 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (sp6)))
private theorem fact106 : ¬(SequentialSpace (sp6)) :=
  propLogic42 _ _ _ fact104 fact105 (fun _ _ ↦ «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (sp6)))
private theorem fact107 : ¬(SequentialSpace (sp4)) :=
  propLogic24 _ _ _ fact106 («conditional_rule.sum-sequential» (X := (ℝ × ℝ)) (Y := (sp6)))
private theorem fact108 : ¬(FrechetUrysohnSpace (sp6)) :=
  propLogic9 _ _ _ fact104 fact105 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (sp6)))
private theorem fact109 : ¬(FrechetUrysohnSpace (sp4)) :=
  propLogic24 _ _ _ fact108 («conditional_rule.sum-frechet-urysohn» (X := (ℝ × ℝ)) (Y := (sp6)))
private theorem fact110 : ¬(FirstCountableTopology (sp6)) :=
  propLogic1 _ _ fact108 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (sp6)))
private theorem fact111 : ¬(FirstCountableTopology (sp4)) :=
  propLogic24 _ _ _ fact110 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (sp6)))
private theorem fact112 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp4)) :=
  propLogic26 _ _ _ Shared01.fact199 («conditional_rule.sum-sequentially-discrete» (X := (ℝ × ℝ)) (Y := (sp6)))
private theorem fact113 : TopologyByExample.HereditarilySeparableSpace (sp6) :=
  propLogic4 _ _ fact95 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (sp6)))
private theorem fact114 : TopologyByExample.CountablyTightSpace (sp6) :=
  propLogic0 _ _ fact113 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (sp6)))
private theorem fact115 : TopologyByExample.CountablyTightSpace (sp4) :=
  propLogic25 _ _ _ Shared01.fact183 fact114 («conditional_rule.sum-countable-tightness» (X := (ℝ × ℝ)) (Y := (sp6)))
private theorem fact116 : TopologyByExample.KCSquare TopologyByExample.HalfDisc :=
  propLogic0 _ _ Shared01.fact57 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (TopologyByExample.HalfDisc)))
-- 000000101011001: sum(fort-two-to-c, sum(long-ray, poset-two-zeros))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness33 : (¬(T1Space ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T2Space ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(CompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (CountablyCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (LocallyCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (SequentialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises33 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))) = (fun i ↦ (19776 : Nat).testBit i.val) :=
  Core.mk_realises 19776 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_true fact6) (dec_false fact7) (dec_true fact8) (dec_false fact9) (dec_true fact10) (dec_true fact11) (dec_false fact12) (dec_false fact13) (dec_true fact14)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow33 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (19776 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))), inferInstance, realises33⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))), inferInstance, ?_⟩
    exact Core.mk_realises 19776 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact0)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact1)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact5)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact7)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact8)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact9)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact10)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact11)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact12)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact13)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact14))
-- 000001101011001: sum(fort-two-to-c, poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness51 : (¬(T1Space ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (CompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (CountablyCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (LocallyCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (SequentialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.PosetTwoZeros))) := ⟨fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22, fact23, fact24, fact25, fact26, fact27, fact28, fact29⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises51 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (19808 : Nat).testBit i.val) :=
  Core.mk_realises 19808 (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_true fact20) (dec_true fact21) (dec_false fact22) (dec_true fact23) (dec_false fact24) (dec_true fact25) (dec_true fact26) (dec_false fact27) (dec_false fact28) (dec_true fact29)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow51 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (19808 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, realises51⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.PosetTwoZeros))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, ?_⟩
    exact Core.mk_realises 19808 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact15)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact16)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact17)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact18)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact19)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact20)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact21)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact22)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact23)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact24)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact25)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact26)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact27)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact28)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact29))
-- 100000000111101: sum(half-disc, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness67 : (T1Space ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (SequentialSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (FrechetUrysohnSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) := ⟨fact30, fact31, fact32, fact33, fact34, fact35, fact36, fact37, fact38, fact39, fact40, fact41, fact42, fact43, fact44⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises67 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (24065 : Nat).testBit i.val) :=
  Core.mk_realises 24065 (dec_true fact30) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_true fact39) (dec_true fact40) (dec_true fact41) (dec_true fact42) (dec_false fact43) (dec_true fact44)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow67 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (24065 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)), inferInstance, realises67⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)), inferInstance, ?_⟩
    exact Core.mk_realises 24065 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact30)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact31)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact32)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact33)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact34)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact35)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact36)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact37)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact38)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact39)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact40)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact41)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr fact42)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact43)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact44))
-- 100001101010001: sum(telophase, franklin-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness103 : (T1Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (CompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (CountablyCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (SequentialSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space))) := ⟨Shared02.fact248, Shared02.fact254, Shared02.fact240, Shared02.fact242, Shared02.fact252, fact45, Shared02.fact236, fact46, fact47, Shared02.fact229, Shared02.fact246, Shared02.fact238, Shared02.fact237, fact48, Shared02.fact233⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises103 : Core.studyRow ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (17761 : Nat).testBit i.val) :=
  Core.mk_realises 17761 (dec_true Shared02.fact248) (dec_false Shared02.fact254) (dec_false Shared02.fact240) (dec_false Shared02.fact242) (dec_false Shared02.fact252) (dec_true fact45) (dec_true Shared02.fact236) (dec_false fact46) (dec_true fact47) (dec_false Shared02.fact229) (dec_true Shared02.fact246) (dec_false Shared02.fact238) (dec_false Shared02.fact237) (dec_false fact48) (dec_true Shared02.fact233)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow103 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17761 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, realises103⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 17761 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared02.fact248)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact254)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact240)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr Shared02.fact242)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr Shared02.fact252)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact45)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared02.fact236)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact46)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact47)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact229)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr Shared02.fact246)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact238)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr Shared02.fact237)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact48)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared02.fact233))
-- 100001101011001: sum(telophase, fort-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness104 : (T1Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (CompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (CountablyCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (SequentialSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (FrechetUrysohnSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FortTwoToC.Space))) := ⟨fact49, fact50, fact51, fact52, fact53, fact54, fact55, fact56, fact57, fact58, fact59, fact60, fact61, fact62, fact63⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises104 : Core.studyRow ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FortTwoToC.Space)) = (fun i ↦ (19809 : Nat).testBit i.val) :=
  Core.mk_realises 19809 (dec_true fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_true fact54) (dec_true fact55) (dec_false fact56) (dec_true fact57) (dec_false fact58) (dec_true fact59) (dec_true fact60) (dec_false fact61) (dec_false fact62) (dec_true fact63)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow104 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (19809 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.Telophase) ⊕ (TopologyByExample.FortTwoToC.Space)), inferInstance, realises104⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FortTwoToC.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FortTwoToC.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 19809 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact49)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact50)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact51)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact52)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact53)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact54)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact55)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact56)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact57)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact58)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact59)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact60)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact61)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact62)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact63))
-- 110000000000000: sum(half-disc, double-ultrafilter)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness110 : (T1Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) := ⟨fact64, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact76, fact77, fact78, fact79⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises110 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.DoubleUltrafilter.Space)) = (fun i ↦ (3 : Nat).testBit i.val) :=
  Core.mk_realises 3 (dec_true fact64) (dec_true fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_false fact79)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow110 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (3 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.DoubleUltrafilter.Space)), inferInstance, realises110⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.DoubleUltrafilter.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.DoubleUltrafilter.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 3 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact64)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact66)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact67)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact68)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact69)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact70)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact71)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact72)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact73)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact74)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact75)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact76)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact77)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact78)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact79))
-- 111100000100001: sum(plane, free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness132 : (T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.KCSquare ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CountablyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(SequentialSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FrechetUrysohnSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CountablyTightSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) := ⟨fact81, fact85, fact86, fact88, fact91, fact94, fact98, fact99, fact101, fact103, fact107, fact109, fact111, fact112, fact115⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises132 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (16911 : Nat).testBit i.val) :=
  Core.mk_realises 16911 (dec_true fact81) (dec_true fact85) (dec_true fact86) (dec_true fact88) (dec_false fact91) (dec_false fact94) (dec_false fact98) (dec_false fact99) (dec_false fact101) (dec_true fact103) (dec_false fact107) (dec_false fact109) (dec_false fact111) (dec_false fact112) (dec_true fact115)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow132 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16911 : Nat).testBit i.val) := by
  first
  | exact ⟨((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, realises132⟩
  | let smallEquiv := (equivShrink.{0} ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, ?_⟩
    exact Core.mk_realises 16911 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact81)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact85)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact86)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact88)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact91)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact94)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact98)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact99)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact101)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact103)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact107)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact109)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact111)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact112)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact115))
-- 111100010100011: free-ultrafilter-topology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness135 : (T1Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (TopologyByExample.KCSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (TopologyByExample.KCSquare (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (¬(T2Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(CountablyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.AnticompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (¬(LocallyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (¬(SequentialSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) := ⟨fact80, fact84, fact83, fact87, fact90, fact93, fact97, fact82, fact100, fact102, fact106, fact108, fact110, fact104, fact114⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises135 : Core.studyRow (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) = (fun i ↦ (25231 : Nat).testBit i.val) :=
  Core.mk_realises 25231 (dec_true fact80) (dec_true fact84) (dec_true fact83) (dec_true fact87) (dec_false fact90) (dec_false fact93) (dec_false fact97) (dec_true fact82) (dec_false fact100) (dec_true fact102) (dec_false fact106) (dec_false fact108) (dec_false fact110) (dec_true fact104) (dec_true fact114)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow135 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (25231 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)), inferInstance, realises135⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)), inferInstance, ?_⟩
    exact Core.mk_realises 25231 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact80)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact84)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact83)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact87)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact90)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact93)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact97)) (dec_true ((TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph).mpr fact82)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact100)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact102)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact106)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact108)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact110)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr fact104)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact114))
-- 111110000111101: half-disc
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness141 : (T1Space TopologyByExample.HalfDisc) ∧ (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.HalfDisc) ∧ (TopologyByExample.KCSpace TopologyByExample.HalfDisc) ∧ (TopologyByExample.KCSquare TopologyByExample.HalfDisc) ∧ (T2Space TopologyByExample.HalfDisc) ∧ (¬(CompactSpace TopologyByExample.HalfDisc)) ∧ (¬(CountablyCompactSpace TopologyByExample.HalfDisc)) ∧ (¬(TopologyByExample.AnticompactSpace TopologyByExample.HalfDisc)) ∧ (¬(LocallyCompactSpace TopologyByExample.HalfDisc)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.HalfDisc) ∧ (SequentialSpace TopologyByExample.HalfDisc) ∧ (FrechetUrysohnSpace TopologyByExample.HalfDisc) ∧ (FirstCountableTopology TopologyByExample.HalfDisc) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.HalfDisc)) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.HalfDisc) := ⟨Shared01.fact58, fact65, Shared01.fact67, fact116, Shared01.fact57, Shared01.fact71, Shared01.fact70, Shared01.fact66, Shared01.fact75, Shared01.fact68, Shared01.fact72, Shared01.fact60, Shared01.fact59, Shared01.fact65, Shared01.fact73⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises141 : Core.studyRow (TopologyByExample.HalfDisc) = (fun i ↦ (24095 : Nat).testBit i.val) :=
  Core.mk_realises 24095 (dec_true Shared01.fact58) (dec_true fact65) (dec_true Shared01.fact67) (dec_true fact116) (dec_true Shared01.fact57) (dec_false Shared01.fact71) (dec_false Shared01.fact70) (dec_false Shared01.fact66) (dec_false Shared01.fact75) (dec_true Shared01.fact68) (dec_true Shared01.fact72) (dec_true Shared01.fact60) (dec_true Shared01.fact59) (dec_false Shared01.fact65) (dec_true Shared01.fact73)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow141 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (24095 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.HalfDisc), inferInstance, realises141⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.HalfDisc)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.HalfDisc), inferInstance, ?_⟩
    exact Core.mk_realises 24095 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared01.fact58)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact65)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr Shared01.fact67)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact116)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr Shared01.fact57)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact71)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact70)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact66)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact75)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared01.fact68)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr Shared01.fact72)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr Shared01.fact60)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr Shared01.fact59)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact65)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared01.fact73))
-- 111111101110001: franklin-compact
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness162 : (T1Space TopologyByExample.FranklinCompact.Space) ∧ (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.FranklinCompact.Space) ∧ (TopologyByExample.KCSpace TopologyByExample.FranklinCompact.Space) ∧ (TopologyByExample.KCSquare TopologyByExample.FranklinCompact.Space) ∧ (T2Space TopologyByExample.FranklinCompact.Space) ∧ (CompactSpace TopologyByExample.FranklinCompact.Space) ∧ (CountablyCompactSpace TopologyByExample.FranklinCompact.Space) ∧ (¬(TopologyByExample.AnticompactSpace TopologyByExample.FranklinCompact.Space)) ∧ (LocallyCompactSpace TopologyByExample.FranklinCompact.Space) ∧ (TopologyByExample.CoherentSpace TopologyByExample.FranklinCompact.Space) ∧ (SequentialSpace TopologyByExample.FranklinCompact.Space) ∧ (¬(FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space)) ∧ (¬(FirstCountableTopology TopologyByExample.FranklinCompact.Space)) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FranklinCompact.Space)) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space) := ⟨Shared03.fact191, Shared02.fact89, Shared03.fact173, Shared02.fact81, Shared03.fact172, Shared03.fact176, Shared03.fact181, Shared02.fact70, Shared03.fact214, Shared03.fact174, Shared03.fact178, Shared03.fact183, Shared03.fact184, Shared02.fact87, Shared03.fact179⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises162 : Core.studyRow (TopologyByExample.FranklinCompact.Space) = (fun i ↦ (18303 : Nat).testBit i.val) :=
  Core.mk_realises 18303 (dec_true Shared03.fact191) (dec_true Shared02.fact89) (dec_true Shared03.fact173) (dec_true Shared02.fact81) (dec_true Shared03.fact172) (dec_true Shared03.fact176) (dec_true Shared03.fact181) (dec_false Shared02.fact70) (dec_true Shared03.fact214) (dec_true Shared03.fact174) (dec_true Shared03.fact178) (dec_false Shared03.fact183) (dec_false Shared03.fact184) (dec_false Shared02.fact87) (dec_true Shared03.fact179)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow162 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (18303 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.FranklinCompact.Space), inferInstance, realises162⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.FranklinCompact.Space)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.FranklinCompact.Space), inferInstance, ?_⟩
    exact Core.mk_realises 18303 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared03.fact191)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr Shared02.fact89)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr Shared03.fact173)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr Shared02.fact81)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr Shared03.fact172)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared03.fact176)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared03.fact181)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact70)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr Shared03.fact214)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared03.fact174)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr Shared03.fact178)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact183)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr Shared03.fact184)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact87)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared03.fact179))
end TopologyByExample.Slices.WeakSeparation.Witnesses
