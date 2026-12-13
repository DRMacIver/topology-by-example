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
import TopologyByExample.Theorems.ComplementTopologyDispersion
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
  propLogic16 _ _ fact0 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact2 : ¬(T1Space (sp2)) :=
  propLogic38 _ _ _ fact1 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact3 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic16 _ _ fact1 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact4 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp2)) :=
  propLogic38 _ _ _ fact3 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact5 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic36 _ _ _ Shared02.fact68 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact6 : ¬(TopologyByExample.KCSquare (sp2)) :=
  propLogic36 _ _ _ Shared02.fact69 («conditional_rule.sum-kc-square» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact7 : ¬(T2Space (sp2)) :=
  propLogic36 _ _ _ Shared02.fact72 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact8 : ¬(CompactSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_compactSpace
private theorem fact9 : ¬(CompactSpace (sp2)) :=
  propLogic38 _ _ _ fact8 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact10 : Countable TopologyByExample.JohnstoneDcpoSpace := inferInstance
private theorem fact11 : LindelofSpace TopologyByExample.JohnstoneDcpoSpace :=
  propLogic2 _ _ fact10 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact12 : ¬(CountablyCompactSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic7 _ _ _ fact11 fact8 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact13 : ¬(CountablyCompactSpace (sp2)) :=
  propLogic38 _ _ _ fact12 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact14 : ¬(TopologyByExample.AnticompactSpace (sp2)) :=
  propLogic36 _ _ _ Shared02.fact58 («conditional_rule.sum-anticompact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact15 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_coreCompactSpace
private theorem fact16 : ¬(LocallyCompactSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic16 _ _ fact15 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact17 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic38 _ _ _ fact16 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact18 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic36 _ _ _ Shared02.fact57 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact19 : ¬(SequentialSpace (sp2)) :=
  propLogic36 _ _ _ Shared02.fact66 («conditional_rule.sum-sequential» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact20 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic36 _ _ _ Shared02.fact67 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact21 : ¬(FirstCountableTopology (sp2)) :=
  propLogic36 _ _ _ Shared02.fact65 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact22 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic16 _ _ fact1 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact23 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic0 _ _ fact22 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact24 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp2)) :=
  propLogic38 _ _ _ fact23 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact25 : ¬(TopologyByExample.CountablyTightSpace (sp2)) :=
  propLogic36 _ _ _ Shared02.fact62 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact26 : ¬(TopologyByExample.DSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_dSpace
private theorem fact27 : ¬(T1Space TopologyByExample.HofmannLawsonSpace) :=
  propLogic16 _ _ fact26 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact28 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic16 _ _ fact27 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact29 : T0Space TopologyByExample.HofmannLawsonSpace := TopologyByExample.HofmannLawsonSpace.instT0Space
private theorem fact30 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic68 _ _ _ fact29 fact26 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact31 : ¬(TopologyByExample.KCSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic0 _ _ fact30 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact32 : ¬(TopologyByExample.KCSquare TopologyByExample.HofmannLawsonSpace) :=
  propLogic16 _ _ fact31 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact33 : ¬(T2Space TopologyByExample.HofmannLawsonSpace) :=
  propLogic16 _ _ fact27 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact34 : ¬(CompactSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_compactSpace
private theorem fact35 : SecondCountableTopology TopologyByExample.HofmannLawsonSpace := TopologyByExample.HofmannLawsonSpace.instSecondCountableTopology
private theorem fact36 : LindelofSpace TopologyByExample.HofmannLawsonSpace :=
  propLogic3 _ _ fact35 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact37 : ¬(CountablyCompactSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic7 _ _ _ fact36 fact34 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact38 : FirstCountableTopology TopologyByExample.HofmannLawsonSpace :=
  propLogic3 _ _ fact35 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact39 : FrechetUrysohnSpace TopologyByExample.HofmannLawsonSpace :=
  propLogic2 _ _ fact38 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact40 : SequentialSpace TopologyByExample.HofmannLawsonSpace :=
  propLogic2 _ _ fact39 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact41 : ¬(LocallyCompactSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_locallyCompactSpace
private theorem fact42 : ¬(AlexandrovDiscrete TopologyByExample.HofmannLawsonSpace) :=
  propLogic0 _ _ fact41 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact43 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.HofmannLawsonSpace :=
  propLogic70 _ _ _ fact40 fact42 (fun _ h2 ↦ «conditional_rule.sequential-no-injective-convergent-sequence-implies-alexandrov» (X := (TopologyByExample.HofmannLawsonSpace)) (h2 := h2))
private theorem fact44 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic64 _ _ fact43 (fun _ ↦ «conditional_rule.anticompact-implies-no-injective-convergent-sequence» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact45 : TopologyByExample.CoherentSpace TopologyByExample.HofmannLawsonSpace := TopologyByExample.HofmannLawsonSpace.instCoherentSpace
private theorem fact46 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic16 _ _ fact27 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact47 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic0 _ _ fact46 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact48 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.HofmannLawsonSpace :=
  propLogic3 _ _ fact35 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact49 : TopologyByExample.CountablyTightSpace TopologyByExample.HofmannLawsonSpace :=
  propLogic3 _ _ fact48 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact50 : ¬(T1Space TopologyByExample.LeftRay) := TopologyByExample.LeftRay.not_t1Space
private theorem fact51 : ¬(T1Space (sp8)) :=
  propLogic36 _ _ _ fact50 («conditional_rule.sum-t1» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.LeftRay)))
private theorem fact52 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.LeftRay) :=
  propLogic16 _ _ fact50 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.LeftRay)))
private theorem fact53 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp8)) :=
  propLogic36 _ _ _ fact52 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.LeftRay)))
private theorem fact54 : ¬(TopologyByExample.KCSpace TopologyByExample.LeftRay) :=
  propLogic0 _ _ fact52 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.LeftRay)))
private theorem fact55 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic36 _ _ _ fact54 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.LeftRay)))
private theorem fact56 : ¬(TopologyByExample.KCSquare TopologyByExample.LeftRay) :=
  propLogic16 _ _ fact54 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.LeftRay)))
private theorem fact57 : ¬(TopologyByExample.KCSquare (sp8)) :=
  propLogic36 _ _ _ fact56 («conditional_rule.sum-kc-square» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.LeftRay)))
private theorem fact58 : ¬(T2Space TopologyByExample.LeftRay) :=
  propLogic16 _ _ fact50 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LeftRay)))
private theorem fact59 : ¬(T2Space (sp8)) :=
  propLogic36 _ _ _ fact58 («conditional_rule.sum-t2» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.LeftRay)))
private theorem fact60 : ¬(LindelofSpace TopologyByExample.LeftRay) := TopologyByExample.LeftRay.not_lindelofSpace
private theorem fact61 : ¬(SigmaCompactSpace TopologyByExample.LeftRay) :=
  propLogic16 _ _ fact60 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LeftRay)))
private theorem fact62 : ¬(CompactSpace TopologyByExample.LeftRay) :=
  propLogic0 _ _ fact61 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LeftRay)))
