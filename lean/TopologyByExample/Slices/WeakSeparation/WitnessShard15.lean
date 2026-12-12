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
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CollapsedSpine
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.DoubleUltrafilter
public import TopologyByExample.Spaces.EitherOr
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
public import TopologyByExample.Spaces.TightNovak
public import TopologyByExample.Spaces.Torus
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
private noncomputable abbrev sp0 := (TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))
private noncomputable abbrev sp1 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)
private noncomputable abbrev sp2 := (TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)
private noncomputable abbrev sp3 := (TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)
private noncomputable abbrev sp4 := (TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)
private noncomputable abbrev sp5 := (ℝ × ℝ) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)
private noncomputable abbrev sp6 := (TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.WeakPPointDeletion)
private noncomputable abbrev sp7 := (TopologyByExample.WeakPPointDeletion) ⊕ (TopologyByExample.CoWeakPPointDeletion)
private noncomputable abbrev sp8 := TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily
private noncomputable abbrev sp9 := (Circle × Circle) ⊕ (TopologyByExample.CollapsedSpine.Compactification)
private noncomputable abbrev sp10 := (Circle × Circle) ⊕ (TopologyByExample.CoWeakPPointDeletion)
private noncomputable abbrev sp11 := (Circle × Circle) ⊕ (TopologyByExample.NovakSpace.Carrier)
private noncomputable abbrev sp12 := (Circle × Circle) ⊕ (TopologyByExample.TightNovak.Space)
private noncomputable abbrev sp13 := (Ultrafilter ℕ) ⊕ (TopologyByExample.WeakPPointDeletion)
private theorem fact0 : ¬(T1Space (sp3)) :=
  propLogic53 _ _ _ Shared03.fact188 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp8)))
private theorem fact1 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp3)) :=
  propLogic53 _ _ _ Shared03.fact190 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp8)))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic53 _ _ _ Shared03.fact179 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp8)))
private theorem fact3 : ¬(TopologyByExample.KCSquare (sp3)) :=
  propLogic53 _ _ _ Shared03.fact180 («conditional_rule.sum-kc-square» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp8)))
private theorem fact4 : ¬(T2Space (sp3)) :=
  propLogic53 _ _ _ Shared03.fact189 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp8)))
private theorem fact5 : CompactSpace (sp3) :=
  propLogic54 _ _ _ Shared03.fact170 Shared01.fact193 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp8)))
private theorem fact6 : CountablyCompactSpace (sp8) :=
  propLogic0 _ _ Shared01.fact193 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (sp8)))
private theorem fact7 : CountablyCompactSpace (sp3) :=
  propLogic54 _ _ _ Shared03.fact175 fact6 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp8)))
private theorem fact8 : ¬(TopologyByExample.AnticompactSpace (sp3)) :=
  propLogic53 _ _ _ Shared03.fact169 («conditional_rule.sum-anticompact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp8)))
private theorem fact9 : Countable (sp8) := inferInstance
private theorem fact10 : TopologyByExample.WellFilteredSpace (sp8) :=
  propLogic0 _ _ Shared01.fact191 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp8)))
private theorem fact11 : ¬(FirstCountableTopology (sp8)) := TopologyByExample.VanDouwen.not_firstCountableTopology TopologyByExample.MADSlicing.labelledFamily
private theorem fact12 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic88 _ _ _ _ fact9 fact10 fact11 (fun _ _ _ ↦ «conditional_rule.countable-well-filtered-locally-compact-implies-first-countable» (X := (sp8)))
private theorem fact13 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic52 _ _ _ fact12 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp8)))
private theorem fact14 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic53 _ _ _ Shared03.fact168 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp8)))
private theorem fact15 : SequentialSpace (sp3) :=
  propLogic54 _ _ _ Shared03.fact185 Shared01.fact195 («conditional_rule.sum-sequential» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp8)))
private theorem fact16 : FrechetUrysohnSpace (sp3) :=
  propLogic54 _ _ _ Shared03.fact178 Shared01.fact194 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp8)))
private theorem fact17 : ¬(FirstCountableTopology (sp3)) :=
  propLogic52 _ _ _ fact11 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp8)))
private theorem fact18 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp3)) :=
  propLogic53 _ _ _ Shared03.fact187 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp8)))
private theorem fact19 : TopologyByExample.CountablyTightSpace (sp3) :=
  propLogic54 _ _ _ Shared03.fact174 Shared01.fact196 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp8)))
private theorem fact20 : ¬(T1Space (sp1)) :=
  propLogic53 _ _ _ Shared03.fact88 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp8)))
private theorem fact21 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp1)) :=
  propLogic53 _ _ _ Shared03.fact90 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp8)))
private theorem fact22 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic53 _ _ _ Shared03.fact73 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp8)))
private theorem fact23 : ¬(TopologyByExample.KCSquare (sp1)) :=
  propLogic53 _ _ _ Shared03.fact77 («conditional_rule.sum-kc-square» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp8)))
private theorem fact24 : ¬(T2Space (sp1)) :=
  propLogic53 _ _ _ Shared03.fact89 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp8)))
private theorem fact25 : CompactSpace (sp1) :=
  propLogic54 _ _ _ Shared03.fact49 Shared01.fact193 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp8)))
private theorem fact26 : CountablyCompactSpace (sp1) :=
  propLogic54 _ _ _ Shared03.fact62 fact6 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp8)))
private theorem fact27 : ¬(TopologyByExample.AnticompactSpace (sp1)) :=
  propLogic53 _ _ _ Shared03.fact45 («conditional_rule.sum-anticompact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp8)))
private theorem fact28 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic52 _ _ _ fact12 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp8)))
private theorem fact29 : TopologyByExample.CoherentSpace (sp1) :=
  propLogic54 _ _ _ Shared03.fact46 Shared01.fact192 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp8)))
private theorem fact30 : SequentialSpace (sp1) :=
  propLogic54 _ _ _ Shared03.fact82 Shared01.fact195 («conditional_rule.sum-sequential» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp8)))
private theorem fact31 : FrechetUrysohnSpace (sp1) :=
  propLogic54 _ _ _ Shared03.fact67 Shared01.fact194 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp8)))
private theorem fact32 : ¬(FirstCountableTopology (sp1)) :=
  propLogic52 _ _ _ fact11 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp8)))
private theorem fact33 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp1)) :=
  propLogic53 _ _ _ Shared03.fact87 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp8)))
private theorem fact34 : TopologyByExample.CountablyTightSpace (sp1) :=
  propLogic54 _ _ _ Shared03.fact59 Shared01.fact196 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp8)))
private theorem fact35 : T2Space TopologyByExample.WeakPPointDeletion := inferInstance
private theorem fact36 : T1Space TopologyByExample.WeakPPointDeletion :=
  propLogic1 _ _ fact35 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.WeakPPointDeletion)))
private theorem fact37 : T1Space (sp6) :=
  propLogic54 _ _ _ Shared02.fact22 fact36 («conditional_rule.sum-t1» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem fact38 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.WeakPPointDeletion := inferInstance
private theorem fact39 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.WeakPPointDeletion :=
  propLogic0 _ _ fact38 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-unique-sequential-limits» (X := (TopologyByExample.WeakPPointDeletion)))
