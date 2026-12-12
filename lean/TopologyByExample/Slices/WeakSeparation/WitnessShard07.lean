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
public import TopologyByExample.Spaces.CoCompact
public import TopologyByExample.Spaces.CoherentFan
public import TopologyByExample.Spaces.CollapsedSpine
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.DoubleUltrafilter
public import TopologyByExample.Spaces.EitherOr
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MisraPart01
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.MultiFan
public import TopologyByExample.Spaces.OddEven
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.PuncturedFedorchuk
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
Generated witness proof shard 07 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.OpenLongRay)
private noncomputable abbrev sp1 := (TopologyByExample.MisraE0) ⊕ (TopologyByExample.CollapsedSpine.Compactification)
private noncomputable abbrev sp2 := (OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp3 := (OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.CoherentFan)
private noncomputable abbrev sp4 := (TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleUltrafilter.Space)
private noncomputable abbrev sp5 := (TopologyByExample.MultiFan) ⊕ (TopologyByExample.FranklinCompact.Space)
private noncomputable abbrev sp6 := (TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.OpenLongRay)
private noncomputable abbrev sp7 := (TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)
private noncomputable abbrev sp8 := (TopologyByExample.MultiFan) ⊕ (OnePoint TopologyByExample.OpenLongRay)
private noncomputable abbrev sp9 := (TopologyByExample.MisraE0) ⊕ (TopologyByExample.CoWeakPPointDeletion)
private noncomputable abbrev sp10 := (ℕ × WithTopology Bool ⊤) ⊕ (OnePoint TopologyByExample.OpenLongRay)
private noncomputable abbrev sp11 := (TopologyByExample.MisraE0) ⊕ (Ultrafilter ℕ)
private theorem fact0 : ¬(T1Space (sp10)) :=
  propLogic41 _ _ _ Shared03.fact163 («conditional_rule.sum-t1» (X := (ℕ × WithTopology Bool ⊤)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact1 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp10)) :=
  propLogic41 _ _ _ Shared03.fact169 («conditional_rule.sum-unique-sequential-limits» (X := (ℕ × WithTopology Bool ⊤)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic41 _ _ _ Shared03.fact150 («conditional_rule.sum-kc-space» (X := (ℕ × WithTopology Bool ⊤)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact3 : ¬(TopologyByExample.KCSquare (sp10)) :=
  propLogic41 _ _ _ Shared03.fact151 («conditional_rule.sum-kc-square» (X := (ℕ × WithTopology Bool ⊤)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact4 : ¬(T2Space (sp10)) :=
  propLogic41 _ _ _ Shared03.fact168 («conditional_rule.sum-t2» (X := (ℕ × WithTopology Bool ⊤)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact5 : ¬(CompactSpace (sp10)) :=
  propLogic41 _ _ _ Shared03.fact138 («conditional_rule.sum-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact6 : ¬(CountablyCompactSpace (sp10)) :=
  propLogic41 _ _ _ Shared03.fact142 («conditional_rule.sum-countably-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact7 : ¬(TopologyByExample.AnticompactSpace (sp10)) :=
  propLogic38 _ _ _ Shared01.fact100 («conditional_rule.sum-anticompact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact8 : LocallyCompactSpace (sp10) :=
  propLogic37 _ _ _ Shared03.fact155 Shared01.fact118 («conditional_rule.sum-locally-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact9 : TopologyByExample.CoherentSpace (sp10) :=
  propLogic37 _ _ _ Shared03.fact137 Shared01.fact101 («conditional_rule.sum-coherent» (X := (ℕ × WithTopology Bool ⊤)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact10 : ¬(SequentialSpace (sp10)) :=
  propLogic38 _ _ _ Shared01.fact115 («conditional_rule.sum-sequential» (X := (ℕ × WithTopology Bool ⊤)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact11 : ¬(FrechetUrysohnSpace (sp10)) :=
  propLogic38 _ _ _ Shared01.fact116 («conditional_rule.sum-frechet-urysohn» (X := (ℕ × WithTopology Bool ⊤)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact12 : ¬(FirstCountableTopology (sp10)) :=
  propLogic38 _ _ _ Shared01.fact114 («conditional_rule.sum-first-countable» (X := (ℕ × WithTopology Bool ⊤)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact13 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp10)) :=
  propLogic38 _ _ _ Shared01.fact123 («conditional_rule.sum-sequentially-discrete» (X := (ℕ × WithTopology Bool ⊤)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact14 : ¬(TopologyByExample.CountablyTightSpace (sp10)) :=
  propLogic38 _ _ _ Shared01.fact109 («conditional_rule.sum-countable-tightness» (X := (ℕ × WithTopology Bool ⊤)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact15 : ¬(T1Space (sp2)) :=
  propLogic59 _ _ _ Shared03.fact211 («conditional_rule.sum-t1» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact16 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp2)) :=
  propLogic59 _ _ _ Shared03.fact213 («conditional_rule.sum-unique-sequential-limits» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact17 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic59 _ _ _ Shared03.fact202 («conditional_rule.sum-kc-space» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact18 : ¬(TopologyByExample.KCSquare (sp2)) :=
  propLogic59 _ _ _ Shared03.fact203 («conditional_rule.sum-kc-square» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact19 : ¬(T2Space (sp2)) :=
  propLogic59 _ _ _ Shared03.fact212 («conditional_rule.sum-t2» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact20 : CompactSpace (sp2) :=
  propLogic61 _ _ _ Shared01.fact102 Shared03.fact193 («conditional_rule.sum-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact21 : CountablyCompactSpace (sp2) :=
  propLogic61 _ _ _ Shared01.fact110 Shared03.fact198 («conditional_rule.sum-countably-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact22 : ¬(TopologyByExample.AnticompactSpace (sp2)) :=
  propLogic60 _ _ _ Shared01.fact100 («conditional_rule.sum-anticompact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact23 : LocallyCompactSpace (sp2) :=
  propLogic61 _ _ _ Shared01.fact118 Shared03.fact204 («conditional_rule.sum-locally-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact24 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic59 _ _ _ Shared03.fact191 («conditional_rule.sum-coherent» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact25 : ¬(SequentialSpace (sp2)) :=
  propLogic60 _ _ _ Shared01.fact115 («conditional_rule.sum-sequential» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact26 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic60 _ _ _ Shared01.fact116 («conditional_rule.sum-frechet-urysohn» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact27 : ¬(FirstCountableTopology (sp2)) :=
  propLogic60 _ _ _ Shared01.fact114 («conditional_rule.sum-first-countable» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact28 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp2)) :=
  propLogic60 _ _ _ Shared01.fact123 («conditional_rule.sum-sequentially-discrete» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact29 : ¬(TopologyByExample.CountablyTightSpace (sp2)) :=
  propLogic60 _ _ _ Shared01.fact109 («conditional_rule.sum-countable-tightness» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact30 : ¬(T1Space (sp0)) :=
  propLogic41 _ _ _ Shared03.fact102 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact31 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp0)) :=
  propLogic41 _ _ _ Shared03.fact104 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact32 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic41 _ _ _ Shared03.fact87 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact33 : ¬(TopologyByExample.KCSquare (sp0)) :=
  propLogic41 _ _ _ Shared03.fact91 («conditional_rule.sum-kc-square» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact34 : ¬(T2Space (sp0)) :=
  propLogic41 _ _ _ Shared03.fact103 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact35 : CompactSpace (sp0) :=
  propLogic37 _ _ _ Shared03.fact63 Shared01.fact102 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact36 : CountablyCompactSpace (sp0) :=
  propLogic37 _ _ _ Shared03.fact76 Shared01.fact110 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact37 : ¬(TopologyByExample.AnticompactSpace (sp0)) :=
  propLogic41 _ _ _ Shared03.fact59 («conditional_rule.sum-anticompact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact38 : LocallyCompactSpace (sp0) :=
  propLogic37 _ _ _ Shared03.fact95 Shared01.fact118 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact39 : TopologyByExample.CoherentSpace (sp0) :=
  propLogic37 _ _ _ Shared03.fact60 Shared01.fact101 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact40 : ¬(SequentialSpace (sp0)) :=
  propLogic38 _ _ _ Shared01.fact115 («conditional_rule.sum-sequential» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact41 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic38 _ _ _ Shared01.fact116 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact42 : ¬(FirstCountableTopology (sp0)) :=
  propLogic38 _ _ _ Shared01.fact114 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact43 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp0)) :=
  propLogic41 _ _ _ Shared03.fact101 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact44 : ¬(TopologyByExample.CountablyTightSpace (sp0)) :=
  propLogic38 _ _ _ Shared01.fact109 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact45 : T1Space (sp8) :=
  propLogic37 _ _ _ Shared01.fact140 Shared01.fact124 («conditional_rule.sum-t1» (X := (TopologyByExample.MultiFan)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact46 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp8)) :=
  propLogic41 _ _ _ Shared01.fact142 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.MultiFan)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact47 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic41 _ _ _ Shared01.fact137 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MultiFan)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact48 : ¬(TopologyByExample.KCSquare (sp8)) :=
  propLogic41 _ _ _ Shared01.fact138 («conditional_rule.sum-kc-square» (X := (TopologyByExample.MultiFan)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact49 : ¬(T2Space (sp8)) :=
  propLogic41 _ _ _ Shared01.fact141 («conditional_rule.sum-t2» (X := (TopologyByExample.MultiFan)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact50 : CompactSpace (sp8) :=
  propLogic37 _ _ _ Shared01.fact128 Shared01.fact102 («conditional_rule.sum-compact» (X := (TopologyByExample.MultiFan)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact51 : CountablyCompactSpace (sp8) :=
  propLogic37 _ _ _ Shared01.fact133 Shared01.fact110 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.MultiFan)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact52 : ¬(TopologyByExample.AnticompactSpace (sp8)) :=
  propLogic38 _ _ _ Shared01.fact100 («conditional_rule.sum-anticompact» (X := (TopologyByExample.MultiFan)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact53 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic41 _ _ _ Shared01.fact134 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MultiFan)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact54 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic41 _ _ _ Shared01.fact126 («conditional_rule.sum-coherent» (X := (TopologyByExample.MultiFan)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact55 : ¬(SequentialSpace (sp8)) :=
  propLogic38 _ _ _ Shared01.fact115 («conditional_rule.sum-sequential» (X := (TopologyByExample.MultiFan)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact56 : ¬(FrechetUrysohnSpace (sp8)) :=
  propLogic38 _ _ _ Shared01.fact116 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.MultiFan)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact57 : ¬(FirstCountableTopology (sp8)) :=
  propLogic38 _ _ _ Shared01.fact114 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MultiFan)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact58 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp8)) :=
  propLogic38 _ _ _ Shared01.fact123 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.MultiFan)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact59 : ¬(TopologyByExample.CountablyTightSpace (sp8)) :=
  propLogic38 _ _ _ Shared01.fact109 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.MultiFan)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact60 : T1Space (sp5) :=
  propLogic37 _ _ _ Shared01.fact140 Shared03.fact127 («conditional_rule.sum-t1» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact61 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp5)) :=
  propLogic41 _ _ _ Shared01.fact142 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact62 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic41 _ _ _ Shared01.fact137 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact63 : ¬(TopologyByExample.KCSquare (sp5)) :=
  propLogic41 _ _ _ Shared01.fact138 («conditional_rule.sum-kc-square» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact64 : ¬(T2Space (sp5)) :=
  propLogic41 _ _ _ Shared01.fact141 («conditional_rule.sum-t2» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact65 : CompactSpace (sp5) :=
  propLogic37 _ _ _ Shared01.fact128 Shared03.fact105 («conditional_rule.sum-compact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact66 : CountablyCompactSpace (sp5) :=
  propLogic37 _ _ _ Shared01.fact133 Shared03.fact115 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact67 : ¬(TopologyByExample.AnticompactSpace (sp5)) :=
  propLogic38 _ _ _ Shared03.fact109 («conditional_rule.sum-anticompact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact68 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic41 _ _ _ Shared01.fact134 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact69 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic41 _ _ _ Shared01.fact126 («conditional_rule.sum-coherent» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact70 : SequentialSpace (sp5) :=
  propLogic37 _ _ _ Shared01.fact131 Shared03.fact113 («conditional_rule.sum-sequential» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact71 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic38 _ _ _ Shared03.fact118 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact72 : ¬(FirstCountableTopology (sp5)) :=
  propLogic38 _ _ _ Shared03.fact119 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact73 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp5)) :=
  propLogic38 _ _ _ Shared03.fact126 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact74 : TopologyByExample.CountablyTightSpace (sp5) :=
  propLogic37 _ _ _ Shared01.fact132 Shared03.fact114 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact75 : T1Space (sp3) :=
  propLogic61 _ _ _ Shared01.fact124 Shared02.fact16 («conditional_rule.sum-t1» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact76 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp3)) :=
  propLogic59 _ _ _ Shared02.fact17 («conditional_rule.sum-unique-sequential-limits» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact77 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic59 _ _ _ Shared02.fact18 («conditional_rule.sum-kc-space» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact78 : ¬(TopologyByExample.KCSquare (sp3)) :=
  propLogic59 _ _ _ Shared02.fact27 («conditional_rule.sum-kc-square» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact79 : ¬(T2Space (sp3)) :=
  propLogic59 _ _ _ Shared02.fact30 («conditional_rule.sum-t2» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact80 : CompactSpace (sp3) :=
  propLogic61 _ _ _ Shared01.fact102 Shared02.fact21 («conditional_rule.sum-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact81 : CountablyCompactSpace (sp3) :=
  propLogic61 _ _ _ Shared01.fact110 Shared02.fact26 («conditional_rule.sum-countably-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact82 : ¬(TopologyByExample.AnticompactSpace (sp3)) :=
  propLogic59 _ _ _ Shared02.fact19 («conditional_rule.sum-anticompact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact83 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic59 _ _ _ Shared02.fact28 («conditional_rule.sum-locally-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact84 : TopologyByExample.CoherentSpace (sp3) :=
  propLogic61 _ _ _ Shared01.fact101 Shared02.fact20 («conditional_rule.sum-coherent» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact85 : ¬(SequentialSpace (sp3)) :=
  propLogic60 _ _ _ Shared01.fact115 («conditional_rule.sum-sequential» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact86 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic60 _ _ _ Shared01.fact116 («conditional_rule.sum-frechet-urysohn» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact87 : ¬(FirstCountableTopology (sp3)) :=
  propLogic60 _ _ _ Shared01.fact114 («conditional_rule.sum-first-countable» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact88 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp3)) :=
  propLogic59 _ _ _ Shared02.fact29 («conditional_rule.sum-sequentially-discrete» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact89 : ¬(TopologyByExample.CountablyTightSpace (sp3)) :=
  propLogic60 _ _ _ Shared01.fact109 («conditional_rule.sum-countable-tightness» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact90 : T1Space (sp6) :=
  propLogic37 _ _ _ Shared00.fact232 Shared01.fact124 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact91 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp6)) :=
  propLogic41 _ _ _ Shared00.fact234 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact92 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic41 _ _ _ Shared00.fact224 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact93 : ¬(TopologyByExample.KCSquare (sp6)) :=
  propLogic41 _ _ _ Shared00.fact225 («conditional_rule.sum-kc-square» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact94 : ¬(T2Space (sp6)) :=
  propLogic41 _ _ _ Shared00.fact233 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact95 : CompactSpace (sp6) :=
  propLogic37 _ _ _ Shared00.fact217 Shared01.fact102 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact96 : CountablyCompactSpace (sp6) :=
  propLogic37 _ _ _ Shared00.fact221 Shared01.fact110 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact97 : ¬(TopologyByExample.AnticompactSpace (sp6)) :=
  propLogic38 _ _ _ Shared01.fact100 («conditional_rule.sum-anticompact» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact98 : LocallyCompactSpace (sp6) :=
  propLogic37 _ _ _ Shared00.fact226 Shared01.fact118 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact99 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic41 _ _ _ Shared00.fact214 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact100 : ¬(SequentialSpace (sp6)) :=
  propLogic38 _ _ _ Shared01.fact115 («conditional_rule.sum-sequential» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact101 : ¬(FrechetUrysohnSpace (sp6)) :=
  propLogic38 _ _ _ Shared01.fact116 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact102 : ¬(FirstCountableTopology (sp6)) :=
  propLogic38 _ _ _ Shared01.fact114 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact103 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp6)) :=
  propLogic38 _ _ _ Shared01.fact123 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact104 : ¬(TopologyByExample.CountablyTightSpace (sp6)) :=
  propLogic38 _ _ _ Shared01.fact109 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact105 : T1Space (sp4) :=
  propLogic37 _ _ _ Shared00.fact36 Shared03.fact45 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact106 : TopologyByExample.UniqueSequentialLimitsSpace (sp4) :=
  propLogic37 _ _ _ Shared00.fact38 Shared03.fact54 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact107 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic38 _ _ _ Shared03.fact49 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact108 : ¬(TopologyByExample.KCSquare (sp4)) :=
  propLogic38 _ _ _ Shared03.fact50 («conditional_rule.sum-kc-square» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact109 : ¬(T2Space (sp4)) :=
  propLogic38 _ _ _ Shared03.fact53 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact110 : ¬(CompactSpace TopologyByExample.MisraE0) :=
  propLogic5 _ _ Shared00.fact33 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.MisraE0)))
private theorem fact111 : ¬(CompactSpace (sp4)) :=
  propLogic41 _ _ _ fact110 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact112 : ¬(CountablyCompactSpace (sp4)) :=
  propLogic41 _ _ _ Shared00.fact33 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact113 : ¬(TopologyByExample.AnticompactSpace (sp4)) :=
  propLogic38 _ _ _ Shared03.fact39 («conditional_rule.sum-anticompact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact114 : TopologyByExample.ScatteredSpace TopologyByExample.MisraE0 := inferInstance
private theorem fact115 : T0Space TopologyByExample.MisraE0 :=
  propLogic1 _ _ fact114 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.MisraE0)))
private theorem fact116 : ¬(T25Space TopologyByExample.MisraE0) := TopologyByExample.MisraE0.not_t25Space
private theorem fact117 : ¬(RegularSpace TopologyByExample.MisraE0) :=
  propLogic55 _ _ _ fact115 fact116 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.MisraE0)))
private theorem fact118 : ¬(WeaklyLocallyCompactSpace TopologyByExample.MisraE0) :=
  propLogic52 _ _ _ Shared00.fact29 fact117 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.MisraE0)))
private theorem fact119 : ¬(LocallyCompactSpace TopologyByExample.MisraE0) :=
  propLogic5 _ _ fact118 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.MisraE0)))
private theorem fact120 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic41 _ _ _ fact119 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact121 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic38 _ _ _ Shared03.fact38 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact122 : ¬(SequentialSpace (sp4)) :=
  propLogic38 _ _ _ Shared03.fact47 («conditional_rule.sum-sequential» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact123 : ¬(FrechetUrysohnSpace (sp4)) :=
  propLogic38 _ _ _ Shared03.fact48 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact124 : ¬(FirstCountableTopology (sp4)) :=
  propLogic38 _ _ _ Shared03.fact46 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact125 : TopologyByExample.SequentiallyDiscreteSpace (sp4) :=
  propLogic37 _ _ _ Shared00.fact37 Shared03.fact52 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact126 : ¬(TopologyByExample.CountablyTightSpace (sp4)) :=
  propLogic38 _ _ _ Shared03.fact43 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact127 : T1Space (sp9) :=
  propLogic37 _ _ _ Shared00.fact36 Shared03.fact2 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact128 : TopologyByExample.UniqueSequentialLimitsSpace (sp9) :=
  propLogic37 _ _ _ Shared00.fact38 Shared03.fact9 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact129 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic38 _ _ _ Shared03.fact3 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact130 : ¬(TopologyByExample.KCSquare (sp9)) :=
  propLogic38 _ _ _ Shared03.fact14 («conditional_rule.sum-kc-square» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact131 : ¬(T2Space (sp9)) :=
  propLogic38 _ _ _ Shared03.fact10 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact132 : ¬(CompactSpace (sp9)) :=
  propLogic41 _ _ _ fact110 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact133 : ¬(CountablyCompactSpace (sp9)) :=
  propLogic41 _ _ _ Shared00.fact33 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact134 : ¬(TopologyByExample.AnticompactSpace (sp9)) :=
  propLogic38 _ _ _ Shared03.fact4 («conditional_rule.sum-anticompact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact135 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic41 _ _ _ fact119 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact136 : TopologyByExample.CoherentSpace (sp9) :=
  propLogic37 _ _ _ Shared00.fact31 Shared03.fact5 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact137 : ¬(SequentialSpace (sp9)) :=
  propLogic38 _ _ _ Shared03.fact12 («conditional_rule.sum-sequential» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact138 : ¬(FrechetUrysohnSpace (sp9)) :=
  propLogic38 _ _ _ Shared03.fact13 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact139 : ¬(FirstCountableTopology (sp9)) :=
  propLogic38 _ _ _ Shared03.fact11 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact140 : TopologyByExample.SequentiallyDiscreteSpace (sp9) :=
  propLogic37 _ _ _ Shared00.fact37 Shared03.fact0 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact141 : ¬(TopologyByExample.CountablyTightSpace (sp9)) :=
  propLogic38 _ _ _ Shared03.fact7 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact142 : T1Space (sp1) :=
  propLogic37 _ _ _ Shared00.fact36 Shared02.fact33 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact143 : TopologyByExample.UniqueSequentialLimitsSpace (sp1) :=
  propLogic37 _ _ _ Shared00.fact38 Shared02.fact42 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact144 : TopologyByExample.KCSpace (sp1) :=
  propLogic37 _ _ _ Shared00.fact30 Shared02.fact38 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact145 : ¬(TopologyByExample.KCSquare (sp1)) :=
  propLogic38 _ _ _ Shared02.fact36 («conditional_rule.sum-kc-square» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact146 : ¬(T2Space (sp1)) :=
  propLogic38 _ _ _ Shared02.fact35 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact147 : ¬(CompactSpace (sp1)) :=
  propLogic41 _ _ _ fact110 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact148 : ¬(CountablyCompactSpace (sp1)) :=
  propLogic41 _ _ _ Shared00.fact33 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact149 : ¬(TopologyByExample.AnticompactSpace (sp1)) :=
  propLogic38 _ _ _ Shared02.fact37 («conditional_rule.sum-anticompact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact150 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic38 _ _ _ Shared02.fact47 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact151 : TopologyByExample.CoherentSpace (sp1) :=
  propLogic37 _ _ _ Shared00.fact31 Shared02.fact39 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact152 : ¬(SequentialSpace (sp1)) :=
  propLogic38 _ _ _ Shared02.fact44 («conditional_rule.sum-sequential» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact153 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic38 _ _ _ Shared02.fact45 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact154 : ¬(FirstCountableTopology (sp1)) :=
  propLogic38 _ _ _ Shared02.fact43 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact155 : TopologyByExample.SequentiallyDiscreteSpace (sp1) :=
  propLogic37 _ _ _ Shared00.fact37 Shared02.fact31 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact156 : ¬(TopologyByExample.CountablyTightSpace (sp1)) :=
  propLogic38 _ _ _ Shared02.fact40 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact157 : T1Space (sp11) :=
  propLogic61 _ _ _ Shared00.fact36 Shared00.fact175 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := (Ultrafilter ℕ)))
private theorem fact158 : TopologyByExample.UniqueSequentialLimitsSpace (sp11) :=
  propLogic61 _ _ _ Shared00.fact38 Shared00.fact185 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.MisraE0)) (Y := (Ultrafilter ℕ)))
private theorem fact159 : TopologyByExample.KCSpace (sp11) :=
  propLogic61 _ _ _ Shared00.fact30 Shared00.fact165 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := (Ultrafilter ℕ)))
private theorem fact160 : TopologyByExample.KCSquare (sp11) :=
  propLogic61 _ _ _ Shared00.fact34 Shared00.fact179 («conditional_rule.sum-kc-square» (X := (TopologyByExample.MisraE0)) (Y := (Ultrafilter ℕ)))
private theorem fact161 : T2Space (sp11) :=
  propLogic61 _ _ _ Shared00.fact29 Shared00.fact164 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := (Ultrafilter ℕ)))
private theorem fact162 : ¬(CompactSpace (sp11)) :=
  propLogic60 _ _ _ fact110 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := (Ultrafilter ℕ)))
private theorem fact163 : ¬(CountablyCompactSpace (sp11)) :=
  propLogic60 _ _ _ Shared00.fact33 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.MisraE0)) (Y := (Ultrafilter ℕ)))
private theorem fact164 : ¬(TopologyByExample.AnticompactSpace (sp11)) :=
  propLogic59 _ _ _ Shared00.fact161 («conditional_rule.sum-anticompact» (X := (TopologyByExample.MisraE0)) (Y := (Ultrafilter ℕ)))
private theorem fact165 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic60 _ _ _ fact119 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := (Ultrafilter ℕ)))
private theorem fact166 : TopologyByExample.CoherentSpace (sp11) :=
  propLogic61 _ _ _ Shared00.fact31 Shared00.fact166 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := (Ultrafilter ℕ)))
private theorem fact167 : ¬(TopologyByExample.FullyT4Space TopologyByExample.MisraE0) :=
  propLogic9 _ _ Shared00.fact32 (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (TopologyByExample.MisraE0)))
private theorem fact168 : ¬(DiscreteTopology TopologyByExample.MisraE0) :=
  propLogic5 _ _ fact167 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.MisraE0)))
private theorem fact169 : ¬(SequentialSpace TopologyByExample.MisraE0) :=
  propLogic44 _ _ _ Shared00.fact37 fact168 (fun _ _ ↦ «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.MisraE0)))
private theorem fact170 : ¬(SequentialSpace (sp11)) :=
  propLogic60 _ _ _ fact169 («conditional_rule.sum-sequential» (X := (TopologyByExample.MisraE0)) (Y := (Ultrafilter ℕ)))
private theorem fact171 : ¬(FrechetUrysohnSpace TopologyByExample.MisraE0) :=
  propLogic29 _ _ _ Shared00.fact37 fact168 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.MisraE0)))
private theorem fact172 : ¬(FrechetUrysohnSpace (sp11)) :=
  propLogic60 _ _ _ fact171 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.MisraE0)) (Y := (Ultrafilter ℕ)))
private theorem fact173 : ¬(FirstCountableTopology TopologyByExample.MisraE0) :=
  propLogic78 _ _ _ _ Shared00.fact35 Shared00.fact36 fact168 (fun _ _ _ ↦ «conditional_rule.p-space-first-countable-discrete» (X := (TopologyByExample.MisraE0)))
private theorem fact174 : ¬(FirstCountableTopology (sp11)) :=
  propLogic60 _ _ _ fact173 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := (Ultrafilter ℕ)))
private theorem fact175 : TopologyByExample.SequentiallyDiscreteSpace (sp11) :=
  propLogic61 _ _ _ Shared00.fact37 Shared00.fact177 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.MisraE0)) (Y := (Ultrafilter ℕ)))
private theorem fact176 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.MisraE0) :=
  propLogic79 _ _ _ _ Shared00.fact36 Shared00.fact35 fact168 (fun _ _ _ ↦ «conditional_rule.countable-tightness-t1-p-space-implies-discrete» (X := (TopologyByExample.MisraE0)))
private theorem fact177 : ¬(TopologyByExample.CountablyTightSpace (sp11)) :=
  propLogic60 _ _ _ fact176 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.MisraE0)) (Y := (Ultrafilter ℕ)))
private theorem fact178 : TopologyByExample.UniqueSequentialLimitsSpace (sp7) :=
  propLogic37 _ _ _ Shared02.fact106 Shared03.fact128 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact179 : TopologyByExample.KCSpace (sp7) :=
  propLogic37 _ _ _ Shared03.fact216 Shared03.fact111 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact180 : TopologyByExample.KCSquare (sp7) :=
  propLogic37 _ _ _ Shared02.fact100 Shared03.fact120 («conditional_rule.sum-kc-square» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact181 : T2Space (sp7) :=
  propLogic37 _ _ _ Shared03.fact215 Shared03.fact110 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
-- 000000001100000: sum(odd-even, long-circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness15 : (¬(T1Space ((ℕ × WithTopology Bool ⊤) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((ℕ × WithTopology Bool ⊤) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.KCSpace ((ℕ × WithTopology Bool ⊤) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.KCSquare ((ℕ × WithTopology Bool ⊤) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(T2Space ((ℕ × WithTopology Bool ⊤) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(CompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(CountablyCompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (LocallyCompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.CoherentSpace ((ℕ × WithTopology Bool ⊤) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(SequentialSpace ((ℕ × WithTopology Bool ⊤) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FrechetUrysohnSpace ((ℕ × WithTopology Bool ⊤) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FirstCountableTopology ((ℕ × WithTopology Bool ⊤) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℕ × WithTopology Bool ⊤) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ × WithTopology Bool ⊤) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises15 : Core.studyRow ((ℕ × WithTopology Bool ⊤) ⊕ (OnePoint TopologyByExample.OpenLongRay)) = (fun i ↦ (768 : Nat).testBit i.val) :=
  Core.mk_realises 768 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_true fact8) (dec_true fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact14)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow15 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (768 : Nat).testBit i.val) := by
  first
  | exact ⟨((ℕ × WithTopology Bool ⊤) ⊕ (OnePoint TopologyByExample.OpenLongRay)), inferInstance, realises15⟩
  | let smallEquiv := (equivShrink.{0} ((ℕ × WithTopology Bool ⊤) ⊕ (OnePoint TopologyByExample.OpenLongRay))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((ℕ × WithTopology Bool ⊤) ⊕ (OnePoint TopologyByExample.OpenLongRay)), inferInstance, ?_⟩
    exact Core.mk_realises 768 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact0)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact1)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact7)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact8)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact9)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact10)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact11)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact12)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact13)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact14))
-- 000001101000000: sum(long-circle, poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness55 : (¬(T1Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSquare ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (CompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (CountablyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.AnticompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (LocallyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(SequentialSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(FrechetUrysohnSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22, fact23, fact24, fact25, fact26, fact27, fact28, fact29⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises55 : Core.studyRow ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (352 : Nat).testBit i.val) :=
  Core.mk_realises 352 (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_true fact20) (dec_true fact21) (dec_false fact22) (dec_true fact23) (dec_false fact24) (dec_false fact25) (dec_false fact26) (dec_false fact27) (dec_false fact28) (dec_false fact29)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow55 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (352 : Nat).testBit i.val) := by
  first
  | exact ⟨((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, realises55⟩
  | let smallEquiv := (equivShrink.{0} ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.PosetTwoZeros))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, ?_⟩
    exact Core.mk_realises 352 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact15)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact16)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact17)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact18)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact19)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact20)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact21)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact22)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact23)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact24)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact25)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact26)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact27)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact28)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact29))
