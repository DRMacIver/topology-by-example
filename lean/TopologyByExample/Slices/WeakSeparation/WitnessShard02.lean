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
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteReals
import TopologyByExample.Spaces.DivisorMetacompactness
public import TopologyByExample.Spaces.DivisorTopology
public import TopologyByExample.Spaces.DoubleUltrafilter
public import TopologyByExample.Spaces.EitherOr
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.OpcRationals
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.ThomasPlank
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
import TopologyByExample.Theorems.FullNormalityTransfers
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
private noncomputable abbrev sp0 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)
private noncomputable abbrev sp1 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.OpenLongRay)
private noncomputable abbrev sp2 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FortTwoToC.Space)
private noncomputable abbrev sp3 := (TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleUltrafilter.Space)
private noncomputable abbrev sp4 := (WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)
private noncomputable abbrev sp5 := TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool
private noncomputable abbrev sp6 := (OnePoint ℚ) ⊕ (TopologyByExample.DeletedTychonoffPlank)
private noncomputable abbrev sp7 := (WithDiscreteTopology ℝ) ⊕ (Ultrafilter ℕ)
private theorem fact0 : Countable TopologyByExample.DivisorTopology := inferInstance
private theorem fact1 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.DivisorTopology) := TopologyByExample.DivisorTopology.not_countablyMetacompactSpace
private theorem fact2 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.DivisorTopology) :=
  propLogic3 _ _ fact1 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.DivisorTopology)))
private theorem fact3 : ¬(T1Space TopologyByExample.DivisorTopology) :=
  propLogic28 _ _ _ fact0 fact2 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.DivisorTopology)))
private theorem fact4 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.DivisorTopology) :=
  propLogic3 _ _ fact3 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.DivisorTopology)))
private theorem fact5 : ¬(TopologyByExample.KCSpace TopologyByExample.DivisorTopology) :=
  propLogic1 _ _ fact4 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.DivisorTopology)))
private theorem fact6 : ¬(TopologyByExample.KCSquare TopologyByExample.DivisorTopology) :=
  propLogic3 _ _ fact5 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.DivisorTopology)))
private theorem fact7 : SigmaCompactSpace TopologyByExample.DivisorTopology :=
  propLogic4 _ _ fact0 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.DivisorTopology)))
private theorem fact8 : ¬(T2Space TopologyByExample.DivisorTopology) :=
  propLogic38 _ _ _ fact7 fact2 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.DivisorTopology)))
private theorem fact9 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.DivisorTopology) := TopologyByExample.DivisorTopology.not_locallyRelativelyCompactSpace
private theorem fact10 : ¬(CompactSpace TopologyByExample.DivisorTopology) :=
  propLogic1 _ _ fact9 (fun _ ↦ «conditional_rule.compact-implies-locally-relatively-compact» (X := (TopologyByExample.DivisorTopology)))
private theorem fact11 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.DivisorTopology) :=
  propLogic3 _ _ fact1 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.DivisorTopology)))
private theorem fact12 : ¬(CountablyCompactSpace TopologyByExample.DivisorTopology) :=
  propLogic1 _ _ fact11 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.DivisorTopology)))
private theorem fact13 : TopologyByExample.AnticompactSpace TopologyByExample.DivisorTopology := TopologyByExample.DivisorTopology.anticompactSpace
private theorem fact14 : AlexandrovDiscrete TopologyByExample.DivisorTopology := inferInstance
private theorem fact15 : LocallyCompactSpace TopologyByExample.DivisorTopology :=
  propLogic4 _ _ fact14 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.DivisorTopology)))
private theorem fact16 : TopologyByExample.CoherentSpace TopologyByExample.DivisorTopology := TopologyByExample.DomainTheorySeedValues.divisorTopology_coherentSpace
private theorem fact17 : FirstCountableTopology TopologyByExample.DivisorTopology :=
  propLogic4 _ _ fact14 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.DivisorTopology)))
private theorem fact18 : FrechetUrysohnSpace TopologyByExample.DivisorTopology :=
  propLogic4 _ _ fact17 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.DivisorTopology)))
private theorem fact19 : SequentialSpace TopologyByExample.DivisorTopology :=
  propLogic4 _ _ fact18 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.DivisorTopology)))
private theorem fact20 : LocallyPathConnectedSpace TopologyByExample.DivisorTopology :=
  propLogic4 _ _ fact14 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.DivisorTopology)))
private theorem fact21 : ¬(TopologyByExample.FullyT4Space TopologyByExample.DivisorTopology) := TopologyByExample.DivisorTopology.not_fullyT4Space
private theorem fact22 : ¬(DiscreteTopology TopologyByExample.DivisorTopology) :=
  propLogic1 _ _ fact21 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.DivisorTopology)))
private theorem fact23 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DivisorTopology) :=
  propLogic7 _ _ _ fact20 fact22 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.DivisorTopology)))
private theorem fact24 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DivisorTopology) :=
  propLogic1 _ _ fact23 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.DivisorTopology)))
private theorem fact25 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.DivisorTopology :=
  propLogic4 _ _ fact0 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.DivisorTopology)))
private theorem fact26 : TopologyByExample.CountablyTightSpace TopologyByExample.DivisorTopology :=
  propLogic0 _ _ fact25 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.DivisorTopology)))
