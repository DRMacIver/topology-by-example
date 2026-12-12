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
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MultiFan
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakNotNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.NovakSpace
public import TopologyByExample.Spaces.NovakTightness
public import TopologyByExample.Spaces.OpcArensFort
public import TopologyByExample.Spaces.RankExtension
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.ThomasPlank
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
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
public import TopologyByExample.Theorems.FullNormalityTransfers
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
public import TopologyByExample.Theorems.LongOrderArcs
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
public import TopologyByExample.Theorems.PolishSpacesExamples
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
theorem fact0 : AlexandrovDiscrete (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact1 : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  have h3 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h3
  have h4 : Nontrivial (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3
    exact (TopologyByExample.nontrivial_of_uncountable X))
  let : Nontrivial (WithDiscreteTopology ℝ) := h4
  have h5 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3
    let h_nontrivial := h4
    exact (inferInstance))
  let : Nonempty (WithDiscreteTopology ℝ) := h5
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3
    let h_nontrivial := h4
    let h_nonempty := h5
    exact (inferInstance))
theorem fact2 : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact3 : SigmaCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact2 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact4 : ¬(Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  have h11 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h11
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h11
    exact (not_countable))
theorem fact5 : ¬(TopologyByExample.AnticompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic2 _ _ _ fact3 fact4 (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact6 : FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact7 : FrechetUrysohnSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact6 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact8 : SequentialSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact7 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact9 : TopologyByExample.CountablyTightSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact8 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact10 : CountablyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact2 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact11 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic24 _ _ fact1 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact12 : ¬(Finite (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic3 _ _ fact4 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact13 : ¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic10 _ _ _ fact0 fact11 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact14 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic3 _ _ fact13 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact15 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic4 _ _ fact14 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact16 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact17 : ¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic42 _ _ _ _ _ fact2 fact16 fact6 fact4 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact18 : ¬(TopologyByExample.KCSquare (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic5 _ _ _ fact2 fact17 (fun _ _ ↦ «conditional_rule.compact-kc-square-implies-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact19 : LocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact20 : TopologyByExample.UltraconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact21 : SeqCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic26 _ _ _ fact2 fact20 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact22 : ¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic12 _ _ _ fact21 fact12 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact23 : Finite Bool :=
  have h48 : Finite Bool := inferInstance
  let : Finite Bool := h48
  (by
    let X := Bool
    let h_finite := h48
    exact (inferInstance))
theorem fact24 : AlexandrovDiscrete Bool :=
  propLogic1 _ _ fact23 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Bool)))
theorem fact25 : CompactSpace Bool :=
  propLogic1 _ _ fact23 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact26 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact27 : SecondCountableTopology Bool :=
  propLogic0 _ _ fact26 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact28 : TopologyByExample.HereditarilySeparableSpace Bool :=
  propLogic1 _ _ fact27 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (Bool)))
theorem fact29 : TopologyByExample.CountablyTightSpace Bool :=
  propLogic1 _ _ fact28 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (Bool)))
theorem fact30 : CountablyCompactSpace Bool :=
  propLogic0 _ _ fact25 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Bool)))
theorem fact31 : FirstCountableTopology Bool :=
  propLogic1 _ _ fact27 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact32 : FrechetUrysohnSpace Bool :=
  propLogic0 _ _ fact31 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (Bool)))
theorem fact33 : LocallyCompactSpace Bool :=
  propLogic0 _ _ fact24 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Bool)))
theorem fact34 : SequentialSpace Bool :=
  propLogic0 _ _ fact32 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (Bool)))