private theorem fact63 : ¬(CompactSpace (sp8)) :=
  propLogic36 _ _ _ fact62 («conditional_rule.sum-compact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.LeftRay)))
private theorem fact64 : SeqCompactSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instSeqCompactSpace
private theorem fact65 : CountablyCompactSpace TopologyByExample.LeftRay :=
  propLogic3 _ _ fact64 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LeftRay)))
private theorem fact66 : CountablyCompactSpace (sp8) :=
  propLogic37 _ _ _ Shared03.fact158 fact65 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.LeftRay)))
private theorem fact67 : ¬(SecondCountableTopology TopologyByExample.LeftRay) :=
  propLogic16 _ _ fact60 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.LeftRay)))
private theorem fact68 : ¬(Finite TopologyByExample.LeftRay) :=
  propLogic0 _ _ fact67 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.LeftRay)))
private theorem fact69 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.LeftRay) :=
  propLogic26 _ _ _ fact64 fact68 (fun _ _ ↦ «conditional_rule.anticompact-sequentially-compact-implies-finite» (X := (TopologyByExample.LeftRay)))
private theorem fact70 : ¬(TopologyByExample.AnticompactSpace (sp8)) :=
  propLogic36 _ _ _ fact69 («conditional_rule.sum-anticompact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.LeftRay)))
private theorem fact71 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic38 _ _ _ Shared03.fact159 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.LeftRay)))
private theorem fact72 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic38 _ _ _ Shared03.fact151 («conditional_rule.sum-coherent» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.LeftRay)))
private theorem fact73 : FirstCountableTopology TopologyByExample.LeftRay := TopologyByExample.LeftRay.instFirstCountableTopology
private theorem fact74 : FrechetUrysohnSpace TopologyByExample.LeftRay :=
  propLogic2 _ _ fact73 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.LeftRay)))
private theorem fact75 : SequentialSpace TopologyByExample.LeftRay :=
  propLogic2 _ _ fact74 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.LeftRay)))
private theorem fact76 : SequentialSpace (sp8) :=
  propLogic37 _ _ _ Shared03.fact156 fact75 («conditional_rule.sum-sequential» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.LeftRay)))
private theorem fact77 : FrechetUrysohnSpace (sp8) :=
  propLogic37 _ _ _ Shared03.fact155 fact74 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.LeftRay)))
private theorem fact78 : FirstCountableTopology (sp8) :=
  propLogic37 _ _ _ Shared03.fact154 fact73 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.LeftRay)))
private theorem fact79 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LeftRay) :=
  propLogic16 _ _ fact50 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.LeftRay)))
private theorem fact80 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LeftRay) :=
  propLogic0 _ _ fact79 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.LeftRay)))
private theorem fact81 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp8)) :=
  propLogic36 _ _ _ fact80 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.LeftRay)))
private theorem fact82 : TopologyByExample.CountablyTightSpace TopologyByExample.LeftRay :=
  propLogic3 _ _ fact75 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.LeftRay)))
private theorem fact83 : TopologyByExample.CountablyTightSpace (sp8) :=
  propLogic37 _ _ _ Shared03.fact157 fact82 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.LeftRay)))
private theorem fact84 : T1Space (sp10) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.t1Space))
private theorem fact85 : T1Space (sp5) :=
  propLogic37 _ _ _ Shared01.fact124 fact84 («conditional_rule.sum-t1» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (sp10)))
private theorem fact86 : FirstCountableTopology (sp10) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.firstCountableTopology))
private theorem fact87 : TopologyByExample.PathPreconnectedSpace (sp10) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.pathPreconnectedSpace))
private theorem fact88 : ¬(TopologyByExample.ArcConnectedSpace (sp10)) :=
  have h150 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h150
  (by
    let I := Bool
    let h_nontrivial := h150
    exact (TopologyByExample.not_arcConnectedSpace_lineWithOrigins))
private theorem fact89 : ¬(T2Space (sp10)) :=
  propLogic20 _ _ _ fact87 fact88 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp10)))
private theorem fact90 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp10)) :=
  propLogic10 _ _ _ fact86 fact89 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (sp10)))
private theorem fact91 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp5)) :=
  propLogic36 _ _ _ fact90 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (sp10)))
private theorem fact92 : ¬(TopologyByExample.CoherentSpace (sp10)) := TopologyByExample.DomainTheorySeedValues.lineTwoOrigins_not_coherentSpace
private theorem fact93 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic16 _ _ fact92 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp10)))
private theorem fact94 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic36 _ _ _ fact93 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (sp10)))
private theorem fact95 : ¬(TopologyByExample.KCSquare (sp10)) :=
  propLogic16 _ _ fact93 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (sp10)))
private theorem fact96 : ¬(TopologyByExample.KCSquare (sp5)) :=
  propLogic36 _ _ _ fact95 («conditional_rule.sum-kc-square» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (sp10)))
private theorem fact97 : ¬(T2Space (sp5)) :=
  propLogic36 _ _ _ fact89 («conditional_rule.sum-t2» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (sp10)))
private theorem fact98 : ¬(TopologyByExample.PseudocompactSpace (sp10)) :=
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
private theorem fact99 : ¬(CountablyCompactSpace (sp10)) :=
  propLogic0 _ _ fact98 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (sp10)))
private theorem fact100 : ¬(CompactSpace (sp10)) :=
  propLogic0 _ _ fact99 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (sp10)))
private theorem fact101 : ¬(CompactSpace (sp5)) :=
  propLogic36 _ _ _ fact100 («conditional_rule.sum-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (sp10)))
private theorem fact102 : ¬(CountablyCompactSpace (sp5)) :=
  propLogic36 _ _ _ fact99 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (sp10)))
private theorem fact103 : ¬(TopologyByExample.AnticompactSpace (sp10)) :=
  propLogic0 _ _ fact92 (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (sp10)))
private theorem fact104 : ¬(TopologyByExample.AnticompactSpace (sp5)) :=
  propLogic36 _ _ _ fact103 («conditional_rule.sum-anticompact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (sp10)))
private theorem fact105 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic38 _ _ _ Shared01.fact122 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (sp10)))
private theorem fact106 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic36 _ _ _ fact92 («conditional_rule.sum-coherent» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (sp10)))
private theorem fact107 : ¬(SequentialSpace (sp5)) :=
  propLogic38 _ _ _ Shared01.fact117 («conditional_rule.sum-sequential» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (sp10)))
private theorem fact108 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic38 _ _ _ Shared01.fact118 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (sp10)))
private theorem fact109 : ¬(FirstCountableTopology (sp5)) :=
  propLogic38 _ _ _ Shared01.fact116 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (sp10)))
private theorem fact110 : ¬(Subsingleton (sp10)) :=
  propLogic16 _ _ fact88 (fun _ ↦ «conditional_rule.subsingleton-implies-arc-connected» (X := (sp10)))
private theorem fact111 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp10)) :=
  propLogic29 _ _ _ fact87 fact110 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (sp10)))
