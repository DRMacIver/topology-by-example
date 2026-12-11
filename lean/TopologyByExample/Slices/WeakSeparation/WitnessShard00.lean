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
public import TopologyByExample.Spaces.AppertSpace
public import TopologyByExample.Spaces.ArensSpace
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.EitherOr
public import TopologyByExample.Spaces.OddEven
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
Generated witness proof shard 00 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.Appert)
private noncomputable abbrev sp1 := (TopologyByExample.ArensSpace) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp2 := (TopologyByExample.Appert) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp3 := (TopologyByExample.Telophase) ⊕ (TopologyByExample.Appert)
private noncomputable abbrev sp4 := (ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ArensSpace)
private noncomputable abbrev sp5 := (TopologyByExample.ArensSpace) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp6 := (TopologyByExample.Appert) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp7 := (ℝ × ℝ) ⊕ (TopologyByExample.Appert)
private theorem fact0 : ¬(T1Space (sp2)) :=
  propLogic29 _ _ _ Shared03.fact156 («conditional_rule.sum-t1» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp2)) :=
  propLogic29 _ _ _ Shared03.fact158 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic29 _ _ _ Shared03.fact147 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact3 : ¬(TopologyByExample.KCSquare (sp2)) :=
  propLogic29 _ _ _ Shared03.fact148 («conditional_rule.sum-kc-square» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact4 : ¬(T2Space (sp2)) :=
  propLogic29 _ _ _ Shared03.fact157 («conditional_rule.sum-t2» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact5 : ¬(CompactSpace (sp2)) :=
  propLogic30 _ _ _ Shared03.fact8 («conditional_rule.sum-compact» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact6 : ¬(CountablyCompactSpace (sp2)) :=
  propLogic30 _ _ _ Shared03.fact13 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact7 : ¬(TopologyByExample.AnticompactSpace (sp2)) :=
  propLogic29 _ _ _ Shared03.fact137 («conditional_rule.sum-anticompact» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact8 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic30 _ _ _ Shared03.fact18 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact9 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic29 _ _ _ Shared03.fact136 («conditional_rule.sum-coherent» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact10 : ¬(SequentialSpace (sp2)) :=
  propLogic30 _ _ _ Shared03.fact19 («conditional_rule.sum-sequential» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact11 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic30 _ _ _ Shared03.fact15 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact12 : ¬(FirstCountableTopology (sp2)) :=
  propLogic30 _ _ _ Shared03.fact16 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact13 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp2)) :=
  propLogic29 _ _ _ Shared03.fact155 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact14 : TopologyByExample.CountablyTightSpace (sp2) :=
  propLogic31 _ _ _ Shared03.fact11 Shared03.fact142 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact15 : ¬(T1Space (sp1)) :=
  propLogic29 _ _ _ Shared03.fact156 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact16 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp1)) :=
  propLogic29 _ _ _ Shared03.fact158 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact17 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic29 _ _ _ Shared03.fact147 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact18 : ¬(TopologyByExample.KCSquare (sp1)) :=
  propLogic29 _ _ _ Shared03.fact148 («conditional_rule.sum-kc-square» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact19 : ¬(T2Space (sp1)) :=
  propLogic29 _ _ _ Shared03.fact157 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact20 : ¬(CompactSpace (sp1)) :=
  propLogic30 _ _ _ Shared01.fact16 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact21 : ¬(CountablyCompactSpace (sp1)) :=
  propLogic30 _ _ _ Shared01.fact21 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact22 : ¬(TopologyByExample.AnticompactSpace (sp1)) :=
  propLogic30 _ _ _ Shared01.fact7 («conditional_rule.sum-anticompact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact23 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic30 _ _ _ Shared01.fact23 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact24 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic29 _ _ _ Shared03.fact136 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact25 : SequentialSpace (sp1) :=
  propLogic31 _ _ _ Shared01.fact11 Shared03.fact153 («conditional_rule.sum-sequential» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact26 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic30 _ _ _ Shared01.fact13 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact27 : ¬(FirstCountableTopology (sp1)) :=
  propLogic30 _ _ _ Shared01.fact14 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact28 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp1)) :=
  propLogic30 _ _ _ Shared01.fact6 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact29 : TopologyByExample.CountablyTightSpace (sp1) :=
  propLogic31 _ _ _ Shared01.fact12 Shared03.fact142 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact30 : ¬(T1Space (sp0)) :=
  propLogic26 _ _ _ Shared02.fact63 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.Appert)))