private theorem fact40 : TopologyByExample.UniqueSequentialLimitsSpace (sp6) :=
  propLogic54 _ _ _ Shared02.fact31 fact39 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem fact41 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic53 _ _ _ Shared02.fact26 («conditional_rule.sum-kc-space» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem fact42 : ¬(TopologyByExample.KCSquare (sp6)) :=
  propLogic53 _ _ _ Shared02.fact27 («conditional_rule.sum-kc-square» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem fact43 : ¬(T2Space (sp6)) :=
  propLogic53 _ _ _ Shared02.fact30 («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem fact44 : ¬(CompactSpace TopologyByExample.WeakPPointDeletion) := TopologyByExample.WeakPPointDeletion.not_compactSpace
private theorem fact45 : ¬(CompactSpace (sp6)) :=
  propLogic52 _ _ _ fact44 («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem fact46 : ∀ s : Set TopologyByExample.WeakPPointDeletion, s.Countable → IsCompact (closure s) := TopologyByExample.WeakPPointDeletion.omegaBounded
private theorem fact47 : CountablyCompactSpace TopologyByExample.WeakPPointDeletion :=
  propLogic1 _ _ fact46 (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.WeakPPointDeletion)) (h1 := h1))
private theorem fact48 : CountablyCompactSpace (sp6) :=
  propLogic54 _ _ _ Shared02.fact21 fact47 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem fact49 : ¬(TopologyByExample.AnticompactSpace (sp6)) :=
  propLogic53 _ _ _ Shared02.fact16 («conditional_rule.sum-anticompact» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem fact50 : WeaklyLocallyCompactSpace TopologyByExample.WeakPPointDeletion := inferInstance
private theorem fact51 : RegularSpace TopologyByExample.WeakPPointDeletion :=
  propLogic22 _ _ _ fact35 fact50 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.WeakPPointDeletion)))
private theorem fact52 : LocallyCompactSpace TopologyByExample.WeakPPointDeletion :=
  propLogic22 _ _ _ fact51 fact50 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.WeakPPointDeletion)))
private theorem fact53 : LocallyCompactSpace (sp6) :=
  propLogic54 _ _ _ Shared02.fact28 fact52 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem fact54 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic53 _ _ _ Shared02.fact15 («conditional_rule.sum-coherent» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem fact55 : ¬(SequentialSpace (sp6)) :=
  propLogic53 _ _ _ Shared02.fact24 («conditional_rule.sum-sequential» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem fact56 : ¬(FrechetUrysohnSpace (sp6)) :=
  propLogic53 _ _ _ Shared02.fact25 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem fact57 : ¬(FirstCountableTopology (sp6)) :=
  propLogic53 _ _ _ Shared02.fact23 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem fact58 : TopologyByExample.SequentiallyDiscreteSpace (sp6) :=
  propLogic54 _ _ _ Shared02.fact29 fact38 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem fact59 : ¬(TopologyByExample.CountablyTightSpace (sp6)) :=
  propLogic53 _ _ _ Shared02.fact20 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem fact60 : T1Space (sp7) :=
  propLogic24 _ _ _ fact36 Shared00.fact39 («conditional_rule.sum-t1» (X := (TopologyByExample.WeakPPointDeletion)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact61 : TopologyByExample.UniqueSequentialLimitsSpace (sp7) :=
  propLogic24 _ _ _ fact39 Shared00.fact46 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.WeakPPointDeletion)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact62 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic25 _ _ _ Shared00.fact40 («conditional_rule.sum-kc-space» (X := (TopologyByExample.WeakPPointDeletion)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact63 : ¬(TopologyByExample.KCSquare (sp7)) :=
  propLogic25 _ _ _ Shared00.fact51 («conditional_rule.sum-kc-square» (X := (TopologyByExample.WeakPPointDeletion)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact64 : ¬(T2Space (sp7)) :=
  propLogic25 _ _ _ Shared00.fact47 («conditional_rule.sum-t2» (X := (TopologyByExample.WeakPPointDeletion)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact65 : ¬(CompactSpace (sp7)) :=
  propLogic27 _ _ _ fact44 («conditional_rule.sum-compact» (X := (TopologyByExample.WeakPPointDeletion)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact66 : CountablyCompactSpace (sp7) :=
  propLogic24 _ _ _ fact47 Shared00.fact45 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.WeakPPointDeletion)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact67 : ¬(TopologyByExample.AnticompactSpace (sp7)) :=
  propLogic25 _ _ _ Shared00.fact41 («conditional_rule.sum-anticompact» (X := (TopologyByExample.WeakPPointDeletion)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact68 : LocallyCompactSpace (sp7) :=
  propLogic24 _ _ _ fact52 Shared00.fact52 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.WeakPPointDeletion)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact69 : TopologyByExample.KCSpace TopologyByExample.WeakPPointDeletion :=
  propLogic1 _ _ fact35 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.WeakPPointDeletion)))
private theorem fact70 : TopologyByExample.CoherentSpace TopologyByExample.WeakPPointDeletion :=
  propLogic1 _ _ fact69 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.WeakPPointDeletion)))
private theorem fact71 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic24 _ _ _ fact70 Shared00.fact42 («conditional_rule.sum-coherent» (X := (TopologyByExample.WeakPPointDeletion)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact72 : ¬(SequentialSpace (sp7)) :=
  propLogic25 _ _ _ Shared00.fact49 («conditional_rule.sum-sequential» (X := (TopologyByExample.WeakPPointDeletion)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact73 : ¬(FrechetUrysohnSpace (sp7)) :=
  propLogic25 _ _ _ Shared00.fact50 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.WeakPPointDeletion)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact74 : ¬(FirstCountableTopology (sp7)) :=
  propLogic25 _ _ _ Shared00.fact48 («conditional_rule.sum-first-countable» (X := (TopologyByExample.WeakPPointDeletion)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact75 : TopologyByExample.SequentiallyDiscreteSpace (sp7) :=
  propLogic24 _ _ _ fact38 Shared00.fact37 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.WeakPPointDeletion)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact76 : ¬(TopologyByExample.CountablyTightSpace (sp7)) :=
  propLogic25 _ _ _ Shared00.fact44 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.WeakPPointDeletion)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact77 : T1Space (sp10) :=
  propLogic54 _ _ _ Shared02.fact261 Shared00.fact39 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact78 : TopologyByExample.UniqueSequentialLimitsSpace (sp10) :=
  propLogic54 _ _ _ Shared02.fact262 Shared00.fact46 («conditional_rule.sum-unique-sequential-limits» (X := (Circle × Circle)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact79 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic52 _ _ _ Shared00.fact40 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact80 : ¬(TopologyByExample.KCSquare (sp10)) :=
  propLogic52 _ _ _ Shared00.fact51 («conditional_rule.sum-kc-square» (X := (Circle × Circle)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact81 : ¬(T2Space (sp10)) :=
  propLogic52 _ _ _ Shared00.fact47 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact82 : CompactSpace (sp10) :=
  propLogic54 _ _ _ Shared02.fact244 Shared00.fact43 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact83 : CountablyCompactSpace (sp10) :=
  propLogic54 _ _ _ Shared02.fact251 Shared00.fact45 («conditional_rule.sum-countably-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact84 : ¬(TopologyByExample.AnticompactSpace (sp10)) :=
  propLogic52 _ _ _ Shared00.fact41 («conditional_rule.sum-anticompact» (X := (Circle × Circle)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact85 : LocallyCompactSpace (sp10) :=
  propLogic54 _ _ _ Shared02.fact255 Shared00.fact52 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact86 : TopologyByExample.CoherentSpace (sp10) :=
  propLogic54 _ _ _ Shared02.fact243 Shared00.fact42 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact87 : ¬(SequentialSpace (sp10)) :=
  propLogic52 _ _ _ Shared00.fact49 («conditional_rule.sum-sequential» (X := (Circle × Circle)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact88 : ¬(FrechetUrysohnSpace (sp10)) :=
  propLogic52 _ _ _ Shared00.fact50 («conditional_rule.sum-frechet-urysohn» (X := (Circle × Circle)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact89 : ¬(FirstCountableTopology (sp10)) :=
  propLogic52 _ _ _ Shared00.fact48 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact90 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp10)) :=
  propLogic53 _ _ _ Shared02.fact259 («conditional_rule.sum-sequentially-discrete» (X := (Circle × Circle)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact91 : ¬(TopologyByExample.CountablyTightSpace (sp10)) :=
  propLogic52 _ _ _ Shared00.fact44 («conditional_rule.sum-countable-tightness» (X := (Circle × Circle)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact92 : T1Space (sp5) :=
  propLogic24 _ _ _ Shared01.fact183 Shared01.fact201 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (sp8)))
private theorem fact93 : TopologyByExample.UniqueSequentialLimitsSpace (sp5) :=
  propLogic24 _ _ _ Shared00.fact154 Shared01.fact202 («conditional_rule.sum-unique-sequential-limits» (X := (ℝ × ℝ)) (Y := (sp8)))
private theorem fact94 : TopologyByExample.KCSpace (sp5) :=
  propLogic24 _ _ _ Shared01.fact164 Shared01.fact191 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (sp8)))
private theorem fact95 : ¬(TopologyByExample.KCSquare (sp5)) :=
  propLogic25 _ _ _ Shared01.fact200 («conditional_rule.sum-kc-square» (X := (ℝ × ℝ)) (Y := (sp8)))
private theorem fact96 : ¬(T2Space (sp5)) :=
  propLogic25 _ _ _ Shared01.fact199 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (sp8)))
private theorem fact97 : ¬(CompactSpace (sp5)) :=
  propLogic27 _ _ _ Shared01.fact169 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (sp8)))
private theorem fact98 : ¬(CountablyCompactSpace (sp5)) :=
  propLogic27 _ _ _ Shared01.fact177 («conditional_rule.sum-countably-compact» (X := (ℝ × ℝ)) (Y := (sp8)))
private theorem fact99 : ¬(TopologyByExample.AnticompactSpace (sp5)) :=
  propLogic27 _ _ _ Shared00.fact123 («conditional_rule.sum-anticompact» (X := (ℝ × ℝ)) (Y := (sp8)))
private theorem fact100 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic25 _ _ _ fact12 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (sp8)))
private theorem fact101 : TopologyByExample.CoherentSpace (sp5) :=
  propLogic24 _ _ _ Shared01.fact165 Shared01.fact192 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (sp8)))
private theorem fact102 : SequentialSpace (sp5) :=
  propLogic24 _ _ _ Shared00.fact148 Shared01.fact195 («conditional_rule.sum-sequential» (X := (ℝ × ℝ)) (Y := (sp8)))
private theorem fact103 : FrechetUrysohnSpace (sp5) :=
  propLogic24 _ _ _ Shared00.fact142 Shared01.fact194 («conditional_rule.sum-frechet-urysohn» (X := (ℝ × ℝ)) (Y := (sp8)))
private theorem fact104 : ¬(FirstCountableTopology (sp5)) :=
  propLogic25 _ _ _ fact11 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (sp8)))
private theorem fact105 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp5)) :=
  propLogic27 _ _ _ Shared00.fact151 («conditional_rule.sum-sequentially-discrete» (X := (ℝ × ℝ)) (Y := (sp8)))
private theorem fact106 : TopologyByExample.CountablyTightSpace (sp5) :=
  propLogic24 _ _ _ Shared01.fact172 Shared01.fact196 («conditional_rule.sum-countable-tightness» (X := (ℝ × ℝ)) (Y := (sp8)))
private theorem fact107 : T1Space (sp4) :=
  propLogic54 _ _ _ Shared03.fact130 Shared01.fact201 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (sp8)))
private theorem fact108 : T1Space (sp0) :=
  propLogic24 _ _ _ Shared03.fact252 fact107 («conditional_rule.sum-t1» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp4)))
private theorem fact109 : TopologyByExample.UniqueSequentialLimitsSpace (sp4) :=
  propLogic54 _ _ _ Shared03.fact131 Shared01.fact202 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.LongRay)) (Y := (sp8)))