private theorem fact112 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp10)) :=
  propLogic0 _ _ fact111 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (sp10)))
private theorem fact113 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp5)) :=
  propLogic36 _ _ _ fact112 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (sp10)))
private theorem fact114 : ¬(TopologyByExample.CountablyTightSpace (sp5)) :=
  propLogic38 _ _ _ Shared01.fact112 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (sp10)))
private theorem fact115 : T1Space (sp3) :=
  propLogic60 _ _ _ Shared03.fact129 fact84 («conditional_rule.sum-t1» (X := (sp9)) (Y := (sp10)))
private theorem fact116 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp3)) :=
  propLogic58 _ _ _ fact90 («conditional_rule.sum-unique-sequential-limits» (X := (sp9)) (Y := (sp10)))
private theorem fact117 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic58 _ _ _ fact93 («conditional_rule.sum-kc-space» (X := (sp9)) (Y := (sp10)))
private theorem fact118 : ¬(TopologyByExample.KCSquare (sp3)) :=
  propLogic58 _ _ _ fact95 («conditional_rule.sum-kc-square» (X := (sp9)) (Y := (sp10)))
private theorem fact119 : ¬(T2Space (sp3)) :=
  propLogic58 _ _ _ fact89 («conditional_rule.sum-t2» (X := (sp9)) (Y := (sp10)))
private theorem fact120 : ¬(CompactSpace (sp3)) :=
  propLogic58 _ _ _ fact100 («conditional_rule.sum-compact» (X := (sp9)) (Y := (sp10)))
private theorem fact121 : ¬(CountablyCompactSpace (sp3)) :=
  propLogic58 _ _ _ fact99 («conditional_rule.sum-countably-compact» (X := (sp9)) (Y := (sp10)))
private theorem fact122 : ¬(TopologyByExample.AnticompactSpace (sp3)) :=
  propLogic58 _ _ _ fact103 («conditional_rule.sum-anticompact» (X := (sp9)) (Y := (sp10)))
private theorem fact123 : LocallyCompactSpace (sp10) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.locallyCompactSpace))
private theorem fact124 : LocallyCompactSpace (sp3) :=
  propLogic60 _ _ _ Shared03.fact123 fact123 («conditional_rule.sum-locally-compact» (X := (sp9)) (Y := (sp10)))
private theorem fact125 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic58 _ _ _ fact92 («conditional_rule.sum-coherent» (X := (sp9)) (Y := (sp10)))
private theorem fact126 : ¬(SequentialSpace (sp3)) :=
  propLogic59 _ _ _ Shared03.fact120 («conditional_rule.sum-sequential» (X := (sp9)) (Y := (sp10)))
private theorem fact127 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic59 _ _ _ Shared03.fact121 («conditional_rule.sum-frechet-urysohn» (X := (sp9)) (Y := (sp10)))
private theorem fact128 : ¬(FirstCountableTopology (sp3)) :=
  propLogic59 _ _ _ Shared03.fact119 («conditional_rule.sum-first-countable» (X := (sp9)) (Y := (sp10)))
private theorem fact129 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp3)) :=
  propLogic58 _ _ _ fact112 («conditional_rule.sum-sequentially-discrete» (X := (sp9)) (Y := (sp10)))
private theorem fact130 : ¬(TopologyByExample.CountablyTightSpace (sp3)) :=
  propLogic59 _ _ _ Shared03.fact114 («conditional_rule.sum-countable-tightness» (X := (sp9)) (Y := (sp10)))
private theorem fact131 : T1Space (sp4) :=
  propLogic37 _ _ _ Shared02.fact97 fact84 («conditional_rule.sum-t1» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (sp10)))
private theorem fact132 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp4)) :=
  propLogic36 _ _ _ fact90 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (sp10)))
private theorem fact133 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic36 _ _ _ fact93 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (sp10)))
private theorem fact134 : ¬(TopologyByExample.KCSquare (sp4)) :=
  propLogic36 _ _ _ fact95 («conditional_rule.sum-kc-square» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (sp10)))
private theorem fact135 : ¬(T2Space (sp4)) :=
  propLogic36 _ _ _ fact89 («conditional_rule.sum-t2» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (sp10)))
private theorem fact136 : ¬(CompactSpace (sp4)) :=
  propLogic36 _ _ _ fact100 («conditional_rule.sum-compact» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (sp10)))
private theorem fact137 : ¬(CountablyCompactSpace (sp4)) :=
  propLogic36 _ _ _ fact99 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (sp10)))
private theorem fact138 : ¬(TopologyByExample.AnticompactSpace (sp4)) :=
  propLogic36 _ _ _ fact103 («conditional_rule.sum-anticompact» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (sp10)))
private theorem fact139 : LocallyCompactSpace (sp4) :=
  propLogic37 _ _ _ Shared02.fact119 fact123 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (sp10)))
private theorem fact140 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic36 _ _ _ fact92 («conditional_rule.sum-coherent» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (sp10)))
private theorem fact141 : ¬(SequentialSpace (sp4)) :=
  propLogic38 _ _ _ Shared02.fact101 («conditional_rule.sum-sequential» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (sp10)))
private theorem fact142 : ¬(FrechetUrysohnSpace (sp4)) :=
  propLogic38 _ _ _ Shared02.fact113 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (sp10)))
private theorem fact143 : ¬(FirstCountableTopology (sp4)) :=
  propLogic38 _ _ _ Shared02.fact114 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (sp10)))
private theorem fact144 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp4)) :=
  propLogic36 _ _ _ fact112 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (sp10)))
private theorem fact145 : SecondCountableTopology (sp10) :=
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
private theorem fact146 : TopologyByExample.HereditarilySeparableSpace (sp10) :=
  propLogic3 _ _ fact145 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (sp10)))
private theorem fact147 : TopologyByExample.CountablyTightSpace (sp10) :=
  propLogic3 _ _ fact146 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (sp10)))
private theorem fact148 : TopologyByExample.CountablyTightSpace (sp4) :=
  propLogic37 _ _ _ Shared02.fact109 fact147 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (sp10)))
private theorem fact149 : T1Space (sp1) :=
  propLogic60 _ _ _ Shared03.fact72 fact84 («conditional_rule.sum-t1» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp10)))
private theorem fact150 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp1)) :=
  propLogic58 _ _ _ fact90 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp10)))
private theorem fact151 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic58 _ _ _ fact93 («conditional_rule.sum-kc-space» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp10)))
private theorem fact152 : ¬(TopologyByExample.KCSquare (sp1)) :=
  propLogic58 _ _ _ fact95 («conditional_rule.sum-kc-square» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp10)))
private theorem fact153 : ¬(T2Space (sp1)) :=
  propLogic58 _ _ _ fact89 («conditional_rule.sum-t2» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp10)))
private theorem fact154 : ¬(CompactSpace (sp1)) :=
  propLogic58 _ _ _ fact100 («conditional_rule.sum-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp10)))
private theorem fact155 : ¬(CountablyCompactSpace (sp1)) :=
  propLogic58 _ _ _ fact99 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp10)))