private theorem fact27 : ¬(T1Space (sp1)) :=
  propLogic26 _ _ _ Shared02.fact63 («conditional_rule.sum-t1» (X := (sp5)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact28 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp1)) :=
  propLogic26 _ _ _ Shared02.fact65 («conditional_rule.sum-unique-sequential-limits» (X := (sp5)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact29 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic26 _ _ _ Shared02.fact47 («conditional_rule.sum-kc-space» (X := (sp5)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact30 : ¬(TopologyByExample.KCSquare (sp1)) :=
  propLogic26 _ _ _ Shared02.fact51 («conditional_rule.sum-kc-square» (X := (sp5)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact31 : ¬(T2Space (sp1)) :=
  propLogic26 _ _ _ Shared02.fact64 («conditional_rule.sum-t2» (X := (sp5)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact32 : CompactSpace (sp1) :=
  propLogic25 _ _ _ Shared02.fact24 Shared03.fact63 («conditional_rule.sum-compact» (X := (sp5)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact33 : CountablyCompactSpace (sp1) :=
  propLogic25 _ _ _ Shared02.fact37 Shared03.fact73 («conditional_rule.sum-countably-compact» (X := (sp5)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact34 : ¬(TopologyByExample.AnticompactSpace (sp1)) :=
  propLogic26 _ _ _ Shared02.fact20 («conditional_rule.sum-anticompact» (X := (sp5)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact35 : LocallyCompactSpace (sp1) :=
  propLogic25 _ _ _ Shared02.fact55 Shared03.fact88 («conditional_rule.sum-locally-compact» (X := (sp5)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact36 : TopologyByExample.CoherentSpace (sp1) :=
  propLogic25 _ _ _ Shared02.fact21 Shared03.fact71 («conditional_rule.sum-coherent» (X := (sp5)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact37 : ¬(SequentialSpace (sp1)) :=
  propLogic24 _ _ _ Shared03.fact79 («conditional_rule.sum-sequential» (X := (sp5)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact38 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic24 _ _ _ Shared03.fact80 («conditional_rule.sum-frechet-urysohn» (X := (sp5)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact39 : ¬(FirstCountableTopology (sp1)) :=
  propLogic24 _ _ _ Shared03.fact78 («conditional_rule.sum-first-countable» (X := (sp5)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact40 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp1)) :=
  propLogic26 _ _ _ Shared02.fact62 («conditional_rule.sum-sequentially-discrete» (X := (sp5)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact41 : ¬(TopologyByExample.CountablyTightSpace (sp1)) :=
  propLogic24 _ _ _ Shared03.fact72 («conditional_rule.sum-countable-tightness» (X := (sp5)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact42 : ¬(T1Space (sp0)) :=
  propLogic26 _ _ _ Shared02.fact63 («conditional_rule.sum-t1» (X := (sp5)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact43 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp0)) :=
  propLogic26 _ _ _ Shared02.fact65 («conditional_rule.sum-unique-sequential-limits» (X := (sp5)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact44 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic26 _ _ _ Shared02.fact47 («conditional_rule.sum-kc-space» (X := (sp5)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact45 : ¬(TopologyByExample.KCSquare (sp0)) :=
  propLogic26 _ _ _ Shared02.fact51 («conditional_rule.sum-kc-square» (X := (sp5)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact46 : ¬(T2Space (sp0)) :=
  propLogic26 _ _ _ Shared02.fact64 («conditional_rule.sum-t2» (X := (sp5)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact47 : CompactSpace (sp0) :=
  propLogic25 _ _ _ Shared02.fact24 Shared03.fact176 («conditional_rule.sum-compact» (X := (sp5)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact48 : CountablyCompactSpace (sp0) :=
  propLogic25 _ _ _ Shared02.fact37 Shared03.fact181 («conditional_rule.sum-countably-compact» (X := (sp5)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact49 : ¬(TopologyByExample.AnticompactSpace (sp0)) :=
  propLogic26 _ _ _ Shared02.fact20 («conditional_rule.sum-anticompact» (X := (sp5)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact50 : LocallyCompactSpace (sp0) :=
  propLogic25 _ _ _ Shared02.fact55 Shared03.fact214 («conditional_rule.sum-locally-compact» (X := (sp5)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact51 : TopologyByExample.CoherentSpace (sp0) :=
  propLogic25 _ _ _ Shared02.fact21 Shared03.fact174 («conditional_rule.sum-coherent» (X := (sp5)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact52 : SequentialSpace (sp0) :=
  propLogic25 _ _ _ Shared02.fact57 Shared03.fact178 («conditional_rule.sum-sequential» (X := (sp5)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact53 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic24 _ _ _ Shared03.fact183 («conditional_rule.sum-frechet-urysohn» (X := (sp5)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact54 : ¬(FirstCountableTopology (sp0)) :=
  propLogic24 _ _ _ Shared03.fact184 («conditional_rule.sum-first-countable» (X := (sp5)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact55 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp0)) :=
  propLogic26 _ _ _ Shared02.fact62 («conditional_rule.sum-sequentially-discrete» (X := (sp5)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact56 : TopologyByExample.CountablyTightSpace (sp0) :=
  propLogic25 _ _ _ Shared02.fact34 Shared03.fact179 («conditional_rule.sum-countable-tightness» (X := (sp5)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact57 : ¬(T1Space (sp2)) :=
  propLogic26 _ _ _ Shared02.fact63 («conditional_rule.sum-t1» (X := (sp5)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact58 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp2)) :=
  propLogic26 _ _ _ Shared02.fact65 («conditional_rule.sum-unique-sequential-limits» (X := (sp5)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact59 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic26 _ _ _ Shared02.fact47 («conditional_rule.sum-kc-space» (X := (sp5)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact60 : ¬(TopologyByExample.KCSquare (sp2)) :=
  propLogic26 _ _ _ Shared02.fact51 («conditional_rule.sum-kc-square» (X := (sp5)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact61 : ¬(T2Space (sp2)) :=
  propLogic26 _ _ _ Shared02.fact64 («conditional_rule.sum-t2» (X := (sp5)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact62 : CompactSpace (sp2) :=
  propLogic25 _ _ _ Shared02.fact24 Shared03.fact43 («conditional_rule.sum-compact» (X := (sp5)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact63 : CountablyCompactSpace (sp2) :=
  propLogic25 _ _ _ Shared02.fact37 Shared03.fact55 («conditional_rule.sum-countably-compact» (X := (sp5)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact64 : ¬(TopologyByExample.AnticompactSpace (sp2)) :=
  propLogic26 _ _ _ Shared02.fact20 («conditional_rule.sum-anticompact» (X := (sp5)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact65 : LocallyCompactSpace (sp2) :=
  propLogic25 _ _ _ Shared02.fact55 Shared03.fact61 («conditional_rule.sum-locally-compact» (X := (sp5)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact66 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic25 _ _ _ Shared02.fact21 Shared03.fact51 («conditional_rule.sum-coherent» (X := (sp5)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact67 : SequentialSpace (sp2) :=
  propLogic25 _ _ _ Shared02.fact57 Shared03.fact53 («conditional_rule.sum-sequential» (X := (sp5)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact68 : FrechetUrysohnSpace (sp2) :=
  propLogic25 _ _ _ Shared02.fact41 Shared03.fact52 («conditional_rule.sum-frechet-urysohn» (X := (sp5)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact69 : ¬(FirstCountableTopology (sp2)) :=
  propLogic24 _ _ _ Shared03.fact58 («conditional_rule.sum-first-countable» (X := (sp5)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact70 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp2)) :=
  propLogic26 _ _ _ Shared02.fact62 («conditional_rule.sum-sequentially-discrete» (X := (sp5)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact71 : TopologyByExample.CountablyTightSpace (sp2) :=
  propLogic25 _ _ _ Shared02.fact34 Shared03.fact54 («conditional_rule.sum-countable-tightness» (X := (sp5)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact72 : DiscreteTopology (WithDiscreteTopology ℝ) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
private theorem fact73 : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact72 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (WithDiscreteTopology ℝ)))
private theorem fact74 : T2Space (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact73 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithDiscreteTopology ℝ)))
private theorem fact75 : T1Space (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact74 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (WithDiscreteTopology ℝ)))
private theorem fact76 : T1Space (sp4) :=
  propLogic25 _ _ _ fact75 Shared01.fact32 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact77 : TopologyByExample.KCSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact74 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (WithDiscreteTopology ℝ)))
private theorem fact78 : TopologyByExample.UniqueSequentialLimitsSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact77 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (WithDiscreteTopology ℝ)))
private theorem fact79 : TopologyByExample.UniqueSequentialLimitsSpace (sp4) :=
  propLogic25 _ _ _ fact78 Shared01.fact41 («conditional_rule.sum-unique-sequential-limits» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact80 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic24 _ _ _ Shared01.fact36 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact81 : ¬(TopologyByExample.KCSquare (sp4)) :=
  propLogic24 _ _ _ Shared01.fact37 («conditional_rule.sum-kc-square» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact82 : ¬(T2Space (sp4)) :=
  propLogic24 _ _ _ Shared01.fact40 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact83 : ¬(Finite (WithDiscreteTopology ℝ)) :=
  have h155 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h155
  have h156 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h155
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h156
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h155
    let h_infinite := h156
    exact (Infinite.not_finite))
private theorem fact84 : ¬(CompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic8 _ _ _ fact72 fact83 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (WithDiscreteTopology ℝ)))
private theorem fact85 : ¬(CompactSpace (sp4)) :=
  propLogic26 _ _ _ fact84 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact86 : TopologyByExample.FullyT4Space (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact72 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (WithDiscreteTopology ℝ)))
private theorem fact87 : ¬(CountablyCompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic42 _ _ _ fact86 fact84 (fun _ _ ↦ «conditional_rule.countably-compact-fully-t4-implies-compact» (X := (WithDiscreteTopology ℝ)))
private theorem fact88 : ¬(CountablyCompactSpace (sp4)) :=
  propLogic26 _ _ _ fact87 («conditional_rule.sum-countably-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact89 : ¬(TopologyByExample.AnticompactSpace (sp4)) :=
  propLogic24 _ _ _ Shared01.fact26 («conditional_rule.sum-anticompact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact90 : RegularSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact73 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (WithDiscreteTopology ℝ)))
private theorem fact91 : WeaklyLocallyCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact72 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (WithDiscreteTopology ℝ)))
private theorem fact92 : LocallyCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic12 _ _ _ fact90 fact91 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (WithDiscreteTopology ℝ)))
private theorem fact93 : LocallyCompactSpace (sp4) :=
  propLogic25 _ _ _ fact92 Shared01.fact38 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact94 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic24 _ _ _ Shared01.fact25 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact95 : ¬(SequentialSpace (sp4)) :=
  propLogic24 _ _ _ Shared01.fact34 («conditional_rule.sum-sequential» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact96 : ¬(FrechetUrysohnSpace (sp4)) :=
  propLogic24 _ _ _ Shared01.fact35 («conditional_rule.sum-frechet-urysohn» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact97 : ¬(FirstCountableTopology (sp4)) :=
  propLogic24 _ _ _ Shared01.fact33 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact98 : ExtremallyDisconnected (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact72 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (WithDiscreteTopology ℝ)))
private theorem fact99 : TopologyByExample.SequentiallyDiscreteSpace (WithDiscreteTopology ℝ) :=
  propLogic22 _ _ _ fact98 fact74 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (WithDiscreteTopology ℝ)))
private theorem fact100 : TopologyByExample.SequentiallyDiscreteSpace (sp4) :=
  propLogic25 _ _ _ fact99 Shared01.fact39 («conditional_rule.sum-sequentially-discrete» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact101 : ¬(TopologyByExample.CountablyTightSpace (sp4)) :=
  propLogic24 _ _ _ Shared01.fact30 («conditional_rule.sum-countable-tightness» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact102 : T1Space (sp3) :=
  propLogic25 _ _ _ Shared02.fact92 Shared01.fact32 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact103 : TopologyByExample.UniqueSequentialLimitsSpace (sp3) :=
  propLogic25 _ _ _ Shared02.fact109 Shared01.fact41 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact104 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic24 _ _ _ Shared01.fact36 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact105 : ¬(TopologyByExample.KCSquare (sp3)) :=
  propLogic24 _ _ _ Shared01.fact37 («conditional_rule.sum-kc-square» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact106 : ¬(T2Space (sp3)) :=
  propLogic24 _ _ _ Shared01.fact40 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact107 : ¬(CompactSpace (sp3)) :=
  propLogic26 _ _ _ Shared03.fact195 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact108 : CountablyCompactSpace (sp3) :=
  propLogic25 _ _ _ Shared03.fact203 Shared01.fact31 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact109 : ¬(TopologyByExample.AnticompactSpace (sp3)) :=
  propLogic24 _ _ _ Shared01.fact26 («conditional_rule.sum-anticompact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact110 : LocallyCompactSpace (sp3) :=
  propLogic25 _ _ _ Shared03.fact211 Shared01.fact38 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact111 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic24 _ _ _ Shared01.fact25 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact112 : ¬(SequentialSpace (sp3)) :=
  propLogic24 _ _ _ Shared01.fact34 («conditional_rule.sum-sequential» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact113 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic24 _ _ _ Shared01.fact35 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact114 : ¬(FirstCountableTopology (sp3)) :=
  propLogic24 _ _ _ Shared01.fact33 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact115 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp3)) :=
  propLogic26 _ _ _ Shared02.fact96 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact116 : ¬(TopologyByExample.CountablyTightSpace (sp3)) :=
  propLogic24 _ _ _ Shared01.fact30 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact117 : T1Space (sp6) :=
  propLogic31 _ _ _ Shared02.fact178 Shared02.fact2 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact118 : TopologyByExample.UniqueSequentialLimitsSpace (sp6) :=
  propLogic31 _ _ _ Shared02.fact179 Shared02.fact15 («conditional_rule.sum-unique-sequential-limits» (X := (OnePoint ℚ)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact119 : TopologyByExample.KCSpace (sp6) :=
  propLogic31 _ _ _ Shared02.fact171 Shared02.fact5 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact120 : ¬(TopologyByExample.KCSquare (sp6)) :=
  propLogic30 _ _ _ Shared02.fact174 («conditional_rule.sum-kc-square» (X := (OnePoint ℚ)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact121 : ¬(T2Space (sp6)) :=
  propLogic30 _ _ _ Shared02.fact173 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact122 : ¬(CompactSpace (sp6)) :=
  propLogic29 _ _ _ Shared02.fact9 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact123 : ¬(CountablyCompactSpace (sp6)) :=
  propLogic29 _ _ _ Shared02.fact8 («conditional_rule.sum-countably-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact124 : ¬(TopologyByExample.AnticompactSpace (sp6)) :=
  propLogic29 _ _ _ Shared02.fact4 («conditional_rule.sum-anticompact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact125 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic30 _ _ _ Shared02.fact176 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact126 : TopologyByExample.CoherentSpace (sp6) :=
  propLogic31 _ _ _ Shared02.fact167 Shared02.fact6 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact127 : ¬(SequentialSpace (sp6)) :=
  propLogic29 _ _ _ Shared02.fact11 («conditional_rule.sum-sequential» (X := (OnePoint ℚ)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact128 : ¬(FrechetUrysohnSpace (sp6)) :=
  propLogic29 _ _ _ Shared02.fact12 («conditional_rule.sum-frechet-urysohn» (X := (OnePoint ℚ)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact129 : ¬(FirstCountableTopology (sp6)) :=
  propLogic29 _ _ _ Shared02.fact14 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact130 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp6)) :=
  propLogic29 _ _ _ Shared02.fact3 («conditional_rule.sum-sequentially-discrete» (X := (OnePoint ℚ)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact131 : ¬(TopologyByExample.CountablyTightSpace (sp6)) :=
  propLogic29 _ _ _ Shared02.fact13 («conditional_rule.sum-countable-tightness» (X := (OnePoint ℚ)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact132 : T1Space (sp7) :=
  propLogic25 _ _ _ fact75 Shared00.fact88 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact133 : TopologyByExample.UniqueSequentialLimitsSpace (sp7) :=
  propLogic25 _ _ _ fact78 Shared00.fact98 («conditional_rule.sum-unique-sequential-limits» (X := (WithDiscreteTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact134 : TopologyByExample.KCSpace (sp7) :=
  propLogic25 _ _ _ fact77 Shared00.fact78 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact135 : TopologyByExample.KCSquare (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact74 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (WithDiscreteTopology ℝ)))
private theorem fact136 : TopologyByExample.KCSquare (sp7) :=
  propLogic25 _ _ _ fact135 Shared00.fact92 («conditional_rule.sum-kc-square» (X := (WithDiscreteTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact137 : T2Space (sp7) :=
  propLogic25 _ _ _ fact74 Shared00.fact77 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact138 : ¬(CompactSpace (sp7)) :=
  propLogic26 _ _ _ fact84 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact139 : ¬(CountablyCompactSpace (sp7)) :=
  propLogic26 _ _ _ fact87 («conditional_rule.sum-countably-compact» (X := (WithDiscreteTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact140 : ¬(TopologyByExample.AnticompactSpace (sp7)) :=
  propLogic24 _ _ _ Shared00.fact74 («conditional_rule.sum-anticompact» (X := (WithDiscreteTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact141 : LocallyCompactSpace (sp7) :=
  propLogic25 _ _ _ fact92 Shared00.fact95 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact142 : TopologyByExample.CoherentSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact77 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (WithDiscreteTopology ℝ)))
private theorem fact143 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic25 _ _ _ fact142 Shared00.fact79 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact144 : ¬(SequentialSpace (sp7)) :=
  propLogic24 _ _ _ Shared00.fact97 («conditional_rule.sum-sequential» (X := (WithDiscreteTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact145 : ¬(FrechetUrysohnSpace (sp7)) :=
  propLogic24 _ _ _ Shared00.fact91 («conditional_rule.sum-frechet-urysohn» (X := (WithDiscreteTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact146 : ¬(FirstCountableTopology (sp7)) :=
  propLogic24 _ _ _ Shared00.fact89 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact147 : TopologyByExample.SequentiallyDiscreteSpace (sp7) :=
  propLogic25 _ _ _ fact99 Shared00.fact90 («conditional_rule.sum-sequentially-discrete» (X := (WithDiscreteTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact148 : ¬(TopologyByExample.CountablyTightSpace (sp7)) :=
  propLogic24 _ _ _ Shared00.fact84 («conditional_rule.sum-countable-tightness» (X := (WithDiscreteTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact149 : TopologyByExample.PSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact72 (fun _ ↦ «conditional_rule.discrete-implies-p-space» (X := (WithDiscreteTopology ℝ)))
private theorem fact150 : TopologyByExample.AnticompactSpace (WithDiscreteTopology ℝ) :=
  propLogic12 _ _ _ fact149 fact75 (fun _ _ ↦ «conditional_rule.p-space-t1-implies-anticompact» (X := (WithDiscreteTopology ℝ)))
private theorem fact151 : FirstCountableTopology (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact73 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (WithDiscreteTopology ℝ)))
private theorem fact152 : FrechetUrysohnSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact151 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (WithDiscreteTopology ℝ)))
private theorem fact153 : SequentialSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact152 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (WithDiscreteTopology ℝ)))
private theorem fact154 : TopologyByExample.CountablyTightSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact153 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (WithDiscreteTopology ℝ)))
-- 000000011111101: divisor-topology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness20 : (¬(T1Space TopologyByExample.DivisorTopology)) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.DivisorTopology)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.DivisorTopology)) ∧ (¬(TopologyByExample.KCSquare TopologyByExample.DivisorTopology)) ∧ (¬(T2Space TopologyByExample.DivisorTopology)) ∧ (¬(CompactSpace TopologyByExample.DivisorTopology)) ∧ (¬(CountablyCompactSpace TopologyByExample.DivisorTopology)) ∧ (TopologyByExample.AnticompactSpace TopologyByExample.DivisorTopology) ∧ (LocallyCompactSpace TopologyByExample.DivisorTopology) ∧ (TopologyByExample.CoherentSpace TopologyByExample.DivisorTopology) ∧ (SequentialSpace TopologyByExample.DivisorTopology) ∧ (FrechetUrysohnSpace TopologyByExample.DivisorTopology) ∧ (FirstCountableTopology TopologyByExample.DivisorTopology) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DivisorTopology)) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.DivisorTopology) := ⟨fact3, fact4, fact5, fact6, fact8, fact10, fact12, fact13, fact15, fact16, fact19, fact18, fact17, fact24, fact26⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises20 : Core.studyRow (TopologyByExample.DivisorTopology) = (fun i ↦ (24448 : Nat).testBit i.val) :=
  Core.mk_realises 24448 (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact6) (dec_false fact8) (dec_false fact10) (dec_false fact12) (dec_true fact13) (dec_true fact15) (dec_true fact16) (dec_true fact19) (dec_true fact18) (dec_true fact17) (dec_false fact24) (dec_true fact26)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow20 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (24448 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.DivisorTopology), inferInstance, realises20⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.DivisorTopology)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.DivisorTopology), inferInstance, ?_⟩
    exact Core.mk_realises 24448 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact8)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact10)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact12)) (dec_true ((TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph).mpr fact13)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact15)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact16)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact19)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact18)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr fact17)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact24)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact26))
-- 000001101100000: sum(either-or, long-circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness53 : (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (CountablyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(SequentialSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) := ⟨fact27, fact28, fact29, fact30, fact31, fact32, fact33, fact34, fact35, fact36, fact37, fact38, fact39, fact40, fact41⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises53 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.OpenLongRay)) = (fun i ↦ (864 : Nat).testBit i.val) :=
  Core.mk_realises 864 (dec_false fact27) (dec_false fact28) (dec_false fact29) (dec_false fact30) (dec_false fact31) (dec_true fact32) (dec_true fact33) (dec_false fact34) (dec_true fact35) (dec_true fact36) (dec_false fact37) (dec_false fact38) (dec_false fact39) (dec_false fact40) (dec_false fact41)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow53 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (864 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.OpenLongRay)), inferInstance, realises53⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.OpenLongRay))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.OpenLongRay)), inferInstance, ?_⟩
    exact Core.mk_realises 864 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact27)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact28)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact29)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact30)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact31)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact32)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact33)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact34)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact35)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact36)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact37)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact38)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact39)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact40)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact41))
-- 000001101110001: sum(either-or, franklin-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness54 : (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (CountablyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (SequentialSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))) := ⟨fact42, fact43, fact44, fact45, fact46, fact47, fact48, fact49, fact50, fact51, fact52, fact53, fact54, fact55, fact56⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises54 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (18272 : Nat).testBit i.val) :=
  Core.mk_realises 18272 (dec_false fact42) (dec_false fact43) (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_true fact47) (dec_true fact48) (dec_false fact49) (dec_true fact50) (dec_true fact51) (dec_true fact52) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_true fact56)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow54 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (18272 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, realises54⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 18272 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact42)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact43)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact44)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact45)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact46)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact47)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact48)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact49)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact50)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact51)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact52)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact53)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact54)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact55)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact56))
-- 000001101111001: sum(either-or, fort-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness55 : (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (CountablyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (SequentialSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (FrechetUrysohnSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) := ⟨fact57, fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises55 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FortTwoToC.Space)) = (fun i ↦ (20320 : Nat).testBit i.val) :=
  Core.mk_realises 20320 (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_true fact62) (dec_true fact63) (dec_false fact64) (dec_true fact65) (dec_true fact66) (dec_true fact67) (dec_true fact68) (dec_false fact69) (dec_false fact70) (dec_true fact71)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow55 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (20320 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FortTwoToC.Space)), inferInstance, realises55⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FortTwoToC.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FortTwoToC.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 20320 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact57)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact58)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact59)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact60)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact61)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact62)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact63)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact64)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact65)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact66)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact67)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact68)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact69)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact70)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact71))
-- 000001101111101: either-or
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness56 : (¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(TopologyByExample.KCSquare (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (CountablyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (¬(TopologyByExample.AnticompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (SequentialSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (FrechetUrysohnSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) := ⟨Shared02.fact63, Shared02.fact65, Shared02.fact47, Shared02.fact51, Shared02.fact64, Shared02.fact24, Shared02.fact37, Shared02.fact20, Shared02.fact55, Shared02.fact21, Shared02.fact57, Shared02.fact41, Shared02.fact39, Shared02.fact62, Shared02.fact34⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises56 : Core.studyRow (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) = (fun i ↦ (24416 : Nat).testBit i.val) :=
  Core.mk_realises 24416 (dec_false Shared02.fact63) (dec_false Shared02.fact65) (dec_false Shared02.fact47) (dec_false Shared02.fact51) (dec_false Shared02.fact64) (dec_true Shared02.fact24) (dec_true Shared02.fact37) (dec_false Shared02.fact20) (dec_true Shared02.fact55) (dec_true Shared02.fact21) (dec_true Shared02.fact57) (dec_true Shared02.fact41) (dec_true Shared02.fact39) (dec_false Shared02.fact62) (dec_true Shared02.fact34)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow56 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (24416 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool), inferInstance, realises56⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool), inferInstance, ?_⟩
    exact Core.mk_realises 24416 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr Shared02.fact63)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact65)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact47)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr Shared02.fact51)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr Shared02.fact64)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared02.fact24)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared02.fact37)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact20)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr Shared02.fact55)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared02.fact21)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr Shared02.fact57)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr Shared02.fact41)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr Shared02.fact39)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact62)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared02.fact34))
-- 110000001000010: sum(discrete-reals, double-ultrafilter)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness113 : (T1Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.KCSquare ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(CountablyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.AnticompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (¬(TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(SequentialSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(FrechetUrysohnSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (TopologyByExample.SequentiallyDiscreteSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (¬(TopologyByExample.CountablyTightSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) := ⟨fact76, fact79, fact80, fact81, fact82, fact85, fact88, fact89, fact93, fact94, fact95, fact96, fact97, fact100, fact101⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises113 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)) = (fun i ↦ (8451 : Nat).testBit i.val) :=
  Core.mk_realises 8451 (dec_true fact76) (dec_true fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact85) (dec_false fact88) (dec_false fact89) (dec_true fact93) (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_false fact97) (dec_true fact100) (dec_false fact101)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow113 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (8451 : Nat).testBit i.val) := by
  first
  | exact ⟨((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)), inferInstance, realises113⟩
  | let smallEquiv := (equivShrink.{0} ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 8451 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact76)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact79)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact80)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact81)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact82)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact85)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact88)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact89)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact93)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact94)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact95)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact96)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact97)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr fact100)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact101))
-- 110000101000000: sum(long-ray, double-ultrafilter)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness116 : (T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (CountablyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) := ⟨fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises116 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleUltrafilter.Space)) = (fun i ↦ (323 : Nat).testBit i.val) :=
  Core.mk_realises 323 (dec_true fact102) (dec_true fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_true fact108) (dec_false fact109) (dec_true fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow116 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (323 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleUltrafilter.Space)), inferInstance, realises116⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleUltrafilter.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleUltrafilter.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 323 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact102)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact103)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact104)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact105)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact106)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact107)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact108)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact109)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact110)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact111)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact112)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact113)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact114)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact115)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact116))