theorem fact35 : CompactSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.compactSpace
theorem fact36 : SigmaCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic0 _ _ fact35 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact37 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_hereditarilySeparableSpace
theorem fact38 : ¬(Countable TopologyByExample.FranklinCompact.Space) :=
  propLogic4 _ _ fact37 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact39 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic2 _ _ _ fact36 fact38 (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact40 : T2Space TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.t2Space
theorem fact41 : TopologyByExample.KCSpace TopologyByExample.FranklinCompact.Space :=
  propLogic1 _ _ fact40 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact42 : TopologyByExample.CoherentSpace TopologyByExample.FranklinCompact.Space :=
  propLogic1 _ _ fact41 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact43 : SequentialSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.sequentialSpace
theorem fact44 : TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space :=
  propLogic1 _ _ fact43 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact45 : CountablyCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic0 _ _ fact35 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact46 : ¬(TopologyByExample.DyadicSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_dyadicSpace
theorem fact47 : ¬(Finite TopologyByExample.FranklinCompact.Space) :=
  propLogic46 _ _ _ fact40 fact46 (fun _ _ ↦ «conditional_rule.finite-t2-implies-dyadic» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact48 : ¬(FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_frechetUrysohnSpace
theorem fact49 : ¬(FirstCountableTopology TopologyByExample.FranklinCompact.Space) :=
  propLogic4 _ _ fact48 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact50 : TopologyByExample.KCSquare TopologyByExample.FranklinCompact.Space :=
  propLogic1 _ _ fact40 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact51 : WeaklyLocallyCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic0 _ _ fact35 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact52 : RegularSpace TopologyByExample.FranklinCompact.Space :=
  propLogic13 _ _ _ fact40 fact51 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact53 : LocallyCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic13 _ _ _ fact52 fact51 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact54 : TopologyByExample.ScatteredSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.scatteredSpace
theorem fact55 : SeqCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic20 _ _ _ fact35 fact54 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact56 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic12 _ _ _ fact55 fact47 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact57 : T1Space TopologyByExample.FranklinCompact.Space :=
  propLogic1 _ _ fact40 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact58 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.FranklinCompact.Space :=
  propLogic0 _ _ fact41 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact59 : ¬(TopologyByExample.CoherentSpace TopologyByExample.MultiFan) := TopologyByExample.MultiFan.not_coherentSpace
theorem fact60 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.MultiFan) :=
  propLogic4 _ _ fact59 (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.MultiFan)))
theorem fact61 : CompactSpace TopologyByExample.MultiFan := TopologyByExample.MultiFan.instCompactSpace
theorem fact62 : FirstCountableTopology TopologyByExample.MultiFan := TopologyByExample.MultiFan.instFirstCountableTopology
theorem fact63 : FrechetUrysohnSpace TopologyByExample.MultiFan :=
  propLogic0 _ _ fact62 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.MultiFan)))
theorem fact64 : SequentialSpace TopologyByExample.MultiFan :=
  propLogic0 _ _ fact63 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.MultiFan)))
theorem fact65 : TopologyByExample.CountablyTightSpace TopologyByExample.MultiFan :=
  propLogic1 _ _ fact64 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.MultiFan)))
theorem fact66 : CountablyCompactSpace TopologyByExample.MultiFan :=
  propLogic0 _ _ fact61 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.MultiFan)))
theorem fact67 : ¬(TopologyByExample.KCSpace TopologyByExample.MultiFan) :=
  propLogic3 _ _ fact59 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.MultiFan)))
theorem fact68 : ¬(TopologyByExample.KCSquare TopologyByExample.MultiFan) :=
  propLogic3 _ _ fact67 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.MultiFan)))
theorem fact69 : ¬(LocallyCompactSpace TopologyByExample.MultiFan) := TopologyByExample.MultiFan.not_locallyCompactSpace
theorem fact70 : ¬(T2Space TopologyByExample.MultiFan) :=
  propLogic3 _ _ fact67 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.MultiFan)))
theorem fact71 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.MultiFan) :=
  propLogic10 _ _ _ fact62 fact70 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (TopologyByExample.MultiFan)))
theorem fact72 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.MultiFan) :=
  propLogic4 _ _ fact71 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-unique-sequential-limits» (X := (TopologyByExample.MultiFan)))
