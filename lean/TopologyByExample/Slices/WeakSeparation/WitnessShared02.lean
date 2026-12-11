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
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.EitherOr
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.OddEven
public import TopologyByExample.Spaces.OpcRationals
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.ThomasPlank
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedExamples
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
public import TopologyByExample.Theorems.DispersionExamples
public import TopologyByExample.Theorems.DispersionPoint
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
import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupExamples2
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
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
public import TopologyByExample.Theorems.OpenProblemSpaceProperties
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
public import TopologyByExample.Theorems.Realcompact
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
theorem fact0 : TotallySeparatedSpace TopologyByExample.DeletedTychonoffPlank := TopologyByExample.DeletedTychonoffPlank.totallySeparatedSpace
theorem fact1 : T2Space TopologyByExample.DeletedTychonoffPlank :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.DeletedTychonoffPlank)))
theorem fact2 : T1Space TopologyByExample.DeletedTychonoffPlank :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DeletedTychonoffPlank)))
theorem fact3 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DeletedTychonoffPlank) := TopologyByExample.DeletedTychonoffPlank.not_sequentiallyDiscreteSpace
theorem fact4 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.DeletedTychonoffPlank) :=
  propLogic2 _ _ _ fact2 fact3 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.DeletedTychonoffPlank)))
theorem fact5 : TopologyByExample.KCSpace TopologyByExample.DeletedTychonoffPlank :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.DeletedTychonoffPlank)))
theorem fact6 : TopologyByExample.CoherentSpace TopologyByExample.DeletedTychonoffPlank :=
  propLogic0 _ _ fact5 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.DeletedTychonoffPlank)))
theorem fact7 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.DeletedTychonoffPlank) := TopologyByExample.DeletedTychonoffPlank.not_countablyParacompactSpace
theorem fact8 : ¬(CountablyCompactSpace TopologyByExample.DeletedTychonoffPlank) :=
  propLogic1 _ _ fact7 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.DeletedTychonoffPlank)))
theorem fact9 : ¬(CompactSpace TopologyByExample.DeletedTychonoffPlank) :=
  propLogic1 _ _ fact8 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.DeletedTychonoffPlank)))
theorem fact10 : TopologyByExample.RadialSpace TopologyByExample.DeletedTychonoffPlank := TopologyByExample.OpenProblemSpaceProperties.deletedTychonoffPlank_radial
theorem fact11 : ¬(SequentialSpace TopologyByExample.DeletedTychonoffPlank) := TopologyByExample.DeletedTychonoffPlank.not_sequentialSpace
theorem fact12 : ¬(FrechetUrysohnSpace TopologyByExample.DeletedTychonoffPlank) :=
  propLogic1 _ _ fact11 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.DeletedTychonoffPlank)))
theorem fact13 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.DeletedTychonoffPlank) :=
  propLogic41 _ _ _ fact10 fact12 (fun _ _ ↦ «conditional_rule.radial-countable-tightness-implies-frechet-urysohn» (X := (TopologyByExample.DeletedTychonoffPlank)))
theorem fact14 : ¬(FirstCountableTopology TopologyByExample.DeletedTychonoffPlank) :=
  propLogic1 _ _ fact12 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.DeletedTychonoffPlank)))
theorem fact15 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.DeletedTychonoffPlank :=
  propLogic4 _ _ fact5 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.DeletedTychonoffPlank)))
theorem fact16 : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact17 : SigmaCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact16 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact18 : ¬(Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  have h29 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h29
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h29
    exact (not_countable))