-- 110001101000010: double-ultrafilter
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness120 : (T1Space TopologyByExample.DoubleUltrafilter.Space) ∧ (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.DoubleUltrafilter.Space) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.DoubleUltrafilter.Space)) ∧ (¬(TopologyByExample.KCSquare TopologyByExample.DoubleUltrafilter.Space)) ∧ (¬(T2Space TopologyByExample.DoubleUltrafilter.Space)) ∧ (CompactSpace TopologyByExample.DoubleUltrafilter.Space) ∧ (CountablyCompactSpace TopologyByExample.DoubleUltrafilter.Space) ∧ (¬(TopologyByExample.AnticompactSpace TopologyByExample.DoubleUltrafilter.Space)) ∧ (LocallyCompactSpace TopologyByExample.DoubleUltrafilter.Space) ∧ (¬(TopologyByExample.CoherentSpace TopologyByExample.DoubleUltrafilter.Space)) ∧ (¬(SequentialSpace TopologyByExample.DoubleUltrafilter.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.DoubleUltrafilter.Space)) ∧ (¬(FirstCountableTopology TopologyByExample.DoubleUltrafilter.Space)) ∧ (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DoubleUltrafilter.Space) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.DoubleUltrafilter.Space)) := ⟨Shared01.fact32, Shared01.fact41, Shared01.fact36, Shared01.fact37, Shared01.fact40, Shared01.fact29, Shared01.fact31, Shared01.fact26, Shared01.fact38, Shared01.fact25, Shared01.fact34, Shared01.fact35, Shared01.fact33, Shared01.fact39, Shared01.fact30⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises120 : Core.studyRow (TopologyByExample.DoubleUltrafilter.Space) = (fun i ↦ (8547 : Nat).testBit i.val) :=
  Core.mk_realises 8547 (dec_true Shared01.fact32) (dec_true Shared01.fact41) (dec_false Shared01.fact36) (dec_false Shared01.fact37) (dec_false Shared01.fact40) (dec_true Shared01.fact29) (dec_true Shared01.fact31) (dec_false Shared01.fact26) (dec_true Shared01.fact38) (dec_false Shared01.fact25) (dec_false Shared01.fact34) (dec_false Shared01.fact35) (dec_false Shared01.fact33) (dec_true Shared01.fact39) (dec_false Shared01.fact30)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow120 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (8547 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.DoubleUltrafilter.Space), inferInstance, realises120⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.DoubleUltrafilter.Space)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.DoubleUltrafilter.Space), inferInstance, ?_⟩
    exact Core.mk_realises 8547 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared01.fact32)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr Shared01.fact41)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact36)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr Shared01.fact37)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr Shared01.fact40)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared01.fact29)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared01.fact31)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact26)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr Shared01.fact38)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact25)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact34)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact35)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr Shared01.fact33)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr Shared01.fact39)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact30))