private theorem fact110 : TopologyByExample.UniqueSequentialLimitsSpace (sp0) :=
  propLogic24 _ _ _ Shared02.fact78 fact109 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp4)))
private theorem fact111 : TopologyByExample.KCSpace (sp4) :=
  propLogic54 _ _ _ Shared03.fact118 Shared01.fact191 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (sp8)))
private theorem fact112 : TopologyByExample.KCSpace (sp0) :=
  propLogic24 _ _ _ Shared03.fact228 fact111 («conditional_rule.sum-kc-space» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp4)))
private theorem fact113 : ¬(TopologyByExample.KCSquare (sp4)) :=
  propLogic52 _ _ _ Shared01.fact200 («conditional_rule.sum-kc-square» (X := (TopologyByExample.LongRay)) (Y := (sp8)))
private theorem fact114 : ¬(TopologyByExample.KCSquare (sp0)) :=
  propLogic25 _ _ _ fact113 («conditional_rule.sum-kc-square» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp4)))
private theorem fact115 : ¬(T2Space (sp4)) :=
  propLogic52 _ _ _ Shared01.fact199 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (sp8)))
private theorem fact116 : ¬(T2Space (sp0)) :=
  propLogic25 _ _ _ fact115 («conditional_rule.sum-t2» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp4)))
private theorem fact117 : ¬(CompactSpace (sp4)) :=
  propLogic53 _ _ _ Shared03.fact113 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (sp8)))
private theorem fact118 : ¬(CompactSpace (sp0)) :=
  propLogic25 _ _ _ fact117 («conditional_rule.sum-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp4)))
private theorem fact119 : CountablyCompactSpace (sp4) :=
  propLogic54 _ _ _ Shared03.fact124 fact6 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LongRay)) (Y := (sp8)))
private theorem fact120 : CountablyCompactSpace (sp0) :=
  propLogic24 _ _ _ Shared03.fact235 fact119 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp4)))
private theorem fact121 : ¬(TopologyByExample.AnticompactSpace (sp0)) :=
  propLogic27 _ _ _ Shared03.fact225 («conditional_rule.sum-anticompact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp4)))
private theorem fact122 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic52 _ _ _ fact12 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (sp8)))
private theorem fact123 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic25 _ _ _ fact122 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp4)))
private theorem fact124 : TopologyByExample.CoherentSpace (sp4) :=
  propLogic54 _ _ _ Shared03.fact119 Shared01.fact192 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (sp8)))
private theorem fact125 : TopologyByExample.CoherentSpace (sp0) :=
  propLogic24 _ _ _ Shared03.fact229 fact124 («conditional_rule.sum-coherent» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp4)))
private theorem fact126 : SequentialSpace (sp4) :=
  propLogic54 _ _ _ Shared03.fact122 Shared01.fact195 («conditional_rule.sum-sequential» (X := (TopologyByExample.LongRay)) (Y := (sp8)))
private theorem fact127 : SequentialSpace (sp0) :=
  propLogic24 _ _ _ Shared03.fact232 fact126 («conditional_rule.sum-sequential» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp4)))
private theorem fact128 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic27 _ _ _ Shared03.fact237 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp4)))
private theorem fact129 : ¬(FirstCountableTopology (sp0)) :=
  propLogic27 _ _ _ Shared03.fact238 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp4)))
private theorem fact130 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp0)) :=
  propLogic27 _ _ _ Shared03.fact250 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp4)))
private theorem fact131 : TopologyByExample.CountablyTightSpace (sp4) :=
  propLogic54 _ _ _ Shared03.fact123 Shared01.fact196 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LongRay)) (Y := (sp8)))