theorem fact19 : ¬(TopologyByExample.AnticompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic2 _ _ _ fact17 fact18 (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact20 : ¬(TopologyByExample.AnticompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic48 _ _ _ fact19 («conditional_rule.sum-anticompact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact21 : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := TopologyByExample.DomainTheorySeedValues.eitherOr_coherentSpace
theorem fact22 : Finite Bool :=
  have h35 : Finite Bool := inferInstance
  let : Finite Bool := h35
  (by
    let X := Bool
    let h_finite := h35
    exact (inferInstance))
theorem fact23 : CompactSpace Bool :=
  propLogic0 _ _ fact22 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact24 : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic57 _ _ _ fact16 fact23 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact25 : AlexandrovDiscrete (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact26 : FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact25 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact27 : FrechetUrysohnSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact26 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact28 : SequentialSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact27 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact29 : TopologyByExample.CountablyTightSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact28 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact30 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact31 : SecondCountableTopology Bool :=
  propLogic4 _ _ fact30 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact32 : TopologyByExample.HereditarilySeparableSpace Bool :=
  propLogic0 _ _ fact31 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (Bool)))
theorem fact33 : TopologyByExample.CountablyTightSpace Bool :=
  propLogic0 _ _ fact32 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (Bool)))
theorem fact34 : TopologyByExample.CountablyTightSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic57 _ _ _ fact29 fact33 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact35 : CountablyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact16 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact36 : CountablyCompactSpace Bool :=
  propLogic4 _ _ fact23 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Bool)))
theorem fact37 : CountablyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic57 _ _ _ fact35 fact36 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact38 : FirstCountableTopology Bool :=
  propLogic0 _ _ fact31 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact39 : FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic57 _ _ _ fact26 fact38 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact40 : FrechetUrysohnSpace Bool :=
  propLogic4 _ _ fact38 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (Bool)))
theorem fact41 : FrechetUrysohnSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic57 _ _ _ fact27 fact40 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact42 : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  have h75 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h75
  have h76 : Nontrivial (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h75
    exact (TopologyByExample.nontrivial_of_uncountable X))
  let : Nontrivial (WithDiscreteTopology ℝ) := h76
  have h77 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h75
    let h_nontrivial := h76
    exact (inferInstance))
  let : Nonempty (WithDiscreteTopology ℝ) := h77
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h75
    let h_nontrivial := h76
    let h_nonempty := h77
    exact (inferInstance))
theorem fact43 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic20 _ _ fact42 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact44 : ¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic28 _ _ _ fact25 fact43 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact45 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic3 _ _ fact44 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact46 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic1 _ _ fact45 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact47 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic48 _ _ _ fact46 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact48 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact42 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact49 : ¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic58 _ _ _ _ _ fact16 fact48 fact26 fact18 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact50 : ¬(TopologyByExample.KCSquare (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic27 _ _ _ fact16 fact49 (fun _ _ ↦ «conditional_rule.compact-kc-square-implies-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact51 : ¬(TopologyByExample.KCSquare (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic48 _ _ _ fact50 («conditional_rule.sum-kc-square» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact52 : LocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact25 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact53 : AlexandrovDiscrete Bool :=
  propLogic0 _ _ fact22 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Bool)))
theorem fact54 : LocallyCompactSpace Bool :=
  propLogic4 _ _ fact53 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Bool)))
theorem fact55 : LocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic57 _ _ _ fact52 fact54 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact56 : SequentialSpace Bool :=
  propLogic4 _ _ fact40 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (Bool)))
