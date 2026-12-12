/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.WeakSeparation.WitnessCore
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
public import TopologyByExample.Spaces.ArensFort
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CoherentFan
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DoubleUltrafilter
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.OpcArensFort
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.TightNovak
public import TopologyByExample.Spaces.Torus
public import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Connectedness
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
public import TopologyByExample.Theorems.DomainTheorySeedValues
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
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
public import TopologyByExample.Theorems.MultipleOriginArcs
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesProperties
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
Generated shared intermediate witness facts (shard 02).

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
namespace TopologyByExample.Slices.WeakSeparation.Witnesses.Shared02
open TopologyByExample.Slices.WeakSeparation.Witnesses.Core
theorem fact0 : T1Space TopologyByExample.CoherentFan := TopologyByExample.CoherentFan.instT1Space
theorem fact1 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CoherentFan) := TopologyByExample.CoherentFan.not_uniqueSequentialLimitsSpace
theorem fact2 : ¬(TopologyByExample.KCSpace TopologyByExample.CoherentFan) :=
  propLogic2 _ _ fact1 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.CoherentFan)))
theorem fact3 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.CoherentFan) :=
  propLogic8 _ _ _ fact0 fact2 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-space» (X := (TopologyByExample.CoherentFan)))
theorem fact4 : TopologyByExample.CoherentSpace TopologyByExample.CoherentFan := TopologyByExample.CoherentFan.instCoherentSpace
theorem fact5 : CompactSpace TopologyByExample.CoherentFan := TopologyByExample.CoherentFan.instCompactSpace
theorem fact6 : FirstCountableTopology TopologyByExample.CoherentFan := TopologyByExample.CoherentFan.instFirstCountableTopology
theorem fact7 : FrechetUrysohnSpace TopologyByExample.CoherentFan :=
  propLogic0 _ _ fact6 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.CoherentFan)))
theorem fact8 : SequentialSpace TopologyByExample.CoherentFan :=
  propLogic0 _ _ fact7 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CoherentFan)))
theorem fact9 : TopologyByExample.CountablyTightSpace TopologyByExample.CoherentFan :=
  propLogic1 _ _ fact8 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CoherentFan)))
theorem fact10 : CountablyCompactSpace TopologyByExample.CoherentFan :=
  propLogic0 _ _ fact5 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CoherentFan)))
theorem fact11 : ¬(TopologyByExample.KCSquare TopologyByExample.CoherentFan) :=
  propLogic9 _ _ fact2 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.CoherentFan)))
theorem fact12 : ¬(LocallyCompactSpace TopologyByExample.CoherentFan) := TopologyByExample.CoherentFan.not_locallyCompactSpace
theorem fact13 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CoherentFan) :=
  propLogic2 _ _ fact1 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-unique-sequential-limits» (X := (TopologyByExample.CoherentFan)))
theorem fact14 : ¬(T2Space TopologyByExample.CoherentFan) :=
  propLogic9 _ _ fact2 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.CoherentFan)))
theorem fact15 : ¬(TopologyByExample.CoherentSpace TopologyByExample.DoubleUltrafilter.Space) := TopologyByExample.DoubleUltrafilter.not_coherentSpace
theorem fact16 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.DoubleUltrafilter.Space) :=
  propLogic2 _ _ fact15 (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.DoubleUltrafilter.Space)))
theorem fact17 : TopologyByExample.ContainsBetaNat TopologyByExample.DoubleUltrafilter.Space := TopologyByExample.DoubleUltrafilter.containsBetaNat
theorem fact18 : ¬(Cardinal.mk TopologyByExample.DoubleUltrafilter.Space ≤ Cardinal.continuum) :=
  propLogic47 _ _ fact17 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.DoubleUltrafilter.Space)))
theorem fact19 : CompactSpace TopologyByExample.DoubleUltrafilter.Space := TopologyByExample.DoubleUltrafilter.compactSpace
theorem fact20 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.DoubleUltrafilter.Space) :=
  propLogic20 _ _ fact17 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.DoubleUltrafilter.Space)))
theorem fact21 : CountablyCompactSpace TopologyByExample.DoubleUltrafilter.Space :=
  propLogic0 _ _ fact19 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.DoubleUltrafilter.Space)))