theorem fact73 : T1Space TopologyByExample.MultiFan := TopologyByExample.MultiFan.instT1Space
theorem fact74 : TopologyByExample.AnticompactSpace TopologyByExample.NovakSpace.Carrier := TopologyByExample.NovakSpace.anticompactSpace
theorem fact75 : TopologyByExample.CoherentSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic0 _ _ fact74 (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact76 : ¬(SigmaCompactSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_sigmaCompactSpace
theorem fact77 : ¬(CompactSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic4 _ _ fact76 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact78 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_countablyTightSpace
theorem fact79 : CountablyCompactSpace TopologyByExample.NovakSpace.Carrier := inferInstance
theorem fact80 : ExtremallyDisconnected TopologyByExample.NovakSpace.Carrier := TopologyByExample.NovakSpace.extremallyDisconnected
theorem fact81 : ¬(SequentialSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic3 _ _ fact78 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact82 : ¬(FrechetUrysohnSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic4 _ _ fact81 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact83 : ¬(FirstCountableTopology TopologyByExample.NovakSpace.Carrier) :=
  propLogic4 _ _ fact82 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact84 : T2Space TopologyByExample.NovakSpace.Carrier := inferInstance
theorem fact85 : TopologyByExample.KCSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic1 _ _ fact84 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact86 : TopologyByExample.KCSquare TopologyByExample.NovakSpace.Carrier :=
  propLogic1 _ _ fact84 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact87 : ¬(WeaklyLocallyCompactSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_weaklyLocallyCompactSpace
theorem fact88 : ¬(LocallyCompactSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic4 _ _ fact87 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact89 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic26 _ _ _ fact80 fact84 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact90 : T1Space TopologyByExample.NovakSpace.Carrier :=
  propLogic1 _ _ fact84 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact91 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic0 _ _ fact85 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact92 : T2Space TopologyByExample.ArensFort := TopologyByExample.ArensFort.instT2Space
theorem fact93 : T1Space TopologyByExample.ArensFort :=
  propLogic1 _ _ fact92 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ArensFort)))
theorem fact94 : T1Space (OnePoint TopologyByExample.ArensFort) :=
  propLogic47 _ _ fact93 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.ArensFort)))
theorem fact95 : ¬(TopologyByExample.KCSpace (OnePoint TopologyByExample.ArensFort)) := TopologyByExample.DomainTheorySeedValues.opcArensFort_not_kcSpace
theorem fact96 : ¬(TopologyByExample.AnticompactSpace (OnePoint TopologyByExample.ArensFort)) :=
  propLogic2 _ _ _ fact94 fact95 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-space» (X := (OnePoint TopologyByExample.ArensFort)))
theorem fact97 : TopologyByExample.CoherentSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic48 _ _ _ _ _ _ _ _ _ _ fact92 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ArensFort)))
theorem fact98 : CompactSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic49 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.ArensFort)))
theorem fact99 : Countable TopologyByExample.ArensFort := inferInstance
theorem fact100 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.ArensFort :=
  propLogic0 _ _ fact99 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.ArensFort)))
theorem fact101 : TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic47 _ _ fact100 («conditional_rule.one-point-compactification-hereditarily-separable» (X := (TopologyByExample.ArensFort)))
theorem fact102 : TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic1 _ _ fact101 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (OnePoint TopologyByExample.ArensFort)))
theorem fact103 : CountablyCompactSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic0 _ _ fact98 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint TopologyByExample.ArensFort)))
theorem fact104 : ¬(ExtremallyDisconnected TopologyByExample.ArensFort) := TopologyByExample.ArensFort.not_extremallyDisconnected
theorem fact105 : ¬(DiscreteTopology TopologyByExample.ArensFort) :=
  propLogic4 _ _ fact104 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.ArensFort)))
theorem fact106 : ¬(AlexandrovDiscrete TopologyByExample.ArensFort) :=
  propLogic2 _ _ _ fact93 fact105 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.ArensFort)))
theorem fact107 : ¬(Finite TopologyByExample.ArensFort) :=
  propLogic3 _ _ fact106 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (TopologyByExample.ArensFort)))
theorem fact108 : ¬(Finite (OnePoint TopologyByExample.ArensFort)) :=
  propLogic50 _ _ fact107 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.ArensFort)))
theorem fact109 : ¬(SequentialSpace TopologyByExample.ArensFort) := TopologyByExample.ArensFort.not_sequentialSpace
theorem fact110 : ¬(FrechetUrysohnSpace TopologyByExample.ArensFort) :=
  propLogic4 _ _ fact109 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ArensFort)))
theorem fact111 : ¬(FirstCountableTopology TopologyByExample.ArensFort) :=
  propLogic4 _ _ fact110 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ArensFort)))
