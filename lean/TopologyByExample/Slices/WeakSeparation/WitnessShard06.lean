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
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.DoubleUltrafilter
public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LexicographicIntegerOmegaOne
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MultiFan
public import TopologyByExample.Spaces.NoetherianMAD
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakNotNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.NovakSpace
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
import TopologyByExample.Theorems.DomainTheoryMainClosures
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
public import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LowerSetTopology
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.Morita.Balogh.Basic
import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
import TopologyByExample.Theorems.Morita.Balogh.Setup
import TopologyByExample.Theorems.Morita.BingH
import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
import TopologyByExample.Theorems.Morita.MichaelType
import TopologyByExample.Theorems.MultipleOriginArcs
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
private noncomputable abbrev sp0 := (TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))
private noncomputable abbrev sp1 := (TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)
private noncomputable abbrev sp2 := (TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)
private noncomputable abbrev sp3 := (OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool)
private noncomputable abbrev sp4 := (TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)
private noncomputable abbrev sp5 := (TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.LineWithOrigins Bool)
private noncomputable abbrev sp6 := (OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp7 := TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)
private noncomputable abbrev sp8 := (TopologyByExample.MultiFan) ⊕ (TopologyByExample.LeftRay)
private noncomputable abbrev sp9 := OnePoint TopologyByExample.OpenLongRay
private noncomputable abbrev sp10 := TopologyByExample.LineWithOrigins Bool
private theorem fact0 : ¬(TopologyByExample.TDSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_tdSpace
private theorem fact1 : ¬(T1Space TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic5 _ _ fact0 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact2 : ¬(T1Space (sp2)) :=
  propLogic44 _ _ _ fact1 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact3 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic5 _ _ fact1 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact4 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp2)) :=
  propLogic44 _ _ _ fact3 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact5 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic53 _ _ _ Shared00.fact11 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact6 : ¬(TopologyByExample.KCSquare (sp2)) :=
  propLogic53 _ _ _ Shared00.fact12 («conditional_rule.sum-kc-square» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact7 : ¬(T2Space (sp2)) :=
  propLogic53 _ _ _ Shared00.fact15 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact8 : ¬(CompactSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_compactSpace
private theorem fact9 : ¬(CompactSpace (sp2)) :=
  propLogic44 _ _ _ fact8 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact10 : ¬(∀ s : Set TopologyByExample.JohnstoneDcpoSpace, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.johnstoneDcpoSpace_not_limitPointCompact
private theorem fact11 : ¬(CountablyCompactSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic0 _ _ fact10 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact12 : ¬(CountablyCompactSpace (sp2)) :=
  propLogic44 _ _ _ fact11 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact13 : ¬(TopologyByExample.AnticompactSpace (sp2)) :=
  propLogic53 _ _ _ Shared00.fact1 («conditional_rule.sum-anticompact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact14 : ¬(WeaklyLocallyCompactSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.johnstoneDcpoSpace_not_weaklyLocallyCompactSpace
private theorem fact15 : ¬(LocallyCompactSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic0 _ _ fact14 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact16 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic44 _ _ _ fact15 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact17 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic53 _ _ _ Shared00.fact0 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact18 : ¬(SequentialSpace (sp2)) :=
  propLogic53 _ _ _ Shared00.fact9 («conditional_rule.sum-sequential» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact19 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic53 _ _ _ Shared00.fact10 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact20 : ¬(FirstCountableTopology (sp2)) :=
  propLogic53 _ _ _ Shared00.fact8 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact21 : Countable TopologyByExample.JohnstoneDcpoSpace := inferInstance
private theorem fact22 : TopologyByExample.ScottTopologySpace TopologyByExample.JohnstoneDcpoSpace := inferInstance
private theorem fact23 : SequentialSpace TopologyByExample.JohnstoneDcpoSpace :=
  propLogic35 _ _ _ fact21 fact22 (fun _ _ ↦ «conditional_rule.countable-scott-implies-sequential» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact24 : ¬(DiscreteTopology TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic0 _ _ fact14 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact25 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic55 _ _ _ fact23 fact24 (fun _ _ ↦ «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact26 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp2)) :=
  propLogic44 _ _ _ fact25 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact27 : ¬(TopologyByExample.CountablyTightSpace (sp2)) :=
  propLogic53 _ _ _ Shared00.fact5 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact28 : ¬(TopologyByExample.DSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_dSpace
private theorem fact29 : ¬(T1Space TopologyByExample.HofmannLawsonSpace) :=
  propLogic5 _ _ fact28 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact30 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic5 _ _ fact29 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact31 : T0Space TopologyByExample.HofmannLawsonSpace := TopologyByExample.HofmannLawsonSpace.instT0Space
private theorem fact32 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic55 _ _ _ fact31 fact28 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact33 : ¬(TopologyByExample.KCSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic0 _ _ fact32 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact34 : ¬(TopologyByExample.KCSquare TopologyByExample.HofmannLawsonSpace) :=
  propLogic5 _ _ fact33 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact35 : ¬(T2Space TopologyByExample.HofmannLawsonSpace) :=
  propLogic5 _ _ fact29 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact36 : ¬(CompactSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_compactSpace
private theorem fact37 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.hofmannLawsonSpace_not_countablyMetacompactSpace
private theorem fact38 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic5 _ _ fact37 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact39 : ¬(CountablyCompactSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic0 _ _ fact38 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact40 : SecondCountableTopology TopologyByExample.HofmannLawsonSpace := TopologyByExample.HofmannLawsonSpace.instSecondCountableTopology
private theorem fact41 : FirstCountableTopology TopologyByExample.HofmannLawsonSpace :=
  propLogic6 _ _ fact40 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact42 : FrechetUrysohnSpace TopologyByExample.HofmannLawsonSpace :=
  propLogic3 _ _ fact41 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact43 : SequentialSpace TopologyByExample.HofmannLawsonSpace :=
  propLogic3 _ _ fact42 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact44 : ¬(LocallyCompactSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_locallyCompactSpace
private theorem fact45 : ¬(AlexandrovDiscrete TopologyByExample.HofmannLawsonSpace) :=
  propLogic0 _ _ fact44 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact46 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.HofmannLawsonSpace :=
  propLogic68 _ _ _ fact43 fact45 (fun _ h2 ↦ «conditional_rule.sequential-no-injective-convergent-sequence-implies-alexandrov» (X := (TopologyByExample.HofmannLawsonSpace)) (h2 := h2))
private theorem fact47 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic9 _ _ fact46 (fun _ ↦ «conditional_rule.anticompact-implies-no-injective-convergent-sequence» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact48 : TopologyByExample.CoherentSpace TopologyByExample.HofmannLawsonSpace := TopologyByExample.HofmannLawsonSpace.instCoherentSpace
private theorem fact49 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic5 _ _ fact29 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact50 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic0 _ _ fact49 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact51 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.HofmannLawsonSpace :=
  propLogic6 _ _ fact40 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact52 : TopologyByExample.CountablyTightSpace TopologyByExample.HofmannLawsonSpace :=
  propLogic6 _ _ fact51 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact53 : ¬(T1Space TopologyByExample.LeftRay) := TopologyByExample.LeftRay.not_t1Space
private theorem fact54 : ¬(T1Space (sp8)) :=
  propLogic53 _ _ _ fact53 («conditional_rule.sum-t1» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.LeftRay)))
private theorem fact55 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.LeftRay) :=
  propLogic5 _ _ fact53 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.LeftRay)))
private theorem fact56 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp8)) :=
  propLogic53 _ _ _ fact55 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.LeftRay)))
private theorem fact57 : ¬(TopologyByExample.KCSpace TopologyByExample.LeftRay) :=
  propLogic0 _ _ fact55 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.LeftRay)))
private theorem fact58 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic53 _ _ _ fact57 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.LeftRay)))
private theorem fact59 : ¬(TopologyByExample.KCSquare TopologyByExample.LeftRay) :=
  propLogic5 _ _ fact57 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.LeftRay)))