theorem fact22 : T1Space TopologyByExample.DoubleUltrafilter.Space := TopologyByExample.DoubleUltrafilter.t1Space
theorem fact23 : ¬(FirstCountableTopology TopologyByExample.DoubleUltrafilter.Space) :=
  propLogic21 _ _ _ _ fact19 fact22 fact18 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (TopologyByExample.DoubleUltrafilter.Space)))
theorem fact24 : ¬(SequentialSpace TopologyByExample.DoubleUltrafilter.Space) :=
  propLogic9 _ _ fact20 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.DoubleUltrafilter.Space)))
theorem fact25 : ¬(FrechetUrysohnSpace TopologyByExample.DoubleUltrafilter.Space) :=
  propLogic2 _ _ fact24 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.DoubleUltrafilter.Space)))
theorem fact26 : ¬(TopologyByExample.KCSpace TopologyByExample.DoubleUltrafilter.Space) :=
  propLogic9 _ _ fact15 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.DoubleUltrafilter.Space)))
theorem fact27 : ¬(TopologyByExample.KCSquare TopologyByExample.DoubleUltrafilter.Space) :=
  propLogic9 _ _ fact26 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.DoubleUltrafilter.Space)))
theorem fact28 : LocallyCompactSpace TopologyByExample.DoubleUltrafilter.Space := TopologyByExample.DoubleUltrafilter.locallyCompactSpace
theorem fact29 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DoubleUltrafilter.Space := TopologyByExample.DoubleUltrafilter.sequentiallyDiscreteSpace
theorem fact30 : ¬(T2Space TopologyByExample.DoubleUltrafilter.Space) :=
  propLogic9 _ _ fact26 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.DoubleUltrafilter.Space)))
theorem fact31 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.DoubleUltrafilter.Space :=
  propLogic0 _ _ fact29 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-unique-sequential-limits» (X := (TopologyByExample.DoubleUltrafilter.Space)))
theorem fact32 : AlexandrovDiscrete (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact33 : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  have h43 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h43
  have h44 : Nontrivial (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h43
    exact (TopologyByExample.nontrivial_of_uncountable X))
  let : Nontrivial (WithDiscreteTopology ℝ) := h44
  have h45 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h43
    let h_nontrivial := h44
    exact (inferInstance))
  let : Nonempty (WithDiscreteTopology ℝ) := h45
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h43
    let h_nontrivial := h44
    let h_nonempty := h45
    exact (inferInstance))
theorem fact34 : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact35 : SigmaCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact34 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact36 : ¬(Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  have h51 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h51
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h51
    exact (not_countable))