theorem fact112 : ¬(FirstCountableTopology (OnePoint TopologyByExample.ArensFort)) :=
  propLogic51 _ _ fact111 («conditional_rule.one-point-compactification-first-countable» (X := (TopologyByExample.ArensFort)))
theorem fact113 : ¬(FrechetUrysohnSpace (OnePoint TopologyByExample.ArensFort)) :=
  propLogic51 _ _ fact110 («conditional_rule.one-point-compactification-frechet-urysohn-reflection» (X := (TopologyByExample.ArensFort)))
theorem fact114 : ¬(TopologyByExample.KCSquare (OnePoint TopologyByExample.ArensFort)) :=
  propLogic3 _ _ fact95 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (OnePoint TopologyByExample.ArensFort)))
theorem fact115 : TopologyByExample.KCSpace TopologyByExample.ArensFort :=
  propLogic1 _ _ fact92 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.ArensFort)))
theorem fact116 : TopologyByExample.WellFilteredSpace TopologyByExample.ArensFort :=
  propLogic0 _ _ fact115 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.ArensFort)))
theorem fact117 : ¬(LocallyCompactSpace TopologyByExample.ArensFort) :=
  propLogic52 _ _ _ _ fact99 fact116 fact111 (fun _ _ _ ↦ «conditional_rule.countable-well-filtered-locally-compact-implies-first-countable» (X := (TopologyByExample.ArensFort)))
theorem fact118 : ¬(LocallyCompactSpace (OnePoint TopologyByExample.ArensFort)) :=
  propLogic53 _ _ _ _ _ _ _ _ _ _ fact117 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ArensFort)))
theorem fact119 : TopologyByExample.ScatteredSpace TopologyByExample.ArensFort := TopologyByExample.ArensFort.scatteredSpace
theorem fact120 : TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic47 _ _ fact119 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.ArensFort)))
theorem fact121 : ¬(SequentialSpace (OnePoint TopologyByExample.ArensFort)) :=
  propLogic51 _ _ fact109 («conditional_rule.one-point-compactification-sequential-reflection» (X := (TopologyByExample.ArensFort)))
theorem fact122 : SeqCompactSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic20 _ _ _ fact98 fact120 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (OnePoint TopologyByExample.ArensFort)))
theorem fact123 : ¬(TopologyByExample.SequentiallyDiscreteSpace (OnePoint TopologyByExample.ArensFort)) :=
  propLogic12 _ _ _ fact122 fact108 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (OnePoint TopologyByExample.ArensFort)))
theorem fact124 : RegularSpace TopologyByExample.ArensFort := TopologyByExample.ArensFort.instRegularSpace
theorem fact125 : HereditarilyLindelofSpace TopologyByExample.ArensFort :=
  propLogic0 _ _ fact99 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (TopologyByExample.ArensFort)))
theorem fact126 : PerfectlyNormalSpace TopologyByExample.ArensFort :=
  propLogic39 _ _ _ fact124 fact125 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.ArensFort)))
theorem fact127 : ¬(WeaklyLocallyCompactSpace TopologyByExample.ArensFort) :=
  propLogic12 _ _ _ fact126 fact111 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.ArensFort)))
theorem fact128 : ¬(T2Space (OnePoint TopologyByExample.ArensFort)) :=
  propLogic54 _ _ _ fact127 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.ArensFort)))
theorem fact129 : TopologyByExample.UniqueSequentialLimitsSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic55 _ _ fact115 («conditional_rule.one-point-compactification-kc-implies-unique-sequential-limits» (X := (TopologyByExample.ArensFort)))
theorem fact130 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instCountablyParacompactSpace
theorem fact131 : ¬(TopologyByExample.FullyT4Space TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_fullyT4Space
theorem fact132 : ¬(DiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic4 _ _ fact131 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.OpenLongRay)))
theorem fact133 : FirstCountableTopology TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instFirstCountableTopology
theorem fact134 : FrechetUrysohnSpace TopologyByExample.OpenLongRay :=
  propLogic0 _ _ fact133 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.OpenLongRay)))
theorem fact135 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact136 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h213 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h212 : T2Space TopologyByExample.OpenLongRay := propLogic0 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) fact135 h213
    exact h212
theorem fact137 : T1Space TopologyByExample.OpenLongRay :=
  propLogic1 _ _ fact136 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