private theorem fact60 : ¬(TopologyByExample.KCSquare (sp8)) :=
  propLogic53 _ _ _ fact59 («conditional_rule.sum-kc-square» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.LeftRay)))
private theorem fact61 : ¬(T2Space TopologyByExample.LeftRay) :=
  propLogic5 _ _ fact53 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LeftRay)))
private theorem fact62 : ¬(T2Space (sp8)) :=
  propLogic53 _ _ _ fact61 («conditional_rule.sum-t2» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.LeftRay)))
private theorem fact63 : ¬(LindelofSpace TopologyByExample.LeftRay) := TopologyByExample.LeftRay.not_lindelofSpace
private theorem fact64 : ¬(SigmaCompactSpace TopologyByExample.LeftRay) :=
  propLogic5 _ _ fact63 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LeftRay)))
private theorem fact65 : ¬(CompactSpace TopologyByExample.LeftRay) :=
  propLogic0 _ _ fact64 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LeftRay)))
private theorem fact66 : ¬(CompactSpace (sp8)) :=
  propLogic53 _ _ _ fact65 («conditional_rule.sum-compact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.LeftRay)))
private theorem fact67 : SeqCompactSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instSeqCompactSpace
private theorem fact68 : CountablyCompactSpace TopologyByExample.LeftRay :=
  propLogic6 _ _ fact67 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LeftRay)))
private theorem fact69 : CountablyCompactSpace (sp8) :=
  propLogic42 _ _ _ Shared00.fact59 fact68 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.LeftRay)))
private theorem fact70 : ¬(SecondCountableTopology TopologyByExample.LeftRay) :=
  propLogic5 _ _ fact63 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.LeftRay)))
private theorem fact71 : ¬(Finite TopologyByExample.LeftRay) :=
  propLogic0 _ _ fact70 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.LeftRay)))
private theorem fact72 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.LeftRay) :=
  propLogic38 _ _ _ fact67 fact71 (fun _ _ ↦ «conditional_rule.anticompact-sequentially-compact-implies-finite» (X := (TopologyByExample.LeftRay)))
private theorem fact73 : ¬(TopologyByExample.AnticompactSpace (sp8)) :=
  propLogic53 _ _ _ fact72 («conditional_rule.sum-anticompact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.LeftRay)))
private theorem fact74 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic44 _ _ _ Shared00.fact66 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.LeftRay)))
private theorem fact75 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic44 _ _ _ Shared00.fact53 («conditional_rule.sum-coherent» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.LeftRay)))
private theorem fact76 : FirstCountableTopology TopologyByExample.LeftRay := TopologyByExample.LeftRay.instFirstCountableTopology
private theorem fact77 : FrechetUrysohnSpace TopologyByExample.LeftRay :=
  propLogic3 _ _ fact76 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.LeftRay)))
private theorem fact78 : SequentialSpace TopologyByExample.LeftRay :=
  propLogic3 _ _ fact77 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.LeftRay)))
private theorem fact79 : SequentialSpace (sp8) :=
  propLogic42 _ _ _ Shared00.fact67 fact78 («conditional_rule.sum-sequential» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.LeftRay)))
private theorem fact80 : FrechetUrysohnSpace (sp8) :=
  propLogic42 _ _ _ Shared00.fact63 fact77 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.LeftRay)))
private theorem fact81 : FirstCountableTopology (sp8) :=
  propLogic42 _ _ _ Shared00.fact62 fact76 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.LeftRay)))
private theorem fact82 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LeftRay) :=
  propLogic5 _ _ fact53 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.LeftRay)))
private theorem fact83 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LeftRay) :=
  propLogic0 _ _ fact82 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.LeftRay)))
private theorem fact84 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp8)) :=
  propLogic53 _ _ _ fact83 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.LeftRay)))
private theorem fact85 : TopologyByExample.CountablyTightSpace TopologyByExample.LeftRay :=
  propLogic6 _ _ fact78 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.LeftRay)))
private theorem fact86 : TopologyByExample.CountablyTightSpace (sp8) :=
  propLogic42 _ _ _ Shared00.fact58 fact85 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.LeftRay)))
private theorem fact87 : T1Space (sp10) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.t1Space))
private theorem fact88 : T1Space (sp5) :=
  propLogic42 _ _ _ Shared00.fact93 fact87 («conditional_rule.sum-t1» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (sp10)))
private theorem fact89 : FirstCountableTopology (sp10) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.firstCountableTopology))
private theorem fact90 : TopologyByExample.PathPreconnectedSpace (sp10) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.pathPreconnectedSpace))
private theorem fact91 : ¬(TopologyByExample.ArcConnectedSpace (sp10)) :=
  have h150 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h150
  (by
    let I := Bool
    let h_nontrivial := h150
    exact (TopologyByExample.not_arcConnectedSpace_lineWithOrigins))
private theorem fact92 : ¬(T2Space (sp10)) :=
  propLogic7 _ _ _ fact90 fact91 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp10)))
private theorem fact93 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp10)) :=
  propLogic21 _ _ _ fact89 fact92 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (sp10)))
private theorem fact94 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp5)) :=
  propLogic53 _ _ _ fact93 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (sp10)))
private theorem fact95 : ¬(TopologyByExample.CoherentSpace (sp10)) := TopologyByExample.DomainTheorySeedValues.lineTwoOrigins_not_coherentSpace
private theorem fact96 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic5 _ _ fact95 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp10)))
private theorem fact97 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic53 _ _ _ fact96 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (sp10)))
private theorem fact98 : ¬(TopologyByExample.KCSquare (sp10)) :=
  propLogic5 _ _ fact96 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (sp10)))
private theorem fact99 : ¬(TopologyByExample.KCSquare (sp5)) :=
  propLogic53 _ _ _ fact98 («conditional_rule.sum-kc-square» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (sp10)))
private theorem fact100 : ¬(T2Space (sp5)) :=
  propLogic53 _ _ _ fact92 («conditional_rule.sum-t2» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (sp10)))
private theorem fact101 : ¬(TopologyByExample.PseudocompactSpace (sp10)) :=
  have h168 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h168
  have h169 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h168
    exact (inferInstance))
  let : Nonempty Bool := h169
  (by
    let I := Bool
    let h_nontrivial := h168
    let h_nonempty := h169
    exact (TopologyByExample.LineWithOrigins.not_pseudocompactSpace))