private theorem fact156 : ¬(TopologyByExample.AnticompactSpace (sp1)) :=
  propLogic59 _ _ _ Shared03.fact54 («conditional_rule.sum-anticompact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp10)))
private theorem fact157 : LocallyCompactSpace (sp1) :=
  propLogic60 _ _ _ Shared03.fact68 fact123 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp10)))
private theorem fact158 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic58 _ _ _ fact92 («conditional_rule.sum-coherent» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp10)))
private theorem fact159 : FrechetUrysohnSpace (sp10) :=
  propLogic2 _ _ fact86 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (sp10)))
private theorem fact160 : SequentialSpace (sp10) :=
  propLogic2 _ _ fact159 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (sp10)))
private theorem fact161 : SequentialSpace (sp1) :=
  propLogic60 _ _ _ Shared03.fact58 fact160 («conditional_rule.sum-sequential» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp10)))
private theorem fact162 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic59 _ _ _ Shared03.fact63 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp10)))
private theorem fact163 : ¬(FirstCountableTopology (sp1)) :=
  propLogic59 _ _ _ Shared03.fact64 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp10)))
private theorem fact164 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp1)) :=
  propLogic59 _ _ _ Shared03.fact71 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp10)))
private theorem fact165 : TopologyByExample.CountablyTightSpace (sp1) :=
  propLogic60 _ _ _ Shared03.fact59 fact147 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp10)))
private theorem fact166 : T1Space (sp0) :=
  propLogic73 _ _ _ Shared00.fact258 Shared03.fact223 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))))
private theorem fact167 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp0)) :=
  propLogic74 _ _ _ Shared00.fact260 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))))
private theorem fact168 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic74 _ _ _ Shared00.fact250 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))))
private theorem fact169 : ¬(TopologyByExample.KCSquare (sp0)) :=
  propLogic74 _ _ _ Shared00.fact251 («conditional_rule.sum-kc-square» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))))
private theorem fact170 : ¬(T2Space (sp0)) :=
  propLogic74 _ _ _ Shared00.fact259 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))))
private theorem fact171 : ¬(CompactSpace (sp0)) :=
  propLogic75 _ _ _ Shared03.fact200 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))))
private theorem fact172 : CountablyCompactSpace (sp0) :=
  propLogic73 _ _ _ Shared00.fact247 Shared03.fact206 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))))
private theorem fact173 : ¬(TopologyByExample.AnticompactSpace (sp0)) :=
  propLogic75 _ _ _ Shared03.fact199 («conditional_rule.sum-anticompact» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))))
private theorem fact174 : LocallyCompactSpace (sp0) :=
  propLogic73 _ _ _ Shared00.fact252 Shared03.fact216 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))))
private theorem fact175 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic74 _ _ _ Shared00.fact240 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))))
private theorem fact176 : SequentialSpace (sp0) :=
  propLogic73 _ _ _ Shared00.fact254 Shared03.fact217 («conditional_rule.sum-sequential» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))))
private theorem fact177 : FrechetUrysohnSpace (sp0) :=
  propLogic73 _ _ _ Shared00.fact249 Shared03.fact212 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))))
private theorem fact178 : ¬(FirstCountableTopology (sp0)) :=
  propLogic75 _ _ _ Shared03.fact211 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))))
private theorem fact179 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp0)) :=
  propLogic75 _ _ _ Shared03.fact221 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))))
private theorem fact180 : TopologyByExample.CountablyTightSpace (sp0) :=
  propLogic73 _ _ _ Shared00.fact246 Shared03.fact204 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))))
private theorem fact181 : T1Space (sp6) :=
  propLogic37 _ _ _ Shared03.fact129 Shared02.fact37 («conditional_rule.sum-t1» (X := (sp9)) (Y := (CofiniteTopology ℕ)))
private theorem fact182 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp6)) :=
  propLogic36 _ _ _ Shared02.fact55 («conditional_rule.sum-unique-sequential-limits» (X := (sp9)) (Y := (CofiniteTopology ℕ)))
private theorem fact183 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic36 _ _ _ Shared02.fact39 («conditional_rule.sum-kc-space» (X := (sp9)) (Y := (CofiniteTopology ℕ)))
private theorem fact184 : ¬(TopologyByExample.KCSquare (sp6)) :=
  propLogic36 _ _ _ Shared02.fact52 («conditional_rule.sum-kc-square» (X := (sp9)) (Y := (CofiniteTopology ℕ)))
private theorem fact185 : ¬(T2Space (sp6)) :=
  propLogic36 _ _ _ Shared02.fact51 («conditional_rule.sum-t2» (X := (sp9)) (Y := (CofiniteTopology ℕ)))
private theorem fact186 : CompactSpace (sp6) :=
  propLogic37 _ _ _ Shared03.fact107 Shared02.fact43 («conditional_rule.sum-compact» (X := (sp9)) (Y := (CofiniteTopology ℕ)))
private theorem fact187 : CountablyCompactSpace (sp6) :=
  propLogic37 _ _ _ Shared03.fact115 Shared02.fact48 («conditional_rule.sum-countably-compact» (X := (sp9)) (Y := (CofiniteTopology ℕ)))
private theorem fact188 : ¬(TopologyByExample.AnticompactSpace (sp6)) :=
  propLogic36 _ _ _ Shared02.fact40 («conditional_rule.sum-anticompact» (X := (sp9)) (Y := (CofiniteTopology ℕ)))
private theorem fact189 : LocallyCompactSpace (sp6) :=
  propLogic37 _ _ _ Shared03.fact123 Shared02.fact53 («conditional_rule.sum-locally-compact» (X := (sp9)) (Y := (CofiniteTopology ℕ)))
private theorem fact190 : TopologyByExample.CoherentSpace (sp6) :=
  propLogic37 _ _ _ Shared03.fact106 Shared02.fact42 («conditional_rule.sum-coherent» (X := (sp9)) (Y := (CofiniteTopology ℕ)))
private theorem fact191 : ¬(SequentialSpace (sp6)) :=
  propLogic38 _ _ _ Shared03.fact120 («conditional_rule.sum-sequential» (X := (sp9)) (Y := (CofiniteTopology ℕ)))
private theorem fact192 : ¬(FrechetUrysohnSpace (sp6)) :=
  propLogic38 _ _ _ Shared03.fact121 («conditional_rule.sum-frechet-urysohn» (X := (sp9)) (Y := (CofiniteTopology ℕ)))
private theorem fact193 : ¬(FirstCountableTopology (sp6)) :=
  propLogic38 _ _ _ Shared03.fact119 («conditional_rule.sum-first-countable» (X := (sp9)) (Y := (CofiniteTopology ℕ)))
private theorem fact194 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp6)) :=
  propLogic36 _ _ _ Shared02.fact56 («conditional_rule.sum-sequentially-discrete» (X := (sp9)) (Y := (CofiniteTopology ℕ)))
private theorem fact195 : ¬(TopologyByExample.CountablyTightSpace (sp6)) :=
  propLogic38 _ _ _ Shared03.fact114 («conditional_rule.sum-countable-tightness» (X := (sp9)) (Y := (CofiniteTopology ℕ)))