theorem fact37 : ¬(TopologyByExample.AnticompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic8 _ _ _ fact35 fact36 (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact38 : FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact32 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact39 : FrechetUrysohnSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact38 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact40 : SequentialSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact39 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact41 : TopologyByExample.CountablyTightSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact40 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact42 : CountablyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact34 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact43 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic20 _ _ fact33 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact44 : ¬(Finite (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic9 _ _ fact36 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact45 : ¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic10 _ _ _ fact32 fact43 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact46 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic9 _ _ fact45 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact47 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic2 _ _ fact46 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact48 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact33 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact49 : ¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic48 _ _ _ _ _ fact34 fact48 fact38 fact36 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact50 : ¬(TopologyByExample.KCSquare (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic7 _ _ _ fact34 fact49 (fun _ _ ↦ «conditional_rule.compact-kc-square-implies-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact51 : LocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact32 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact52 : TopologyByExample.UltraconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact53 : SeqCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic5 _ _ _ fact34 fact52 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact54 : ¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic30 _ _ _ fact53 fact44 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact55 : CompactSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.compactSpace
theorem fact56 : SigmaCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic0 _ _ fact55 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact57 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_hereditarilySeparableSpace
theorem fact58 : ¬(Countable TopologyByExample.FranklinCompact.Space) :=
  propLogic2 _ _ fact57 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact59 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic8 _ _ _ fact56 fact58 (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact60 : T2Space TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.t2Space
theorem fact61 : TopologyByExample.KCSpace TopologyByExample.FranklinCompact.Space :=
  propLogic1 _ _ fact60 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact62 : TopologyByExample.CoherentSpace TopologyByExample.FranklinCompact.Space :=
  propLogic1 _ _ fact61 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact63 : SequentialSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.sequentialSpace
theorem fact64 : TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space :=
  propLogic1 _ _ fact63 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact65 : CountablyCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic0 _ _ fact55 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact66 : ¬(TopologyByExample.DyadicSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_dyadicSpace
theorem fact67 : ¬(Finite TopologyByExample.FranklinCompact.Space) :=
  propLogic6 _ _ _ fact60 fact66 (fun _ _ ↦ «conditional_rule.finite-t2-implies-dyadic» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact68 : ¬(FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_frechetUrysohnSpace
theorem fact69 : ¬(FirstCountableTopology TopologyByExample.FranklinCompact.Space) :=
  propLogic2 _ _ fact68 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact70 : TopologyByExample.KCSquare TopologyByExample.FranklinCompact.Space :=
  propLogic1 _ _ fact60 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact71 : WeaklyLocallyCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic0 _ _ fact55 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact72 : RegularSpace TopologyByExample.FranklinCompact.Space :=
  propLogic22 _ _ _ fact60 fact71 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact73 : LocallyCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic22 _ _ _ fact72 fact71 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact74 : TopologyByExample.ScatteredSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.scatteredSpace
theorem fact75 : SeqCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic11 _ _ _ fact55 fact74 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact76 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic30 _ _ _ fact75 fact67 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact77 : T1Space TopologyByExample.FranklinCompact.Space :=
  propLogic1 _ _ fact60 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact78 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.FranklinCompact.Space :=
  propLogic0 _ _ fact61 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact79 : T2Space TopologyByExample.ArensFort := TopologyByExample.ArensFort.instT2Space
theorem fact80 : T1Space TopologyByExample.ArensFort :=
  propLogic1 _ _ fact79 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ArensFort)))
theorem fact81 : T1Space (OnePoint TopologyByExample.ArensFort) :=
  propLogic42 _ _ fact80 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.ArensFort)))
theorem fact82 : ¬(TopologyByExample.KCSpace (OnePoint TopologyByExample.ArensFort)) := TopologyByExample.DomainTheorySeedValues.opcArensFort_not_kcSpace
theorem fact83 : ¬(TopologyByExample.AnticompactSpace (OnePoint TopologyByExample.ArensFort)) :=
  propLogic8 _ _ _ fact81 fact82 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-space» (X := (OnePoint TopologyByExample.ArensFort)))
theorem fact84 : TopologyByExample.CoherentSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic35 _ _ _ _ _ _ _ _ _ _ fact79 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ArensFort)))
theorem fact85 : CompactSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic36 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.ArensFort)))
theorem fact86 : Countable TopologyByExample.ArensFort := inferInstance
theorem fact87 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.ArensFort :=
  propLogic0 _ _ fact86 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.ArensFort)))
theorem fact88 : TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic42 _ _ fact87 («conditional_rule.one-point-compactification-hereditarily-separable» (X := (TopologyByExample.ArensFort)))
theorem fact89 : TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic1 _ _ fact88 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (OnePoint TopologyByExample.ArensFort)))
theorem fact90 : CountablyCompactSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic0 _ _ fact85 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint TopologyByExample.ArensFort)))
theorem fact91 : ¬(SequentialSpace TopologyByExample.ArensFort) := TopologyByExample.ArensFort.not_sequentialSpace
theorem fact92 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.ArensFort) :=
  propLogic7 _ _ _ fact86 fact91 (fun _ _ ↦ «conditional_rule.countable-scott-implies-sequential» (X := (TopologyByExample.ArensFort)))
theorem fact93 : ¬(Finite TopologyByExample.ArensFort) :=
  propLogic2 _ _ fact92 (fun _ ↦ «conditional_rule.finite-implies-scott» (X := (TopologyByExample.ArensFort)))
theorem fact94 : ¬(Finite (OnePoint TopologyByExample.ArensFort)) :=
  propLogic49 _ _ fact93 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.ArensFort)))
theorem fact95 : ¬(FrechetUrysohnSpace TopologyByExample.ArensFort) :=
  propLogic2 _ _ fact91 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ArensFort)))