private theorem fact132 : TopologyByExample.CountablyTightSpace (sp0) :=
  propLogic24 _ _ _ Shared03.fact233 fact131 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp4)))
private theorem fact133 : ¬(TopologyByExample.AnticompactSpace (sp4)) :=
  propLogic53 _ _ _ Shared03.fact115 («conditional_rule.sum-anticompact» (X := (TopologyByExample.LongRay)) (Y := (sp8)))
private theorem fact134 : FrechetUrysohnSpace (sp4) :=
  propLogic54 _ _ _ Shared03.fact121 Shared01.fact194 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LongRay)) (Y := (sp8)))
private theorem fact135 : ¬(FirstCountableTopology (sp4)) :=
  propLogic52 _ _ _ fact11 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (sp8)))
private theorem fact136 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp4)) :=
  propLogic53 _ _ _ Shared03.fact129 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.LongRay)) (Y := (sp8)))
private theorem fact137 : T1Space (sp9) :=
  propLogic54 _ _ _ Shared02.fact261 Shared01.fact2 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact138 : TopologyByExample.UniqueSequentialLimitsSpace (sp9) :=
  propLogic54 _ _ _ Shared02.fact262 Shared01.fact11 («conditional_rule.sum-unique-sequential-limits» (X := (Circle × Circle)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact139 : TopologyByExample.KCSpace (sp9) :=
  propLogic54 _ _ _ Shared02.fact242 Shared01.fact7 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact140 : ¬(TopologyByExample.KCSquare (sp9)) :=
  propLogic52 _ _ _ Shared01.fact5 («conditional_rule.sum-kc-square» (X := (Circle × Circle)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact141 : ¬(T2Space (sp9)) :=
  propLogic52 _ _ _ Shared01.fact4 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact142 : CompactSpace (sp9) :=
  propLogic54 _ _ _ Shared02.fact244 Shared01.fact3 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact143 : CountablyCompactSpace (sp9) :=
  propLogic54 _ _ _ Shared02.fact251 Shared01.fact10 («conditional_rule.sum-countably-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact144 : ¬(TopologyByExample.AnticompactSpace (sp9)) :=
  propLogic52 _ _ _ Shared01.fact6 («conditional_rule.sum-anticompact» (X := (Circle × Circle)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact145 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic52 _ _ _ Shared01.fact16 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact146 : TopologyByExample.CoherentSpace (sp9) :=
  propLogic54 _ _ _ Shared02.fact243 Shared01.fact8 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact147 : ¬(SequentialSpace (sp9)) :=
  propLogic52 _ _ _ Shared01.fact13 («conditional_rule.sum-sequential» (X := (Circle × Circle)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact148 : ¬(FrechetUrysohnSpace (sp9)) :=
  propLogic52 _ _ _ Shared01.fact14 («conditional_rule.sum-frechet-urysohn» (X := (Circle × Circle)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact149 : ¬(FirstCountableTopology (sp9)) :=
  propLogic52 _ _ _ Shared01.fact12 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact150 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp9)) :=
  propLogic53 _ _ _ Shared02.fact259 («conditional_rule.sum-sequentially-discrete» (X := (Circle × Circle)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact151 : ¬(TopologyByExample.CountablyTightSpace (sp9)) :=
  propLogic52 _ _ _ Shared01.fact9 («conditional_rule.sum-countable-tightness» (X := (Circle × Circle)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact152 : T1Space (sp2) :=
  propLogic54 _ _ _ Shared03.fact252 Shared01.fact201 («conditional_rule.sum-t1» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp8)))
private theorem fact153 : TopologyByExample.UniqueSequentialLimitsSpace (sp2) :=
  propLogic54 _ _ _ Shared02.fact78 Shared01.fact202 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp8)))
private theorem fact154 : TopologyByExample.KCSpace (sp2) :=
  propLogic54 _ _ _ Shared03.fact228 Shared01.fact191 («conditional_rule.sum-kc-space» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp8)))
private theorem fact155 : ¬(TopologyByExample.KCSquare (sp2)) :=
  propLogic52 _ _ _ Shared01.fact200 («conditional_rule.sum-kc-square» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp8)))
private theorem fact156 : ¬(T2Space (sp2)) :=
  propLogic52 _ _ _ Shared01.fact199 («conditional_rule.sum-t2» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp8)))
private theorem fact157 : CompactSpace (sp2) :=
  propLogic54 _ _ _ Shared03.fact221 Shared01.fact193 («conditional_rule.sum-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp8)))
private theorem fact158 : CountablyCompactSpace (sp2) :=
  propLogic54 _ _ _ Shared03.fact235 fact6 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp8)))
private theorem fact159 : ¬(TopologyByExample.AnticompactSpace (sp2)) :=
  propLogic53 _ _ _ Shared03.fact225 («conditional_rule.sum-anticompact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp8)))
private theorem fact160 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic52 _ _ _ fact12 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp8)))
private theorem fact161 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic54 _ _ _ Shared03.fact229 Shared01.fact192 («conditional_rule.sum-coherent» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp8)))
private theorem fact162 : SequentialSpace (sp2) :=
  propLogic54 _ _ _ Shared03.fact232 Shared01.fact195 («conditional_rule.sum-sequential» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp8)))
private theorem fact163 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic53 _ _ _ Shared03.fact237 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp8)))
private theorem fact164 : ¬(FirstCountableTopology (sp2)) :=
  propLogic53 _ _ _ Shared03.fact238 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp8)))
private theorem fact165 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp2)) :=
  propLogic53 _ _ _ Shared03.fact250 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp8)))
private theorem fact166 : TopologyByExample.CountablyTightSpace (sp2) :=
  propLogic54 _ _ _ Shared03.fact233 Shared01.fact196 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp8)))
private theorem fact167 : WeaklyLocallyCompactSpace (sp8) :=
  propLogic0 _ _ Shared01.fact193 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (sp8)))
private theorem fact168 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic2 _ _ fact11 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (sp8)))
private theorem fact169 : ¬(TopologyByExample.AnticompactSpace (sp8)) :=
  propLogic6 _ _ _ fact167 fact168 (fun _ _ ↦ «conditional_rule.anticompact-weakly-locally-compact-implies-alexandrov» (X := (sp8)))
private theorem fact170 : ¬(TopologicalSpace.MetrizableSpace (sp8)) :=
  propLogic9 _ _ fact11 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (sp8)))
private theorem fact171 : ¬(DiscreteTopology (sp8)) :=
  propLogic2 _ _ fact170 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (sp8)))
private theorem fact172 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp8)) :=
  propLogic30 _ _ _ Shared01.fact194 fact171 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (sp8)))