private theorem fact196 : T1Space (sp7) := TopologyByExample.UltrafilterTopology.t1Space_hyperfilter
private theorem fact197 : TopologyByExample.AnticompactSpace (sp7) := TopologyByExample.UltrafilterTopology.anticompactSpace_hyperfilter
private theorem fact198 : TopologyByExample.KCSpace (sp7) :=
  propLogic35 _ _ _ fact197 fact196 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-space» (X := (sp7)))
private theorem fact199 : TopologyByExample.UniqueSequentialLimitsSpace (sp7) :=
  propLogic2 _ _ fact198 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp7)))
private theorem fact200 : TopologyByExample.KCSquare (sp7) :=
  propLogic8 _ _ _ fact196 fact197 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-square» (X := (sp7)))
private theorem fact201 : ¬(TopologyByExample.SoberSpace (sp7)) := TopologyByExample.DomainTheorySeedValues.freeUltrafilterTopology_not_soberSpace
private theorem fact202 : ¬(T2Space (sp7)) :=
  propLogic16 _ _ fact201 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (sp7)))
private theorem fact203 : ¬(WeaklyLocallyCompactSpace (sp7)) := TopologyByExample.UltrafilterTopology.not_weaklyLocallyCompactSpace_hyperfilter
private theorem fact204 : ¬(CompactSpace (sp7)) :=
  propLogic0 _ _ fact203 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (sp7)))
private theorem fact205 : Countable (sp7) := inferInstance
private theorem fact206 : LindelofSpace (sp7) :=
  propLogic2 _ _ fact205 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (sp7)))
private theorem fact207 : ¬(CountablyCompactSpace (sp7)) :=
  propLogic7 _ _ _ fact206 fact204 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (sp7)))
private theorem fact208 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic0 _ _ fact203 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp7)))
private theorem fact209 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic2 _ _ fact197 (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (sp7)))
private theorem fact210 : TopologyByExample.SequentiallyDiscreteSpace (sp7) :=
  propLogic35 _ _ _ fact197 fact196 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (sp7)))
private theorem fact211 : ¬(DiscreteTopology (sp7)) :=
  propLogic0 _ _ fact203 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (sp7)))
private theorem fact212 : ¬(SequentialSpace (sp7)) :=
  propLogic30 _ _ _ fact210 fact211 (fun _ _ ↦ «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (sp7)))
private theorem fact213 : ¬(FrechetUrysohnSpace (sp7)) :=
  propLogic7 _ _ _ fact210 fact211 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (sp7)))
private theorem fact214 : PreirreducibleSpace (sp7) := TopologyByExample.UltrafilterTopology.preirreducibleSpace_hyperfilter
private theorem fact215 : LocallyConnectedSpace (sp7) :=
  propLogic2 _ _ fact214 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (sp7)))
private theorem fact216 : TopologyByExample.BiconnectedSpace (sp7) := TopologyByExample.UltrafilterTopology.biconnectedSpace
private theorem fact217 : ¬(TopologyByExample.HasDispersionPoint (sp7)) := TopologyByExample.UltrafilterTopology.not_hasDispersionPoint Filter.hyperfilter_le_cofinite
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition218 : Nonempty (sp7) := by
  have h391 : Nonempty (sp7) := by nonempty_of_literal (TopologyByExample.UltrafilterTopology.not_weaklyLocallyCompactSpace_hyperfilter)
  exact h391
private theorem fact219 : ¬(Subsingleton (sp7)) :=
  have _h392 : Nonempty (sp7) := condition218
  propLogic16 _ _ fact217 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-dispersion-point» (X := (sp7)))
private theorem fact220 : ¬(FirstCountableTopology (sp7)) :=
  propLogic76 _ _ _ _ _ fact215 fact196 fact216 fact219 (fun _ _ _ _ ↦ «conditional_rule.first-countable-locally-connected-t1-biconnected-implies-subsingleton» (X := (sp7)))
private theorem fact221 : TopologyByExample.HereditarilySeparableSpace (sp7) :=
  propLogic2 _ _ fact205 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (sp7)))
private theorem fact222 : TopologyByExample.CountablyTightSpace (sp7) :=
  propLogic3 _ _ fact221 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (sp7)))
private theorem fact223 : ∃ o : LinearOrder TopologyByExample.LexicographicIntegerOmegaOne, @OrderTopology TopologyByExample.LexicographicIntegerOmegaOne _ o.toPreorder := TopologyByExample.LexicographicIntegerOmegaOne.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact224 : T2Space TopologyByExample.LexicographicIntegerOmegaOne := by
  first
  | infer_instance
  |
    have h401 : (∃ o : LinearOrder TopologyByExample.LexicographicIntegerOmegaOne, @OrderTopology TopologyByExample.LexicographicIntegerOmegaOne _ o.toPreorder) → (T2Space TopologyByExample.LexicographicIntegerOmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicIntegerOmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LexicographicIntegerOmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LexicographicIntegerOmegaOne)
    have h400 : T2Space TopologyByExample.LexicographicIntegerOmegaOne := propLogic2 (∃ o : LinearOrder TopologyByExample.LexicographicIntegerOmegaOne, @OrderTopology TopologyByExample.LexicographicIntegerOmegaOne _ o.toPreorder) (T2Space TopologyByExample.LexicographicIntegerOmegaOne) fact223 h401
    exact h400
