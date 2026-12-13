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
public import TopologyByExample.Spaces.CoCompact
public import TopologyByExample.Spaces.CoherentFan
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CollapsedSpine
public import TopologyByExample.Spaces.CrossFan
public import TopologyByExample.Spaces.DoubleUltrafilter
public import TopologyByExample.Spaces.EitherOr
public import TopologyByExample.Spaces.InjectiveMADCompact
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakNotNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.NovakSpace
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.PuncturedFedorchuk
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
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
Generated witness proof shard 02 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.CollapsedSpine.Compactification)
private noncomputable abbrev sp1 := (TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.DoubleUltrafilter.Space)
private noncomputable abbrev sp2 := (TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CollapsedSpine.Compactification)
private noncomputable abbrev sp3 := (TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp4 := (TopologyByExample.LongRay) ⊕ (TopologyByExample.CollapsedSpine.Compactification)
private noncomputable abbrev sp5 := (TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoherentFan)
private noncomputable abbrev sp6 := (TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoWeakPPointDeletion)
private noncomputable abbrev sp7 := (TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoherentFan)
private noncomputable abbrev sp8 := (ℝ × ℝ) ⊕ (TopologyByExample.CollapsedSpine.Compactification)
private noncomputable abbrev sp9 := (ℝ × ℝ) ⊕ (TopologyByExample.CoherentFan)
private theorem fact0 : ¬(T1Space (sp3)) :=
  propLogic64 _ _ _ Shared03.fact154 («conditional_rule.sum-t1» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp3)) :=
  propLogic64 _ _ _ Shared03.fact156 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic64 _ _ _ Shared03.fact145 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact3 : ¬(TopologyByExample.KCSquare (sp3)) :=
  propLogic65 _ _ _ Shared01.fact21 («conditional_rule.sum-kc-square» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact4 : ¬(T2Space (sp3)) :=
  propLogic65 _ _ _ Shared01.fact20 («conditional_rule.sum-t2» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact5 : CompactSpace (sp3) :=
  propLogic66 _ _ _ Shared01.fact19 Shared03.fact136 («conditional_rule.sum-compact» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact6 : CountablyCompactSpace (sp3) :=
  propLogic66 _ _ _ Shared01.fact26 Shared03.fact141 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact7 : ¬(TopologyByExample.AnticompactSpace (sp3)) :=
  propLogic65 _ _ _ Shared01.fact22 («conditional_rule.sum-anticompact» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact8 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic65 _ _ _ Shared01.fact32 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact9 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic64 _ _ _ Shared03.fact134 («conditional_rule.sum-coherent» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact10 : ¬(SequentialSpace (sp3)) :=
  propLogic65 _ _ _ Shared01.fact29 («conditional_rule.sum-sequential» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact11 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic65 _ _ _ Shared01.fact30 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact12 : ¬(FirstCountableTopology (sp3)) :=
  propLogic65 _ _ _ Shared01.fact28 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact13 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp3)) :=
  propLogic64 _ _ _ Shared03.fact153 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact14 : ¬(TopologyByExample.CountablyTightSpace (sp3)) :=
  propLogic65 _ _ _ Shared01.fact25 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact15 : ¬(T1Space (sp0)) :=
  propLogic44 _ _ _ Shared02.fact182 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact16 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp0)) :=
  propLogic44 _ _ _ Shared01.fact104 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact17 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic44 _ _ _ Shared01.fact87 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact18 : ¬(TopologyByExample.KCSquare (sp0)) :=
  propLogic53 _ _ _ Shared01.fact21 («conditional_rule.sum-kc-square» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact19 : ¬(T2Space (sp0)) :=
  propLogic53 _ _ _ Shared01.fact20 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact20 : CompactSpace (sp0) :=
  propLogic42 _ _ _ Shared02.fact166 Shared01.fact19 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact21 : CountablyCompactSpace (sp0) :=
  propLogic42 _ _ _ Shared02.fact173 Shared01.fact26 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact22 : ¬(TopologyByExample.AnticompactSpace (sp0)) :=
  propLogic53 _ _ _ Shared01.fact22 («conditional_rule.sum-anticompact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact23 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic53 _ _ _ Shared01.fact32 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact24 : TopologyByExample.CoherentSpace (sp0) :=
  propLogic42 _ _ _ Shared01.fact60 Shared01.fact24 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact25 : ¬(SequentialSpace (sp0)) :=
  propLogic53 _ _ _ Shared01.fact29 («conditional_rule.sum-sequential» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact26 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic53 _ _ _ Shared01.fact30 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact27 : ¬(FirstCountableTopology (sp0)) :=
  propLogic53 _ _ _ Shared01.fact28 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact28 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp0)) :=
  propLogic44 _ _ _ Shared01.fact101 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact29 : ¬(TopologyByExample.CountablyTightSpace (sp0)) :=
  propLogic53 _ _ _ Shared01.fact25 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact30 : T1Space (sp7) :=
  propLogic42 _ _ _ Shared01.fact54 Shared03.fact37 («conditional_rule.sum-t1» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact31 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp7)) :=
  propLogic53 _ _ _ Shared03.fact38 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact32 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic53 _ _ _ Shared03.fact39 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact33 : ¬(TopologyByExample.KCSquare (sp7)) :=
  propLogic53 _ _ _ Shared03.fact49 («conditional_rule.sum-kc-square» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact34 : ¬(T2Space (sp7)) :=
  propLogic53 _ _ _ Shared03.fact53 («conditional_rule.sum-t2» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact35 : ¬(CompactSpace (sp7)) :=
  propLogic44 _ _ _ Shared01.fact43 («conditional_rule.sum-compact» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact36 : ¬(CountablyCompactSpace (sp7)) :=
  propLogic44 _ _ _ Shared01.fact42 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact37 : ¬(TopologyByExample.AnticompactSpace (sp7)) :=
  propLogic53 _ _ _ Shared03.fact40 («conditional_rule.sum-anticompact» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact38 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic53 _ _ _ Shared03.fact50 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact39 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic42 _ _ _ Shared01.fact41 Shared03.fact41 («conditional_rule.sum-coherent» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact40 : SequentialSpace (sp7) :=
  propLogic42 _ _ _ Shared01.fact45 Shared03.fact51 («conditional_rule.sum-sequential» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact41 : FrechetUrysohnSpace (sp7) :=
  propLogic42 _ _ _ Shared01.fact44 Shared03.fact48 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact42 : ¬(FirstCountableTopology (sp7)) :=
  propLogic44 _ _ _ Shared01.fact51 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact43 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp7)) :=
  propLogic53 _ _ _ Shared03.fact52 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact44 : TopologyByExample.CountablyTightSpace (sp7) :=
  propLogic42 _ _ _ Shared01.fact46 Shared03.fact45 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact45 : T1Space (sp9) :=
  propLogic42 _ _ _ Shared02.fact162 Shared03.fact37 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact46 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp9)) :=
  propLogic53 _ _ _ Shared03.fact38 («conditional_rule.sum-unique-sequential-limits» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact47 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic53 _ _ _ Shared03.fact39 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact48 : ¬(TopologyByExample.KCSquare (sp9)) :=
  propLogic53 _ _ _ Shared03.fact49 («conditional_rule.sum-kc-square» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact49 : ¬(T2Space (sp9)) :=
  propLogic53 _ _ _ Shared03.fact53 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact50 : ¬(CompactSpace (sp9)) :=
  propLogic44 _ _ _ Shared02.fact137 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact51 : ¬(CountablyCompactSpace (sp9)) :=
  propLogic44 _ _ _ Shared02.fact146 («conditional_rule.sum-countably-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact52 : ¬(TopologyByExample.AnticompactSpace (sp9)) :=
  propLogic53 _ _ _ Shared03.fact40 («conditional_rule.sum-anticompact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact53 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic53 _ _ _ Shared03.fact50 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact54 : TopologyByExample.CoherentSpace (sp9) :=
  propLogic42 _ _ _ Shared02.fact135 Shared03.fact41 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact55 : SequentialSpace (sp9) :=
  propLogic42 _ _ _ Shared02.fact157 Shared03.fact51 («conditional_rule.sum-sequential» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact56 : FrechetUrysohnSpace (sp9) :=
  propLogic42 _ _ _ Shared02.fact153 Shared03.fact48 («conditional_rule.sum-frechet-urysohn» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact57 : FirstCountableTopology (sp9) :=
  propLogic42 _ _ _ Shared02.fact152 Shared03.fact47 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact58 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp9)) :=
  propLogic53 _ _ _ Shared03.fact52 («conditional_rule.sum-sequentially-discrete» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact59 : TopologyByExample.CountablyTightSpace (sp9) :=
  propLogic42 _ _ _ Shared02.fact142 Shared03.fact45 («conditional_rule.sum-countable-tightness» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact60 : T1Space (sp5) :=
  propLogic42 _ _ _ Shared00.fact93 Shared03.fact37 («conditional_rule.sum-t1» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact61 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp5)) :=
  propLogic53 _ _ _ Shared03.fact38 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact62 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic53 _ _ _ Shared03.fact39 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact63 : ¬(TopologyByExample.KCSquare (sp5)) :=
  propLogic53 _ _ _ Shared03.fact49 («conditional_rule.sum-kc-square» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact64 : ¬(T2Space (sp5)) :=
  propLogic53 _ _ _ Shared03.fact53 («conditional_rule.sum-t2» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact65 : ¬(CompactSpace (sp5)) :=
  propLogic44 _ _ _ Shared00.fact78 («conditional_rule.sum-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact66 : CountablyCompactSpace (sp5) :=
  propLogic42 _ _ _ Shared00.fact82 Shared03.fact46 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact67 : ¬(TopologyByExample.AnticompactSpace (sp5)) :=
  propLogic53 _ _ _ Shared03.fact40 («conditional_rule.sum-anticompact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact68 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic53 _ _ _ Shared03.fact50 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact69 : TopologyByExample.CoherentSpace (sp5) :=
  propLogic42 _ _ _ Shared00.fact76 Shared03.fact41 («conditional_rule.sum-coherent» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact70 : ¬(SequentialSpace (sp5)) :=
  propLogic44 _ _ _ Shared00.fact86 («conditional_rule.sum-sequential» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact71 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic44 _ _ _ Shared00.fact87 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact72 : ¬(FirstCountableTopology (sp5)) :=
  propLogic44 _ _ _ Shared00.fact85 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact73 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp5)) :=
  propLogic53 _ _ _ Shared03.fact52 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact74 : ¬(TopologyByExample.CountablyTightSpace (sp5)) :=
  propLogic44 _ _ _ Shared00.fact81 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact75 : T1Space (sp6) :=
  propLogic42 _ _ _ Shared01.fact54 Shared02.fact18 («conditional_rule.sum-t1» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact76 : TopologyByExample.UniqueSequentialLimitsSpace (sp6) :=
  propLogic42 _ _ _ Shared01.fact49 Shared02.fact9 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact77 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic53 _ _ _ Shared02.fact10 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact78 : ¬(TopologyByExample.KCSquare (sp6)) :=
  propLogic53 _ _ _ Shared02.fact15 («conditional_rule.sum-kc-square» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact79 : ¬(T2Space (sp6)) :=
  propLogic53 _ _ _ Shared02.fact11 («conditional_rule.sum-t2» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact80 : ¬(CompactSpace (sp6)) :=
  propLogic44 _ _ _ Shared01.fact43 («conditional_rule.sum-compact» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact81 : ¬(CountablyCompactSpace (sp6)) :=
  propLogic44 _ _ _ Shared01.fact42 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact82 : ¬(TopologyByExample.AnticompactSpace (sp6)) :=
  propLogic53 _ _ _ Shared02.fact4 («conditional_rule.sum-anticompact» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact83 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic44 _ _ _ Shared01.fact52 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact84 : TopologyByExample.CoherentSpace (sp6) :=
  propLogic42 _ _ _ Shared01.fact41 Shared02.fact5 («conditional_rule.sum-coherent» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact85 : ¬(SequentialSpace (sp6)) :=
  propLogic53 _ _ _ Shared02.fact13 («conditional_rule.sum-sequential» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact86 : ¬(FrechetUrysohnSpace (sp6)) :=
  propLogic53 _ _ _ Shared02.fact14 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact87 : ¬(FirstCountableTopology (sp6)) :=
  propLogic53 _ _ _ Shared02.fact12 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact88 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp6)) :=
  propLogic44 _ _ _ Shared01.fact53 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact89 : ¬(TopologyByExample.CountablyTightSpace (sp6)) :=
  propLogic53 _ _ _ Shared02.fact6 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact90 : T1Space (sp1) :=
  propLogic66 _ _ _ Shared01.fact18 Shared00.fact7 («conditional_rule.sum-t1» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact91 : TopologyByExample.UniqueSequentialLimitsSpace (sp1) :=
  propLogic66 _ _ _ Shared01.fact27 Shared00.fact16 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact92 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic64 _ _ _ Shared00.fact11 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact93 : ¬(TopologyByExample.KCSquare (sp1)) :=
  propLogic65 _ _ _ Shared01.fact21 («conditional_rule.sum-kc-square» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact94 : ¬(T2Space (sp1)) :=
  propLogic65 _ _ _ Shared01.fact20 («conditional_rule.sum-t2» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact95 : CompactSpace (sp1) :=
  propLogic66 _ _ _ Shared01.fact19 Shared00.fact4 («conditional_rule.sum-compact» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact96 : CountablyCompactSpace (sp1) :=
  propLogic66 _ _ _ Shared01.fact26 Shared00.fact6 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact97 : ¬(TopologyByExample.AnticompactSpace (sp1)) :=
  propLogic65 _ _ _ Shared01.fact22 («conditional_rule.sum-anticompact» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact98 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic65 _ _ _ Shared01.fact32 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact99 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic64 _ _ _ Shared00.fact0 («conditional_rule.sum-coherent» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact100 : ¬(SequentialSpace (sp1)) :=
  propLogic65 _ _ _ Shared01.fact29 («conditional_rule.sum-sequential» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact101 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic65 _ _ _ Shared01.fact30 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact102 : ¬(FirstCountableTopology (sp1)) :=
  propLogic65 _ _ _ Shared01.fact28 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact103 : TopologyByExample.SequentiallyDiscreteSpace (sp1) :=
  propLogic66 _ _ _ Shared01.fact33 Shared00.fact14 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact104 : ¬(TopologyByExample.CountablyTightSpace (sp1)) :=
  propLogic65 _ _ _ Shared01.fact25 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact105 : T1Space (sp8) :=
  propLogic42 _ _ _ Shared02.fact162 Shared01.fact18 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact106 : TopologyByExample.UniqueSequentialLimitsSpace (sp8) :=
  propLogic42 _ _ _ Shared02.fact165 Shared01.fact27 («conditional_rule.sum-unique-sequential-limits» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact107 : TopologyByExample.KCSpace (sp8) :=
  propLogic42 _ _ _ Shared02.fact134 Shared01.fact23 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact108 : ¬(TopologyByExample.KCSquare (sp8)) :=
  propLogic53 _ _ _ Shared01.fact21 («conditional_rule.sum-kc-square» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact109 : ¬(T2Space (sp8)) :=
  propLogic53 _ _ _ Shared01.fact20 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact110 : ¬(CompactSpace (sp8)) :=
  propLogic44 _ _ _ Shared02.fact137 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact111 : ¬(CountablyCompactSpace (sp8)) :=
  propLogic44 _ _ _ Shared02.fact146 («conditional_rule.sum-countably-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact112 : ¬(TopologyByExample.AnticompactSpace (sp8)) :=
  propLogic53 _ _ _ Shared01.fact22 («conditional_rule.sum-anticompact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact113 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic53 _ _ _ Shared01.fact32 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact114 : TopologyByExample.CoherentSpace (sp8) :=
  propLogic42 _ _ _ Shared02.fact135 Shared01.fact24 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact115 : ¬(SequentialSpace (sp8)) :=
  propLogic53 _ _ _ Shared01.fact29 («conditional_rule.sum-sequential» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact116 : ¬(FrechetUrysohnSpace (sp8)) :=
  propLogic53 _ _ _ Shared01.fact30 («conditional_rule.sum-frechet-urysohn» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact117 : ¬(FirstCountableTopology (sp8)) :=
  propLogic53 _ _ _ Shared01.fact28 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact118 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp8)) :=
  propLogic44 _ _ _ Shared02.fact160 («conditional_rule.sum-sequentially-discrete» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact119 : ¬(TopologyByExample.CountablyTightSpace (sp8)) :=
  propLogic53 _ _ _ Shared01.fact25 («conditional_rule.sum-countable-tightness» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact120 : T1Space (sp4) :=
  propLogic42 _ _ _ Shared03.fact96 Shared01.fact18 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact121 : TopologyByExample.UniqueSequentialLimitsSpace (sp4) :=
  propLogic42 _ _ _ Shared03.fact97 Shared01.fact27 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact122 : TopologyByExample.KCSpace (sp4) :=
  propLogic42 _ _ _ Shared03.fact84 Shared01.fact23 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact123 : ¬(TopologyByExample.KCSquare (sp4)) :=
  propLogic53 _ _ _ Shared01.fact21 («conditional_rule.sum-kc-square» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact124 : ¬(T2Space (sp4)) :=
  propLogic53 _ _ _ Shared01.fact20 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact125 : ¬(CompactSpace (sp4)) :=
  propLogic44 _ _ _ Shared03.fact79 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact126 : CountablyCompactSpace (sp4) :=
  propLogic42 _ _ _ Shared03.fact90 Shared01.fact26 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact127 : ¬(TopologyByExample.AnticompactSpace (sp4)) :=
  propLogic53 _ _ _ Shared01.fact22 («conditional_rule.sum-anticompact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact128 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic53 _ _ _ Shared01.fact32 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact129 : TopologyByExample.CoherentSpace (sp4) :=
  propLogic42 _ _ _ Shared03.fact85 Shared01.fact24 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact130 : ¬(SequentialSpace (sp4)) :=
  propLogic53 _ _ _ Shared01.fact29 («conditional_rule.sum-sequential» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact131 : ¬(FrechetUrysohnSpace (sp4)) :=
  propLogic53 _ _ _ Shared01.fact30 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact132 : ¬(FirstCountableTopology (sp4)) :=
  propLogic53 _ _ _ Shared01.fact28 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact133 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp4)) :=
  propLogic44 _ _ _ Shared03.fact95 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact134 : ¬(TopologyByExample.CountablyTightSpace (sp4)) :=
  propLogic53 _ _ _ Shared01.fact25 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact135 : T1Space (sp2) :=
  propLogic42 _ _ _ Shared00.fact93 Shared01.fact18 («conditional_rule.sum-t1» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact136 : TopologyByExample.UniqueSequentialLimitsSpace (sp2) :=
  propLogic42 _ _ _ Shared00.fact94 Shared01.fact27 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact137 : TopologyByExample.KCSpace (sp2) :=
  propLogic42 _ _ _ Shared00.fact88 Shared01.fact23 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact138 : ¬(TopologyByExample.KCSquare (sp2)) :=
  propLogic53 _ _ _ Shared01.fact21 («conditional_rule.sum-kc-square» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact139 : ¬(T2Space (sp2)) :=
  propLogic53 _ _ _ Shared01.fact20 («conditional_rule.sum-t2» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact140 : ¬(CompactSpace (sp2)) :=
  propLogic44 _ _ _ Shared00.fact78 («conditional_rule.sum-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact141 : CountablyCompactSpace (sp2) :=
  propLogic42 _ _ _ Shared00.fact82 Shared01.fact26 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact142 : ¬(TopologyByExample.AnticompactSpace (sp2)) :=
  propLogic53 _ _ _ Shared01.fact22 («conditional_rule.sum-anticompact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact143 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic53 _ _ _ Shared01.fact32 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact144 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic42 _ _ _ Shared00.fact76 Shared01.fact24 («conditional_rule.sum-coherent» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact145 : ¬(SequentialSpace (sp2)) :=
  propLogic53 _ _ _ Shared01.fact29 («conditional_rule.sum-sequential» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact146 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic53 _ _ _ Shared01.fact30 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact147 : ¬(FirstCountableTopology (sp2)) :=
  propLogic53 _ _ _ Shared01.fact28 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact148 : TopologyByExample.SequentiallyDiscreteSpace (sp2) :=
  propLogic42 _ _ _ Shared00.fact92 Shared01.fact33 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact149 : ¬(TopologyByExample.CountablyTightSpace (sp2)) :=
  propLogic53 _ _ _ Shared01.fact25 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact150 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.InjectiveMAD.Compactification := TopologyByExample.MediumCluster3MainClosures.injectiveMAD_totallyPathDisconnectedSpace
private theorem fact151 : T1Space TopologyByExample.InjectiveMAD.Compactification :=
  propLogic6 _ _ fact150 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.InjectiveMAD.Compactification)))
private theorem fact152 : TopologyByExample.KCSpace TopologyByExample.InjectiveMAD.Compactification := TopologyByExample.InjectiveMAD.kcSpace
private theorem fact153 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.InjectiveMAD.Compactification :=
  propLogic3 _ _ fact152 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.InjectiveMAD.Compactification)))
private theorem fact154 : CompactSpace TopologyByExample.InjectiveMAD.Compactification := TopologyByExample.InjectiveMAD.compactSpace
private theorem fact155 : ¬(T2Space TopologyByExample.InjectiveMAD.Compactification) := TopologyByExample.InjectiveMAD.not_t2Space
private theorem fact156 : ¬(TopologyByExample.KCSquare TopologyByExample.InjectiveMAD.Compactification) :=
  propLogic33 _ _ _ fact154 fact155 (fun _ _ ↦ «conditional_rule.compact-kc-square-implies-t2» (X := (TopologyByExample.InjectiveMAD.Compactification)))
private theorem fact157 : CountablyCompactSpace TopologyByExample.InjectiveMAD.Compactification :=
  propLogic3 _ _ fact154 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.InjectiveMAD.Compactification)))
private theorem fact158 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.InjectiveMAD.Compactification) :=
  propLogic48 _ _ _ fact151 fact156 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-square» (X := (TopologyByExample.InjectiveMAD.Compactification)))
private theorem fact159 : TopologyByExample.WellFilteredSpace TopologyByExample.InjectiveMAD.Compactification :=
  propLogic3 _ _ fact152 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.InjectiveMAD.Compactification)))
private theorem fact160 : TopologyByExample.CoherentSpace TopologyByExample.InjectiveMAD.Compactification :=
  propLogic6 _ _ fact152 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.InjectiveMAD.Compactification)))
private theorem fact161 : ¬(LocallyCompactSpace TopologyByExample.InjectiveMAD.Compactification) :=
  propLogic49 _ _ _ _ _ fact151 fact159 fact160 fact155 (fun _ _ _ _ ↦ «conditional_rule.t1-well-filtered-coherent-locally-compact-implies-t2» (X := (TopologyByExample.InjectiveMAD.Compactification)))
private theorem fact162 : ¬(SequentialSpace TopologyByExample.InjectiveMAD.Compactification) := TopologyByExample.InjectiveMAD.not_sequentialSpace
private theorem fact163 : ¬(FrechetUrysohnSpace TopologyByExample.InjectiveMAD.Compactification) :=
  propLogic0 _ _ fact162 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.InjectiveMAD.Compactification)))
private theorem fact164 : ¬(FirstCountableTopology TopologyByExample.InjectiveMAD.Compactification) :=
  propLogic0 _ _ fact163 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.InjectiveMAD.Compactification)))
private theorem fact165 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.InjectiveMAD.Compactification) := TopologyByExample.InjectiveMAD.not_sequentiallyDiscreteSpace
private theorem fact166 : TopologyByExample.CountablyTightSpace TopologyByExample.InjectiveMAD.Compactification := TopologyByExample.InjectiveMAD.countablyTightSpace
-- 000001100000000: sum(collapsed-spine, poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness45 : (¬(T1Space ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (CompactSpace ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (CountablyCompactSpace ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(SequentialSpace ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises45 : Core.studyRow ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (96 : Nat).testBit i.val) :=
  Core.mk_realises 96 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_true fact5) (dec_true fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact14)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow45 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (96 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, realises45⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.PosetTwoZeros))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, ?_⟩
    exact Core.mk_realises 96 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact0)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact1)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact4)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact5)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact8)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact9)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact10)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact11)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact12)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact13)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact14))
-- 000001100100000: sum(either-or, collapsed-spine)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness50 : (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.CollapsedSpine.Compactification))) ∧ (CountablyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.CollapsedSpine.Compactification))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.CollapsedSpine.Compactification))) ∧ (¬(SequentialSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) := ⟨fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22, fact23, fact24, fact25, fact26, fact27, fact28, fact29⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises50 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.CollapsedSpine.Compactification)) = (fun i ↦ (608 : Nat).testBit i.val) :=
  Core.mk_realises 608 (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_true fact20) (dec_true fact21) (dec_false fact22) (dec_false fact23) (dec_true fact24) (dec_false fact25) (dec_false fact26) (dec_false fact27) (dec_false fact28) (dec_false fact29)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow50 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (608 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.CollapsedSpine.Compactification)), inferInstance, realises50⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.CollapsedSpine.Compactification))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.CollapsedSpine.Compactification)), inferInstance, ?_⟩
    exact Core.mk_realises 608 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact15)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact16)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact17)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact18)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact19)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact20)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact21)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact22)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact23)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact24)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact25)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact26)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact27)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact28)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact29))