theorem fact138 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OpenLongRay) :=
  propLogic12 _ _ _ fact134 fact132 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact139 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OpenLongRay :=
  propLogic56 _ _ _ fact137 fact138 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.OpenLongRay)) (h2 := h2))
theorem fact140 : TopologyByExample.KCSpace TopologyByExample.OpenLongRay :=
  propLogic1 _ _ fact136 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.OpenLongRay)))
theorem fact141 : ¬(ParacompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_paracompactSpace
theorem fact142 : ¬(LindelofSpace TopologyByExample.OpenLongRay) :=
  propLogic15 _ _ _ fact130 fact141 (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.OpenLongRay)))
theorem fact143 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.locallyArcConnectedSpace
theorem fact144 : LocallyPathConnectedSpace TopologyByExample.OpenLongRay :=
  propLogic0 _ _ fact143 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact145 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OpenLongRay) :=
  propLogic12 _ _ _ fact144 fact132 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact146 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
theorem fact147 : ¬(TopologyByExample.CoherentSpace TopologyByExample.RankExtension) := TopologyByExample.RankExtension.not_coherentSpace
theorem fact148 : CompactSpace TopologyByExample.RankExtension := TopologyByExample.RankExtension.compactSpace
theorem fact149 : TopologyByExample.CountablyTightSpace TopologyByExample.RankExtension := TopologyByExample.RankExtension.countablyTightSpace
theorem fact150 : CountablyCompactSpace TopologyByExample.RankExtension :=
  propLogic0 _ _ fact148 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.RankExtension)))
theorem fact151 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.RankExtension := TopologyByExample.RankExtension.uniqueSequentialLimitsSpace
theorem fact152 : ¬(TopologyByExample.KCSpace TopologyByExample.RankExtension) :=
  propLogic3 _ _ fact147 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.RankExtension)))
theorem fact153 : ¬(T2Space TopologyByExample.RankExtension) :=
  propLogic3 _ _ fact152 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.RankExtension)))
theorem fact154 : ¬(FirstCountableTopology TopologyByExample.RankExtension) :=
  propLogic2 _ _ _ fact151 fact153 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (TopologyByExample.RankExtension)))
theorem fact155 : ¬(SequentialSpace TopologyByExample.RankExtension) :=
  propLogic46 _ _ _ fact151 fact152 (fun _ _ ↦ «conditional_rule.sequential-unique-sequential-limits-implies-kc» (X := (TopologyByExample.RankExtension)))
theorem fact156 : ¬(FrechetUrysohnSpace TopologyByExample.RankExtension) :=
  propLogic4 _ _ fact155 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.RankExtension)))
theorem fact157 : ¬(TopologyByExample.KCSquare TopologyByExample.RankExtension) :=
  propLogic3 _ _ fact152 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.RankExtension)))
theorem fact158 : ¬(LocallyCompactSpace TopologyByExample.RankExtension) := TopologyByExample.RankExtension.not_locallyCompactSpace
theorem fact159 : T1Space TopologyByExample.RankExtension :=
  propLogic1 _ _ fact151 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.RankExtension)))
theorem fact160 : ¬(TopologyByExample.AnticompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic27 _ _ _ fact39 («conditional_rule.sum-anticompact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact161 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact162 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h248 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h247 : T2Space TopologyByExample.LongRay := propLogic0 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact161 h248
    exact h247
theorem fact163 : TopologyByExample.KCSpace TopologyByExample.LongRay :=
  propLogic1 _ _ fact162 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.LongRay)))
theorem fact164 : TopologyByExample.CoherentSpace TopologyByExample.LongRay :=
  propLogic1 _ _ fact163 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.LongRay)))
theorem fact165 : TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic29 _ _ _ fact164 fact42 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact166 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
theorem fact167 : ¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic28 _ _ _ fact166 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact168 : FirstCountableTopology TopologyByExample.LongRay := TopologyByExample.LongRay.instFirstCountableTopology
theorem fact169 : FrechetUrysohnSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact168 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.LongRay)))
theorem fact170 : SequentialSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact169 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.LongRay)))
theorem fact171 : TopologyByExample.CountablyTightSpace TopologyByExample.LongRay :=
  propLogic1 _ _ fact170 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.LongRay)))