private theorem fact173 : T1Space (sp11) :=
  propLogic54 _ _ _ Shared02.fact261 Shared00.fact112 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact174 : TopologyByExample.UniqueSequentialLimitsSpace (sp11) :=
  propLogic54 _ _ _ Shared02.fact262 Shared00.fact113 («conditional_rule.sum-unique-sequential-limits» (X := (Circle × Circle)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact175 : TopologyByExample.KCSpace (sp11) :=
  propLogic54 _ _ _ Shared02.fact242 Shared00.fact107 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact176 : TopologyByExample.KCSquare (sp11) :=
  propLogic54 _ _ _ Shared02.fact252 Shared00.fact108 («conditional_rule.sum-kc-square» (X := (Circle × Circle)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact177 : T2Space (sp11) :=
  propLogic54 _ _ _ Shared02.fact241 Shared00.fact106 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact178 : ¬(CompactSpace (sp11)) :=
  propLogic52 _ _ _ Shared00.fact99 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact179 : CountablyCompactSpace (sp11) :=
  propLogic54 _ _ _ Shared02.fact251 Shared00.fact101 («conditional_rule.sum-countably-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact180 : ¬(TopologyByExample.AnticompactSpace (sp11)) :=
  propLogic53 _ _ _ Shared02.fact238 («conditional_rule.sum-anticompact» (X := (Circle × Circle)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact181 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic52 _ _ _ Shared00.fact110 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact182 : TopologyByExample.CoherentSpace (sp11) :=
  propLogic54 _ _ _ Shared02.fact243 Shared00.fact97 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact183 : ¬(SequentialSpace (sp11)) :=
  propLogic52 _ _ _ Shared00.fact103 («conditional_rule.sum-sequential» (X := (Circle × Circle)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact184 : ¬(FrechetUrysohnSpace (sp11)) :=
  propLogic52 _ _ _ Shared00.fact104 («conditional_rule.sum-frechet-urysohn» (X := (Circle × Circle)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact185 : ¬(FirstCountableTopology (sp11)) :=
  propLogic52 _ _ _ Shared00.fact105 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact186 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp11)) :=
  propLogic53 _ _ _ Shared02.fact259 («conditional_rule.sum-sequentially-discrete» (X := (Circle × Circle)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact187 : ¬(TopologyByExample.CountablyTightSpace (sp11)) :=
  propLogic52 _ _ _ Shared00.fact100 («conditional_rule.sum-countable-tightness» (X := (Circle × Circle)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact188 : T1Space (sp12) :=
  propLogic54 _ _ _ Shared02.fact261 Shared02.fact225 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact189 : TopologyByExample.UniqueSequentialLimitsSpace (sp12) :=
  propLogic54 _ _ _ Shared02.fact262 Shared02.fact228 («conditional_rule.sum-unique-sequential-limits» (X := (Circle × Circle)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact190 : TopologyByExample.KCSpace (sp12) :=
  propLogic54 _ _ _ Shared02.fact242 Shared02.fact223 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact191 : TopologyByExample.KCSquare (sp12) :=
  propLogic54 _ _ _ Shared02.fact252 Shared02.fact224 («conditional_rule.sum-kc-square» (X := (Circle × Circle)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact192 : T2Space (sp12) :=
  propLogic54 _ _ _ Shared02.fact241 Shared02.fact222 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact193 : ¬(CompactSpace (sp12)) :=
  propLogic52 _ _ _ Shared02.fact213 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact194 : CountablyCompactSpace (sp12) :=
  propLogic54 _ _ _ Shared02.fact251 Shared02.fact215 («conditional_rule.sum-countably-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact195 : ¬(TopologyByExample.AnticompactSpace (sp12)) :=
  propLogic53 _ _ _ Shared02.fact238 («conditional_rule.sum-anticompact» (X := (Circle × Circle)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact196 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic52 _ _ _ Shared02.fact227 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact197 : TopologyByExample.CoherentSpace (sp12) :=
  propLogic54 _ _ _ Shared02.fact243 Shared02.fact211 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact198 : ¬(SequentialSpace (sp12)) :=
  propLogic52 _ _ _ Shared02.fact219 («conditional_rule.sum-sequential» (X := (Circle × Circle)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact199 : ¬(FrechetUrysohnSpace (sp12)) :=
  propLogic52 _ _ _ Shared02.fact220 («conditional_rule.sum-frechet-urysohn» (X := (Circle × Circle)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact200 : ¬(FirstCountableTopology (sp12)) :=
  propLogic52 _ _ _ Shared02.fact221 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact201 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp12)) :=
  propLogic53 _ _ _ Shared02.fact259 («conditional_rule.sum-sequentially-discrete» (X := (Circle × Circle)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact202 : TopologyByExample.CountablyTightSpace (sp12) :=
  propLogic54 _ _ _ Shared02.fact249 Shared02.fact214 («conditional_rule.sum-countable-tightness» (X := (Circle × Circle)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact203 : T1Space (sp13) :=
  propLogic24 _ _ _ Shared00.fact186 fact36 («conditional_rule.sum-t1» (X := (Ultrafilter ℕ)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem fact204 : TopologyByExample.UniqueSequentialLimitsSpace (sp13) :=
  propLogic24 _ _ _ Shared00.fact196 fact39 («conditional_rule.sum-unique-sequential-limits» (X := (Ultrafilter ℕ)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem fact205 : TopologyByExample.KCSpace (sp13) :=
  propLogic24 _ _ _ Shared00.fact176 fact69 («conditional_rule.sum-kc-space» (X := (Ultrafilter ℕ)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem fact206 : TopologyByExample.KCSquare TopologyByExample.WeakPPointDeletion :=
  propLogic1 _ _ fact35 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (TopologyByExample.WeakPPointDeletion)))
private theorem fact207 : TopologyByExample.KCSquare (sp13) :=
  propLogic24 _ _ _ Shared00.fact190 fact206 («conditional_rule.sum-kc-square» (X := (Ultrafilter ℕ)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem fact208 : T2Space (sp13) :=
  propLogic24 _ _ _ Shared00.fact175 fact35 («conditional_rule.sum-t2» (X := (Ultrafilter ℕ)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem fact209 : ¬(CompactSpace (sp13)) :=
  propLogic25 _ _ _ fact44 («conditional_rule.sum-compact» (X := (Ultrafilter ℕ)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem fact210 : CountablyCompactSpace (sp13) :=
  propLogic24 _ _ _ Shared00.fact183 fact47 («conditional_rule.sum-countably-compact» (X := (Ultrafilter ℕ)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem fact211 : ¬(TopologyByExample.AnticompactSpace (sp13)) :=
  propLogic27 _ _ _ Shared00.fact172 («conditional_rule.sum-anticompact» (X := (Ultrafilter ℕ)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem fact212 : LocallyCompactSpace (sp13) :=
  propLogic24 _ _ _ Shared00.fact193 fact52 («conditional_rule.sum-locally-compact» (X := (Ultrafilter ℕ)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem fact213 : TopologyByExample.CoherentSpace (sp13) :=
  propLogic24 _ _ _ Shared00.fact177 fact70 («conditional_rule.sum-coherent» (X := (Ultrafilter ℕ)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem fact214 : ¬(SequentialSpace (sp13)) :=
  propLogic27 _ _ _ Shared00.fact195 («conditional_rule.sum-sequential» (X := (Ultrafilter ℕ)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem fact215 : ¬(FrechetUrysohnSpace (sp13)) :=
  propLogic27 _ _ _ Shared00.fact189 («conditional_rule.sum-frechet-urysohn» (X := (Ultrafilter ℕ)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem fact216 : ¬(FirstCountableTopology (sp13)) :=
  propLogic27 _ _ _ Shared00.fact187 («conditional_rule.sum-first-countable» (X := (Ultrafilter ℕ)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem fact217 : TopologyByExample.SequentiallyDiscreteSpace (sp13) :=
  propLogic24 _ _ _ Shared00.fact188 fact38 («conditional_rule.sum-sequentially-discrete» (X := (Ultrafilter ℕ)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem fact218 : ¬(TopologyByExample.CountablyTightSpace (sp13)) :=
  propLogic27 _ _ _ Shared00.fact182 («conditional_rule.sum-countable-tightness» (X := (Ultrafilter ℕ)) (Y := (TopologyByExample.WeakPPointDeletion)))
-- 000001100011001: sum(poset-two-zeros, van-douwen-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness48 : (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (CountablyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (SequentialSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (FrechetUrysohnSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact7, fact8, fact13, fact14, fact15, fact16, fact17, fact18, fact19⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises48 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) = (fun i ↦ (19552 : Nat).testBit i.val) :=
  Core.mk_realises 19552 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_true fact5) (dec_true fact7) (dec_false fact8) (dec_false fact13) (dec_false fact14) (dec_true fact15) (dec_true fact16) (dec_false fact17) (dec_false fact18) (dec_true fact19)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow48 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (19552 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)), inferInstance, realises48⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)), inferInstance, ?_⟩
    exact Core.mk_realises 19552 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact0)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact1)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact4)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact5)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact8)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact13)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact14)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact15)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact16)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact17)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact18)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact19))
-- 000001100111001: sum(either-or, van-douwen-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness53 : (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (CountablyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (SequentialSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (FrechetUrysohnSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) := ⟨fact20, fact21, fact22, fact23, fact24, fact25, fact26, fact27, fact28, fact29, fact30, fact31, fact32, fact33, fact34⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises53 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) = (fun i ↦ (20064 : Nat).testBit i.val) :=
  Core.mk_realises 20064 (dec_false fact20) (dec_false fact21) (dec_false fact22) (dec_false fact23) (dec_false fact24) (dec_true fact25) (dec_true fact26) (dec_false fact27) (dec_false fact28) (dec_true fact29) (dec_true fact30) (dec_true fact31) (dec_false fact32) (dec_false fact33) (dec_true fact34)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow53 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (20064 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)), inferInstance, realises53⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)), inferInstance, ?_⟩
    exact Core.mk_realises 20064 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact20)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact21)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact22)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact23)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact24)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact25)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact26)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact27)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact28)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact29)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact30)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact31)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact32)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact33)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact34))
-- 110000101000010: sum(double-ultrafilter, weak-p-point-deletion)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness143 : (T1Space ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.WeakPPointDeletion))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.WeakPPointDeletion))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.WeakPPointDeletion)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.WeakPPointDeletion)))) ∧ (¬(T2Space ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.WeakPPointDeletion)))) ∧ (¬(CompactSpace ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.WeakPPointDeletion)))) ∧ (CountablyCompactSpace ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.WeakPPointDeletion))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.WeakPPointDeletion)))) ∧ (LocallyCompactSpace ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.WeakPPointDeletion))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.WeakPPointDeletion)))) ∧ (¬(SequentialSpace ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.WeakPPointDeletion)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.WeakPPointDeletion)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.WeakPPointDeletion)))) ∧ (TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.WeakPPointDeletion))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.WeakPPointDeletion)))) := ⟨fact37, fact40, fact41, fact42, fact43, fact45, fact48, fact49, fact53, fact54, fact55, fact56, fact57, fact58, fact59⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises143 : Core.studyRow ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.WeakPPointDeletion)) = (fun i ↦ (8515 : Nat).testBit i.val) :=
  Core.mk_realises 8515 (dec_true fact37) (dec_true fact40) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_false fact45) (dec_true fact48) (dec_false fact49) (dec_true fact53) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_true fact58) (dec_false fact59)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow143 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (8515 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.WeakPPointDeletion)), inferInstance, realises143⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.WeakPPointDeletion))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.WeakPPointDeletion)), inferInstance, ?_⟩
    exact Core.mk_realises 8515 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact37)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact40)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact41)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact42)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact43)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact45)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact48)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact49)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact53)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact54)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact55)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact56)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact57)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr fact58)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact59))