-- 000001101100000: sum(either-or, long-circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness60 : (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (CountablyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(SequentialSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) := ⟨fact30, fact31, fact32, fact33, fact34, fact35, fact36, fact37, fact38, fact39, fact40, fact41, fact42, fact43, fact44⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises60 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.OpenLongRay)) = (fun i ↦ (864 : Nat).testBit i.val) :=
  Core.mk_realises 864 (dec_false fact30) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_true fact35) (dec_true fact36) (dec_false fact37) (dec_true fact38) (dec_true fact39) (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_false fact44)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow60 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (864 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.OpenLongRay)), inferInstance, realises60⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.OpenLongRay))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.OpenLongRay)), inferInstance, ?_⟩
    exact Core.mk_realises 864 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact30)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact31)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact32)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact33)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact34)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact35)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact36)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact37)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact38)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact39)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact40)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact41)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact42)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact43)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact44))
-- 100001100000000: sum(multi-fan, long-circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness106 : (T1Space ((TopologyByExample.MultiFan) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.MultiFan) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MultiFan) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.MultiFan) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(T2Space ((TopologyByExample.MultiFan) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (CompactSpace ((TopologyByExample.MultiFan) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (CountablyCompactSpace ((TopologyByExample.MultiFan) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.MultiFan) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MultiFan) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MultiFan) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(SequentialSpace ((TopologyByExample.MultiFan) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.MultiFan) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MultiFan) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.MultiFan) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.MultiFan) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) := ⟨fact45, fact46, fact47, fact48, fact49, fact50, fact51, fact52, fact53, fact54, fact55, fact56, fact57, fact58, fact59⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises106 : Core.studyRow ((TopologyByExample.MultiFan) ⊕ (OnePoint TopologyByExample.OpenLongRay)) = (fun i ↦ (97 : Nat).testBit i.val) :=
  Core.mk_realises 97 (dec_true fact45) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_true fact50) (dec_true fact51) (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_false fact59)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow106 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (97 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.MultiFan) ⊕ (OnePoint TopologyByExample.OpenLongRay)), inferInstance, realises106⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.MultiFan) ⊕ (OnePoint TopologyByExample.OpenLongRay))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.MultiFan) ⊕ (OnePoint TopologyByExample.OpenLongRay)), inferInstance, ?_⟩
    exact Core.mk_realises 97 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact45)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact46)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact47)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact48)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact49)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact50)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact51)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact52)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact53)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact54)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact55)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact56)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact57)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact58)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact59))