private theorem fact31 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp0)) :=
  propLogic26 _ _ _ Shared02.fact65 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.Appert)))
private theorem fact32 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic26 _ _ _ Shared02.fact47 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.Appert)))
private theorem fact33 : ¬(TopologyByExample.KCSquare (sp0)) :=
  propLogic26 _ _ _ Shared02.fact51 («conditional_rule.sum-kc-square» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.Appert)))
private theorem fact34 : ¬(T2Space (sp0)) :=
  propLogic26 _ _ _ Shared02.fact64 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.Appert)))
private theorem fact35 : ¬(CompactSpace (sp0)) :=
  propLogic24 _ _ _ Shared03.fact8 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.Appert)))
private theorem fact36 : ¬(CountablyCompactSpace (sp0)) :=
  propLogic24 _ _ _ Shared03.fact13 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.Appert)))
private theorem fact37 : ¬(TopologyByExample.AnticompactSpace (sp0)) :=
  propLogic26 _ _ _ Shared02.fact20 («conditional_rule.sum-anticompact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.Appert)))
private theorem fact38 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic24 _ _ _ Shared03.fact18 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.Appert)))
private theorem fact39 : TopologyByExample.CoherentSpace (sp0) :=
  propLogic25 _ _ _ Shared02.fact21 Shared03.fact1 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.Appert)))
private theorem fact40 : ¬(SequentialSpace (sp0)) :=
  propLogic24 _ _ _ Shared03.fact19 («conditional_rule.sum-sequential» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.Appert)))
private theorem fact41 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic24 _ _ _ Shared03.fact15 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.Appert)))
private theorem fact42 : ¬(FirstCountableTopology (sp0)) :=
  propLogic24 _ _ _ Shared03.fact16 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.Appert)))
private theorem fact43 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp0)) :=
  propLogic26 _ _ _ Shared02.fact62 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.Appert)))
private theorem fact44 : TopologyByExample.CountablyTightSpace (sp0) :=
  propLogic25 _ _ _ Shared02.fact34 Shared03.fact11 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.Appert)))
private theorem fact45 : ¬(T1Space (sp4)) :=
  propLogic26 _ _ _ Shared02.fact158 («conditional_rule.sum-t1» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact46 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp4)) :=
  propLogic26 _ _ _ Shared02.fact164 («conditional_rule.sum-unique-sequential-limits» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact47 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic26 _ _ _ Shared02.fact144 («conditional_rule.sum-kc-space» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact48 : ¬(TopologyByExample.KCSquare (sp4)) :=
  propLogic26 _ _ _ Shared02.fact145 («conditional_rule.sum-kc-square» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact49 : ¬(T2Space (sp4)) :=
  propLogic26 _ _ _ Shared02.fact163 («conditional_rule.sum-t2» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact50 : ¬(CompactSpace (sp4)) :=
  propLogic24 _ _ _ Shared01.fact16 («conditional_rule.sum-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact51 : ¬(CountablyCompactSpace (sp4)) :=
  propLogic24 _ _ _ Shared01.fact21 («conditional_rule.sum-countably-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact52 : ¬(TopologyByExample.AnticompactSpace (sp4)) :=
  propLogic24 _ _ _ Shared01.fact7 («conditional_rule.sum-anticompact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact53 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic24 _ _ _ Shared01.fact23 («conditional_rule.sum-locally-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact54 : TopologyByExample.CoherentSpace (sp4) :=
  propLogic25 _ _ _ Shared02.fact123 Shared01.fact9 («conditional_rule.sum-coherent» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact55 : SequentialSpace (sp4) :=
  propLogic25 _ _ _ Shared02.fact152 Shared01.fact11 («conditional_rule.sum-sequential» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact56 : ¬(FrechetUrysohnSpace (sp4)) :=
  propLogic24 _ _ _ Shared01.fact13 («conditional_rule.sum-frechet-urysohn» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact57 : ¬(FirstCountableTopology (sp4)) :=
  propLogic24 _ _ _ Shared01.fact14 («conditional_rule.sum-first-countable» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact58 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp4)) :=
  propLogic24 _ _ _ Shared01.fact6 («conditional_rule.sum-sequentially-discrete» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact59 : TopologyByExample.CountablyTightSpace (sp4) :=
  propLogic25 _ _ _ Shared02.fact129 Shared01.fact12 («conditional_rule.sum-countable-tightness» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact60 : T1Space (sp3) :=
  propLogic25 _ _ _ Shared02.fact247 Shared03.fact4 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.Appert)))
private theorem fact61 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp3)) :=
  propLogic26 _ _ _ Shared02.fact253 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.Appert)))
private theorem fact62 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic26 _ _ _ Shared02.fact239 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.Appert)))
private theorem fact63 : ¬(TopologyByExample.KCSquare (sp3)) :=
  propLogic26 _ _ _ Shared02.fact241 («conditional_rule.sum-kc-square» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.Appert)))