private theorem fact102 : ¬(CountablyCompactSpace (sp10)) :=
  propLogic0 _ _ fact101 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (sp10)))
private theorem fact103 : ¬(CompactSpace (sp10)) :=
  propLogic0 _ _ fact102 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (sp10)))
private theorem fact104 : ¬(CompactSpace (sp5)) :=
  propLogic53 _ _ _ fact103 («conditional_rule.sum-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (sp10)))
private theorem fact105 : ¬(CountablyCompactSpace (sp5)) :=
  propLogic53 _ _ _ fact102 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (sp10)))
private theorem fact106 : ¬(TopologyByExample.AnticompactSpace (sp10)) :=
  propLogic0 _ _ fact95 (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (sp10)))
private theorem fact107 : ¬(TopologyByExample.AnticompactSpace (sp5)) :=
  propLogic53 _ _ _ fact106 («conditional_rule.sum-anticompact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (sp10)))
private theorem fact108 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic44 _ _ _ Shared00.fact91 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (sp10)))
private theorem fact109 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic53 _ _ _ fact95 («conditional_rule.sum-coherent» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (sp10)))
private theorem fact110 : ¬(SequentialSpace (sp5)) :=
  propLogic44 _ _ _ Shared00.fact86 («conditional_rule.sum-sequential» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (sp10)))
private theorem fact111 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic44 _ _ _ Shared00.fact87 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (sp10)))
private theorem fact112 : ¬(FirstCountableTopology (sp5)) :=
  propLogic44 _ _ _ Shared00.fact85 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (sp10)))
private theorem fact113 : ¬(Subsingleton (sp10)) :=
  propLogic5 _ _ fact91 (fun _ ↦ «conditional_rule.subsingleton-implies-arc-connected» (X := (sp10)))
private theorem fact114 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp10)) :=
  propLogic46 _ _ _ fact90 fact113 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (sp10)))
private theorem fact115 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp10)) :=
  propLogic0 _ _ fact114 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (sp10)))
private theorem fact116 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp5)) :=
  propLogic53 _ _ _ fact115 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (sp10)))
private theorem fact117 : ¬(TopologyByExample.CountablyTightSpace (sp5)) :=
  propLogic44 _ _ _ Shared00.fact81 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (sp10)))
private theorem fact118 : T1Space (sp3) :=
  propLogic66 _ _ _ Shared00.fact51 fact87 («conditional_rule.sum-t1» (X := (sp9)) (Y := (sp10)))
private theorem fact119 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp3)) :=
  propLogic64 _ _ _ fact93 («conditional_rule.sum-unique-sequential-limits» (X := (sp9)) (Y := (sp10)))
private theorem fact120 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic64 _ _ _ fact96 («conditional_rule.sum-kc-space» (X := (sp9)) (Y := (sp10)))
private theorem fact121 : ¬(TopologyByExample.KCSquare (sp3)) :=
  propLogic64 _ _ _ fact98 («conditional_rule.sum-kc-square» (X := (sp9)) (Y := (sp10)))
private theorem fact122 : ¬(T2Space (sp3)) :=
  propLogic64 _ _ _ fact92 («conditional_rule.sum-t2» (X := (sp9)) (Y := (sp10)))
private theorem fact123 : ¬(CompactSpace (sp3)) :=
  propLogic64 _ _ _ fact103 («conditional_rule.sum-compact» (X := (sp9)) (Y := (sp10)))
private theorem fact124 : ¬(CountablyCompactSpace (sp3)) :=
  propLogic64 _ _ _ fact102 («conditional_rule.sum-countably-compact» (X := (sp9)) (Y := (sp10)))
private theorem fact125 : ¬(TopologyByExample.AnticompactSpace (sp3)) :=
  propLogic64 _ _ _ fact106 («conditional_rule.sum-anticompact» (X := (sp9)) (Y := (sp10)))
private theorem fact126 : LocallyCompactSpace (sp10) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.locallyCompactSpace))
private theorem fact127 : LocallyCompactSpace (sp3) :=
  propLogic66 _ _ _ Shared00.fact45 fact126 («conditional_rule.sum-locally-compact» (X := (sp9)) (Y := (sp10)))
private theorem fact128 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic64 _ _ _ fact95 («conditional_rule.sum-coherent» (X := (sp9)) (Y := (sp10)))
private theorem fact129 : ¬(SequentialSpace (sp3)) :=
  propLogic65 _ _ _ Shared00.fact42 («conditional_rule.sum-sequential» (X := (sp9)) (Y := (sp10)))
private theorem fact130 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic65 _ _ _ Shared00.fact43 («conditional_rule.sum-frechet-urysohn» (X := (sp9)) (Y := (sp10)))
private theorem fact131 : ¬(FirstCountableTopology (sp3)) :=
  propLogic65 _ _ _ Shared00.fact41 («conditional_rule.sum-first-countable» (X := (sp9)) (Y := (sp10)))
private theorem fact132 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp3)) :=
  propLogic64 _ _ _ fact115 («conditional_rule.sum-sequentially-discrete» (X := (sp9)) (Y := (sp10)))
private theorem fact133 : ¬(TopologyByExample.CountablyTightSpace (sp3)) :=
  propLogic65 _ _ _ Shared00.fact36 («conditional_rule.sum-countable-tightness» (X := (sp9)) (Y := (sp10)))
private theorem fact134 : T1Space (sp4) :=
  propLogic42 _ _ _ Shared02.fact103 fact87 («conditional_rule.sum-t1» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (sp10)))
private theorem fact135 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp4)) :=
  propLogic53 _ _ _ fact93 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (sp10)))
private theorem fact136 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic53 _ _ _ fact96 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (sp10)))
private theorem fact137 : ¬(TopologyByExample.KCSquare (sp4)) :=
  propLogic53 _ _ _ fact98 («conditional_rule.sum-kc-square» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (sp10)))
private theorem fact138 : ¬(T2Space (sp4)) :=
  propLogic53 _ _ _ fact92 («conditional_rule.sum-t2» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (sp10)))
private theorem fact139 : ¬(CompactSpace (sp4)) :=
  propLogic53 _ _ _ fact103 («conditional_rule.sum-compact» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (sp10)))
private theorem fact140 : ¬(CountablyCompactSpace (sp4)) :=
  propLogic53 _ _ _ fact102 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (sp10)))
private theorem fact141 : ¬(TopologyByExample.AnticompactSpace (sp4)) :=
  propLogic53 _ _ _ fact106 («conditional_rule.sum-anticompact» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (sp10)))
private theorem fact142 : LocallyCompactSpace (sp4) :=
  propLogic42 _ _ _ Shared02.fact119 fact126 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (sp10)))
private theorem fact143 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic53 _ _ _ fact95 («conditional_rule.sum-coherent» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (sp10)))
private theorem fact144 : ¬(SequentialSpace (sp4)) :=
  propLogic44 _ _ _ Shared02.fact115 («conditional_rule.sum-sequential» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (sp10)))
private theorem fact145 : ¬(FrechetUrysohnSpace (sp4)) :=
  propLogic44 _ _ _ Shared02.fact116 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (sp10)))