theorem fact57 : SequentialSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic57 _ _ _ fact28 fact56 («conditional_rule.sum-sequential» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact58 : TopologyByExample.UltraconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact59 : SeqCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic22 _ _ _ fact16 fact58 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact60 : ¬(Finite (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic3 _ _ fact18 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact61 : ¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic7 _ _ _ fact59 fact60 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact62 : ¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic48 _ _ _ fact61 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact63 : ¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic48 _ _ _ fact44 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact64 : ¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic48 _ _ _ fact49 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact65 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic48 _ _ _ fact45 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact66 : CompactSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.compactSpace
theorem fact67 : SigmaCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic4 _ _ fact66 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact68 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_hereditarilySeparableSpace
theorem fact69 : ¬(Countable TopologyByExample.FranklinCompact.Space) :=
  propLogic1 _ _ fact68 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact70 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic2 _ _ _ fact67 fact69 (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact71 : T2Space TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.t2Space
theorem fact72 : TopologyByExample.KCSpace TopologyByExample.FranklinCompact.Space :=
  propLogic0 _ _ fact71 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact73 : TopologyByExample.CoherentSpace TopologyByExample.FranklinCompact.Space :=
  propLogic0 _ _ fact72 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact74 : SequentialSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.sequentialSpace
theorem fact75 : TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space :=
  propLogic0 _ _ fact74 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact76 : CountablyCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic4 _ _ fact66 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact77 : ¬(TopologyByExample.DyadicSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_dyadicSpace
theorem fact78 : ¬(Finite TopologyByExample.FranklinCompact.Space) :=
  propLogic42 _ _ _ fact71 fact77 (fun _ _ ↦ «conditional_rule.finite-t2-implies-dyadic» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact79 : ¬(FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_frechetUrysohnSpace
theorem fact80 : ¬(FirstCountableTopology TopologyByExample.FranklinCompact.Space) :=
  propLogic1 _ _ fact79 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact81 : TopologyByExample.KCSquare TopologyByExample.FranklinCompact.Space :=
  propLogic0 _ _ fact71 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact82 : WeaklyLocallyCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic4 _ _ fact66 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact83 : RegularSpace TopologyByExample.FranklinCompact.Space :=
  propLogic12 _ _ _ fact71 fact82 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact84 : LocallyCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic12 _ _ _ fact83 fact82 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact85 : TopologyByExample.ScatteredSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.scatteredSpace
theorem fact86 : SeqCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic55 _ _ _ fact66 fact85 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact87 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic7 _ _ _ fact86 fact78 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact88 : T1Space TopologyByExample.FranklinCompact.Space :=
  propLogic0 _ _ fact71 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact89 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.FranklinCompact.Space :=
  propLogic4 _ _ fact72 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact90 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact91 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h155 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h154 : T2Space TopologyByExample.LongRay := propLogic4 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact90 h155
    exact h154
theorem fact92 : T1Space TopologyByExample.LongRay :=
  propLogic0 _ _ fact91 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
theorem fact93 : SeqCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instSeqCompactSpace
theorem fact94 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
theorem fact95 : ¬(Finite TopologyByExample.LongRay) :=
  propLogic3 _ _ fact94 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.LongRay)))
theorem fact96 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LongRay) :=
  propLogic7 _ _ _ fact93 fact95 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.LongRay)))
theorem fact97 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.LongRay) :=
  propLogic2 _ _ _ fact92 fact96 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.LongRay)))
theorem fact98 : TopologyByExample.KCSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact91 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.LongRay)))
theorem fact99 : TopologyByExample.CoherentSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact98 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.LongRay)))
theorem fact100 : FirstCountableTopology TopologyByExample.LongRay := TopologyByExample.LongRay.instFirstCountableTopology
theorem fact101 : FrechetUrysohnSpace TopologyByExample.LongRay :=
  propLogic4 _ _ fact100 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.LongRay)))
theorem fact102 : SequentialSpace TopologyByExample.LongRay :=
  propLogic4 _ _ fact101 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.LongRay)))
theorem fact103 : TopologyByExample.CountablyTightSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact102 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.LongRay)))
theorem fact104 : CountablyCompactSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact93 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongRay)))
theorem fact105 : TopologyByExample.KCSquare TopologyByExample.LongRay :=
  propLogic0 _ _ fact91 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (TopologyByExample.LongRay)))
theorem fact106 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
theorem fact107 : RegularSpace TopologyByExample.LongRay :=
  propLogic12 _ _ _ fact91 fact106 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LongRay)))
theorem fact108 : LocallyCompactSpace TopologyByExample.LongRay :=
  propLogic12 _ _ _ fact107 fact106 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.LongRay)))
theorem fact109 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.LongRay :=
  propLogic4 _ _ fact98 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.LongRay)))