private theorem fact64 : ¬(T2Space (sp3)) :=
  propLogic26 _ _ _ Shared02.fact251 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.Appert)))
private theorem fact65 : ¬(CompactSpace (sp3)) :=
  propLogic24 _ _ _ Shared03.fact8 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.Appert)))
private theorem fact66 : ¬(CountablyCompactSpace (sp3)) :=
  propLogic24 _ _ _ Shared03.fact13 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.Appert)))
private theorem fact67 : ¬(TopologyByExample.AnticompactSpace (sp3)) :=
  propLogic26 _ _ _ Shared00.fact180 («conditional_rule.sum-anticompact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.Appert)))
private theorem fact68 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic24 _ _ _ Shared03.fact18 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.Appert)))
private theorem fact69 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic26 _ _ _ Shared02.fact228 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.Appert)))
private theorem fact70 : ¬(SequentialSpace (sp3)) :=
  propLogic24 _ _ _ Shared03.fact19 («conditional_rule.sum-sequential» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.Appert)))
private theorem fact71 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic24 _ _ _ Shared03.fact15 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.Appert)))
private theorem fact72 : ¬(FirstCountableTopology (sp3)) :=
  propLogic24 _ _ _ Shared03.fact16 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.Appert)))
private theorem fact73 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp3)) :=
  propLogic26 _ _ _ Shared00.fact196 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.Appert)))
private theorem fact74 : TopologyByExample.CountablyTightSpace (sp3) :=
  propLogic25 _ _ _ Shared02.fact232 Shared03.fact11 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.Appert)))
private theorem fact75 : T1Space (sp6) :=
  propLogic25 _ _ _ Shared03.fact4 Shared03.fact21 («conditional_rule.sum-t1» (X := (TopologyByExample.Appert)) (Y := (CofiniteTopology ℕ)))
private theorem fact76 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp6)) :=
  propLogic24 _ _ _ Shared03.fact39 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.Appert)) (Y := (CofiniteTopology ℕ)))
private theorem fact77 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic24 _ _ _ Shared03.fact23 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Appert)) (Y := (CofiniteTopology ℕ)))
private theorem fact78 : ¬(TopologyByExample.KCSquare (sp6)) :=
  propLogic24 _ _ _ Shared03.fact36 («conditional_rule.sum-kc-square» (X := (TopologyByExample.Appert)) (Y := (CofiniteTopology ℕ)))
private theorem fact79 : ¬(T2Space (sp6)) :=
  propLogic24 _ _ _ Shared03.fact35 («conditional_rule.sum-t2» (X := (TopologyByExample.Appert)) (Y := (CofiniteTopology ℕ)))
private theorem fact80 : ¬(CompactSpace (sp6)) :=
  propLogic26 _ _ _ Shared03.fact8 («conditional_rule.sum-compact» (X := (TopologyByExample.Appert)) (Y := (CofiniteTopology ℕ)))
private theorem fact81 : ¬(CountablyCompactSpace (sp6)) :=
  propLogic26 _ _ _ Shared03.fact13 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Appert)) (Y := (CofiniteTopology ℕ)))
private theorem fact82 : ¬(TopologyByExample.AnticompactSpace (sp6)) :=
  propLogic24 _ _ _ Shared03.fact24 («conditional_rule.sum-anticompact» (X := (TopologyByExample.Appert)) (Y := (CofiniteTopology ℕ)))