theorem fact96 : ¬(FirstCountableTopology TopologyByExample.ArensFort) :=
  propLogic2 _ _ fact95 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ArensFort)))
theorem fact97 : ¬(FirstCountableTopology (OnePoint TopologyByExample.ArensFort)) :=
  propLogic41 _ _ fact96 («conditional_rule.one-point-compactification-first-countable» (X := (TopologyByExample.ArensFort)))
theorem fact98 : ¬(FrechetUrysohnSpace (OnePoint TopologyByExample.ArensFort)) :=
  propLogic41 _ _ fact95 («conditional_rule.one-point-compactification-frechet-urysohn-reflection» (X := (TopologyByExample.ArensFort)))
theorem fact99 : ¬(TopologyByExample.KCSquare (OnePoint TopologyByExample.ArensFort)) :=
  propLogic9 _ _ fact82 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (OnePoint TopologyByExample.ArensFort)))
theorem fact100 : TopologyByExample.AnticompactSpace TopologyByExample.ArensFort := ⟨fun _ h ↦ TopologyByExample.ArensFort.finite_of_isCompact h⟩
theorem fact101 : ¬(ExtremallyDisconnected TopologyByExample.ArensFort) := TopologyByExample.ArensFort.not_extremallyDisconnected
theorem fact102 : ¬(DiscreteTopology TopologyByExample.ArensFort) :=
  propLogic2 _ _ fact101 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.ArensFort)))
theorem fact103 : ¬(WeaklyLocallyCompactSpace TopologyByExample.ArensFort) :=
  propLogic3 _ _ _ _ fact100 fact80 fact102 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (TopologyByExample.ArensFort)))
theorem fact104 : ¬(LocallyCompactSpace TopologyByExample.ArensFort) :=
  propLogic2 _ _ fact103 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.ArensFort)))
theorem fact105 : ¬(LocallyCompactSpace (OnePoint TopologyByExample.ArensFort)) :=
  propLogic50 _ _ _ _ _ _ _ _ _ _ fact104 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ArensFort)))
theorem fact106 : TopologyByExample.ScatteredSpace TopologyByExample.ArensFort := TopologyByExample.ArensFort.scatteredSpace
theorem fact107 : TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic42 _ _ fact106 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.ArensFort)))
theorem fact108 : ¬(SequentialSpace (OnePoint TopologyByExample.ArensFort)) :=
  propLogic41 _ _ fact91 («conditional_rule.one-point-compactification-sequential-reflection» (X := (TopologyByExample.ArensFort)))
theorem fact109 : SeqCompactSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic11 _ _ _ fact85 fact107 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (OnePoint TopologyByExample.ArensFort)))
theorem fact110 : ¬(TopologyByExample.SequentiallyDiscreteSpace (OnePoint TopologyByExample.ArensFort)) :=
  propLogic30 _ _ _ fact109 fact94 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (OnePoint TopologyByExample.ArensFort)))
theorem fact111 : ¬(T2Space (OnePoint TopologyByExample.ArensFort)) :=
  propLogic51 _ _ _ fact103 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.ArensFort)))
theorem fact112 : TopologyByExample.KCSpace TopologyByExample.ArensFort :=
  propLogic1 _ _ fact79 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.ArensFort)))
theorem fact113 : TopologyByExample.UniqueSequentialLimitsSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic43 _ _ fact112 («conditional_rule.one-point-compactification-kc-implies-unique-sequential-limits» (X := (TopologyByExample.ArensFort)))
theorem fact114 : TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.eberleinCompactSpace
theorem fact115 : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact114 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact116 : CompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact115 (fun _ ↦ «conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact117 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) := TopologyByExample.FortTwoToC.not_weightAtMostContinuum
theorem fact118 : ¬(SecondCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic2 _ _ fact117 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact119 : ¬(Finite TopologyByExample.FortTwoToC.Space) :=
  propLogic2 _ _ fact118 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact120 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic31 _ _ _ fact116 fact119 (fun _ _ ↦ «conditional_rule.anticompact-compact-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact121 : ¬(TopologyByExample.AnticompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))) :=
  propLogic25 _ _ _ fact120 («conditional_rule.sum-anticompact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact122 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
theorem fact123 : ¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))) :=
  propLogic27 _ _ _ fact122 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact124 : FirstCountableTopology TopologyByExample.LongRay := TopologyByExample.LongRay.instFirstCountableTopology