-- 100001100010001: sum(multi-fan, franklin-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness108 : (T1Space ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(T2Space ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (CompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (CountablyCompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (SequentialSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FranklinCompact.Space))) := ⟨fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises108 : Core.studyRow ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (17505 : Nat).testBit i.val) :=
  Core.mk_realises 17505 (dec_true fact60) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_true fact65) (dec_true fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_true fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_true fact74)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow108 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17505 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, realises108⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FranklinCompact.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 17505 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact60)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact61)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact62)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact63)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact64)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact65)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact66)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact67)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact68)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact69)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact70)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact71)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact72)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact73)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact74))
-- 100001100011101: multi-fan
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness110 : (T1Space TopologyByExample.MultiFan) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.MultiFan)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.MultiFan)) ∧ (¬(TopologyByExample.KCSquare TopologyByExample.MultiFan)) ∧ (¬(T2Space TopologyByExample.MultiFan)) ∧ (CompactSpace TopologyByExample.MultiFan) ∧ (CountablyCompactSpace TopologyByExample.MultiFan) ∧ (¬(TopologyByExample.AnticompactSpace TopologyByExample.MultiFan)) ∧ (¬(LocallyCompactSpace TopologyByExample.MultiFan)) ∧ (¬(TopologyByExample.CoherentSpace TopologyByExample.MultiFan)) ∧ (SequentialSpace TopologyByExample.MultiFan) ∧ (FrechetUrysohnSpace TopologyByExample.MultiFan) ∧ (FirstCountableTopology TopologyByExample.MultiFan) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.MultiFan)) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.MultiFan) := ⟨Shared01.fact140, Shared01.fact142, Shared01.fact137, Shared01.fact138, Shared01.fact141, Shared01.fact128, Shared01.fact133, Shared01.fact127, Shared01.fact134, Shared01.fact126, Shared01.fact131, Shared01.fact130, Shared01.fact129, Shared01.fact139, Shared01.fact132⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises110 : Core.studyRow (TopologyByExample.MultiFan) = (fun i ↦ (23649 : Nat).testBit i.val) :=
  Core.mk_realises 23649 (dec_true Shared01.fact140) (dec_false Shared01.fact142) (dec_false Shared01.fact137) (dec_false Shared01.fact138) (dec_false Shared01.fact141) (dec_true Shared01.fact128) (dec_true Shared01.fact133) (dec_false Shared01.fact127) (dec_false Shared01.fact134) (dec_false Shared01.fact126) (dec_true Shared01.fact131) (dec_true Shared01.fact130) (dec_true Shared01.fact129) (dec_false Shared01.fact139) (dec_true Shared01.fact132)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow110 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (23649 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.MultiFan), inferInstance, realises110⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.MultiFan)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.MultiFan), inferInstance, ?_⟩
    exact Core.mk_realises 23649 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared01.fact140)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact142)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact137)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr Shared01.fact138)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr Shared01.fact141)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared01.fact128)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared01.fact133)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact127)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact134)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact126)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr Shared01.fact131)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr Shared01.fact130)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr Shared01.fact129)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact139)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared01.fact132))