private theorem fact83 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic26 _ _ _ Shared03.fact18 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Appert)) (Y := (CofiniteTopology ℕ)))
private theorem fact84 : TopologyByExample.CoherentSpace (sp6) :=
  propLogic25 _ _ _ Shared03.fact1 Shared03.fact26 («conditional_rule.sum-coherent» (X := (TopologyByExample.Appert)) (Y := (CofiniteTopology ℕ)))
private theorem fact85 : ¬(SequentialSpace (sp6)) :=
  propLogic26 _ _ _ Shared03.fact19 («conditional_rule.sum-sequential» (X := (TopologyByExample.Appert)) (Y := (CofiniteTopology ℕ)))
private theorem fact86 : ¬(FrechetUrysohnSpace (sp6)) :=
  propLogic26 _ _ _ Shared03.fact15 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Appert)) (Y := (CofiniteTopology ℕ)))
private theorem fact87 : ¬(FirstCountableTopology (sp6)) :=
  propLogic26 _ _ _ Shared03.fact16 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Appert)) (Y := (CofiniteTopology ℕ)))
private theorem fact88 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp6)) :=
  propLogic24 _ _ _ Shared03.fact40 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.Appert)) (Y := (CofiniteTopology ℕ)))
private theorem fact89 : TopologyByExample.CountablyTightSpace (sp6) :=
  propLogic25 _ _ _ Shared03.fact11 Shared03.fact31 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Appert)) (Y := (CofiniteTopology ℕ)))
private theorem fact90 : T1Space (sp5) :=
  propLogic25 _ _ _ Shared01.fact5 Shared03.fact21 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := (CofiniteTopology ℕ)))
private theorem fact91 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp5)) :=
  propLogic24 _ _ _ Shared03.fact39 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.ArensSpace)) (Y := (CofiniteTopology ℕ)))
private theorem fact92 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic24 _ _ _ Shared03.fact23 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := (CofiniteTopology ℕ)))
private theorem fact93 : ¬(TopologyByExample.KCSquare (sp5)) :=
  propLogic24 _ _ _ Shared03.fact36 («conditional_rule.sum-kc-square» (X := (TopologyByExample.ArensSpace)) (Y := (CofiniteTopology ℕ)))
private theorem fact94 : ¬(T2Space (sp5)) :=
  propLogic24 _ _ _ Shared03.fact35 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := (CofiniteTopology ℕ)))
private theorem fact95 : ¬(CompactSpace (sp5)) :=
  propLogic26 _ _ _ Shared01.fact16 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := (CofiniteTopology ℕ)))
private theorem fact96 : ¬(CountablyCompactSpace (sp5)) :=
  propLogic26 _ _ _ Shared01.fact21 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ArensSpace)) (Y := (CofiniteTopology ℕ)))
private theorem fact97 : ¬(TopologyByExample.AnticompactSpace (sp5)) :=
  propLogic26 _ _ _ Shared01.fact7 («conditional_rule.sum-anticompact» (X := (TopologyByExample.ArensSpace)) (Y := (CofiniteTopology ℕ)))
private theorem fact98 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic26 _ _ _ Shared01.fact23 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := (CofiniteTopology ℕ)))
private theorem fact99 : TopologyByExample.CoherentSpace (sp5) :=
  propLogic25 _ _ _ Shared01.fact9 Shared03.fact26 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := (CofiniteTopology ℕ)))
private theorem fact100 : SequentialSpace (sp5) :=
  propLogic25 _ _ _ Shared01.fact11 Shared03.fact38 («conditional_rule.sum-sequential» (X := (TopologyByExample.ArensSpace)) (Y := (CofiniteTopology ℕ)))
private theorem fact101 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic26 _ _ _ Shared01.fact13 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.ArensSpace)) (Y := (CofiniteTopology ℕ)))
private theorem fact102 : ¬(FirstCountableTopology (sp5)) :=
  propLogic26 _ _ _ Shared01.fact14 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := (CofiniteTopology ℕ)))
private theorem fact103 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp5)) :=
  propLogic26 _ _ _ Shared01.fact6 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.ArensSpace)) (Y := (CofiniteTopology ℕ)))
private theorem fact104 : TopologyByExample.CountablyTightSpace (sp5) :=
  propLogic25 _ _ _ Shared01.fact12 Shared03.fact31 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.ArensSpace)) (Y := (CofiniteTopology ℕ)))