theorem fact110 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact111 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic4 _ _ fact110 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact112 : T2Space ℕ :=
  propLogic4 _ _ fact111 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact113 : TopologyByExample.KCSpace ℕ :=
  propLogic0 _ _ fact112 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ)))
theorem fact114 : TopologyByExample.CoherentSpace ℕ :=
  propLogic0 _ _ fact113 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℕ)))
theorem fact115 : TopologyByExample.HasDispersionPoint (WithTopology Bool ⊤) := TopologyByExample.DispersionExamples.indiscrete_pair_dispersion
theorem fact116 : TopologyByExample.BiconnectedSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact115 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (WithTopology Bool ⊤)))
theorem fact117 : IndiscreteTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact118 : ¬(Subsingleton (WithTopology Bool ⊤)) :=
  have h198 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h198
  (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h198
    exact (not_subsingleton X))
theorem fact119 : ¬(T0Space (WithTopology Bool ⊤)) :=
  propLogic28 _ _ _ fact117 fact118 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact120 : Finite (WithTopology Bool ⊤) :=
  propLogic40 _ _ _ fact116 fact119 (fun _ h2 ↦ «conditional_rule.biconnected-not-t0-implies-finite» (X := (WithTopology Bool ⊤)) (h2 := h2))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition121 : Nonempty ℕ := by
  have h202 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h202
  have h201 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h202
    exact (inferInstance))
  exact h201
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition122 : Nonempty (WithTopology Bool ⊤) := by
  have h205 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h205
  have h204 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h205
    exact (inferInstance))
  exact h204
theorem fact123 : TopologyByExample.CoherentSpace (ℕ × WithTopology Bool ⊤) :=
  have _h203 : Nonempty ℕ := condition121
  have _h206 : Nonempty (WithTopology Bool ⊤) := condition122
  propLogic59 _ _ _ _ _ fact114 fact120 («conditional_rule.product-coherent-transfers» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact124 : ¬(Finite ℕ) :=
  have h211 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h211
  (by
    let X := ℕ
    let h_infinite := h211
    exact (Infinite.not_finite))
theorem fact125 : ¬(CompactSpace ℕ) :=
  propLogic8 _ _ _ fact110 fact124 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact126 : ¬(CompactSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h213 : Nonempty ℕ := condition121
  have _h214 : Nonempty (WithTopology Bool ⊤) := condition122
  propLogic48 _ _ _ fact125 («conditional_rule.product-compact» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact127 : Countable (ℕ × WithTopology Bool ⊤) := inferInstance
theorem fact128 : TopologyByExample.HereditarilySeparableSpace (ℕ × WithTopology Bool ⊤) :=
  propLogic4 _ _ fact127 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (ℕ × WithTopology Bool ⊤)))
theorem fact129 : TopologyByExample.CountablyTightSpace (ℕ × WithTopology Bool ⊤) :=
  propLogic0 _ _ fact128 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (ℕ × WithTopology Bool ⊤)))
theorem fact130 : Countable ℕ :=
  have h224 : Countable ℕ := inferInstance
  let : Countable ℕ := h224
  (by
    let X := ℕ
    let h_countable := h224
    exact (inferInstance))
theorem fact131 : LindelofSpace ℕ :=
  propLogic4 _ _ fact130 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (ℕ)))
theorem fact132 : ¬(CountablyCompactSpace ℕ) :=
  propLogic9 _ _ _ fact131 fact125 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (ℕ)))
theorem fact133 : ¬(CountablyCompactSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h227 : Nonempty (WithTopology Bool ⊤) := condition122
  propLogic47 _ _ fact132 («conditional_rule.product-countably-compact-first-factor» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact134 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact135 : SecondCountableTopology ℕ :=
  propLogic4 _ _ fact134 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact136 : FirstCountableTopology ℕ :=
  propLogic0 _ _ fact135 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℕ)))