-- 100000000111001: sum(cross-fan, coherent-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness74 : (T1Space ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoherentFan))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(T2Space ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(CompactSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoherentFan)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoherentFan))) ∧ (SequentialSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoherentFan))) ∧ (FrechetUrysohnSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoherentFan))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoherentFan)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoherentFan))) := ⟨fact30, fact31, fact32, fact33, fact34, fact35, fact36, fact37, fact38, fact39, fact40, fact41, fact42, fact43, fact44⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises74 : Core.studyRow ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoherentFan)) = (fun i ↦ (19969 : Nat).testBit i.val) :=
  Core.mk_realises 19969 (dec_true fact30) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_true fact39) (dec_true fact40) (dec_true fact41) (dec_false fact42) (dec_false fact43) (dec_true fact44)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow74 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (19969 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoherentFan)), inferInstance, realises74⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoherentFan))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoherentFan)), inferInstance, ?_⟩
    exact Core.mk_realises 19969 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact30)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact31)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact32)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact33)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact34)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact35)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact36)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact37)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact38)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact39)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact40)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact41)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact42)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact43)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact44))
-- 100000000111101: sum(plane, coherent-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness75 : (T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.CoherentFan))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(TopologyByExample.KCSquare ((ℝ × ℝ) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(CountablyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CoherentFan)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CoherentFan))) ∧ (SequentialSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CoherentFan))) ∧ (FrechetUrysohnSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CoherentFan))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.CoherentFan))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CoherentFan)))) ∧ (TopologyByExample.CountablyTightSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CoherentFan))) := ⟨fact45, fact46, fact47, fact48, fact49, fact50, fact51, fact52, fact53, fact54, fact55, fact56, fact57, fact58, fact59⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises75 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.CoherentFan)) = (fun i ↦ (24065 : Nat).testBit i.val) :=
  Core.mk_realises 24065 (dec_true fact45) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_true fact54) (dec_true fact55) (dec_true fact56) (dec_true fact57) (dec_false fact58) (dec_true fact59)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow75 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (24065 : Nat).testBit i.val) := by
  first
  | exact ⟨((ℝ × ℝ) ⊕ (TopologyByExample.CoherentFan)), inferInstance, realises75⟩
  | let smallEquiv := (equivShrink.{0} ((ℝ × ℝ) ⊕ (TopologyByExample.CoherentFan))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((ℝ × ℝ) ⊕ (TopologyByExample.CoherentFan)), inferInstance, ?_⟩
    exact Core.mk_realises 24065 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact45)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact46)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact47)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact48)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact49)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact50)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact51)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact52)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact53)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact54)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact55)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact56)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr fact57)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact58)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact59))