-- 100001100100000: sum(long-circle, coherent-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness111 : (T1Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.CoherentFan))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(TopologyByExample.KCSquare ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.CoherentFan)))) ∧ (CompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.CoherentFan))) ∧ (CountablyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.CoherentFan))) ∧ (¬(TopologyByExample.AnticompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.CoherentFan)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.CoherentFan))) ∧ (¬(SequentialSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(FrechetUrysohnSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.CoherentFan)))) := ⟨fact75, fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact88, fact89⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises111 : Core.studyRow ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.CoherentFan)) = (fun i ↦ (609 : Nat).testBit i.val) :=
  Core.mk_realises 609 (dec_true fact75) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_true fact80) (dec_true fact81) (dec_false fact82) (dec_false fact83) (dec_true fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow111 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (609 : Nat).testBit i.val) := by
  first
  | exact ⟨((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.CoherentFan)), inferInstance, realises111⟩
  | let smallEquiv := (equivShrink.{0} ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.CoherentFan))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.CoherentFan)), inferInstance, ?_⟩
    exact Core.mk_realises 609 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact75)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact76)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact77)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact78)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact79)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact80)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact81)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact82)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact83)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact84)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact85)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact86)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact87)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact88)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact89))
-- 100001101000000: sum(telophase, long-circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness116 : (T1Space ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (CompactSpace ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (CountablyCompactSpace ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(SequentialSpace ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) := ⟨fact90, fact91, fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact104⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises116 : Core.studyRow ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.OpenLongRay)) = (fun i ↦ (353 : Nat).testBit i.val) :=
  Core.mk_realises 353 (dec_true fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_true fact95) (dec_true fact96) (dec_false fact97) (dec_true fact98) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact104)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow116 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (353 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.OpenLongRay)), inferInstance, realises116⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.OpenLongRay))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.OpenLongRay)), inferInstance, ?_⟩
    exact Core.mk_realises 353 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact90)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact91)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact92)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact93)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact94)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact95)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact96)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact97)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact98)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact99)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact100)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact101)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact102)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact103)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact104))