theorem fact125 : FrechetUrysohnSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact124 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.LongRay)))
theorem fact126 : SequentialSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact125 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.LongRay)))
theorem fact127 : TopologyByExample.CountablyTightSpace TopologyByExample.LongRay :=
  propLogic1 _ _ fact126 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.LongRay)))
theorem fact128 : FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact115 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact129 : SequentialSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact128 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact130 : TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact129 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact131 : TopologyByExample.CountablyTightSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space)) :=
  propLogic24 _ _ _ fact127 fact130 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact132 : SeqCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instSeqCompactSpace
theorem fact133 : CountablyCompactSpace TopologyByExample.LongRay :=
  propLogic1 _ _ fact132 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongRay)))
theorem fact134 : CountablyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact116 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact135 : CountablyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space)) :=
  propLogic24 _ _ _ fact133 fact134 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact136 : T2Space TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact115 (fun _ ↦ «conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact137 : TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.scatteredSpace
theorem fact138 : ¬(Countable TopologyByExample.FortTwoToC.Space) :=
  propLogic2 _ _ fact117 (fun _ ↦ «conditional_rule.countable-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact139 : ¬(FirstCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic32 _ _ _ _ _ fact116 fact136 fact137 fact138 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact140 : ¬(FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))) :=
  propLogic25 _ _ _ fact139 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact141 : FrechetUrysohnSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space)) :=
  propLogic24 _ _ _ fact125 fact128 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact142 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact143 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h224 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h223 : T2Space TopologyByExample.LongRay := propLogic0 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact142 h224
    exact h223
theorem fact144 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
theorem fact145 : RegularSpace TopologyByExample.LongRay :=
  propLogic22 _ _ _ fact143 fact144 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LongRay)))
theorem fact146 : LocallyCompactSpace TopologyByExample.LongRay :=
  propLogic22 _ _ _ fact145 fact144 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.LongRay)))
theorem fact147 : WeaklyLocallyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact116 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact148 : RegularSpace TopologyByExample.FortTwoToC.Space :=
  propLogic22 _ _ _ fact136 fact147 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact149 : LocallyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic22 _ _ _ fact148 fact147 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact150 : LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space)) :=
  propLogic24 _ _ _ fact146 fact149 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact151 : SequentialSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space)) :=
  propLogic24 _ _ _ fact126 fact129 («conditional_rule.sum-sequential» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact152 : ¬(DiscreteTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic13 _ _ _ fact116 fact119 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact153 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic30 _ _ _ fact128 fact152 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact154 : ¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))) :=
  propLogic25 _ _ _ fact153 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact155 : T1Space TopologyByExample.LongRay :=
  propLogic1 _ _ fact143 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
theorem fact156 : T1Space TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact136 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact157 : T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space)) :=
  propLogic24 _ _ _ fact155 fact156 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact158 : ¬(TopologyByExample.CoherentSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_coherentSpace
theorem fact159 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic52 _ _ _ fact158 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact160 : ¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic53 _ _ _ fact122 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact161 : Countable TopologyByExample.PosetTwoZeros := inferInstance
theorem fact162 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact161 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact163 : TopologyByExample.CountablyTightSpace TopologyByExample.PosetTwoZeros :=
  propLogic1 _ _ fact162 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact164 : TopologyByExample.CountablyTightSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)) :=
  propLogic54 _ _ _ fact127 fact163 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact165 : CompactSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.compactSpace
theorem fact166 : CountablyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact165 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact167 : CountablyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)) :=
  propLogic54 _ _ _ fact133 fact166 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact168 : AlexandrovDiscrete TopologyByExample.PosetTwoZeros := inferInstance