-- 110000101100010: sum(weak-p-point-deletion, co-weak-p-point-deletion)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness145 : (T1Space ((TopologyByExample.WeakPPointDeletion) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.WeakPPointDeletion) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.WeakPPointDeletion) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.WeakPPointDeletion) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(T2Space ((TopologyByExample.WeakPPointDeletion) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(CompactSpace ((TopologyByExample.WeakPPointDeletion) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (CountablyCompactSpace ((TopologyByExample.WeakPPointDeletion) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.WeakPPointDeletion) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (LocallyCompactSpace ((TopologyByExample.WeakPPointDeletion) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.WeakPPointDeletion) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (¬(SequentialSpace ((TopologyByExample.WeakPPointDeletion) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.WeakPPointDeletion) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.WeakPPointDeletion) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.WeakPPointDeletion) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.WeakPPointDeletion) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) := ⟨fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact71, fact72, fact73, fact74, fact75, fact76⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises145 : Core.studyRow ((TopologyByExample.WeakPPointDeletion) ⊕ (TopologyByExample.CoWeakPPointDeletion)) = (fun i ↦ (9027 : Nat).testBit i.val) :=
  Core.mk_realises 9027 (dec_true fact60) (dec_true fact61) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_true fact66) (dec_false fact67) (dec_true fact68) (dec_true fact71) (dec_false fact72) (dec_false fact73) (dec_false fact74) (dec_true fact75) (dec_false fact76)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow145 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (9027 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.WeakPPointDeletion) ⊕ (TopologyByExample.CoWeakPPointDeletion)), inferInstance, realises145⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.WeakPPointDeletion) ⊕ (TopologyByExample.CoWeakPPointDeletion))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.WeakPPointDeletion) ⊕ (TopologyByExample.CoWeakPPointDeletion)), inferInstance, ?_⟩
    exact Core.mk_realises 9027 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact60)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact61)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact62)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact63)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact64)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact65)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact66)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact67)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact68)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact71)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact72)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact73)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact74)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr fact75)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact76))
-- 110001101100000: sum(torus, co-weak-p-point-deletion)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness154 : (T1Space ((Circle × Circle) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((Circle × Circle) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(TopologyByExample.KCSquare ((Circle × Circle) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (CompactSpace ((Circle × Circle) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (CountablyCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (¬(TopologyByExample.AnticompactSpace ((Circle × Circle) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (¬(SequentialSpace ((Circle × Circle) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(FrechetUrysohnSpace ((Circle × Circle) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((Circle × Circle) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((Circle × Circle) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) := ⟨fact77, fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact88, fact89, fact90, fact91⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises154 : Core.studyRow ((Circle × Circle) ⊕ (TopologyByExample.CoWeakPPointDeletion)) = (fun i ↦ (867 : Nat).testBit i.val) :=
  Core.mk_realises 867 (dec_true fact77) (dec_true fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_true fact82) (dec_true fact83) (dec_false fact84) (dec_true fact85) (dec_true fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow154 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (867 : Nat).testBit i.val) := by
  first
  | exact ⟨((Circle × Circle) ⊕ (TopologyByExample.CoWeakPPointDeletion)), inferInstance, realises154⟩
  | let smallEquiv := (equivShrink.{0} ((Circle × Circle) ⊕ (TopologyByExample.CoWeakPPointDeletion))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((Circle × Circle) ⊕ (TopologyByExample.CoWeakPPointDeletion)), inferInstance, ?_⟩
    exact Core.mk_realises 867 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact77)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact78)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact79)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact80)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact81)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact82)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact83)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact84)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact85)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact86)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact87)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact88)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact89)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact90)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact91))
-- 111000000111001: sum(plane, van-douwen-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness160 : (T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((ℝ × ℝ) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(TopologyByExample.KCSquare ((ℝ × ℝ) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(CountablyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (SequentialSpace ((ℝ × ℝ) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (FrechetUrysohnSpace ((ℝ × ℝ) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℝ × ℝ) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (TopologyByExample.CountablyTightSpace ((ℝ × ℝ) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) := ⟨fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact104, fact105, fact106⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises160 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) = (fun i ↦ (19975 : Nat).testBit i.val) :=
  Core.mk_realises 19975 (dec_true fact92) (dec_true fact93) (dec_true fact94) (dec_false fact95) (dec_false fact96) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_true fact101) (dec_true fact102) (dec_true fact103) (dec_false fact104) (dec_false fact105) (dec_true fact106)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow160 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (19975 : Nat).testBit i.val) := by
  first
  | exact ⟨((ℝ × ℝ) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)), inferInstance, realises160⟩
  | let smallEquiv := (equivShrink.{0} ((ℝ × ℝ) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((ℝ × ℝ) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)), inferInstance, ?_⟩
    exact Core.mk_realises 19975 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact92)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact93)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact94)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact95)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact96)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact97)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact98)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact99)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact100)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact101)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact102)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact103)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact104)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact105)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact106))