-- 100000100100000: sum(novak-space, coherent-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness91 : (T1Space ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoherentFan))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(T2Space ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(CompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoherentFan)))) ∧ (CountablyCompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoherentFan))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoherentFan)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoherentFan))) ∧ (¬(SequentialSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoherentFan)))) := ⟨fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises91 : Core.studyRow ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoherentFan)) = (fun i ↦ (577 : Nat).testBit i.val) :=
  Core.mk_realises 577 (dec_true fact60) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_true fact66) (dec_false fact67) (dec_false fact68) (dec_true fact69) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_false fact74)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow91 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (577 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoherentFan)), inferInstance, realises91⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoherentFan))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoherentFan)), inferInstance, ?_⟩
    exact Core.mk_realises 577 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact60)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact61)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact62)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact63)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact64)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact65)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact66)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact67)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact68)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact69)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact70)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact71)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact72)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact73)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact74))
-- 110000000100000: sum(cross-fan, co-weak-p-point-deletion)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness129 : (T1Space ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(T2Space ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(CompactSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (¬(SequentialSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) := ⟨fact75, fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact88, fact89⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises129 : Core.studyRow ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoWeakPPointDeletion)) = (fun i ↦ (515 : Nat).testBit i.val) :=
  Core.mk_realises 515 (dec_true fact75) (dec_true fact76) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_true fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow129 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (515 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoWeakPPointDeletion)), inferInstance, realises129⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoWeakPPointDeletion))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.CoWeakPPointDeletion)), inferInstance, ?_⟩
    exact Core.mk_realises 515 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact75)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact76)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact77)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact78)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact79)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact80)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact81)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact82)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact83)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact84)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact85)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact86)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact87)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact88)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact89))