private theorem fact225 : T1Space TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogic3 _ _ fact224 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact226 : TopologyByExample.KCSpace TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogic3 _ _ fact224 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact227 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogic2 _ _ fact226 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact228 : TopologyByExample.KCSquare TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogic3 _ _ fact224 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact229 : ¬(WeaklyLocallyCompactSpace TopologyByExample.LexicographicIntegerOmegaOne) := TopologyByExample.LexicographicIntegerOmegaOne.not_weaklyLocallyCompact
private theorem fact230 : ¬(CompactSpace TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogic0 _ _ fact229 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact231 : ParacompactSpace TopologyByExample.LexicographicIntegerOmegaOne := TopologyByExample.LexicographicIntegerOmegaOne.instParacompactSpace
private theorem fact232 : ¬(CountablyCompactSpace TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogic7 _ _ _ fact231 fact230 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact233 : TopologyByExample.AnticompactSpace TopologyByExample.LexicographicIntegerOmegaOne := TopologyByExample.LexicographicIntegerOmegaOne.instAnticompactSpace
private theorem fact234 : ¬(LocallyCompactSpace TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogic0 _ _ fact229 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact235 : TopologyByExample.CoherentSpace TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogic2 _ _ fact233 (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact236 : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogic33 _ _ fact233 (fun _ ↦ «conditional_rule.anticompact-implies-no-injective-convergent-sequence» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact237 : ¬(AlexandrovDiscrete TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogic0 _ _ fact234 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact238 : ¬(SequentialSpace TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogic77 _ _ _ fact236 fact237 (fun _ h2 ↦ «conditional_rule.sequential-no-injective-convergent-sequence-implies-alexandrov» (X := (TopologyByExample.LexicographicIntegerOmegaOne)) (h2 := h2))
private theorem fact239 : ¬(FrechetUrysohnSpace TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogic0 _ _ fact238 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact240 : ¬(FirstCountableTopology TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogic0 _ _ fact239 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact241 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogic35 _ _ _ fact233 fact225 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact242 : TopologyByExample.RadialSpace TopologyByExample.LexicographicIntegerOmegaOne := by
  first
  | infer_instance
  |
    have h431 : (∃ o : LinearOrder TopologyByExample.LexicographicIntegerOmegaOne, @OrderTopology TopologyByExample.LexicographicIntegerOmegaOne _ o.toPreorder) → (TopologyByExample.RadialSpace TopologyByExample.LexicographicIntegerOmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicIntegerOmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace TopologyByExample.LexicographicIntegerOmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace TopologyByExample.LexicographicIntegerOmegaOne)
    have h430 : TopologyByExample.RadialSpace TopologyByExample.LexicographicIntegerOmegaOne := propLogic2 (∃ o : LinearOrder TopologyByExample.LexicographicIntegerOmegaOne, @OrderTopology TopologyByExample.LexicographicIntegerOmegaOne _ o.toPreorder) (TopologyByExample.RadialSpace TopologyByExample.LexicographicIntegerOmegaOne) fact223 h431
    exact h430
private theorem fact243 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogic41 _ _ _ fact242 fact239 (fun _ _ ↦ «conditional_rule.radial-countable-tightness-implies-frechet-urysohn» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact244 : TopologyByExample.KCSpace (sp9) :=
  propLogic78 _ _ _ _ _ _ _ _ _ _ Shared03.fact96 Shared03.fact98 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact245 : T2Space (sp9) :=
  propLogic79 _ _ _ Shared03.fact96 Shared03.fact109 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OpenLongRay)))
private theorem fact246 : TopologyByExample.KCSquare (sp9) :=
  propLogic3 _ _ fact245 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (sp9)))
-- 000000000000000: sum(johnstone-dcpo, double-ultrafilter)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness0 : (¬(T1Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(T2Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(CompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) := ⟨fact2, fact4, fact5, fact6, fact7, fact9, fact13, fact14, fact17, fact18, fact19, fact20, fact21, fact24, fact25⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises0 : Core.studyRow ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)) = (fun i ↦ (0 : Nat).testBit i.val) :=
  Core.mk_realises 0 (dec_false fact2) (dec_false fact4) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_false fact9) (dec_false fact13) (dec_false fact14) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false fact24) (dec_false fact25)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow0 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (0 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)), inferInstance, realises0⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 0 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact9)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact13)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact14)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact17)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact18)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact19)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact20)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact21)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact24)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact25))
-- 000000000111101: hofmann-lawson-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness9 : (¬(T1Space TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.KCSquare TopologyByExample.HofmannLawsonSpace)) ∧ (¬(T2Space TopologyByExample.HofmannLawsonSpace)) ∧ (¬(CompactSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(CountablyCompactSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.AnticompactSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.HofmannLawsonSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.HofmannLawsonSpace) ∧ (SequentialSpace TopologyByExample.HofmannLawsonSpace) ∧ (FrechetUrysohnSpace TopologyByExample.HofmannLawsonSpace) ∧ (FirstCountableTopology TopologyByExample.HofmannLawsonSpace) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.HofmannLawsonSpace)) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.HofmannLawsonSpace) := ⟨fact27, fact28, fact31, fact32, fact33, fact34, fact37, fact44, fact41, fact45, fact40, fact39, fact38, fact47, fact49⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises9 : Core.studyRow (TopologyByExample.HofmannLawsonSpace) = (fun i ↦ (24064 : Nat).testBit i.val) :=
  Core.mk_realises 24064 (dec_false fact27) (dec_false fact28) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_false fact37) (dec_false fact44) (dec_false fact41) (dec_true fact45) (dec_true fact40) (dec_true fact39) (dec_true fact38) (dec_false fact47) (dec_true fact49)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow9 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (24064 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.HofmannLawsonSpace), inferInstance, realises9⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.HofmannLawsonSpace)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.HofmannLawsonSpace), inferInstance, ?_⟩
    exact Core.mk_realises 24064 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact27)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact28)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact31)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact32)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact33)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact34)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact37)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact44)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact41)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact45)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact40)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact39)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr fact38)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact47)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact49))
-- 000000100011101: sum(multi-fan, left-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness27 : (¬(T1Space ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.LeftRay)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.LeftRay)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.LeftRay)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.LeftRay)))) ∧ (¬(T2Space ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.LeftRay)))) ∧ (¬(CompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.LeftRay)))) ∧ (CountablyCompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.LeftRay))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.LeftRay)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.LeftRay)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.LeftRay)))) ∧ (SequentialSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.LeftRay))) ∧ (FrechetUrysohnSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.LeftRay))) ∧ (FirstCountableTopology ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.LeftRay))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.LeftRay)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.LeftRay))) := ⟨fact51, fact53, fact55, fact57, fact59, fact63, fact66, fact70, fact71, fact72, fact76, fact77, fact78, fact81, fact83⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises27 : Core.studyRow ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.LeftRay)) = (fun i ↦ (23616 : Nat).testBit i.val) :=
  Core.mk_realises 23616 (dec_false fact51) (dec_false fact53) (dec_false fact55) (dec_false fact57) (dec_false fact59) (dec_false fact63) (dec_true fact66) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_true fact76) (dec_true fact77) (dec_true fact78) (dec_false fact81) (dec_true fact83)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow27 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (23616 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.MultiFan) ⊕ (TopologyByExample.LeftRay)), inferInstance, realises27⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.LeftRay))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.LeftRay)), inferInstance, ?_⟩
    exact Core.mk_realises 23616 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact51)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact53)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact55)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact57)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact59)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact63)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact66)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact70)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact71)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact72)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact76)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact77)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr fact78)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact81)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact83))
-- 100000000000000: sum(novak-space, line-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness66 : (T1Space ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(T2Space ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(CompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(SequentialSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.LineWithOrigins Bool)))) := ⟨fact85, fact91, fact94, fact96, fact97, fact101, fact102, fact104, fact105, fact106, fact107, fact108, fact109, fact113, fact114⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises66 : Core.studyRow ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.LineWithOrigins Bool)) = (fun i ↦ (1 : Nat).testBit i.val) :=
  Core.mk_realises 1 (dec_true fact85) (dec_false fact91) (dec_false fact94) (dec_false fact96) (dec_false fact97) (dec_false fact101) (dec_false fact102) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact113) (dec_false fact114)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow66 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (1 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.LineWithOrigins Bool)), inferInstance, realises66⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.LineWithOrigins Bool))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.LineWithOrigins Bool)), inferInstance, ?_⟩
    exact Core.mk_realises 1 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact85)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact91)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact94)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact96)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact97)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact101)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact102)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact104)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact105)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact106)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact107)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact108)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact109)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact113)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact114))