-- 110000000000010: sum(misra-e0, double-ultrafilter)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness128 : (T1Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) := ⟨fact105, fact106, fact107, fact108, fact109, fact111, fact112, fact113, fact120, fact121, fact122, fact123, fact124, fact125, fact126⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises128 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleUltrafilter.Space)) = (fun i ↦ (8195 : Nat).testBit i.val) :=
  Core.mk_realises 8195 (dec_true fact105) (dec_true fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_true fact125) (dec_false fact126)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow128 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (8195 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleUltrafilter.Space)), inferInstance, realises128⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleUltrafilter.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleUltrafilter.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 8195 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact105)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact106)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact107)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact108)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact109)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact111)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact112)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact113)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact120)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact121)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact122)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact123)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact124)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr fact125)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact126))
-- 110000000100010: sum(misra-e0, co-weak-p-point-deletion)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness131 : (T1Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (¬(SequentialSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) := ⟨fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises131 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CoWeakPPointDeletion)) = (fun i ↦ (8707 : Nat).testBit i.val) :=
  Core.mk_realises 8707 (dec_true fact127) (dec_true fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_true fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_true fact140) (dec_false fact141)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow131 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (8707 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CoWeakPPointDeletion)), inferInstance, realises131⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CoWeakPPointDeletion))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CoWeakPPointDeletion)), inferInstance, ?_⟩
    exact Core.mk_realises 8707 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact127)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact128)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact129)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact130)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact131)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact132)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact133)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact134)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact135)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact136)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact137)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact138)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact139)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr fact140)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact141))