-- 110001100000010: sum(collapsed-spine, double-ultrafilter)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness148 : (T1Space ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(T2Space ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (CompactSpace ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (CountablyCompactSpace ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) := ⟨fact90, fact91, fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact104⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises148 : Core.studyRow ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.DoubleUltrafilter.Space)) = (fun i ↦ (8291 : Nat).testBit i.val) :=
  Core.mk_realises 8291 (dec_true fact90) (dec_true fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_true fact95) (dec_true fact96) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_true fact103) (dec_false fact104)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow148 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (8291 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.DoubleUltrafilter.Space)), inferInstance, realises148⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.DoubleUltrafilter.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.DoubleUltrafilter.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 8291 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact90)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact91)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact92)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact93)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact94)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact95)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact96)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact97)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact98)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact99)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact100)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact101)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact102)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr fact103)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact104))
-- 111000000100000: sum(plane, collapsed-spine)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness156 : (T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.CollapsedSpine.Compactification))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CollapsedSpine.Compactification))) ∧ (TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CollapsedSpine.Compactification))) ∧ (¬(TopologyByExample.KCSquare ((ℝ × ℝ) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(CountablyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CollapsedSpine.Compactification))) ∧ (¬(SequentialSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(FrechetUrysohnSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) := ⟨fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact119⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises156 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.CollapsedSpine.Compactification)) = (fun i ↦ (519 : Nat).testBit i.val) :=
  Core.mk_realises 519 (dec_true fact105) (dec_true fact106) (dec_true fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_true fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow156 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (519 : Nat).testBit i.val) := by
  first
  | exact ⟨((ℝ × ℝ) ⊕ (TopologyByExample.CollapsedSpine.Compactification)), inferInstance, realises156⟩
  | let smallEquiv := (equivShrink.{0} ((ℝ × ℝ) ⊕ (TopologyByExample.CollapsedSpine.Compactification))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((ℝ × ℝ) ⊕ (TopologyByExample.CollapsedSpine.Compactification)), inferInstance, ?_⟩
    exact Core.mk_realises 519 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact105)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact106)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact107)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact108)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact109)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact110)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact111)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact112)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact113)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact114)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact115)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact116)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact117)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact118)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact119))