private theorem fact105 : T1Space (sp7) :=
  propLogic25 _ _ _ Shared01.fact201 Shared03.fact4 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.Appert)))
private theorem fact106 : TopologyByExample.UniqueSequentialLimitsSpace (sp7) :=
  propLogic25 _ _ _ Shared01.fact202 Shared03.fact20 («conditional_rule.sum-unique-sequential-limits» (X := (ℝ × ℝ)) (Y := (TopologyByExample.Appert)))
private theorem fact107 : TopologyByExample.KCSpace (sp7) :=
  propLogic25 _ _ _ Shared01.fact175 Shared03.fact17 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.Appert)))
private theorem fact108 : TopologyByExample.KCSquare TopologyByExample.Appert :=
  propLogic0 _ _ Shared03.fact3 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (TopologyByExample.Appert)))
private theorem fact109 : TopologyByExample.KCSquare (sp7) :=
  propLogic25 _ _ _ Shared01.fact191 fact108 («conditional_rule.sum-kc-square» (X := (ℝ × ℝ)) (Y := (TopologyByExample.Appert)))
private theorem fact110 : T2Space (sp7) :=
  propLogic25 _ _ _ Shared01.fact174 Shared03.fact3 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.Appert)))
private theorem fact111 : ¬(CompactSpace (sp7)) :=
  propLogic24 _ _ _ Shared03.fact8 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.Appert)))
private theorem fact112 : ¬(CountablyCompactSpace (sp7)) :=
  propLogic24 _ _ _ Shared03.fact13 («conditional_rule.sum-countably-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.Appert)))
private theorem fact113 : ¬(TopologyByExample.AnticompactSpace (sp7)) :=
  propLogic26 _ _ _ Shared01.fact171 («conditional_rule.sum-anticompact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.Appert)))
private theorem fact114 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic24 _ _ _ Shared03.fact18 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.Appert)))
private theorem fact115 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic25 _ _ _ Shared01.fact176 Shared03.fact1 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.Appert)))
private theorem fact116 : ¬(SequentialSpace (sp7)) :=
  propLogic24 _ _ _ Shared03.fact19 («conditional_rule.sum-sequential» (X := (ℝ × ℝ)) (Y := (TopologyByExample.Appert)))
private theorem fact117 : ¬(FrechetUrysohnSpace (sp7)) :=
  propLogic24 _ _ _ Shared03.fact15 («conditional_rule.sum-frechet-urysohn» (X := (ℝ × ℝ)) (Y := (TopologyByExample.Appert)))
private theorem fact118 : ¬(FirstCountableTopology (sp7)) :=
  propLogic24 _ _ _ Shared03.fact16 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.Appert)))
private theorem fact119 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp7)) :=
  propLogic26 _ _ _ Shared01.fact199 («conditional_rule.sum-sequentially-discrete» (X := (ℝ × ℝ)) (Y := (TopologyByExample.Appert)))
private theorem fact120 : TopologyByExample.CountablyTightSpace (sp7) :=
  propLogic25 _ _ _ Shared01.fact183 Shared03.fact11 («conditional_rule.sum-countable-tightness» (X := (ℝ × ℝ)) (Y := (TopologyByExample.Appert)))
private theorem fact121 : TopologyByExample.KCSquare TopologyByExample.ArensSpace :=
  propLogic0 _ _ Shared01.fact4 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (TopologyByExample.ArensSpace)))
-- 000000000000001: sum(appert-space, poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1 : (¬(T1Space ((TopologyByExample.Appert) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.Appert) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((TopologyByExample.Appert) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(CompactSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(SequentialSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Appert) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.PosetTwoZeros))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1 : Core.studyRow ((TopologyByExample.Appert) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (16384 : Nat).testBit i.val) :=
  Core.mk_realises 16384 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_true fact14)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16384 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.Appert) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, realises1⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.Appert) ⊕ (TopologyByExample.PosetTwoZeros))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.Appert) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, ?_⟩
    exact Core.mk_realises 16384 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact0)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact1)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact8)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact9)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact10)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact11)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact12)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact13)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact14))