-- 111000000100010: sum(misra-e0, collapsed-spine)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness158 : (T1Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CollapsedSpine.Compactification))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CollapsedSpine.Compactification))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CollapsedSpine.Compactification))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CollapsedSpine.Compactification))) ∧ (¬(SequentialSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CollapsedSpine.Compactification))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) := ⟨fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises158 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CollapsedSpine.Compactification)) = (fun i ↦ (8711 : Nat).testBit i.val) :=
  Core.mk_realises 8711 (dec_true fact142) (dec_true fact143) (dec_true fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_true fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_true fact155) (dec_false fact156)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow158 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (8711 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CollapsedSpine.Compactification)), inferInstance, realises158⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CollapsedSpine.Compactification))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.CollapsedSpine.Compactification)), inferInstance, ?_⟩
    exact Core.mk_realises 8711 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact142)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact143)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact144)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact145)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact146)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact147)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact148)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact149)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact150)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact151)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact152)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact153)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact154)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr fact155)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact156))
-- 111110000100010: sum(misra-e0, stone-cech-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness187 : (T1Space ((TopologyByExample.MisraE0) ⊕ (Ultrafilter ℕ))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.MisraE0) ⊕ (Ultrafilter ℕ))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ (Ultrafilter ℕ))) ∧ (TopologyByExample.KCSquare ((TopologyByExample.MisraE0) ⊕ (Ultrafilter ℕ))) ∧ (T2Space ((TopologyByExample.MisraE0) ⊕ (Ultrafilter ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ (Ultrafilter ℕ)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.MisraE0) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.MisraE0) ⊕ (Ultrafilter ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ (Ultrafilter ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ (Ultrafilter ℕ))) ∧ (¬(SequentialSpace ((TopologyByExample.MisraE0) ⊕ (Ultrafilter ℕ)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.MisraE0) ⊕ (Ultrafilter ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ (Ultrafilter ℕ)))) ∧ (TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.MisraE0) ⊕ (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.MisraE0) ⊕ (Ultrafilter ℕ)))) := ⟨fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact170, fact172, fact174, fact175, fact177⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises187 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ (Ultrafilter ℕ)) = (fun i ↦ (8735 : Nat).testBit i.val) :=
  Core.mk_realises 8735 (dec_true fact157) (dec_true fact158) (dec_true fact159) (dec_true fact160) (dec_true fact161) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_true fact166) (dec_false fact170) (dec_false fact172) (dec_false fact174) (dec_true fact175) (dec_false fact177)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow187 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (8735 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.MisraE0) ⊕ (Ultrafilter ℕ)), inferInstance, realises187⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.MisraE0) ⊕ (Ultrafilter ℕ))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.MisraE0) ⊕ (Ultrafilter ℕ)), inferInstance, ?_⟩
    exact Core.mk_realises 8735 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact157)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact158)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact159)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact160)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr fact161)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact162)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact163)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact164)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact165)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact166)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact170)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact172)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact174)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr fact175)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact177))