-- 111000100100000: sum(long-ray, collapsed-spine)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness161 : (T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CollapsedSpine.Compactification))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CollapsedSpine.Compactification))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CollapsedSpine.Compactification))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (CountablyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CollapsedSpine.Compactification))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CollapsedSpine.Compactification))) ∧ (¬(SequentialSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) := ⟨fact120, fact121, fact122, fact123, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact134⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises161 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CollapsedSpine.Compactification)) = (fun i ↦ (583 : Nat).testBit i.val) :=
  Core.mk_realises 583 (dec_true fact120) (dec_true fact121) (dec_true fact122) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_true fact126) (dec_false fact127) (dec_false fact128) (dec_true fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_false fact134)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow161 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (583 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.CollapsedSpine.Compactification)), inferInstance, realises161⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CollapsedSpine.Compactification))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CollapsedSpine.Compactification)), inferInstance, ?_⟩
    exact Core.mk_realises 583 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact120)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact121)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact122)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact123)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact124)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact125)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact126)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact127)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact128)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact129)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact130)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact131)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact132)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact133)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact134))
-- 111000100100010: sum(novak-space, collapsed-spine)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness163 : (T1Space ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CollapsedSpine.Compactification))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CollapsedSpine.Compactification))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CollapsedSpine.Compactification))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(T2Space ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(CompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (CountablyCompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CollapsedSpine.Compactification))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CollapsedSpine.Compactification))) ∧ (¬(SequentialSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CollapsedSpine.Compactification))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) := ⟨fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises163 : Core.studyRow ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CollapsedSpine.Compactification)) = (fun i ↦ (8775 : Nat).testBit i.val) :=
  Core.mk_realises 8775 (dec_true fact135) (dec_true fact136) (dec_true fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_true fact141) (dec_false fact142) (dec_false fact143) (dec_true fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_true fact148) (dec_false fact149)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow163 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (8775 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CollapsedSpine.Compactification)), inferInstance, realises163⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CollapsedSpine.Compactification))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CollapsedSpine.Compactification)), inferInstance, ?_⟩
    exact Core.mk_realises 8775 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact135)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact136)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact137)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact138)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact139)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact140)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact141)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact142)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact143)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact144)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact145)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact146)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact147)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr fact148)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact149))