theorem fact169 : FirstCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact168 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact170 : FrechetUrysohnSpace TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact169 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact171 : FrechetUrysohnSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)) :=
  propLogic54 _ _ _ fact125 fact170 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact172 : ¬(TopologyByExample.KCSpace TopologyByExample.PosetTwoZeros) :=
  propLogic9 _ _ fact158 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact173 : ¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic52 _ _ _ fact172 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact174 : ¬(TopologyByExample.KCSquare TopologyByExample.PosetTwoZeros) :=
  propLogic9 _ _ fact172 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact175 : ¬(TopologyByExample.KCSquare ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic52 _ _ _ fact174 («conditional_rule.sum-kc-square» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact176 : LocallyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact168 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact177 : LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)) :=
  propLogic54 _ _ _ fact146 fact176 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact178 : SequentialSpace TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact170 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact179 : SequentialSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)) :=
  propLogic54 _ _ _ fact126 fact178 («conditional_rule.sum-sequential» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact180 : NormalSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.normalSpace
theorem fact181 : ¬(CompletelyNormalSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_completelyNormalSpace
theorem fact182 : ¬(PerfectlyNormalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic9 _ _ fact181 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact183 : ¬(T1Space TopologyByExample.PosetTwoZeros) :=
  propLogic55 _ _ _ _ fact161 fact180 fact182 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact184 : ¬(T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic52 _ _ _ fact183 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact185 : ¬(T2Space TopologyByExample.PosetTwoZeros) :=
  propLogic9 _ _ fact172 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact186 : ¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic52 _ _ _ fact185 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact187 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.PosetTwoZeros) :=
  propLogic9 _ _ fact183 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact188 : ¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic52 _ _ _ fact187 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact189 : ¬(TopologyByExample.CoherentSpace TopologyByExample.Telophase) := TopologyByExample.DomainTheorySeedValues.telophase_not_coherentSpace
theorem fact190 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.Telophase) :=
  propLogic2 _ _ fact189 (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.Telophase)))
theorem fact191 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.Telophase) := TopologyByExample.Telophase.not_arcConnectedSpace
theorem fact192 : CompactSpace TopologyByExample.Telophase := TopologyByExample.Telophase.compactSpace
theorem fact193 : SecondCountableTopology TopologyByExample.Telophase := TopologyByExample.Telophase.secondCountableTopology
theorem fact194 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.Telophase :=
  propLogic1 _ _ fact193 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.Telophase)))
theorem fact195 : TopologyByExample.CountablyTightSpace TopologyByExample.Telophase :=
  propLogic1 _ _ fact194 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.Telophase)))
theorem fact196 : CountablyCompactSpace TopologyByExample.Telophase :=
  propLogic0 _ _ fact192 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Telophase)))
theorem fact197 : FirstCountableTopology TopologyByExample.Telophase :=
  propLogic1 _ _ fact193 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Telophase)))
theorem fact198 : FrechetUrysohnSpace TopologyByExample.Telophase :=
  propLogic0 _ _ fact197 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Telophase)))
theorem fact199 : ¬(TopologyByExample.KCSpace TopologyByExample.Telophase) :=
  propLogic9 _ _ fact189 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.Telophase)))
theorem fact200 : ¬(TopologyByExample.KCSquare TopologyByExample.Telophase) :=
  propLogic9 _ _ fact199 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.Telophase)))
theorem fact201 : LocallyCompactSpace TopologyByExample.Telophase := TopologyByExample.DomainTheorySeedValues.telophase_locallyCompactSpace
theorem fact202 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Telophase := TopologyByExample.Telophase.pathPreconnectedSpace
theorem fact203 : SequentialSpace TopologyByExample.Telophase :=
  propLogic0 _ _ fact198 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Telophase)))
theorem fact204 : ¬(Subsingleton TopologyByExample.Telophase) :=
  propLogic9 _ _ fact191 (fun _ ↦ «conditional_rule.subsingleton-implies-arc-connected» (X := (TopologyByExample.Telophase)))
theorem fact205 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Telophase) :=
  propLogic17 _ _ _ fact202 fact204 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.Telophase)))
theorem fact206 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Telophase) :=
  propLogic2 _ _ fact205 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.Telophase)))
theorem fact207 : T1Space TopologyByExample.Telophase := TopologyByExample.Telophase.t1Space
theorem fact208 : ¬(T2Space TopologyByExample.Telophase) :=
  propLogic30 _ _ _ fact202 fact191 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.Telophase)))
theorem fact209 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.Telophase) :=
  propLogic10 _ _ _ fact197 fact208 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (TopologyByExample.Telophase)))