-- 111110101110001: sum(long-ray, franklin-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness207 : (T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.KCSquare ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (CountablyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (SequentialSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))) := ⟨Shared03.fact269, fact178, fact179, fact180, fact181, Shared03.fact261, Shared03.fact263, Shared03.fact259, Shared03.fact266, Shared03.fact260, Shared03.fact267, Shared03.fact265, Shared03.fact264, Shared03.fact268, Shared03.fact262⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises207 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (18271 : Nat).testBit i.val) :=
  Core.mk_realises 18271 (dec_true Shared03.fact269) (dec_true fact178) (dec_true fact179) (dec_true fact180) (dec_true fact181) (dec_false Shared03.fact261) (dec_true Shared03.fact263) (dec_false Shared03.fact259) (dec_true Shared03.fact266) (dec_true Shared03.fact260) (dec_true Shared03.fact267) (dec_false Shared03.fact265) (dec_false Shared03.fact264) (dec_false Shared03.fact268) (dec_true Shared03.fact262)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow207 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (18271 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, realises207⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 18271 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared03.fact269)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact178)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact179)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact180)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr fact181)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact261)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared03.fact263)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact259)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr Shared03.fact266)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared03.fact260)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr Shared03.fact267)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact265)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr Shared03.fact264)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact268)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared03.fact262))