-- 100000001000000: sum(long-circle, line-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness76 : (T1Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.KCSquare ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(CompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(CountablyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.AnticompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (LocallyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(SequentialSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(FrechetUrysohnSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool)))) := ⟨fact115, fact116, fact117, fact118, fact119, fact120, fact121, fact122, fact124, fact125, fact126, fact127, fact128, fact129, fact130⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises76 : Core.studyRow ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool)) = (fun i ↦ (257 : Nat).testBit i.val) :=
  Core.mk_realises 257 (dec_true fact115) (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_true fact124) (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow76 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (257 : Nat).testBit i.val) := by
  first
  | exact ⟨((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool)), inferInstance, realises76⟩
  | let smallEquiv := (equivShrink.{0} ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool)), inferInstance, ?_⟩
    exact Core.mk_realises 257 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact115)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact116)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact117)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact118)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact119)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact120)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact121)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact122)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact124)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact125)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact126)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact127)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact128)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact129)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact130))
-- 100000001000001: sum(noetherian-mad, line-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness77 : (T1Space ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(T2Space ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(CompactSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (LocallyCompactSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(SequentialSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.LineWithOrigins Bool))) := ⟨fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact148⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises77 : Core.studyRow ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)) = (fun i ↦ (16641 : Nat).testBit i.val) :=
  Core.mk_realises 16641 (dec_true fact131) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_true fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_true fact148)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow77 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16641 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)), inferInstance, realises77⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.LineWithOrigins Bool))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)), inferInstance, ?_⟩
    exact Core.mk_realises 16641 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact131)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact132)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact133)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact134)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact135)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact136)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact137)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact138)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact139)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact140)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact141)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact142)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact143)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact144)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact148))
-- 100000001010001: sum(franklin-compact, line-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness78 : (T1Space ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(T2Space ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(CompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (LocallyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (SequentialSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool))) := ⟨fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact161, fact162, fact163, fact164, fact165⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises78 : Core.studyRow ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)) = (fun i ↦ (17665 : Nat).testBit i.val) :=
  Core.mk_realises 17665 (dec_true fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_true fact157) (dec_false fact158) (dec_true fact161) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_true fact165)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow78 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17665 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)), inferInstance, realises78⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)), inferInstance, ?_⟩
    exact Core.mk_realises 17665 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact149)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact150)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact151)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact152)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact153)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact154)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact155)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact156)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact157)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact158)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact161)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact162)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact163)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact164)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact165))
-- 100000001011101: line-two-origins
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness80 : (T1Space (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.KCSquare (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(T2Space (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(CompactSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(CountablyCompactSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.AnticompactSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (LocallyCompactSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (SequentialSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (FrechetUrysohnSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (FirstCountableTopology (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.LineWithOrigins Bool)) := ⟨fact84, fact90, fact93, fact95, fact89, fact100, fact99, fact103, fact123, fact92, fact160, fact159, fact86, fact112, fact147⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises80 : Core.studyRow (TopologyByExample.LineWithOrigins Bool) = (fun i ↦ (23809 : Nat).testBit i.val) :=
  Core.mk_realises 23809 (dec_true fact84) (dec_false fact90) (dec_false fact93) (dec_false fact95) (dec_false fact89) (dec_false fact100) (dec_false fact99) (dec_false fact103) (dec_true fact123) (dec_false fact92) (dec_true fact160) (dec_true fact159) (dec_true fact86) (dec_false fact112) (dec_true fact147)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow80 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (23809 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.LineWithOrigins Bool), inferInstance, realises80⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.LineWithOrigins Bool)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.LineWithOrigins Bool), inferInstance, ?_⟩
    exact Core.mk_realises 23809 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact84)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact90)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact93)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact95)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact89)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact100)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact99)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact103)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact123)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact92)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact160)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact159)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr fact86)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact112)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact147))
-- 100000101011001: sum(telophase, sum(long-ray, fort-two-to-c))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness99 : (T1Space ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))))) ∧ (CountablyCompactSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))))) ∧ (SequentialSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space)))) := ⟨fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises99 : Core.studyRow ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))) = (fun i ↦ (19777 : Nat).testBit i.val) :=
  Core.mk_realises 19777 (dec_true fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_true fact172) (dec_false fact173) (dec_true fact174) (dec_false fact175) (dec_true fact176) (dec_true fact177) (dec_false fact178) (dec_false fact179) (dec_true fact180)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow99 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (19777 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))), inferInstance, realises99⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space)))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))), inferInstance, ?_⟩
    exact Core.mk_realises 19777 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact166)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact167)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact168)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact169)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact170)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact171)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact172)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact173)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact174)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact175)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact176)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact177)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact178)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact179)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact180))
-- 100001101100000: sum(long-circle, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness121 : (T1Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSquare ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))) ∧ (CountablyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.AnticompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SequentialSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(FrechetUrysohnSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ)))) := ⟨fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises121 : Core.studyRow ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (865 : Nat).testBit i.val) :=
  Core.mk_realises 865 (dec_true fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_true fact186) (dec_true fact187) (dec_false fact188) (dec_true fact189) (dec_true fact190) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow121 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (865 : Nat).testBit i.val) := by
  first
  | exact ⟨((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ)), inferInstance, realises121⟩
  | let smallEquiv := (equivShrink.{0} ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ)), inferInstance, ?_⟩
    exact Core.mk_realises 865 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact181)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact182)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact183)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact184)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact185)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact186)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact187)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact188)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact189)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact190)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact191)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact192)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact193)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact194)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact195))
-- 111100010100011: free-ultrafilter-topology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness177 : (T1Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (TopologyByExample.KCSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (TopologyByExample.KCSquare (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (¬(T2Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(CountablyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.AnticompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (¬(LocallyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (¬(SequentialSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) := ⟨fact196, fact199, fact198, fact200, fact202, fact204, fact207, fact197, fact208, fact209, fact212, fact213, fact220, fact210, fact222⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises177 : Core.studyRow (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) = (fun i ↦ (25231 : Nat).testBit i.val) :=
  Core.mk_realises 25231 (dec_true fact196) (dec_true fact199) (dec_true fact198) (dec_true fact200) (dec_false fact202) (dec_false fact204) (dec_false fact207) (dec_true fact197) (dec_false fact208) (dec_true fact209) (dec_false fact212) (dec_false fact213) (dec_false fact220) (dec_true fact210) (dec_true fact222)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow177 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (25231 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)), inferInstance, realises177⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)), inferInstance, ?_⟩
    exact Core.mk_realises 25231 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact196)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact199)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact198)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact200)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact202)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact204)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact207)) (dec_true ((TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph).mpr fact197)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact208)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact209)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact212)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact213)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact220)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr fact210)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact222))