theorem fact210 : TopologyByExample.AnticompactSpace TopologyByExample.TightNovak.Space := TopologyByExample.TightNovak.anticompactSpace
theorem fact211 : TopologyByExample.CoherentSpace TopologyByExample.TightNovak.Space :=
  propLogic0 _ _ fact210 (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.TightNovak.Space)))
theorem fact212 : ¬(Finite TopologyByExample.TightNovak.Space) := TopologyByExample.TightNovak.not_finite
theorem fact213 : ¬(CompactSpace TopologyByExample.TightNovak.Space) :=
  propLogic7 _ _ _ fact210 fact212 (fun _ _ ↦ «conditional_rule.anticompact-compact-implies-finite» (X := (TopologyByExample.TightNovak.Space)))
theorem fact214 : TopologyByExample.CountablyTightSpace TopologyByExample.TightNovak.Space := TopologyByExample.TightNovak.countablyTightSpace
theorem fact215 : CountablyCompactSpace TopologyByExample.TightNovak.Space := TopologyByExample.TightNovak.countablyCompactSpace
theorem fact216 : ¬(TopologyByExample.FullyT4Space TopologyByExample.TightNovak.Space) :=
  propLogic56 _ _ _ fact215 fact213 (fun _ _ ↦ «conditional_rule.countably-compact-fully-t4-implies-compact» (X := (TopologyByExample.TightNovak.Space)))
theorem fact217 : ¬(DiscreteTopology TopologyByExample.TightNovak.Space) :=
  propLogic2 _ _ fact216 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.TightNovak.Space)))
theorem fact218 : ¬(SeqCompactSpace TopologyByExample.TightNovak.Space) :=
  propLogic10 _ _ _ fact210 fact212 (fun _ _ ↦ «conditional_rule.anticompact-sequentially-compact-implies-finite» (X := (TopologyByExample.TightNovak.Space)))
theorem fact219 : ¬(SequentialSpace TopologyByExample.TightNovak.Space) :=
  propLogic13 _ _ _ fact215 fact218 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.TightNovak.Space)))
theorem fact220 : ¬(FrechetUrysohnSpace TopologyByExample.TightNovak.Space) :=
  propLogic2 _ _ fact219 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.TightNovak.Space)))
theorem fact221 : ¬(FirstCountableTopology TopologyByExample.TightNovak.Space) :=
  propLogic2 _ _ fact220 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.TightNovak.Space)))
theorem fact222 : T2Space TopologyByExample.TightNovak.Space := TopologyByExample.TightNovak.t2Space
theorem fact223 : TopologyByExample.KCSpace TopologyByExample.TightNovak.Space :=
  propLogic1 _ _ fact222 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.TightNovak.Space)))
theorem fact224 : TopologyByExample.KCSquare TopologyByExample.TightNovak.Space :=
  propLogic1 _ _ fact222 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (TopologyByExample.TightNovak.Space)))
theorem fact225 : T1Space TopologyByExample.TightNovak.Space :=
  propLogic1 _ _ fact222 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.TightNovak.Space)))
theorem fact226 : ¬(WeaklyLocallyCompactSpace TopologyByExample.TightNovak.Space) :=
  propLogic3 _ _ _ _ fact210 fact225 fact217 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (TopologyByExample.TightNovak.Space)))
theorem fact227 : ¬(LocallyCompactSpace TopologyByExample.TightNovak.Space) :=
  propLogic2 _ _ fact226 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.TightNovak.Space)))
theorem fact228 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.TightNovak.Space :=
  propLogic0 _ _ fact223 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.TightNovak.Space)))
theorem fact229 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact230 : SigmaCompactSpace Circle :=
  propLogic0 _ _ fact229 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Circle)))
theorem fact231 : SigmaCompactSpace (Circle × Circle) :=
  propLogic12 _ _ fact230 fact230 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Circle)) (Y := (Circle)))
theorem fact232 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
theorem fact233 : ¬(DiscreteTopology Circle) :=
  propLogic2 _ _ fact232 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (Circle)))
theorem fact234 : TopologyByExample.CountableDenseHomogeneousSpace Circle := TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous
theorem fact235 : ¬(Countable Circle) :=
  propLogic57 _ _ _ fact233 fact234 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (Circle)) (h2 := h2))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition236 : Nonempty Circle := by
  have h364 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h364