-- 111001100100001: compact-injective-mad
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness167 : (T1Space TopologyByExample.InjectiveMAD.Compactification) ∧ (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.InjectiveMAD.Compactification) ∧ (TopologyByExample.KCSpace TopologyByExample.InjectiveMAD.Compactification) ∧ (¬(TopologyByExample.KCSquare TopologyByExample.InjectiveMAD.Compactification)) ∧ (¬(T2Space TopologyByExample.InjectiveMAD.Compactification)) ∧ (CompactSpace TopologyByExample.InjectiveMAD.Compactification) ∧ (CountablyCompactSpace TopologyByExample.InjectiveMAD.Compactification) ∧ (¬(TopologyByExample.AnticompactSpace TopologyByExample.InjectiveMAD.Compactification)) ∧ (¬(LocallyCompactSpace TopologyByExample.InjectiveMAD.Compactification)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.InjectiveMAD.Compactification) ∧ (¬(SequentialSpace TopologyByExample.InjectiveMAD.Compactification)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.InjectiveMAD.Compactification)) ∧ (¬(FirstCountableTopology TopologyByExample.InjectiveMAD.Compactification)) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.InjectiveMAD.Compactification)) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.InjectiveMAD.Compactification) := ⟨fact151, fact153, fact152, fact156, fact155, fact154, fact157, fact158, fact161, fact160, fact162, fact163, fact164, fact165, fact166⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises167 : Core.studyRow (TopologyByExample.InjectiveMAD.Compactification) = (fun i ↦ (16999 : Nat).testBit i.val) :=
  Core.mk_realises 16999 (dec_true fact151) (dec_true fact153) (dec_true fact152) (dec_false fact156) (dec_false fact155) (dec_true fact154) (dec_true fact157) (dec_false fact158) (dec_false fact161) (dec_true fact160) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_true fact166)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow167 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16999 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.InjectiveMAD.Compactification), inferInstance, realises167⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.InjectiveMAD.Compactification)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.InjectiveMAD.Compactification), inferInstance, ?_⟩
    exact Core.mk_realises 16999 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact151)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact153)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact152)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact156)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact155)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact154)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact157)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact158)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact161)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact160)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact162)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact163)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact164)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact165)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact166))