-- 111110010100010: lexicographic-integer-omega-one
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness196 : (T1Space TopologyByExample.LexicographicIntegerOmegaOne) ∧ (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.LexicographicIntegerOmegaOne) ∧ (TopologyByExample.KCSpace TopologyByExample.LexicographicIntegerOmegaOne) ∧ (TopologyByExample.KCSquare TopologyByExample.LexicographicIntegerOmegaOne) ∧ (T2Space TopologyByExample.LexicographicIntegerOmegaOne) ∧ (¬(CompactSpace TopologyByExample.LexicographicIntegerOmegaOne)) ∧ (¬(CountablyCompactSpace TopologyByExample.LexicographicIntegerOmegaOne)) ∧ (TopologyByExample.AnticompactSpace TopologyByExample.LexicographicIntegerOmegaOne) ∧ (¬(LocallyCompactSpace TopologyByExample.LexicographicIntegerOmegaOne)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.LexicographicIntegerOmegaOne) ∧ (¬(SequentialSpace TopologyByExample.LexicographicIntegerOmegaOne)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.LexicographicIntegerOmegaOne)) ∧ (¬(FirstCountableTopology TopologyByExample.LexicographicIntegerOmegaOne)) ∧ (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LexicographicIntegerOmegaOne) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicIntegerOmegaOne)) := ⟨fact225, fact227, fact226, fact228, fact224, fact230, fact232, fact233, fact234, fact235, fact238, fact239, fact240, fact241, fact243⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises196 : Core.studyRow (TopologyByExample.LexicographicIntegerOmegaOne) = (fun i ↦ (8863 : Nat).testBit i.val) :=
  Core.mk_realises 8863 (dec_true fact225) (dec_true fact227) (dec_true fact226) (dec_true fact228) (dec_true fact224) (dec_false fact230) (dec_false fact232) (dec_true fact233) (dec_false fact234) (dec_true fact235) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_true fact241) (dec_false fact243)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow196 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (8863 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.LexicographicIntegerOmegaOne), inferInstance, realises196⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.LexicographicIntegerOmegaOne)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.LexicographicIntegerOmegaOne), inferInstance, ?_⟩
    exact Core.mk_realises 8863 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact225)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact227)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact226)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact228)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr fact224)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact230)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact232)) (dec_true ((TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph).mpr fact233)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact234)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact235)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact238)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact239)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact240)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr fact241)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact243))
-- 111111101100000: long-circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness212 : (T1Space (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.UniqueSequentialLimitsSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.KCSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.KCSquare (OnePoint TopologyByExample.OpenLongRay)) ∧ (T2Space (OnePoint TopologyByExample.OpenLongRay)) ∧ (CompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (CountablyCompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(TopologyByExample.AnticompactSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (LocallyCompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.CoherentSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(SequentialSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OpenLongRay))) := ⟨Shared03.fact129, Shared03.fact130, fact244, fact246, fact245, Shared03.fact107, Shared03.fact115, Shared03.fact105, Shared03.fact123, Shared03.fact106, Shared03.fact120, Shared03.fact121, Shared03.fact119, Shared03.fact128, Shared03.fact114⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises212 : Core.studyRow (OnePoint TopologyByExample.OpenLongRay) = (fun i ↦ (895 : Nat).testBit i.val) :=
  Core.mk_realises 895 (dec_true Shared03.fact129) (dec_true Shared03.fact130) (dec_true fact244) (dec_true fact246) (dec_true fact245) (dec_true Shared03.fact107) (dec_true Shared03.fact115) (dec_false Shared03.fact105) (dec_true Shared03.fact123) (dec_true Shared03.fact106) (dec_false Shared03.fact120) (dec_false Shared03.fact121) (dec_false Shared03.fact119) (dec_false Shared03.fact128) (dec_false Shared03.fact114)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow212 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (895 : Nat).testBit i.val) := by
  first
  | exact ⟨(OnePoint TopologyByExample.OpenLongRay), inferInstance, realises212⟩
  | let smallEquiv := (equivShrink.{0} (OnePoint TopologyByExample.OpenLongRay)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (OnePoint TopologyByExample.OpenLongRay), inferInstance, ?_⟩
    exact Core.mk_realises 895 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared03.fact129)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr Shared03.fact130)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact244)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact246)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr fact245)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared03.fact107)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared03.fact115)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact105)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr Shared03.fact123)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared03.fact106)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact120)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact121)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr Shared03.fact119)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact128)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact114))
-- 111111101110001: franklin-compact
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness214 : (T1Space TopologyByExample.FranklinCompact.Space) ∧ (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.FranklinCompact.Space) ∧ (TopologyByExample.KCSpace TopologyByExample.FranklinCompact.Space) ∧ (TopologyByExample.KCSquare TopologyByExample.FranklinCompact.Space) ∧ (T2Space TopologyByExample.FranklinCompact.Space) ∧ (CompactSpace TopologyByExample.FranklinCompact.Space) ∧ (CountablyCompactSpace TopologyByExample.FranklinCompact.Space) ∧ (¬(TopologyByExample.AnticompactSpace TopologyByExample.FranklinCompact.Space)) ∧ (LocallyCompactSpace TopologyByExample.FranklinCompact.Space) ∧ (TopologyByExample.CoherentSpace TopologyByExample.FranklinCompact.Space) ∧ (SequentialSpace TopologyByExample.FranklinCompact.Space) ∧ (¬(FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space)) ∧ (¬(FirstCountableTopology TopologyByExample.FranklinCompact.Space)) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FranklinCompact.Space)) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space) := ⟨Shared03.fact72, Shared03.fact73, Shared03.fact56, Shared03.fact65, Shared03.fact55, Shared03.fact50, Shared03.fact60, Shared03.fact54, Shared03.fact68, Shared03.fact57, Shared03.fact58, Shared03.fact63, Shared03.fact64, Shared03.fact71, Shared03.fact59⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises214 : Core.studyRow (TopologyByExample.FranklinCompact.Space) = (fun i ↦ (18303 : Nat).testBit i.val) :=
  Core.mk_realises 18303 (dec_true Shared03.fact72) (dec_true Shared03.fact73) (dec_true Shared03.fact56) (dec_true Shared03.fact65) (dec_true Shared03.fact55) (dec_true Shared03.fact50) (dec_true Shared03.fact60) (dec_false Shared03.fact54) (dec_true Shared03.fact68) (dec_true Shared03.fact57) (dec_true Shared03.fact58) (dec_false Shared03.fact63) (dec_false Shared03.fact64) (dec_false Shared03.fact71) (dec_true Shared03.fact59)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow214 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (18303 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.FranklinCompact.Space), inferInstance, realises214⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.FranklinCompact.Space)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.FranklinCompact.Space), inferInstance, ?_⟩
    exact Core.mk_realises 18303 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared03.fact72)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr Shared03.fact73)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr Shared03.fact56)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr Shared03.fact65)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr Shared03.fact55)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared03.fact50)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared03.fact60)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact54)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr Shared03.fact68)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared03.fact57)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr Shared03.fact58)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact63)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr Shared03.fact64)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact71)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared03.fact59))
end TopologyByExample.Slices.WeakSeparation.Witnesses