theorem fact237 : ¬(Countable (Circle × Circle)) :=
  have _h365 : Nonempty Circle := condition236
  have _h366 : Nonempty Circle := condition236
  propLogic14 _ _ fact235 («conditional_rule.product-countable» (X := (Circle)) (Y := (Circle)))
theorem fact238 : ¬(TopologyByExample.AnticompactSpace (Circle × Circle)) :=
  propLogic8 _ _ _ fact231 fact237 (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (Circle × Circle)))
theorem fact239 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem fact240 : T2Space Circle :=
  propLogic0 _ _ fact239 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem fact241 : T2Space (Circle × Circle) :=
  propLogic12 _ _ fact240 fact240 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (Circle)))
theorem fact242 : TopologyByExample.KCSpace (Circle × Circle) :=
  propLogic1 _ _ fact241 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (Circle × Circle)))
theorem fact243 : TopologyByExample.CoherentSpace (Circle × Circle) :=
  propLogic1 _ _ fact242 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (Circle × Circle)))
theorem fact244 : CompactSpace (Circle × Circle) :=
  propLogic12 _ _ fact229 fact229 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (Circle)))
theorem fact245 : FirstCountableTopology Circle :=
  propLogic1 _ _ fact239 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (Circle)))
theorem fact246 : FrechetUrysohnSpace Circle :=
  propLogic0 _ _ fact245 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (Circle)))
theorem fact247 : SequentialSpace Circle :=
  propLogic0 _ _ fact246 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (Circle)))
theorem fact248 : TopologyByExample.CountablyTightSpace Circle :=
  propLogic1 _ _ fact247 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (Circle)))
theorem fact249 : TopologyByExample.CountablyTightSpace (Circle × Circle) :=
  propLogic58 _ _ _ _ fact229 fact240 fact248 fact248 («conditional_rule.product-countable-tightness-compact-t2» (X := (Circle)) (Y := (Circle)))
theorem fact250 : CountablyCompactSpace Circle :=
  propLogic0 _ _ fact229 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Circle)))
theorem fact251 : CountablyCompactSpace (Circle × Circle) :=
  propLogic59 _ _ _ fact229 fact250 («conditional_rule.product-countably-compact-compact-factor» (X := (Circle)) (Y := (Circle)))
theorem fact252 : TopologyByExample.KCSquare (Circle × Circle) :=
  propLogic1 _ _ fact241 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (Circle × Circle)))
theorem fact253 : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
theorem fact254 : LocallyCompactSpace Circle :=
  propLogic45 _ _ _ fact253 fact229 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (Circle)))
theorem fact255 : LocallyCompactSpace (Circle × Circle) :=
  propLogic12 _ _ fact254 fact254 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Circle)) (Y := (Circle)))
theorem fact256 : TopologyByExample.EulerCharacteristicZeroSpace Circle := TopologyByExample.CWManifolds.circle_eulerCharacteristicZero
theorem fact257 : ¬(TopologyByExample.TotallyPathDisconnectedSpace Circle) :=
  have _h402 : Nonempty Circle := condition236
  propLogic60 _ _ fact256 (fun _ ↦ «conditional_rule.nonempty-totally-path-disconnected-implies-not-euler-characteristic-zero» (X := (Circle)))
theorem fact258 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Circle × Circle)) :=
  have _h404 : Nonempty Circle := condition236
  have _h405 : Nonempty Circle := condition236
  propLogic14 _ _ fact257 («conditional_rule.product-totally-path-disconnected» (X := (Circle)) (Y := (Circle)))
theorem fact259 : ¬(TopologyByExample.SequentiallyDiscreteSpace (Circle × Circle)) :=
  propLogic2 _ _ fact258 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (Circle × Circle)))
theorem fact260 : T1Space Circle :=
  propLogic1 _ _ fact240 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
theorem fact261 : T1Space (Circle × Circle) :=
  propLogic12 _ _ fact260 fact260 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (Circle)))
theorem fact262 : TopologyByExample.UniqueSequentialLimitsSpace (Circle × Circle) :=
  propLogic0 _ _ fact242 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (Circle × Circle)))
end TopologyByExample.Slices.WeakSeparation.Witnesses.Shared02