-- 111000100110001: sum(franklin-compact, sum(long-ray, van-douwen-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness164 : (T1Space ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(T2Space ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(CompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (CountablyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (SequentialSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) := ⟨fact108, fact110, fact112, fact114, fact116, fact118, fact120, fact121, fact123, fact125, fact127, fact128, fact129, fact130, fact132⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises164 : Core.studyRow ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) = (fun i ↦ (17991 : Nat).testBit i.val) :=
  Core.mk_realises 17991 (dec_true fact108) (dec_true fact110) (dec_true fact112) (dec_false fact114) (dec_false fact116) (dec_false fact118) (dec_true fact120) (dec_false fact121) (dec_false fact123) (dec_true fact125) (dec_true fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_true fact132)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow164 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17991 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))), inferInstance, realises164⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))), inferInstance, ?_⟩
    exact Core.mk_realises 17991 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact108)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact110)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact112)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact114)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact116)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact118)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact120)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact121)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact123)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact125)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact127)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact128)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact129)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact130)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact132))
-- 111000100111001: sum(long-ray, van-douwen-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness165 : (T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (CountablyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (SequentialSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (FrechetUrysohnSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) := ⟨fact107, fact109, fact111, fact113, fact115, fact117, fact119, fact133, fact122, fact124, fact126, fact134, fact135, fact136, fact131⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises165 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) = (fun i ↦ (20039 : Nat).testBit i.val) :=
  Core.mk_realises 20039 (dec_true fact107) (dec_true fact109) (dec_true fact111) (dec_false fact113) (dec_false fact115) (dec_false fact117) (dec_true fact119) (dec_false fact133) (dec_false fact122) (dec_true fact124) (dec_true fact126) (dec_true fact134) (dec_false fact135) (dec_false fact136) (dec_true fact131)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow165 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (20039 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)), inferInstance, realises165⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)), inferInstance, ?_⟩
    exact Core.mk_realises 20039 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact107)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact109)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact111)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact113)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact115)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact117)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact119)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact133)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact122)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact124)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact126)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact134)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact135)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact136)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact131))
-- 111001100100000: sum(torus, collapsed-spine)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness166 : (T1Space ((Circle × Circle) ⊕ (TopologyByExample.CollapsedSpine.Compactification))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((Circle × Circle) ⊕ (TopologyByExample.CollapsedSpine.Compactification))) ∧ (TopologyByExample.KCSpace ((Circle × Circle) ⊕ (TopologyByExample.CollapsedSpine.Compactification))) ∧ (¬(TopologyByExample.KCSquare ((Circle × Circle) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (CompactSpace ((Circle × Circle) ⊕ (TopologyByExample.CollapsedSpine.Compactification))) ∧ (CountablyCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.CollapsedSpine.Compactification))) ∧ (¬(TopologyByExample.AnticompactSpace ((Circle × Circle) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(LocallyCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (TopologyByExample.CollapsedSpine.Compactification))) ∧ (¬(SequentialSpace ((Circle × Circle) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(FrechetUrysohnSpace ((Circle × Circle) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((Circle × Circle) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((Circle × Circle) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) := ⟨fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact151⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises166 : Core.studyRow ((Circle × Circle) ⊕ (TopologyByExample.CollapsedSpine.Compactification)) = (fun i ↦ (615 : Nat).testBit i.val) :=
  Core.mk_realises 615 (dec_true fact137) (dec_true fact138) (dec_true fact139) (dec_false fact140) (dec_false fact141) (dec_true fact142) (dec_true fact143) (dec_false fact144) (dec_false fact145) (dec_true fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_false fact151)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow166 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (615 : Nat).testBit i.val) := by
  first
  | exact ⟨((Circle × Circle) ⊕ (TopologyByExample.CollapsedSpine.Compactification)), inferInstance, realises166⟩
  | let smallEquiv := (equivShrink.{0} ((Circle × Circle) ⊕ (TopologyByExample.CollapsedSpine.Compactification))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((Circle × Circle) ⊕ (TopologyByExample.CollapsedSpine.Compactification)), inferInstance, ?_⟩
    exact Core.mk_realises 615 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact137)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact138)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact139)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact140)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact141)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact142)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact143)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact144)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact145)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact146)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact147)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact148)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact149)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact150)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact151))
-- 111001100110001: sum(franklin-compact, van-douwen-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness169 : (T1Space ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(T2Space ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (CompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (CountablyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (SequentialSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) := ⟨fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises169 : Core.studyRow ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) = (fun i ↦ (18023 : Nat).testBit i.val) :=
  Core.mk_realises 18023 (dec_true fact152) (dec_true fact153) (dec_true fact154) (dec_false fact155) (dec_false fact156) (dec_true fact157) (dec_true fact158) (dec_false fact159) (dec_false fact160) (dec_true fact161) (dec_true fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_true fact166)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow169 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (18023 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)), inferInstance, realises169⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)), inferInstance, ?_⟩
    exact Core.mk_realises 18023 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact152)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact153)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact154)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact155)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact156)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact157)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact158)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact159)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact160)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact161)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact162)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact163)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact164)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact165)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact166))
-- 111001100111001: van-douwen-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness170 : (T1Space (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) ∧ (TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) ∧ (TopologyByExample.KCSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) ∧ (¬(TopologyByExample.KCSquare (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(T2Space (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (CompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) ∧ (CountablyCompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) ∧ (¬(TopologyByExample.AnticompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(LocallyCompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) ∧ (SequentialSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) ∧ (FrechetUrysohnSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) ∧ (¬(FirstCountableTopology (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) := ⟨Shared01.fact201, Shared01.fact202, Shared01.fact191, Shared01.fact200, Shared01.fact199, Shared01.fact193, fact6, fact169, fact12, Shared01.fact192, Shared01.fact195, Shared01.fact194, fact11, fact172, Shared01.fact196⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises170 : Core.studyRow (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) = (fun i ↦ (20071 : Nat).testBit i.val) :=
  Core.mk_realises 20071 (dec_true Shared01.fact201) (dec_true Shared01.fact202) (dec_true Shared01.fact191) (dec_false Shared01.fact200) (dec_false Shared01.fact199) (dec_true Shared01.fact193) (dec_true fact6) (dec_false fact169) (dec_false fact12) (dec_true Shared01.fact192) (dec_true Shared01.fact195) (dec_true Shared01.fact194) (dec_false fact11) (dec_false fact172) (dec_true Shared01.fact196)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow170 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (20071 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily), inferInstance, realises170⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily), inferInstance, ?_⟩
    exact Core.mk_realises 20071 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared01.fact201)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr Shared01.fact202)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr Shared01.fact191)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr Shared01.fact200)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr Shared01.fact199)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared01.fact193)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact169)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact12)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared01.fact192)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr Shared01.fact195)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr Shared01.fact194)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact11)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact172)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared01.fact196))