-- 111001100100010: collapsed-spine
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness168 : (T1Space TopologyByExample.CollapsedSpine.Compactification) ∧ (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CollapsedSpine.Compactification) ∧ (TopologyByExample.KCSpace TopologyByExample.CollapsedSpine.Compactification) ∧ (¬(TopologyByExample.KCSquare TopologyByExample.CollapsedSpine.Compactification)) ∧ (¬(T2Space TopologyByExample.CollapsedSpine.Compactification)) ∧ (CompactSpace TopologyByExample.CollapsedSpine.Compactification) ∧ (CountablyCompactSpace TopologyByExample.CollapsedSpine.Compactification) ∧ (¬(TopologyByExample.AnticompactSpace TopologyByExample.CollapsedSpine.Compactification)) ∧ (¬(LocallyCompactSpace TopologyByExample.CollapsedSpine.Compactification)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.CollapsedSpine.Compactification) ∧ (¬(SequentialSpace TopologyByExample.CollapsedSpine.Compactification)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.CollapsedSpine.Compactification)) ∧ (¬(FirstCountableTopology TopologyByExample.CollapsedSpine.Compactification)) ∧ (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CollapsedSpine.Compactification) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.CollapsedSpine.Compactification)) := ⟨Shared01.fact18, Shared01.fact27, Shared01.fact23, Shared01.fact21, Shared01.fact20, Shared01.fact19, Shared01.fact26, Shared01.fact22, Shared01.fact32, Shared01.fact24, Shared01.fact29, Shared01.fact30, Shared01.fact28, Shared01.fact33, Shared01.fact25⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises168 : Core.studyRow (TopologyByExample.CollapsedSpine.Compactification) = (fun i ↦ (8807 : Nat).testBit i.val) :=
  Core.mk_realises 8807 (dec_true Shared01.fact18) (dec_true Shared01.fact27) (dec_true Shared01.fact23) (dec_false Shared01.fact21) (dec_false Shared01.fact20) (dec_true Shared01.fact19) (dec_true Shared01.fact26) (dec_false Shared01.fact22) (dec_false Shared01.fact32) (dec_true Shared01.fact24) (dec_false Shared01.fact29) (dec_false Shared01.fact30) (dec_false Shared01.fact28) (dec_true Shared01.fact33) (dec_false Shared01.fact25)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow168 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (8807 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.CollapsedSpine.Compactification), inferInstance, realises168⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.CollapsedSpine.Compactification)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.CollapsedSpine.Compactification), inferInstance, ?_⟩
    exact Core.mk_realises 8807 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared01.fact18)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr Shared01.fact27)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr Shared01.fact23)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr Shared01.fact21)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr Shared01.fact20)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared01.fact19)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared01.fact26)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact22)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact32)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared01.fact24)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact29)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact30)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr Shared01.fact28)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr Shared01.fact33)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact25))