-- 111110101111101: long-ray
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness209 : (T1Space TopologyByExample.LongRay) ∧ (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.LongRay) ∧ (TopologyByExample.KCSpace TopologyByExample.LongRay) ∧ (TopologyByExample.KCSquare TopologyByExample.LongRay) ∧ (T2Space TopologyByExample.LongRay) ∧ (¬(CompactSpace TopologyByExample.LongRay)) ∧ (CountablyCompactSpace TopologyByExample.LongRay) ∧ (¬(TopologyByExample.AnticompactSpace TopologyByExample.LongRay)) ∧ (LocallyCompactSpace TopologyByExample.LongRay) ∧ (TopologyByExample.CoherentSpace TopologyByExample.LongRay) ∧ (SequentialSpace TopologyByExample.LongRay) ∧ (FrechetUrysohnSpace TopologyByExample.LongRay) ∧ (FirstCountableTopology TopologyByExample.LongRay) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LongRay)) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.LongRay) := ⟨Shared03.fact253, Shared02.fact106, Shared03.fact216, Shared02.fact100, Shared03.fact215, Shared03.fact221, Shared03.fact232, Shared02.fact90, Shared03.fact247, Shared03.fact217, Shared03.fact225, Shared03.fact224, Shared03.fact223, Shared02.fact104, Shared03.fact226⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises209 : Core.studyRow (TopologyByExample.LongRay) = (fun i ↦ (24415 : Nat).testBit i.val) :=
  Core.mk_realises 24415 (dec_true Shared03.fact253) (dec_true Shared02.fact106) (dec_true Shared03.fact216) (dec_true Shared02.fact100) (dec_true Shared03.fact215) (dec_false Shared03.fact221) (dec_true Shared03.fact232) (dec_false Shared02.fact90) (dec_true Shared03.fact247) (dec_true Shared03.fact217) (dec_true Shared03.fact225) (dec_true Shared03.fact224) (dec_true Shared03.fact223) (dec_false Shared02.fact104) (dec_true Shared03.fact226)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow209 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (24415 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.LongRay), inferInstance, realises209⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.LongRay)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.LongRay), inferInstance, ?_⟩
    exact Core.mk_realises 24415 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared03.fact253)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr Shared02.fact106)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr Shared03.fact216)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr Shared02.fact100)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr Shared03.fact215)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact221)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared03.fact232)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact90)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr Shared03.fact247)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared03.fact217)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr Shared03.fact225)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr Shared03.fact224)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr Shared03.fact223)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact104)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared03.fact226))
end TopologyByExample.Slices.WeakSeparation.Witnesses