-- 111110100100000: sum(torus, novak-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness199 : (T1Space ((Circle × Circle) ⊕ (TopologyByExample.NovakSpace.Carrier))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((Circle × Circle) ⊕ (TopologyByExample.NovakSpace.Carrier))) ∧ (TopologyByExample.KCSpace ((Circle × Circle) ⊕ (TopologyByExample.NovakSpace.Carrier))) ∧ (TopologyByExample.KCSquare ((Circle × Circle) ⊕ (TopologyByExample.NovakSpace.Carrier))) ∧ (T2Space ((Circle × Circle) ⊕ (TopologyByExample.NovakSpace.Carrier))) ∧ (¬(CompactSpace ((Circle × Circle) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (CountablyCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.NovakSpace.Carrier))) ∧ (¬(TopologyByExample.AnticompactSpace ((Circle × Circle) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(LocallyCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (TopologyByExample.NovakSpace.Carrier))) ∧ (¬(SequentialSpace ((Circle × Circle) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(FrechetUrysohnSpace ((Circle × Circle) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((Circle × Circle) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((Circle × Circle) ⊕ (TopologyByExample.NovakSpace.Carrier)))) := ⟨fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises199 : Core.studyRow ((Circle × Circle) ⊕ (TopologyByExample.NovakSpace.Carrier)) = (fun i ↦ (607 : Nat).testBit i.val) :=
  Core.mk_realises 607 (dec_true fact173) (dec_true fact174) (dec_true fact175) (dec_true fact176) (dec_true fact177) (dec_false fact178) (dec_true fact179) (dec_false fact180) (dec_false fact181) (dec_true fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow199 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (607 : Nat).testBit i.val) := by
  first
  | exact ⟨((Circle × Circle) ⊕ (TopologyByExample.NovakSpace.Carrier)), inferInstance, realises199⟩
  | let smallEquiv := (equivShrink.{0} ((Circle × Circle) ⊕ (TopologyByExample.NovakSpace.Carrier))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((Circle × Circle) ⊕ (TopologyByExample.NovakSpace.Carrier)), inferInstance, ?_⟩
    exact Core.mk_realises 607 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact173)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact174)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact175)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact176)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr fact177)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact178)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact179)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact180)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact181)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact182)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact183)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact184)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact185)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact186)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact187))
-- 111110100100001: sum(torus, tight-novak)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness200 : (T1Space ((Circle × Circle) ⊕ (TopologyByExample.TightNovak.Space))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((Circle × Circle) ⊕ (TopologyByExample.TightNovak.Space))) ∧ (TopologyByExample.KCSpace ((Circle × Circle) ⊕ (TopologyByExample.TightNovak.Space))) ∧ (TopologyByExample.KCSquare ((Circle × Circle) ⊕ (TopologyByExample.TightNovak.Space))) ∧ (T2Space ((Circle × Circle) ⊕ (TopologyByExample.TightNovak.Space))) ∧ (¬(CompactSpace ((Circle × Circle) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (CountablyCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.TightNovak.Space))) ∧ (¬(TopologyByExample.AnticompactSpace ((Circle × Circle) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(LocallyCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (TopologyByExample.TightNovak.Space))) ∧ (¬(SequentialSpace ((Circle × Circle) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(FrechetUrysohnSpace ((Circle × Circle) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((Circle × Circle) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((Circle × Circle) ⊕ (TopologyByExample.TightNovak.Space))) := ⟨fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises200 : Core.studyRow ((Circle × Circle) ⊕ (TopologyByExample.TightNovak.Space)) = (fun i ↦ (16991 : Nat).testBit i.val) :=
  Core.mk_realises 16991 (dec_true fact188) (dec_true fact189) (dec_true fact190) (dec_true fact191) (dec_true fact192) (dec_false fact193) (dec_true fact194) (dec_false fact195) (dec_false fact196) (dec_true fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_true fact202)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow200 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16991 : Nat).testBit i.val) := by
  first
  | exact ⟨((Circle × Circle) ⊕ (TopologyByExample.TightNovak.Space)), inferInstance, realises200⟩
  | let smallEquiv := (equivShrink.{0} ((Circle × Circle) ⊕ (TopologyByExample.TightNovak.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((Circle × Circle) ⊕ (TopologyByExample.TightNovak.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 16991 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact188)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact189)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact190)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact191)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr fact192)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact193)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact194)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact195)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact196)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact197)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact198)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact199)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact200)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact201)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact202))
-- 111110101100010: sum(stone-cech-naturals, weak-p-point-deletion)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness206 : (T1Space ((Ultrafilter ℕ) ⊕ (TopologyByExample.WeakPPointDeletion))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((Ultrafilter ℕ) ⊕ (TopologyByExample.WeakPPointDeletion))) ∧ (TopologyByExample.KCSpace ((Ultrafilter ℕ) ⊕ (TopologyByExample.WeakPPointDeletion))) ∧ (TopologyByExample.KCSquare ((Ultrafilter ℕ) ⊕ (TopologyByExample.WeakPPointDeletion))) ∧ (T2Space ((Ultrafilter ℕ) ⊕ (TopologyByExample.WeakPPointDeletion))) ∧ (¬(CompactSpace ((Ultrafilter ℕ) ⊕ (TopologyByExample.WeakPPointDeletion)))) ∧ (CountablyCompactSpace ((Ultrafilter ℕ) ⊕ (TopologyByExample.WeakPPointDeletion))) ∧ (¬(TopologyByExample.AnticompactSpace ((Ultrafilter ℕ) ⊕ (TopologyByExample.WeakPPointDeletion)))) ∧ (LocallyCompactSpace ((Ultrafilter ℕ) ⊕ (TopologyByExample.WeakPPointDeletion))) ∧ (TopologyByExample.CoherentSpace ((Ultrafilter ℕ) ⊕ (TopologyByExample.WeakPPointDeletion))) ∧ (¬(SequentialSpace ((Ultrafilter ℕ) ⊕ (TopologyByExample.WeakPPointDeletion)))) ∧ (¬(FrechetUrysohnSpace ((Ultrafilter ℕ) ⊕ (TopologyByExample.WeakPPointDeletion)))) ∧ (¬(FirstCountableTopology ((Ultrafilter ℕ) ⊕ (TopologyByExample.WeakPPointDeletion)))) ∧ (TopologyByExample.SequentiallyDiscreteSpace ((Ultrafilter ℕ) ⊕ (TopologyByExample.WeakPPointDeletion))) ∧ (¬(TopologyByExample.CountablyTightSpace ((Ultrafilter ℕ) ⊕ (TopologyByExample.WeakPPointDeletion)))) := ⟨fact203, fact204, fact205, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises206 : Core.studyRow ((Ultrafilter ℕ) ⊕ (TopologyByExample.WeakPPointDeletion)) = (fun i ↦ (9055 : Nat).testBit i.val) :=
  Core.mk_realises 9055 (dec_true fact203) (dec_true fact204) (dec_true fact205) (dec_true fact207) (dec_true fact208) (dec_false fact209) (dec_true fact210) (dec_false fact211) (dec_true fact212) (dec_true fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_true fact217) (dec_false fact218)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow206 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (9055 : Nat).testBit i.val) := by
  first
  | exact ⟨((Ultrafilter ℕ) ⊕ (TopologyByExample.WeakPPointDeletion)), inferInstance, realises206⟩
  | let smallEquiv := (equivShrink.{0} ((Ultrafilter ℕ) ⊕ (TopologyByExample.WeakPPointDeletion))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((Ultrafilter ℕ) ⊕ (TopologyByExample.WeakPPointDeletion)), inferInstance, ?_⟩
    exact Core.mk_realises 9055 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact203)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact204)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact205)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact207)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr fact208)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact209)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact210)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact211)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact212)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact213)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact214)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact215)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact216)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr fact217)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact218))
end TopologyByExample.Slices.WeakSeparation.Witnesses