-- 111000000100000: sum(opc-rationals, deleted-tychonoff-plank)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness121 : (T1Space ((OnePoint ℚ) ⊕ (TopologyByExample.DeletedTychonoffPlank))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((OnePoint ℚ) ⊕ (TopologyByExample.DeletedTychonoffPlank))) ∧ (TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (TopologyByExample.DeletedTychonoffPlank))) ∧ (¬(TopologyByExample.KCSquare ((OnePoint ℚ) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) ∧ (¬(CompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) ∧ (¬(CountablyCompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) ∧ (¬(TopologyByExample.AnticompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (TopologyByExample.DeletedTychonoffPlank))) ∧ (¬(SequentialSpace ((OnePoint ℚ) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) ∧ (¬(FrechetUrysohnSpace ((OnePoint ℚ) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((OnePoint ℚ) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((OnePoint ℚ) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) := ⟨fact117, fact118, fact119, fact120, fact121, fact122, fact123, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact131⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises121 : Core.studyRow ((OnePoint ℚ) ⊕ (TopologyByExample.DeletedTychonoffPlank)) = (fun i ↦ (519 : Nat).testBit i.val) :=
  Core.mk_realises 519 (dec_true fact117) (dec_true fact118) (dec_true fact119) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_true fact126) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow121 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (519 : Nat).testBit i.val) := by
  first
  | exact ⟨((OnePoint ℚ) ⊕ (TopologyByExample.DeletedTychonoffPlank)), inferInstance, realises121⟩
  | let smallEquiv := (equivShrink.{0} ((OnePoint ℚ) ⊕ (TopologyByExample.DeletedTychonoffPlank))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((OnePoint ℚ) ⊕ (TopologyByExample.DeletedTychonoffPlank)), inferInstance, ?_⟩
    exact Core.mk_realises 519 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact117)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact118)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact119)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact120)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact121)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact122)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact123)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact124)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact125)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact126)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact127)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact128)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact129)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact130)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact131))