private theorem fact146 : ¬(FirstCountableTopology (sp4)) :=
  propLogic44 _ _ _ Shared02.fact117 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (sp10)))
private theorem fact147 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp4)) :=
  propLogic53 _ _ _ fact115 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (sp10)))
private theorem fact148 : SecondCountableTopology (sp10) :=
  have h262 : Finite Bool := inferInstance
  let : Finite Bool := h262
  have h263 : Countable Bool := (by
    let I := Bool
    let h_finite := h262
    exact (inferInstance))
  let : Countable Bool := h263
  (by
    let I := Bool
    let h_finite := h262
    let h_countable := h263
    exact (TopologyByExample.LineWithOrigins.secondCountableTopology))
private theorem fact149 : TopologyByExample.HereditarilySeparableSpace (sp10) :=
  propLogic6 _ _ fact148 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (sp10)))
private theorem fact150 : TopologyByExample.CountablyTightSpace (sp10) :=
  propLogic6 _ _ fact149 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (sp10)))
private theorem fact151 : TopologyByExample.CountablyTightSpace (sp4) :=
  propLogic42 _ _ _ Shared02.fact113 fact150 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (sp10)))
private theorem fact152 : T1Space (sp1) :=
  propLogic66 _ _ _ Shared03.fact76 fact87 («conditional_rule.sum-t1» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp10)))
private theorem fact153 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp1)) :=
  propLogic64 _ _ _ fact93 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp10)))
private theorem fact154 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic64 _ _ _ fact96 («conditional_rule.sum-kc-space» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp10)))
private theorem fact155 : ¬(TopologyByExample.KCSquare (sp1)) :=
  propLogic64 _ _ _ fact98 («conditional_rule.sum-kc-square» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp10)))
private theorem fact156 : ¬(T2Space (sp1)) :=
  propLogic64 _ _ _ fact92 («conditional_rule.sum-t2» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp10)))
private theorem fact157 : ¬(CompactSpace (sp1)) :=
  propLogic64 _ _ _ fact103 («conditional_rule.sum-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp10)))
private theorem fact158 : ¬(CountablyCompactSpace (sp1)) :=
  propLogic64 _ _ _ fact102 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp10)))
private theorem fact159 : ¬(TopologyByExample.AnticompactSpace (sp1)) :=
  propLogic65 _ _ _ Shared03.fact58 («conditional_rule.sum-anticompact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp10)))
private theorem fact160 : LocallyCompactSpace (sp1) :=
  propLogic66 _ _ _ Shared03.fact72 fact126 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp10)))
private theorem fact161 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic64 _ _ _ fact95 («conditional_rule.sum-coherent» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp10)))
private theorem fact162 : FrechetUrysohnSpace (sp10) :=
  propLogic3 _ _ fact89 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (sp10)))
private theorem fact163 : SequentialSpace (sp10) :=
  propLogic3 _ _ fact162 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (sp10)))
private theorem fact164 : SequentialSpace (sp1) :=
  propLogic66 _ _ _ Shared03.fact62 fact163 («conditional_rule.sum-sequential» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp10)))
private theorem fact165 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic65 _ _ _ Shared03.fact67 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp10)))
private theorem fact166 : ¬(FirstCountableTopology (sp1)) :=
  propLogic65 _ _ _ Shared03.fact68 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp10)))
private theorem fact167 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp1)) :=
  propLogic65 _ _ _ Shared03.fact75 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp10)))
private theorem fact168 : TopologyByExample.CountablyTightSpace (sp1) :=
  propLogic66 _ _ _ Shared03.fact63 fact150 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp10)))
private theorem fact169 : T1Space (sp0) :=
  propLogic71 _ _ _ Shared00.fact267 Shared03.fact188 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))))
private theorem fact170 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp0)) :=
  propLogic72 _ _ _ Shared00.fact269 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))))
private theorem fact171 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic72 _ _ _ Shared00.fact259 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))))
private theorem fact172 : ¬(TopologyByExample.KCSquare (sp0)) :=
  propLogic72 _ _ _ Shared00.fact260 («conditional_rule.sum-kc-square» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))))
private theorem fact173 : ¬(T2Space (sp0)) :=
  propLogic72 _ _ _ Shared00.fact268 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))))
private theorem fact174 : ¬(CompactSpace (sp0)) :=
  propLogic73 _ _ _ Shared03.fact165 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))))
private theorem fact175 : CountablyCompactSpace (sp0) :=
  propLogic71 _ _ _ Shared00.fact256 Shared03.fact171 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))))
private theorem fact176 : ¬(TopologyByExample.AnticompactSpace (sp0)) :=
  propLogic73 _ _ _ Shared03.fact164 («conditional_rule.sum-anticompact» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))))
private theorem fact177 : LocallyCompactSpace (sp0) :=
  propLogic71 _ _ _ Shared00.fact261 Shared03.fact181 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))))
private theorem fact178 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic72 _ _ _ Shared00.fact249 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))))
private theorem fact179 : SequentialSpace (sp0) :=
  propLogic71 _ _ _ Shared00.fact263 Shared03.fact182 («conditional_rule.sum-sequential» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))))
private theorem fact180 : FrechetUrysohnSpace (sp0) :=
  propLogic71 _ _ _ Shared00.fact258 Shared03.fact177 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))))
private theorem fact181 : ¬(FirstCountableTopology (sp0)) :=
  propLogic73 _ _ _ Shared03.fact176 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))))
private theorem fact182 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp0)) :=
  propLogic73 _ _ _ Shared03.fact186 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))))
private theorem fact183 : TopologyByExample.CountablyTightSpace (sp0) :=
  propLogic71 _ _ _ Shared00.fact255 Shared03.fact169 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))))
private theorem fact184 : T1Space (sp6) :=
  propLogic42 _ _ _ Shared00.fact51 Shared02.fact19 («conditional_rule.sum-t1» (X := (sp9)) (Y := (CofiniteTopology ℕ)))
private theorem fact185 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp6)) :=
  propLogic53 _ _ _ Shared02.fact20 («conditional_rule.sum-unique-sequential-limits» (X := (sp9)) (Y := (CofiniteTopology ℕ)))
private theorem fact186 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic53 _ _ _ Shared02.fact21 («conditional_rule.sum-kc-space» (X := (sp9)) (Y := (CofiniteTopology ℕ)))
private theorem fact187 : ¬(TopologyByExample.KCSquare (sp6)) :=
  propLogic53 _ _ _ Shared02.fact32 («conditional_rule.sum-kc-square» (X := (sp9)) (Y := (CofiniteTopology ℕ)))
private theorem fact188 : ¬(T2Space (sp6)) :=
  propLogic53 _ _ _ Shared02.fact31 («conditional_rule.sum-t2» (X := (sp9)) (Y := (CofiniteTopology ℕ)))
private theorem fact189 : CompactSpace (sp6) :=
  propLogic42 _ _ _ Shared00.fact29 Shared02.fact25 («conditional_rule.sum-compact» (X := (sp9)) (Y := (CofiniteTopology ℕ)))
private theorem fact190 : CountablyCompactSpace (sp6) :=
  propLogic42 _ _ _ Shared00.fact37 Shared02.fact30 («conditional_rule.sum-countably-compact» (X := (sp9)) (Y := (CofiniteTopology ℕ)))