theorem fact137 : SecondCountableTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact138 : FirstCountableTopology (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact137 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (WithTopology Bool ⊤)))
theorem fact139 : FirstCountableTopology (ℕ × WithTopology Bool ⊤) :=
  propLogic10 _ _ _ fact136 fact138 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact140 : FrechetUrysohnSpace (ℕ × WithTopology Bool ⊤) :=
  propLogic4 _ _ fact139 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (ℕ × WithTopology Bool ⊤)))
theorem fact141 : ¬(T1Space (WithTopology Bool ⊤)) :=
  propLogic3 _ _ fact119 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact142 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (WithTopology Bool ⊤)) :=
  propLogic3 _ _ fact141 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (WithTopology Bool ⊤)))
theorem fact143 : ¬(TopologyByExample.KCSpace (WithTopology Bool ⊤)) :=
  propLogic1 _ _ fact142 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (WithTopology Bool ⊤)))
theorem fact144 : ¬(TopologyByExample.KCSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h247 : Nonempty ℕ := condition121
  have _h248 : Nonempty (WithTopology Bool ⊤) := condition122
  propLogic49 _ _ _ fact143 («conditional_rule.product-kc-space-factors» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact145 : ¬(TopologyByExample.KCSquare (ℕ × WithTopology Bool ⊤)) :=
  propLogic3 _ _ fact144 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (ℕ × WithTopology Bool ⊤)))
theorem fact146 : LocallyConnectedSpace ℕ :=
  propLogic4 _ _ fact110 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact147 : LocallyCompactSpace ℕ :=
  propLogic6 _ _ _ fact146 fact134 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (ℕ)))
theorem fact148 : TopologicalSpace.NoetherianSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact117 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (WithTopology Bool ⊤)))
theorem fact149 : PrespectralSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact148 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (WithTopology Bool ⊤)))
theorem fact150 : LocallyCompactSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact149 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (WithTopology Bool ⊤)))
theorem fact151 : LocallyCompactSpace (ℕ × WithTopology Bool ⊤) :=
  propLogic10 _ _ _ fact147 fact150 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact152 : SequentialSpace (ℕ × WithTopology Bool ⊤) :=
  propLogic4 _ _ fact140 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (ℕ × WithTopology Bool ⊤)))
theorem fact153 : LocallyPathConnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact117 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact154 : ¬(DiscreteTopology (WithTopology Bool ⊤)) :=
  propLogic39 _ _ _ fact117 fact118 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact155 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic7 _ _ _ fact153 fact154 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact156 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h274 : Nonempty ℕ := condition121
  have _h275 : Nonempty (WithTopology Bool ⊤) := condition122
  propLogic60 _ _ _ fact155 («conditional_rule.product-totally-path-disconnected» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact157 : ¬(TopologyByExample.SequentiallyDiscreteSpace (ℕ × WithTopology Bool ⊤)) :=
  propLogic1 _ _ fact156 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (ℕ × WithTopology Bool ⊤)))
theorem fact158 : ¬(T1Space (ℕ × WithTopology Bool ⊤)) :=
  have _h279 : Nonempty ℕ := condition121
  have _h280 : Nonempty (WithTopology Bool ⊤) := condition122
  propLogic60 _ _ _ fact141 («conditional_rule.product-t1» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact159 : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact117 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact160 : Countable (WithTopology Bool ⊤) := inferInstance
theorem fact161 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic8 _ _ _ fact160 fact118 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact162 : ¬(T2Space (WithTopology Bool ⊤)) :=
  propLogic7 _ _ _ fact159 fact161 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact163 : ¬(T2Space (ℕ × WithTopology Bool ⊤)) :=
  have _h289 : Nonempty ℕ := condition121
  have _h290 : Nonempty (WithTopology Bool ⊤) := condition122
  propLogic60 _ _ _ fact162 («conditional_rule.product-t2» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact164 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (ℕ × WithTopology Bool ⊤)) :=
  propLogic3 _ _ fact158 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (ℕ × WithTopology Bool ⊤)))