-- 111110001100010: sum(discrete-reals, stone-cech-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness143 : (T1Space ((WithDiscreteTopology ℝ) ⊕ (Ultrafilter ℕ))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((WithDiscreteTopology ℝ) ⊕ (Ultrafilter ℕ))) ∧ (TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (Ultrafilter ℕ))) ∧ (TopologyByExample.KCSquare ((WithDiscreteTopology ℝ) ⊕ (Ultrafilter ℕ))) ∧ (T2Space ((WithDiscreteTopology ℝ) ⊕ (Ultrafilter ℕ))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (Ultrafilter ℕ)))) ∧ (¬(CountablyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.AnticompactSpace ((WithDiscreteTopology ℝ) ⊕ (Ultrafilter ℕ)))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (Ultrafilter ℕ))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (Ultrafilter ℕ))) ∧ (¬(SequentialSpace ((WithDiscreteTopology ℝ) ⊕ (Ultrafilter ℕ)))) ∧ (¬(FrechetUrysohnSpace ((WithDiscreteTopology ℝ) ⊕ (Ultrafilter ℕ)))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (Ultrafilter ℕ)))) ∧ (TopologyByExample.SequentiallyDiscreteSpace ((WithDiscreteTopology ℝ) ⊕ (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.CountablyTightSpace ((WithDiscreteTopology ℝ) ⊕ (Ultrafilter ℕ)))) := ⟨fact132, fact133, fact134, fact136, fact137, fact138, fact139, fact140, fact141, fact143, fact144, fact145, fact146, fact147, fact148⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises143 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ (Ultrafilter ℕ)) = (fun i ↦ (8991 : Nat).testBit i.val) :=
  Core.mk_realises 8991 (dec_true fact132) (dec_true fact133) (dec_true fact134) (dec_true fact136) (dec_true fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_true fact141) (dec_true fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_true fact147) (dec_false fact148)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow143 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (8991 : Nat).testBit i.val) := by
  first
  | exact ⟨((WithDiscreteTopology ℝ) ⊕ (Ultrafilter ℕ)), inferInstance, realises143⟩
  | let smallEquiv := (equivShrink.{0} ((WithDiscreteTopology ℝ) ⊕ (Ultrafilter ℕ))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((WithDiscreteTopology ℝ) ⊕ (Ultrafilter ℕ)), inferInstance, ?_⟩
    exact Core.mk_realises 8991 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact132)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact133)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact134)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact136)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr fact137)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact138)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact139)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact140)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact141)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact143)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact144)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact145)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact146)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr fact147)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact148))