-- 000000000010001: sum(arens-space, poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness2 : (¬(T1Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (SequentialSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.PosetTwoZeros))) := ⟨fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22, fact23, fact24, fact25, fact26, fact27, fact28, fact29⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises2 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (17408 : Nat).testBit i.val) :=
  Core.mk_realises 17408 (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22) (dec_false fact23) (dec_false fact24) (dec_true fact25) (dec_false fact26) (dec_false fact27) (dec_false fact28) (dec_true fact29)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow2 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17408 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, realises2⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.PosetTwoZeros))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, ?_⟩
    exact Core.mk_realises 17408 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact15)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact16)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact17)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact18)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact19)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact20)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact21)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact22)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact23)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact24)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact25)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact26)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact27)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact28)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact29))
-- 000000000100001: sum(either-or, appert-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness6 : (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.Appert)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.Appert)))) ∧ (¬(CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.Appert)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.Appert)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.Appert)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.Appert))) ∧ (¬(SequentialSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.Appert)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.Appert)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.Appert)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.Appert))) := ⟨fact30, fact31, fact32, fact33, fact34, fact35, fact36, fact37, fact38, fact39, fact40, fact41, fact42, fact43, fact44⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises6 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.Appert)) = (fun i ↦ (16896 : Nat).testBit i.val) :=
  Core.mk_realises 16896 (dec_false fact30) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_true fact39) (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_true fact44)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow6 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16896 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.Appert)), inferInstance, realises6⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.Appert))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.Appert)), inferInstance, ?_⟩
    exact Core.mk_realises 16896 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact30)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact31)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact32)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact33)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact34)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact35)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact36)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact37)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact38)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact39)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact40)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact41)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact42)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact43)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact44))
-- 000000000110001: sum(odd-even, arens-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness7 : (¬(T1Space ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.KCSquare ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(T2Space ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(CompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(CountablyCompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(LocallyCompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ArensSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ArensSpace))) ∧ (SequentialSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ArensSpace))) ∧ (¬(FrechetUrysohnSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(FirstCountableTopology ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ArensSpace)))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ArensSpace))) := ⟨fact45, fact46, fact47, fact48, fact49, fact50, fact51, fact52, fact53, fact54, fact55, fact56, fact57, fact58, fact59⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises7 : Core.studyRow ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ArensSpace)) = (fun i ↦ (17920 : Nat).testBit i.val) :=
  Core.mk_realises 17920 (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_true fact54) (dec_true fact55) (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_true fact59)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow7 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17920 : Nat).testBit i.val) := by
  first
  | exact ⟨((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ArensSpace)), inferInstance, realises7⟩
  | let smallEquiv := (equivShrink.{0} ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ArensSpace))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ArensSpace)), inferInstance, ?_⟩
    exact Core.mk_realises 17920 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact45)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact46)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact47)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact48)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact49)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact50)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact51)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact52)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact53)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact54)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact55)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact56)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact57)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact58)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact59))
-- 100000000000001: sum(telophase, appert-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness59 : (T1Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.Appert))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.Telophase) ⊕ (TopologyByExample.Appert)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.Appert)))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.Appert)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.Appert)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.Appert)))) ∧ (¬(SequentialSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.Appert)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.Appert)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.Appert)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.Appert))) := ⟨fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises59 : Core.studyRow ((TopologyByExample.Telophase) ⊕ (TopologyByExample.Appert)) = (fun i ↦ (16385 : Nat).testBit i.val) :=
  Core.mk_realises 16385 (dec_true fact60) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_true fact74)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow59 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16385 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.Telophase) ⊕ (TopologyByExample.Appert)), inferInstance, realises59⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.Telophase) ⊕ (TopologyByExample.Appert))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.Telophase) ⊕ (TopologyByExample.Appert)), inferInstance, ?_⟩
    exact Core.mk_realises 16385 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact60)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact61)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact62)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact63)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact64)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact65)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact66)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact67)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact68)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact69)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact70)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact71)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact72)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact73)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact74))