-- 111100000111001: cross-fan
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness175 : (T1Space TopologyByExample.CrossFan) ∧ (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CrossFan) ∧ (TopologyByExample.KCSpace TopologyByExample.CrossFan) ∧ (TopologyByExample.KCSquare TopologyByExample.CrossFan) ∧ (¬(T2Space TopologyByExample.CrossFan)) ∧ (¬(CompactSpace TopologyByExample.CrossFan)) ∧ (¬(CountablyCompactSpace TopologyByExample.CrossFan)) ∧ (¬(TopologyByExample.AnticompactSpace TopologyByExample.CrossFan)) ∧ (¬(LocallyCompactSpace TopologyByExample.CrossFan)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.CrossFan) ∧ (SequentialSpace TopologyByExample.CrossFan) ∧ (FrechetUrysohnSpace TopologyByExample.CrossFan) ∧ (¬(FirstCountableTopology TopologyByExample.CrossFan)) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CrossFan)) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.CrossFan) := ⟨Shared01.fact54, Shared01.fact49, Shared01.fact40, Shared01.fact39, Shared01.fact50, Shared01.fact43, Shared01.fact42, Shared01.fact38, Shared01.fact52, Shared01.fact41, Shared01.fact45, Shared01.fact44, Shared01.fact51, Shared01.fact53, Shared01.fact46⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises175 : Core.studyRow (TopologyByExample.CrossFan) = (fun i ↦ (19983 : Nat).testBit i.val) :=
  Core.mk_realises 19983 (dec_true Shared01.fact54) (dec_true Shared01.fact49) (dec_true Shared01.fact40) (dec_true Shared01.fact39) (dec_false Shared01.fact50) (dec_false Shared01.fact43) (dec_false Shared01.fact42) (dec_false Shared01.fact38) (dec_false Shared01.fact52) (dec_true Shared01.fact41) (dec_true Shared01.fact45) (dec_true Shared01.fact44) (dec_false Shared01.fact51) (dec_false Shared01.fact53) (dec_true Shared01.fact46)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow175 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (19983 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.CrossFan), inferInstance, realises175⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.CrossFan)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.CrossFan), inferInstance, ?_⟩
    exact Core.mk_realises 19983 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared01.fact54)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr Shared01.fact49)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr Shared01.fact40)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr Shared01.fact39)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr Shared01.fact50)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact43)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact42)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact38)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact52)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared01.fact41)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr Shared01.fact45)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr Shared01.fact44)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr Shared01.fact51)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact53)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared01.fact46))
end TopologyByExample.Slices.WeakSeparation.Witnesses