-- 111110011111111: discrete-reals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness149 : (T1Space (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.UniqueSequentialLimitsSpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.KCSpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.KCSquare (WithDiscreteTopology ℝ)) ∧ (T2Space (WithDiscreteTopology ℝ)) ∧ (¬(CompactSpace (WithDiscreteTopology ℝ))) ∧ (¬(CountablyCompactSpace (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.AnticompactSpace (WithDiscreteTopology ℝ)) ∧ (LocallyCompactSpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.CoherentSpace (WithDiscreteTopology ℝ)) ∧ (SequentialSpace (WithDiscreteTopology ℝ)) ∧ (FrechetUrysohnSpace (WithDiscreteTopology ℝ)) ∧ (FirstCountableTopology (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.SequentiallyDiscreteSpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.CountablyTightSpace (WithDiscreteTopology ℝ)) := ⟨fact75, fact78, fact77, fact135, fact74, fact84, fact87, fact150, fact92, fact142, fact153, fact152, fact151, fact99, fact154⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises149 : Core.studyRow (WithDiscreteTopology ℝ) = (fun i ↦ (32671 : Nat).testBit i.val) :=
  Core.mk_realises 32671 (dec_true fact75) (dec_true fact78) (dec_true fact77) (dec_true fact135) (dec_true fact74) (dec_false fact84) (dec_false fact87) (dec_true fact150) (dec_true fact92) (dec_true fact142) (dec_true fact153) (dec_true fact152) (dec_true fact151) (dec_true fact99) (dec_true fact154)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow149 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (32671 : Nat).testBit i.val) := by
  first
  | exact ⟨(WithDiscreteTopology ℝ), inferInstance, realises149⟩
  | let smallEquiv := (equivShrink.{0} (WithDiscreteTopology ℝ)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (WithDiscreteTopology ℝ), inferInstance, ?_⟩
    exact Core.mk_realises 32671 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact75)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact78)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact77)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact135)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr fact74)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact84)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact87)) (dec_true ((TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph).mpr fact150)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact92)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact142)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact153)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact152)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr fact151)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr fact99)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact154))
end TopologyByExample.Slices.WeakSeparation.Witnesses