theorem fact165 : TopologicalSpace.MetrizableSpace ℚ := inferInstance
theorem fact166 : T2Space ℚ :=
  propLogic4 _ _ fact165 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℚ)))
theorem fact167 : TopologyByExample.CoherentSpace (OnePoint ℚ) :=
  propLogic56 _ _ _ _ _ _ _ _ _ _ fact166 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
theorem fact168 : CompactSpace (OnePoint ℚ) :=
  propLogic14 _ («conditional_rule.one-point-compactification-compact» (X := (ℚ)))
theorem fact169 : CountablyCompactSpace (OnePoint ℚ) :=
  propLogic4 _ _ fact168 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint ℚ)))
theorem fact170 : FirstCountableTopology ℚ :=
  propLogic0 _ _ fact165 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (ℚ)))
theorem fact171 : TopologyByExample.KCSpace (OnePoint ℚ) :=
  propLogic61 _ _ _ _ _ _ _ _ _ _ fact166 fact170 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
theorem fact172 : ¬(WeaklyLocallyCompactSpace ℚ) := TopologyByExample.Rationals.not_weaklyLocallyCompactSpace
theorem fact173 : ¬(T2Space (OnePoint ℚ)) :=
  propLogic62 _ _ _ fact172 («conditional_rule.one-point-compactification-t2» (X := (ℚ)))
theorem fact174 : ¬(TopologyByExample.KCSquare (OnePoint ℚ)) :=
  propLogic27 _ _ _ fact168 fact173 (fun _ _ ↦ «conditional_rule.compact-kc-square-implies-t2» (X := (OnePoint ℚ)))
theorem fact175 : ¬(LocallyCompactSpace ℚ) :=
  propLogic1 _ _ fact172 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact176 : ¬(LocallyCompactSpace (OnePoint ℚ)) :=
  propLogic63 _ _ _ _ _ _ _ _ _ _ fact175 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
theorem fact177 : T1Space ℚ :=
  propLogic0 _ _ fact166 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℚ)))
theorem fact178 : T1Space (OnePoint ℚ) :=
  propLogic45 _ _ fact177 («conditional_rule.one-point-compactification-t1» (X := (ℚ)))
theorem fact179 : TopologyByExample.UniqueSequentialLimitsSpace (OnePoint ℚ) :=
  propLogic4 _ _ fact171 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (OnePoint ℚ)))
theorem fact180 : CompactSpace (TopologyByExample.OpenExtension ℚ) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (ℚ)))
theorem fact181 : ¬(TopologyByExample.CompactOpenHomeoGroup ℚ) := TopologyByExample.HomeoGroups.rat_not_compactOpenHomeoGroup
theorem fact182 : ¬(Finite ℚ) :=
  propLogic3 _ _ fact181 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (ℚ)))
theorem fact183 : ¬(Finite (TopologyByExample.OpenExtension ℚ)) :=
  propLogic64 _ _ fact182 («conditional_rule.open-extension-finite» (X := (ℚ)))
theorem fact184 : ¬(TopologyByExample.AnticompactSpace (TopologyByExample.OpenExtension ℚ)) :=
  propLogic39 _ _ _ fact180 fact183 (fun _ _ ↦ «conditional_rule.anticompact-compact-implies-finite» (X := (TopologyByExample.OpenExtension ℚ)))
theorem fact185 : TopologyByExample.KCSpace ℚ :=
  propLogic0 _ _ fact166 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℚ)))
theorem fact186 : TopologyByExample.CoherentSpace ℚ :=
  propLogic0 _ _ fact185 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℚ)))
theorem fact187 : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ℚ) :=
  propLogic45 _ _ fact186 («conditional_rule.open-extension-coherent» (X := (ℚ)))
theorem fact188 : Countable ℚ := inferInstance
theorem fact189 : SecondCountableTopology ℚ :=
  propLogic55 _ _ _ fact188 fact170 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (ℚ)))
theorem fact190 : SecondCountableTopology (TopologyByExample.OpenExtension ℚ) :=
  propLogic45 _ _ fact189 («conditional_rule.open-extension-second-countable» (X := (ℚ)))