private theorem fact191 : ¬(TopologyByExample.AnticompactSpace (sp6)) :=
  propLogic53 _ _ _ Shared02.fact22 («conditional_rule.sum-anticompact» (X := (sp9)) (Y := (CofiniteTopology ℕ)))
private theorem fact192 : LocallyCompactSpace (sp6) :=
  propLogic42 _ _ _ Shared00.fact45 Shared02.fact33 («conditional_rule.sum-locally-compact» (X := (sp9)) (Y := (CofiniteTopology ℕ)))
private theorem fact193 : TopologyByExample.CoherentSpace (sp6) :=
  propLogic42 _ _ _ Shared00.fact28 Shared02.fact24 («conditional_rule.sum-coherent» (X := (sp9)) (Y := (CofiniteTopology ℕ)))
private theorem fact194 : ¬(SequentialSpace (sp6)) :=
  propLogic44 _ _ _ Shared00.fact42 («conditional_rule.sum-sequential» (X := (sp9)) (Y := (CofiniteTopology ℕ)))
private theorem fact195 : ¬(FrechetUrysohnSpace (sp6)) :=
  propLogic44 _ _ _ Shared00.fact43 («conditional_rule.sum-frechet-urysohn» (X := (sp9)) (Y := (CofiniteTopology ℕ)))
private theorem fact196 : ¬(FirstCountableTopology (sp6)) :=
  propLogic44 _ _ _ Shared00.fact41 («conditional_rule.sum-first-countable» (X := (sp9)) (Y := (CofiniteTopology ℕ)))
private theorem fact197 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp6)) :=
  propLogic53 _ _ _ Shared02.fact34 («conditional_rule.sum-sequentially-discrete» (X := (sp9)) (Y := (CofiniteTopology ℕ)))
private theorem fact198 : ¬(TopologyByExample.CountablyTightSpace (sp6)) :=
  propLogic44 _ _ _ Shared00.fact36 («conditional_rule.sum-countable-tightness» (X := (sp9)) (Y := (CofiniteTopology ℕ)))
private theorem fact199 : T1Space (sp7) := TopologyByExample.UltrafilterTopology.t1Space_hyperfilter
private theorem fact200 : TopologyByExample.AnticompactSpace (sp7) := TopologyByExample.UltrafilterTopology.anticompactSpace_hyperfilter
private theorem fact201 : TopologyByExample.KCSpace (sp7) :=
  propLogic24 _ _ _ fact200 fact199 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-space» (X := (sp7)))
private theorem fact202 : TopologyByExample.UniqueSequentialLimitsSpace (sp7) :=
  propLogic3 _ _ fact201 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp7)))
private theorem fact203 : TopologyByExample.KCSquare (sp7) :=
  propLogic17 _ _ _ fact199 fact200 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-square» (X := (sp7)))
private theorem fact204 : ¬(TopologyByExample.SoberSpace (sp7)) := TopologyByExample.DomainTheorySeedValues.freeUltrafilterTopology_not_soberSpace
private theorem fact205 : ¬(T2Space (sp7)) :=
  propLogic5 _ _ fact204 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (sp7)))
private theorem fact206 : ¬(WeaklyLocallyCompactSpace (sp7)) := TopologyByExample.UltrafilterTopology.not_weaklyLocallyCompactSpace_hyperfilter
private theorem fact207 : ¬(CompactSpace (sp7)) :=
  propLogic0 _ _ fact206 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (sp7)))
private theorem fact208 : Countable (sp7) := inferInstance
private theorem fact209 : LindelofSpace (sp7) :=
  propLogic3 _ _ fact208 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (sp7)))
private theorem fact210 : ¬(CountablyCompactSpace (sp7)) :=
  propLogic29 _ _ _ fact209 fact207 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (sp7)))
private theorem fact211 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic0 _ _ fact206 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp7)))
private theorem fact212 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic3 _ _ fact200 (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (sp7)))
private theorem fact213 : TopologyByExample.SequentiallyDiscreteSpace (sp7) :=
  propLogic24 _ _ _ fact200 fact199 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (sp7)))
private theorem fact214 : ¬(DiscreteTopology (sp7)) :=
  propLogic0 _ _ fact206 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (sp7)))
private theorem fact215 : ¬(SequentialSpace (sp7)) :=
  propLogic39 _ _ _ fact213 fact214 (fun _ _ ↦ «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (sp7)))
private theorem fact216 : ¬(FrechetUrysohnSpace (sp7)) :=
  propLogic29 _ _ _ fact213 fact214 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (sp7)))
private theorem fact217 : ¬(FirstCountableTopology (sp7)) :=
  propLogic0 _ _ fact216 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (sp7)))
private theorem fact218 : TopologyByExample.HereditarilySeparableSpace (sp7) :=
  propLogic3 _ _ fact208 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (sp7)))
private theorem fact219 : TopologyByExample.CountablyTightSpace (sp7) :=
  propLogic6 _ _ fact218 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (sp7)))
private theorem fact220 : ∃ o : LinearOrder TopologyByExample.LexicographicIntegerOmegaOne, @OrderTopology TopologyByExample.LexicographicIntegerOmegaOne _ o.toPreorder := TopologyByExample.LexicographicIntegerOmegaOne.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact221 : T2Space TopologyByExample.LexicographicIntegerOmegaOne := by
  first
  | infer_instance
  |
    have h395 : (∃ o : LinearOrder TopologyByExample.LexicographicIntegerOmegaOne, @OrderTopology TopologyByExample.LexicographicIntegerOmegaOne _ o.toPreorder) → (T2Space TopologyByExample.LexicographicIntegerOmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicIntegerOmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LexicographicIntegerOmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LexicographicIntegerOmegaOne)
    have h394 : T2Space TopologyByExample.LexicographicIntegerOmegaOne := propLogic3 (∃ o : LinearOrder TopologyByExample.LexicographicIntegerOmegaOne, @OrderTopology TopologyByExample.LexicographicIntegerOmegaOne _ o.toPreorder) (T2Space TopologyByExample.LexicographicIntegerOmegaOne) fact220 h395
    exact h394