-- 100000000100001: sum(appert-space, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness64 : (T1Space ((TopologyByExample.Appert) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.Appert) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Appert) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.Appert) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.Appert) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.Appert) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.Appert) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.Appert) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Appert) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Appert) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SequentialSpace ((TopologyByExample.Appert) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.Appert) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Appert) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.Appert) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.Appert) ⊕ (CofiniteTopology ℕ))) := ⟨fact75, fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact88, fact89⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises64 : Core.studyRow ((TopologyByExample.Appert) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (16897 : Nat).testBit i.val) :=
  Core.mk_realises 16897 (dec_true fact75) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_true fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_true fact89)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow64 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16897 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.Appert) ⊕ (CofiniteTopology ℕ)), inferInstance, realises64⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.Appert) ⊕ (CofiniteTopology ℕ))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.Appert) ⊕ (CofiniteTopology ℕ)), inferInstance, ?_⟩
    exact Core.mk_realises 16897 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact75)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact76)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact77)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact78)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact79)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact80)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact81)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact82)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact83)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact84)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact85)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact86)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact87)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact88)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact89))
-- 100000000110001: sum(arens-space, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness65 : (T1Space ((TopologyByExample.ArensSpace) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.ArensSpace) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.ArensSpace) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.ArensSpace) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.ArensSpace) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.ArensSpace) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ (CofiniteTopology ℕ))) ∧ (SequentialSpace ((TopologyByExample.ArensSpace) ⊕ (CofiniteTopology ℕ))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.ArensSpace) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.ArensSpace) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.ArensSpace) ⊕ (CofiniteTopology ℕ))) := ⟨fact90, fact91, fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact104⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises65 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (17921 : Nat).testBit i.val) :=
  Core.mk_realises 17921 (dec_true fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_false fact97) (dec_false fact98) (dec_true fact99) (dec_true fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_true fact104)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow65 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17921 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.ArensSpace) ⊕ (CofiniteTopology ℕ)), inferInstance, realises65⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.ArensSpace) ⊕ (CofiniteTopology ℕ))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.ArensSpace) ⊕ (CofiniteTopology ℕ)), inferInstance, ?_⟩
    exact Core.mk_realises 17921 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact90)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact91)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact92)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact93)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact94)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact95)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact96)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact97)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact98)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact99)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact100)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact101)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact102)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact103)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact104))
-- 111110000100001: sum(plane, appert-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness137 : (T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.Appert))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((ℝ × ℝ) ⊕ (TopologyByExample.Appert))) ∧ (TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.Appert))) ∧ (TopologyByExample.KCSquare ((ℝ × ℝ) ⊕ (TopologyByExample.Appert))) ∧ (T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.Appert))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.Appert)))) ∧ (¬(CountablyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.Appert)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.Appert)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.Appert))) ∧ (¬(SequentialSpace ((ℝ × ℝ) ⊕ (TopologyByExample.Appert)))) ∧ (¬(FrechetUrysohnSpace ((ℝ × ℝ) ⊕ (TopologyByExample.Appert)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℝ × ℝ) ⊕ (TopologyByExample.Appert)))) ∧ (TopologyByExample.CountablyTightSpace ((ℝ × ℝ) ⊕ (TopologyByExample.Appert))) := ⟨fact105, fact106, fact107, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact119, fact120⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises137 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.Appert)) = (fun i ↦ (16927 : Nat).testBit i.val) :=
  Core.mk_realises 16927 (dec_true fact105) (dec_true fact106) (dec_true fact107) (dec_true fact109) (dec_true fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_true fact115) (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_true fact120)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow137 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16927 : Nat).testBit i.val) := by
  first
  | exact ⟨((ℝ × ℝ) ⊕ (TopologyByExample.Appert)), inferInstance, realises137⟩
  | let smallEquiv := (equivShrink.{0} ((ℝ × ℝ) ⊕ (TopologyByExample.Appert))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((ℝ × ℝ) ⊕ (TopologyByExample.Appert)), inferInstance, ?_⟩
    exact Core.mk_realises 16927 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact105)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact106)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact107)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact109)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr fact110)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact111)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact112)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact113)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact114)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact115)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact116)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact117)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact118)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact119)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact120))