theorem fact172 : TopologyByExample.CountablyTightSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic29 _ _ _ fact171 fact44 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact173 : SeqCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instSeqCompactSpace
theorem fact174 : CountablyCompactSpace TopologyByExample.LongRay :=
  propLogic1 _ _ fact173 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongRay)))
theorem fact175 : CountablyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic29 _ _ _ fact174 fact45 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact176 : ¬(FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic27 _ _ _ fact49 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact177 : ¬(FrechetUrysohnSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic27 _ _ _ fact48 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact178 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
theorem fact179 : RegularSpace TopologyByExample.LongRay :=
  propLogic13 _ _ _ fact162 fact178 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LongRay)))
theorem fact180 : LocallyCompactSpace TopologyByExample.LongRay :=
  propLogic13 _ _ _ fact179 fact178 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.LongRay)))
theorem fact181 : LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic29 _ _ _ fact180 fact53 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact182 : SequentialSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic29 _ _ _ fact170 fact43 («conditional_rule.sum-sequential» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact183 : ¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic27 _ _ _ fact56 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact184 : T1Space TopologyByExample.LongRay :=
  propLogic1 _ _ fact162 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
theorem fact185 : T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic29 _ _ _ fact184 fact57 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact186 : ¬(TopologyByExample.CoherentSpace TopologyByExample.Telophase) := TopologyByExample.DomainTheorySeedValues.telophase_not_coherentSpace
theorem fact187 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.Telophase) :=
  propLogic4 _ _ fact186 (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.Telophase)))
theorem fact188 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.Telophase) := TopologyByExample.Telophase.not_arcConnectedSpace
theorem fact189 : CompactSpace TopologyByExample.Telophase := TopologyByExample.Telophase.compactSpace
theorem fact190 : SecondCountableTopology TopologyByExample.Telophase := TopologyByExample.Telophase.secondCountableTopology
theorem fact191 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.Telophase :=
  propLogic1 _ _ fact190 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.Telophase)))
theorem fact192 : TopologyByExample.CountablyTightSpace TopologyByExample.Telophase :=
  propLogic1 _ _ fact191 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.Telophase)))
theorem fact193 : CountablyCompactSpace TopologyByExample.Telophase :=
  propLogic0 _ _ fact189 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Telophase)))
theorem fact194 : FirstCountableTopology TopologyByExample.Telophase :=
  propLogic1 _ _ fact190 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Telophase)))
theorem fact195 : FrechetUrysohnSpace TopologyByExample.Telophase :=
  propLogic0 _ _ fact194 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Telophase)))
theorem fact196 : ¬(TopologyByExample.KCSpace TopologyByExample.Telophase) :=
  propLogic3 _ _ fact186 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.Telophase)))
theorem fact197 : ¬(TopologyByExample.KCSquare TopologyByExample.Telophase) :=
  propLogic3 _ _ fact196 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.Telophase)))
theorem fact198 : LocallyCompactSpace TopologyByExample.Telophase := TopologyByExample.DomainTheorySeedValues.telophase_locallyCompactSpace
theorem fact199 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Telophase := TopologyByExample.Telophase.pathPreconnectedSpace
theorem fact200 : SequentialSpace TopologyByExample.Telophase :=
  propLogic0 _ _ fact195 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Telophase)))
theorem fact201 : ¬(Subsingleton TopologyByExample.Telophase) :=
  propLogic3 _ _ fact188 (fun _ ↦ «conditional_rule.subsingleton-implies-arc-connected» (X := (TopologyByExample.Telophase)))
theorem fact202 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Telophase) :=
  propLogic21 _ _ _ fact199 fact201 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.Telophase)))
theorem fact203 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Telophase) :=
  propLogic4 _ _ fact202 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.Telophase)))
theorem fact204 : T1Space TopologyByExample.Telophase := TopologyByExample.Telophase.t1Space
theorem fact205 : ¬(T2Space TopologyByExample.Telophase) :=
  propLogic12 _ _ _ fact199 fact188 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.Telophase)))
theorem fact206 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.Telophase) :=
  propLogic10 _ _ _ fact194 fact205 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (TopologyByExample.Telophase)))
end TopologyByExample.Slices.WeakSeparation.Witnesses.Shared02