private theorem fact222 : T1Space TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogic6 _ _ fact221 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact223 : TopologyByExample.KCSpace TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogic6 _ _ fact221 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact224 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogic3 _ _ fact223 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact225 : TopologyByExample.KCSquare TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogic6 _ _ fact221 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact226 : ¬(WeaklyLocallyCompactSpace TopologyByExample.LexicographicIntegerOmegaOne) := TopologyByExample.LexicographicIntegerOmegaOne.not_weaklyLocallyCompact
private theorem fact227 : ¬(CompactSpace TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogic0 _ _ fact226 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact228 : ParacompactSpace TopologyByExample.LexicographicIntegerOmegaOne := TopologyByExample.LexicographicIntegerOmegaOne.instParacompactSpace
private theorem fact229 : ¬(CountablyCompactSpace TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogic29 _ _ _ fact228 fact227 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact230 : TopologyByExample.AnticompactSpace TopologyByExample.LexicographicIntegerOmegaOne := TopologyByExample.LexicographicIntegerOmegaOne.instAnticompactSpace
private theorem fact231 : ¬(LocallyCompactSpace TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogic0 _ _ fact226 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact232 : TopologyByExample.CoherentSpace TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogic3 _ _ fact230 (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact233 : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogic2 _ _ fact230 (fun _ ↦ «conditional_rule.anticompact-implies-no-injective-convergent-sequence» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact234 : ¬(AlexandrovDiscrete TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogic0 _ _ fact231 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact235 : ¬(SequentialSpace TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogic74 _ _ _ fact233 fact234 (fun _ h2 ↦ «conditional_rule.sequential-no-injective-convergent-sequence-implies-alexandrov» (X := (TopologyByExample.LexicographicIntegerOmegaOne)) (h2 := h2))
private theorem fact236 : ¬(FrechetUrysohnSpace TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogic0 _ _ fact235 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact237 : ¬(FirstCountableTopology TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogic0 _ _ fact236 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact238 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogic24 _ _ _ fact230 fact222 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact239 : TopologyByExample.RadialSpace TopologyByExample.LexicographicIntegerOmegaOne := by
  first
  | infer_instance
  |
    have h425 : (∃ o : LinearOrder TopologyByExample.LexicographicIntegerOmegaOne, @OrderTopology TopologyByExample.LexicographicIntegerOmegaOne _ o.toPreorder) → (TopologyByExample.RadialSpace TopologyByExample.LexicographicIntegerOmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicIntegerOmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace TopologyByExample.LexicographicIntegerOmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace TopologyByExample.LexicographicIntegerOmegaOne)
    have h424 : TopologyByExample.RadialSpace TopologyByExample.LexicographicIntegerOmegaOne := propLogic3 (∃ o : LinearOrder TopologyByExample.LexicographicIntegerOmegaOne, @OrderTopology TopologyByExample.LexicographicIntegerOmegaOne _ o.toPreorder) (TopologyByExample.RadialSpace TopologyByExample.LexicographicIntegerOmegaOne) fact220 h425
    exact h424
private theorem fact240 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogic48 _ _ _ fact239 fact236 (fun _ _ ↦ «conditional_rule.radial-countable-tightness-implies-frechet-urysohn» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact241 : TopologyByExample.KCSpace (sp9) :=
  propLogic75 _ _ _ _ _ _ _ _ _ _ Shared01.fact155 Shared01.fact163 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact242 : T2Space (sp9) :=
  propLogic76 _ _ _ Shared01.fact155 Shared01.fact156 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OpenLongRay)))
private theorem fact243 : TopologyByExample.KCSquare (sp9) :=
  propLogic6 _ _ fact242 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (sp9)))
-- 000000000000000: sum(johnstone-dcpo, double-ultrafilter)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness0 : (¬(T1Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(T2Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(CompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) := ⟨fact2, fact4, fact5, fact6, fact7, fact9, fact12, fact13, fact16, fact17, fact18, fact19, fact20, fact26, fact27⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises0 : Core.studyRow ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)) = (fun i ↦ (0 : Nat).testBit i.val) :=
  Core.mk_realises 0 (dec_false fact2) (dec_false fact4) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_false fact9) (dec_false fact12) (dec_false fact13) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact26) (dec_false fact27)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow0 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (0 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)), inferInstance, realises0⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 0 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact9)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact12)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact13)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact16)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact17)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact18)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact19)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact20)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact26)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact27))
-- 000000000111101: hofmann-lawson-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness9 : (¬(T1Space TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.KCSquare TopologyByExample.HofmannLawsonSpace)) ∧ (¬(T2Space TopologyByExample.HofmannLawsonSpace)) ∧ (¬(CompactSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(CountablyCompactSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.AnticompactSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.HofmannLawsonSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.HofmannLawsonSpace) ∧ (SequentialSpace TopologyByExample.HofmannLawsonSpace) ∧ (FrechetUrysohnSpace TopologyByExample.HofmannLawsonSpace) ∧ (FirstCountableTopology TopologyByExample.HofmannLawsonSpace) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.HofmannLawsonSpace)) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.HofmannLawsonSpace) := ⟨fact29, fact30, fact33, fact34, fact35, fact36, fact39, fact47, fact44, fact48, fact43, fact42, fact41, fact50, fact52⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises9 : Core.studyRow (TopologyByExample.HofmannLawsonSpace) = (fun i ↦ (24064 : Nat).testBit i.val) :=
  Core.mk_realises 24064 (dec_false fact29) (dec_false fact30) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact39) (dec_false fact47) (dec_false fact44) (dec_true fact48) (dec_true fact43) (dec_true fact42) (dec_true fact41) (dec_false fact50) (dec_true fact52)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow9 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (24064 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.HofmannLawsonSpace), inferInstance, realises9⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.HofmannLawsonSpace)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.HofmannLawsonSpace), inferInstance, ?_⟩
    exact Core.mk_realises 24064 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact29)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact30)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact33)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact34)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact35)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact36)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact39)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact47)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact44)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact48)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact43)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact42)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr fact41)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact50)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact52))
-- 000000100011101: sum(multi-fan, left-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness27 : (¬(T1Space ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.LeftRay)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.LeftRay)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.LeftRay)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.LeftRay)))) ∧ (¬(T2Space ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.LeftRay)))) ∧ (¬(CompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.LeftRay)))) ∧ (CountablyCompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.LeftRay))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.LeftRay)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.LeftRay)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.LeftRay)))) ∧ (SequentialSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.LeftRay))) ∧ (FrechetUrysohnSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.LeftRay))) ∧ (FirstCountableTopology ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.LeftRay))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.LeftRay)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.LeftRay))) := ⟨fact54, fact56, fact58, fact60, fact62, fact66, fact69, fact73, fact74, fact75, fact79, fact80, fact81, fact84, fact86⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises27 : Core.studyRow ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.LeftRay)) = (fun i ↦ (23616 : Nat).testBit i.val) :=
  Core.mk_realises 23616 (dec_false fact54) (dec_false fact56) (dec_false fact58) (dec_false fact60) (dec_false fact62) (dec_false fact66) (dec_true fact69) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_true fact79) (dec_true fact80) (dec_true fact81) (dec_false fact84) (dec_true fact86)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow27 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (23616 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.MultiFan) ⊕ (TopologyByExample.LeftRay)), inferInstance, realises27⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.LeftRay))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.LeftRay)), inferInstance, ?_⟩
    exact Core.mk_realises 23616 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact54)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact56)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact58)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact60)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact62)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact66)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact69)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact73)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact74)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact75)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact79)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact80)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr fact81)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact84)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact86))
-- 100000000000000: sum(novak-space, line-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness66 : (T1Space ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(T2Space ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(CompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(SequentialSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.LineWithOrigins Bool)))) := ⟨fact88, fact94, fact97, fact99, fact100, fact104, fact105, fact107, fact108, fact109, fact110, fact111, fact112, fact116, fact117⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises66 : Core.studyRow ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.LineWithOrigins Bool)) = (fun i ↦ (1 : Nat).testBit i.val) :=
  Core.mk_realises 1 (dec_true fact88) (dec_false fact94) (dec_false fact97) (dec_false fact99) (dec_false fact100) (dec_false fact104) (dec_false fact105) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_false fact116) (dec_false fact117)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow66 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (1 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.LineWithOrigins Bool)), inferInstance, realises66⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.LineWithOrigins Bool))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.LineWithOrigins Bool)), inferInstance, ?_⟩
    exact Core.mk_realises 1 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact88)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact94)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact97)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact99)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact100)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact104)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact105)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact107)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact108)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact109)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact110)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact111)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact112)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact116)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact117))