-- 111110000110001: arens-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness139 : (T1Space TopologyByExample.ArensSpace) ∧ (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.ArensSpace) ∧ (TopologyByExample.KCSpace TopologyByExample.ArensSpace) ∧ (TopologyByExample.KCSquare TopologyByExample.ArensSpace) ∧ (T2Space TopologyByExample.ArensSpace) ∧ (¬(CompactSpace TopologyByExample.ArensSpace)) ∧ (¬(CountablyCompactSpace TopologyByExample.ArensSpace)) ∧ (¬(TopologyByExample.AnticompactSpace TopologyByExample.ArensSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.ArensSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.ArensSpace) ∧ (SequentialSpace TopologyByExample.ArensSpace) ∧ (¬(FrechetUrysohnSpace TopologyByExample.ArensSpace)) ∧ (¬(FirstCountableTopology TopologyByExample.ArensSpace)) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.ArensSpace)) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.ArensSpace) := ⟨Shared01.fact5, Shared01.fact24, Shared01.fact8, fact121, Shared01.fact4, Shared01.fact16, Shared01.fact21, Shared01.fact7, Shared01.fact23, Shared01.fact9, Shared01.fact11, Shared01.fact13, Shared01.fact14, Shared01.fact6, Shared01.fact12⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises139 : Core.studyRow (TopologyByExample.ArensSpace) = (fun i ↦ (17951 : Nat).testBit i.val) :=
  Core.mk_realises 17951 (dec_true Shared01.fact5) (dec_true Shared01.fact24) (dec_true Shared01.fact8) (dec_true fact121) (dec_true Shared01.fact4) (dec_false Shared01.fact16) (dec_false Shared01.fact21) (dec_false Shared01.fact7) (dec_false Shared01.fact23) (dec_true Shared01.fact9) (dec_true Shared01.fact11) (dec_false Shared01.fact13) (dec_false Shared01.fact14) (dec_false Shared01.fact6) (dec_true Shared01.fact12)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow139 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17951 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.ArensSpace), inferInstance, realises139⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.ArensSpace)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.ArensSpace), inferInstance, ?_⟩
    exact Core.mk_realises 17951 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared01.fact5)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr Shared01.fact24)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr Shared01.fact8)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact121)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr Shared01.fact4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact16)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact21)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact23)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared01.fact9)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr Shared01.fact11)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact13)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr Shared01.fact14)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact6)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared01.fact12))
-- 111110010100011: appert-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness148 : (T1Space TopologyByExample.Appert) ∧ (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.Appert) ∧ (TopologyByExample.KCSpace TopologyByExample.Appert) ∧ (TopologyByExample.KCSquare TopologyByExample.Appert) ∧ (T2Space TopologyByExample.Appert) ∧ (¬(CompactSpace TopologyByExample.Appert)) ∧ (¬(CountablyCompactSpace TopologyByExample.Appert)) ∧ (TopologyByExample.AnticompactSpace TopologyByExample.Appert) ∧ (¬(LocallyCompactSpace TopologyByExample.Appert)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.Appert) ∧ (¬(SequentialSpace TopologyByExample.Appert)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.Appert)) ∧ (¬(FirstCountableTopology TopologyByExample.Appert)) ∧ (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Appert) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.Appert) := ⟨Shared03.fact4, Shared03.fact20, Shared03.fact17, fact108, Shared03.fact3, Shared03.fact8, Shared03.fact13, Shared03.fact0, Shared03.fact18, Shared03.fact1, Shared03.fact19, Shared03.fact15, Shared03.fact16, Shared03.fact14, Shared03.fact11⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises148 : Core.studyRow (TopologyByExample.Appert) = (fun i ↦ (25247 : Nat).testBit i.val) :=
  Core.mk_realises 25247 (dec_true Shared03.fact4) (dec_true Shared03.fact20) (dec_true Shared03.fact17) (dec_true fact108) (dec_true Shared03.fact3) (dec_false Shared03.fact8) (dec_false Shared03.fact13) (dec_true Shared03.fact0) (dec_false Shared03.fact18) (dec_true Shared03.fact1) (dec_false Shared03.fact19) (dec_false Shared03.fact15) (dec_false Shared03.fact16) (dec_true Shared03.fact14) (dec_true Shared03.fact11)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow148 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (25247 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.Appert), inferInstance, realises148⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.Appert)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.Appert), inferInstance, ?_⟩
    exact Core.mk_realises 25247 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared03.fact4)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr Shared03.fact20)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr Shared03.fact17)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact108)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr Shared03.fact3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact8)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact13)) (dec_true ((TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph).mpr Shared03.fact0)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact18)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared03.fact1)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact19)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact15)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr Shared03.fact16)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr Shared03.fact14)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared03.fact11))
end TopologyByExample.Slices.WeakSeparation.Witnesses