theorem fact191 : TopologyByExample.HereditarilySeparableSpace (TopologyByExample.OpenExtension ℚ) :=
  propLogic0 _ _ fact190 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.OpenExtension ℚ)))
theorem fact192 : TopologyByExample.CountablyTightSpace (TopologyByExample.OpenExtension ℚ) :=
  propLogic0 _ _ fact191 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.OpenExtension ℚ)))
theorem fact193 : CountablyCompactSpace (TopologyByExample.OpenExtension ℚ) :=
  propLogic14 _ («conditional_rule.open-extension-countably-compact» (X := (ℚ)))
theorem fact194 : FirstCountableTopology (TopologyByExample.OpenExtension ℚ) :=
  propLogic45 _ _ fact170 («conditional_rule.open-extension-first-countable» (X := (ℚ)))
theorem fact195 : FrechetUrysohnSpace (TopologyByExample.OpenExtension ℚ) :=
  propLogic4 _ _ fact194 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.OpenExtension ℚ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition196 : Nonempty ℚ := by
  have h349 : Nonempty ℚ := inferInstance
  exact h349
theorem fact197 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ℚ)) :=
  have _h350 : Nonempty ℚ := condition196
  propLogic65 _ («conditional_rule.open-extension-not-kc-space» (X := (ℚ)))
theorem fact198 : ¬(TopologyByExample.KCSquare (TopologyByExample.OpenExtension ℚ)) :=
  propLogic3 _ _ fact197 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.OpenExtension ℚ)))
theorem fact199 : ¬(LocallyCompactSpace (TopologyByExample.OpenExtension ℚ)) :=
  propLogic64 _ _ fact175 («conditional_rule.open-extension-locally-compact» (X := (ℚ)))
theorem fact200 : SequentialSpace (TopologyByExample.OpenExtension ℚ) :=
  propLogic4 _ _ fact195 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.OpenExtension ℚ)))
theorem fact201 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension ℚ)) :=
  have _h360 : Nonempty ℚ := condition196
  propLogic65 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (ℚ)))
theorem fact202 : ¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.OpenExtension ℚ)) :=
  propLogic1 _ _ fact201 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.OpenExtension ℚ)))
theorem fact203 : ¬(T1Space (TopologyByExample.OpenExtension ℚ)) :=
  have _h364 : Nonempty ℚ := condition196
  propLogic65 _ («conditional_rule.open-extension-not-t1» (X := (ℚ)))
theorem fact204 : ¬(T2Space (TopologyByExample.OpenExtension ℚ)) :=
  have _h367 : Nonempty ℚ := condition196
  propLogic65 _ («conditional_rule.open-extension-not-t2» (X := (ℚ)))
theorem fact205 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.OpenExtension ℚ)) :=
  propLogic3 _ _ fact203 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.OpenExtension ℚ)))
theorem fact206 : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem fact207 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact208 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact209 : PreconnectedSpace ℝ :=
  propLogic0 _ _ fact208 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact210 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition211 : Nonempty ℝ := by
  have h375 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h375
theorem fact212 : ¬(Subsingleton ℝ) :=
  have _h376 : Nonempty ℝ := condition211
  propLogic3 _ _ fact210 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact213 : ¬(Countable ℝ) :=
  propLogic23 _ _ _ fact206 fact212 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (ℝ)))
theorem fact214 : TopologyByExample.RealcompactSpace ℝ := inferInstance
theorem fact215 : ¬(TopologyByExample.PseudocompactSpace ℝ) :=
  propLogic9 _ _ _ fact214 fact207 (fun _ _ ↦ «conditional_rule.realcompact-pseudocompact-implies-compact» (X := (ℝ)))
theorem fact216 : ¬(CountablyCompactSpace ℝ) :=
  propLogic1 _ _ fact215 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (ℝ)))