-- 100000001000000: sum(long-circle, line-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness76 : (T1Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.KCSquare ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(CompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(CountablyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.AnticompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (LocallyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(SequentialSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(FrechetUrysohnSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool)))) := ⟨fact118, fact119, fact120, fact121, fact122, fact123, fact124, fact125, fact127, fact128, fact129, fact130, fact131, fact132, fact133⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises76 : Core.studyRow ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool)) = (fun i ↦ (257 : Nat).testBit i.val) :=
  Core.mk_realises 257 (dec_true fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_true fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow76 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (257 : Nat).testBit i.val) := by
  first
  | exact ⟨((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool)), inferInstance, realises76⟩
  | let smallEquiv := (equivShrink.{0} ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool)), inferInstance, ?_⟩
    exact Core.mk_realises 257 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact118)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact119)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact120)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact121)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact122)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact123)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact124)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact125)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact127)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact128)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact129)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact130)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact131)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact132)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact133))
-- 100000001000001: sum(noetherian-mad, line-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness77 : (T1Space ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(T2Space ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(CompactSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (LocallyCompactSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(SequentialSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.LineWithOrigins Bool))) := ⟨fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact151⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises77 : Core.studyRow ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)) = (fun i ↦ (16641 : Nat).testBit i.val) :=
  Core.mk_realises 16641 (dec_true fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_true fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_true fact151)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow77 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16641 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)), inferInstance, realises77⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.LineWithOrigins Bool))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)), inferInstance, ?_⟩
    exact Core.mk_realises 16641 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact134)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact135)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact136)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact137)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact138)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact139)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact140)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact141)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact142)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact143)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact144)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact145)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact146)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact147)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact151))
-- 100000001010001: sum(franklin-compact, line-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness78 : (T1Space ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(T2Space ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(CompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (LocallyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (SequentialSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool))) := ⟨fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact164, fact165, fact166, fact167, fact168⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises78 : Core.studyRow ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)) = (fun i ↦ (17665 : Nat).testBit i.val) :=
  Core.mk_realises 17665 (dec_true fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_true fact160) (dec_false fact161) (dec_true fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_true fact168)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow78 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17665 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)), inferInstance, realises78⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)), inferInstance, ?_⟩
    exact Core.mk_realises 17665 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact152)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact153)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact154)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact155)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact156)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact157)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact158)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact159)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact160)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact161)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact164)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact165)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact166)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact167)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact168))
-- 100000001011101: line-two-origins
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness80 : (T1Space (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.KCSquare (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(T2Space (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(CompactSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(CountablyCompactSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.AnticompactSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (LocallyCompactSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (SequentialSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (FrechetUrysohnSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (FirstCountableTopology (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.LineWithOrigins Bool)) := ⟨fact87, fact93, fact96, fact98, fact92, fact103, fact102, fact106, fact126, fact95, fact163, fact162, fact89, fact115, fact150⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises80 : Core.studyRow (TopologyByExample.LineWithOrigins Bool) = (fun i ↦ (23809 : Nat).testBit i.val) :=
  Core.mk_realises 23809 (dec_true fact87) (dec_false fact93) (dec_false fact96) (dec_false fact98) (dec_false fact92) (dec_false fact103) (dec_false fact102) (dec_false fact106) (dec_true fact126) (dec_false fact95) (dec_true fact163) (dec_true fact162) (dec_true fact89) (dec_false fact115) (dec_true fact150)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow80 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (23809 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.LineWithOrigins Bool), inferInstance, realises80⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.LineWithOrigins Bool)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.LineWithOrigins Bool), inferInstance, ?_⟩
    exact Core.mk_realises 23809 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact87)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact93)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact96)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact98)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact92)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact103)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact102)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact106)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact126)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact95)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact163)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact162)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr fact89)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact115)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact150))
-- 100000101011001: sum(telophase, sum(long-ray, fort-two-to-c))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness99 : (T1Space ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))))) ∧ (CountablyCompactSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))))) ∧ (SequentialSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space)))) := ⟨fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises99 : Core.studyRow ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))) = (fun i ↦ (19777 : Nat).testBit i.val) :=
  Core.mk_realises 19777 (dec_true fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_true fact175) (dec_false fact176) (dec_true fact177) (dec_false fact178) (dec_true fact179) (dec_true fact180) (dec_false fact181) (dec_false fact182) (dec_true fact183)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow99 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (19777 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))), inferInstance, realises99⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space)))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))), inferInstance, ?_⟩
    exact Core.mk_realises 19777 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact169)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact170)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact171)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact172)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact173)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact174)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact175)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact176)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact177)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact178)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact179)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact180)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact181)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact182)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact183))
-- 100001101100000: sum(long-circle, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness121 : (T1Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSquare ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))) ∧ (CountablyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.AnticompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SequentialSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(FrechetUrysohnSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ)))) := ⟨fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises121 : Core.studyRow ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (865 : Nat).testBit i.val) :=
  Core.mk_realises 865 (dec_true fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_true fact189) (dec_true fact190) (dec_false fact191) (dec_true fact192) (dec_true fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow121 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (865 : Nat).testBit i.val) := by
  first
  | exact ⟨((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ)), inferInstance, realises121⟩
  | let smallEquiv := (equivShrink.{0} ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ)), inferInstance, ?_⟩
    exact Core.mk_realises 865 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact184)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact185)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact186)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact187)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact188)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact189)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact190)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact191)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact192)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact193)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact194)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact195)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact196)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact197)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact198))
-- 111100010100011: free-ultrafilter-topology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness177 : (T1Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (TopologyByExample.KCSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (TopologyByExample.KCSquare (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (¬(T2Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(CountablyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.AnticompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (¬(LocallyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (¬(SequentialSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) := ⟨fact199, fact202, fact201, fact203, fact205, fact207, fact210, fact200, fact211, fact212, fact215, fact216, fact217, fact213, fact219⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises177 : Core.studyRow (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) = (fun i ↦ (25231 : Nat).testBit i.val) :=
  Core.mk_realises 25231 (dec_true fact199) (dec_true fact202) (dec_true fact201) (dec_true fact203) (dec_false fact205) (dec_false fact207) (dec_false fact210) (dec_true fact200) (dec_false fact211) (dec_true fact212) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_true fact213) (dec_true fact219)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow177 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (25231 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)), inferInstance, realises177⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)), inferInstance, ?_⟩
    exact Core.mk_realises 25231 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact199)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact202)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact201)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact203)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact205)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact207)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact210)) (dec_true ((TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph).mpr fact200)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact211)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact212)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact215)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact216)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact217)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr fact213)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact219))
-- 111110010100010: lexicographic-integer-omega-one
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness196 : (T1Space TopologyByExample.LexicographicIntegerOmegaOne) ∧ (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.LexicographicIntegerOmegaOne) ∧ (TopologyByExample.KCSpace TopologyByExample.LexicographicIntegerOmegaOne) ∧ (TopologyByExample.KCSquare TopologyByExample.LexicographicIntegerOmegaOne) ∧ (T2Space TopologyByExample.LexicographicIntegerOmegaOne) ∧ (¬(CompactSpace TopologyByExample.LexicographicIntegerOmegaOne)) ∧ (¬(CountablyCompactSpace TopologyByExample.LexicographicIntegerOmegaOne)) ∧ (TopologyByExample.AnticompactSpace TopologyByExample.LexicographicIntegerOmegaOne) ∧ (¬(LocallyCompactSpace TopologyByExample.LexicographicIntegerOmegaOne)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.LexicographicIntegerOmegaOne) ∧ (¬(SequentialSpace TopologyByExample.LexicographicIntegerOmegaOne)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.LexicographicIntegerOmegaOne)) ∧ (¬(FirstCountableTopology TopologyByExample.LexicographicIntegerOmegaOne)) ∧ (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LexicographicIntegerOmegaOne) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicIntegerOmegaOne)) := ⟨fact222, fact224, fact223, fact225, fact221, fact227, fact229, fact230, fact231, fact232, fact235, fact236, fact237, fact238, fact240⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises196 : Core.studyRow (TopologyByExample.LexicographicIntegerOmegaOne) = (fun i ↦ (8863 : Nat).testBit i.val) :=
  Core.mk_realises 8863 (dec_true fact222) (dec_true fact224) (dec_true fact223) (dec_true fact225) (dec_true fact221) (dec_false fact227) (dec_false fact229) (dec_true fact230) (dec_false fact231) (dec_true fact232) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_true fact238) (dec_false fact240)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow196 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (8863 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.LexicographicIntegerOmegaOne), inferInstance, realises196⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.LexicographicIntegerOmegaOne)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.LexicographicIntegerOmegaOne), inferInstance, ?_⟩
    exact Core.mk_realises 8863 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact222)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact224)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact223)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact225)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr fact221)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact227)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact229)) (dec_true ((TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph).mpr fact230)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact231)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact232)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact235)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact236)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact237)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr fact238)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact240))
-- 111111101100000: long-circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness212 : (T1Space (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.UniqueSequentialLimitsSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.KCSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.KCSquare (OnePoint TopologyByExample.OpenLongRay)) ∧ (T2Space (OnePoint TopologyByExample.OpenLongRay)) ∧ (CompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (CountablyCompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(TopologyByExample.AnticompactSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (LocallyCompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.CoherentSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(SequentialSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OpenLongRay))) := ⟨Shared00.fact51, Shared00.fact52, fact241, fact243, fact242, Shared00.fact29, Shared00.fact37, Shared00.fact27, Shared00.fact45, Shared00.fact28, Shared00.fact42, Shared00.fact43, Shared00.fact41, Shared00.fact50, Shared00.fact36⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises212 : Core.studyRow (OnePoint TopologyByExample.OpenLongRay) = (fun i ↦ (895 : Nat).testBit i.val) :=
  Core.mk_realises 895 (dec_true Shared00.fact51) (dec_true Shared00.fact52) (dec_true fact241) (dec_true fact243) (dec_true fact242) (dec_true Shared00.fact29) (dec_true Shared00.fact37) (dec_false Shared00.fact27) (dec_true Shared00.fact45) (dec_true Shared00.fact28) (dec_false Shared00.fact42) (dec_false Shared00.fact43) (dec_false Shared00.fact41) (dec_false Shared00.fact50) (dec_false Shared00.fact36)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow212 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (895 : Nat).testBit i.val) := by
  first
  | exact ⟨(OnePoint TopologyByExample.OpenLongRay), inferInstance, realises212⟩
  | let smallEquiv := (equivShrink.{0} (OnePoint TopologyByExample.OpenLongRay)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (OnePoint TopologyByExample.OpenLongRay), inferInstance, ?_⟩
    exact Core.mk_realises 895 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared00.fact51)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr Shared00.fact52)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact241)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact243)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr fact242)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared00.fact29)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared00.fact37)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact27)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr Shared00.fact45)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared00.fact28)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact42)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact43)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr Shared00.fact41)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact50)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact36))
-- 111111101110001: franklin-compact
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness214 : (T1Space TopologyByExample.FranklinCompact.Space) ∧ (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.FranklinCompact.Space) ∧ (TopologyByExample.KCSpace TopologyByExample.FranklinCompact.Space) ∧ (TopologyByExample.KCSquare TopologyByExample.FranklinCompact.Space) ∧ (T2Space TopologyByExample.FranklinCompact.Space) ∧ (CompactSpace TopologyByExample.FranklinCompact.Space) ∧ (CountablyCompactSpace TopologyByExample.FranklinCompact.Space) ∧ (¬(TopologyByExample.AnticompactSpace TopologyByExample.FranklinCompact.Space)) ∧ (LocallyCompactSpace TopologyByExample.FranklinCompact.Space) ∧ (TopologyByExample.CoherentSpace TopologyByExample.FranklinCompact.Space) ∧ (SequentialSpace TopologyByExample.FranklinCompact.Space) ∧ (¬(FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space)) ∧ (¬(FirstCountableTopology TopologyByExample.FranklinCompact.Space)) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FranklinCompact.Space)) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space) := ⟨Shared03.fact76, Shared03.fact77, Shared03.fact60, Shared03.fact69, Shared03.fact59, Shared03.fact54, Shared03.fact64, Shared03.fact58, Shared03.fact72, Shared03.fact61, Shared03.fact62, Shared03.fact67, Shared03.fact68, Shared03.fact75, Shared03.fact63⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises214 : Core.studyRow (TopologyByExample.FranklinCompact.Space) = (fun i ↦ (18303 : Nat).testBit i.val) :=
  Core.mk_realises 18303 (dec_true Shared03.fact76) (dec_true Shared03.fact77) (dec_true Shared03.fact60) (dec_true Shared03.fact69) (dec_true Shared03.fact59) (dec_true Shared03.fact54) (dec_true Shared03.fact64) (dec_false Shared03.fact58) (dec_true Shared03.fact72) (dec_true Shared03.fact61) (dec_true Shared03.fact62) (dec_false Shared03.fact67) (dec_false Shared03.fact68) (dec_false Shared03.fact75) (dec_true Shared03.fact63)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow214 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (18303 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.FranklinCompact.Space), inferInstance, realises214⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.FranklinCompact.Space)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.FranklinCompact.Space), inferInstance, ?_⟩
    exact Core.mk_realises 18303 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared03.fact76)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr Shared03.fact77)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr Shared03.fact60)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr Shared03.fact69)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr Shared03.fact59)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared03.fact54)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared03.fact64)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact58)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr Shared03.fact72)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared03.fact61)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr Shared03.fact62)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact67)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr Shared03.fact68)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact75)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared03.fact63))
end TopologyByExample.Slices.WeakSeparation.Witnesses