theorem fact217 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact218 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact219 : SecondCountableTopology ℝ :=
  propLogic4 _ _ fact218 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact220 : FirstCountableTopology ℝ :=
  propLogic0 _ _ fact219 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℝ)))
theorem fact221 : TopologyByExample.HereditarilySeparableSpace ℝ :=
  propLogic0 _ _ fact219 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (ℝ)))
theorem fact222 : LocallyCompactSpace ℝ :=
  propLogic55 _ _ _ fact209 fact218 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (ℝ)))
theorem fact223 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact224 : SigmaCompactSpace ℝ :=
  propLogic0 _ _ fact223 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact225 : T2Space ℝ :=
  propLogic4 _ _ fact217 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact226 : T1Space ℝ :=
  propLogic0 _ _ fact225 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact227 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ) :=
  propLogic33 _ _ _ fact208 fact212 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (ℝ)))
theorem fact228 : ¬(TopologyByExample.CoherentSpace TopologyByExample.Telophase) := TopologyByExample.DomainTheorySeedValues.telophase_not_coherentSpace
theorem fact229 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic26 _ _ _ fact228 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact230 : SecondCountableTopology TopologyByExample.Telophase := TopologyByExample.Telophase.secondCountableTopology
theorem fact231 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.Telophase :=
  propLogic0 _ _ fact230 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.Telophase)))
theorem fact232 : TopologyByExample.CountablyTightSpace TopologyByExample.Telophase :=
  propLogic0 _ _ fact231 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.Telophase)))
theorem fact233 : TopologyByExample.CountablyTightSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic25 _ _ _ fact232 fact75 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact234 : CompactSpace TopologyByExample.Telophase := TopologyByExample.Telophase.compactSpace
theorem fact235 : CountablyCompactSpace TopologyByExample.Telophase :=
  propLogic4 _ _ fact234 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Telophase)))
theorem fact236 : CountablyCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic25 _ _ _ fact235 fact76 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact237 : ¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic24 _ _ _ fact80 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact238 : ¬(FrechetUrysohnSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic24 _ _ _ fact79 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact239 : ¬(TopologyByExample.KCSpace TopologyByExample.Telophase) :=
  propLogic3 _ _ fact228 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.Telophase)))
theorem fact240 : ¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic26 _ _ _ fact239 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact241 : ¬(TopologyByExample.KCSquare TopologyByExample.Telophase) :=
  propLogic3 _ _ fact239 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.Telophase)))
theorem fact242 : ¬(TopologyByExample.KCSquare ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic26 _ _ _ fact241 («conditional_rule.sum-kc-square» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact243 : FirstCountableTopology TopologyByExample.Telophase :=
  propLogic0 _ _ fact230 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Telophase)))
theorem fact244 : FrechetUrysohnSpace TopologyByExample.Telophase :=
  propLogic4 _ _ fact243 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Telophase)))
theorem fact245 : SequentialSpace TopologyByExample.Telophase :=
  propLogic4 _ _ fact244 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Telophase)))
theorem fact246 : SequentialSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic25 _ _ _ fact245 fact74 («conditional_rule.sum-sequential» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact247 : T1Space TopologyByExample.Telophase := TopologyByExample.Telophase.t1Space
theorem fact248 : T1Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic25 _ _ _ fact247 fact88 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact249 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Telophase := TopologyByExample.Telophase.pathPreconnectedSpace
theorem fact250 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.Telophase) := TopologyByExample.Telophase.not_arcConnectedSpace
theorem fact251 : ¬(T2Space TopologyByExample.Telophase) :=
  propLogic7 _ _ _ fact249 fact250 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.Telophase)))
theorem fact252 : ¬(T2Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic26 _ _ _ fact251 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact253 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.Telophase) :=
  propLogic28 _ _ _ fact243 fact251 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (TopologyByExample.Telophase)))
theorem fact254 : ¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic26 _ _ _ fact253 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FranklinCompact.Space)))
end TopologyByExample.Slices.WeakSeparation.Witnesses.Shared02
