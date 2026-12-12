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
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CollapsedSpine
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.MultiFan
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
public import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.TightNovak
public import TopologyByExample.Spaces.VanDouwenCompact
public import TopologyByExample.Spaces.VanDouwenFrechet
public import TopologyByExample.Spaces.VanDouwenProperties
public import TopologyByExample.Spaces.VanDouwenTopology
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
public import TopologyByExample.Theorems.MADLabelled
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
theorem fact0 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CollapsedSpine.Compactification := TopologyByExample.CollapsedSpine.sequentiallyDiscreteSpace
theorem fact1 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CollapsedSpine.Compactification :=
  propLogic4 _ _ fact0 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.CollapsedSpine.Compactification)))
theorem fact2 : T1Space TopologyByExample.CollapsedSpine.Compactification :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.CollapsedSpine.Compactification)))
theorem fact3 : CompactSpace TopologyByExample.CollapsedSpine.Compactification := TopologyByExample.CollapsedSpine.compactSpace
theorem fact4 : ¬(T2Space TopologyByExample.CollapsedSpine.Compactification) := TopologyByExample.CollapsedSpine.not_t2Space
theorem fact5 : ¬(TopologyByExample.KCSquare TopologyByExample.CollapsedSpine.Compactification) :=
  propLogic35 _ _ _ fact3 fact4 (fun _ _ ↦ «conditional_rule.compact-kc-square-implies-t2» (X := (TopologyByExample.CollapsedSpine.Compactification)))
theorem fact6 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.CollapsedSpine.Compactification) :=
  propLogic44 _ _ _ fact2 fact5 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-square» (X := (TopologyByExample.CollapsedSpine.Compactification)))
theorem fact7 : TopologyByExample.KCSpace TopologyByExample.CollapsedSpine.Compactification := TopologyByExample.CollapsedSpine.kcSpace
theorem fact8 : TopologyByExample.CoherentSpace TopologyByExample.CollapsedSpine.Compactification :=
  propLogic0 _ _ fact7 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.CollapsedSpine.Compactification)))
theorem fact9 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CollapsedSpine.Compactification) := TopologyByExample.CollapsedSpine.not_countablyTightSpace
theorem fact10 : CountablyCompactSpace TopologyByExample.CollapsedSpine.Compactification :=
  propLogic4 _ _ fact3 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CollapsedSpine.Compactification)))
theorem fact11 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CollapsedSpine.Compactification :=
  propLogic4 _ _ fact7 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.CollapsedSpine.Compactification)))
theorem fact12 : ¬(FirstCountableTopology TopologyByExample.CollapsedSpine.Compactification) :=
  propLogic2 _ _ _ fact11 fact4 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (TopologyByExample.CollapsedSpine.Compactification)))
theorem fact13 : ¬(SequentialSpace TopologyByExample.CollapsedSpine.Compactification) :=
  propLogic3 _ _ fact9 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CollapsedSpine.Compactification)))
theorem fact14 : ¬(FrechetUrysohnSpace TopologyByExample.CollapsedSpine.Compactification) :=
  propLogic1 _ _ fact13 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CollapsedSpine.Compactification)))
theorem fact15 : TopologyByExample.WellFilteredSpace TopologyByExample.CollapsedSpine.Compactification :=
  propLogic4 _ _ fact7 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.CollapsedSpine.Compactification)))
theorem fact16 : ¬(LocallyCompactSpace TopologyByExample.CollapsedSpine.Compactification) :=
  propLogic45 _ _ _ _ _ fact2 fact15 fact8 fact4 (fun _ _ _ _ ↦ «conditional_rule.t1-well-filtered-coherent-locally-compact-implies-t2» (X := (TopologyByExample.CollapsedSpine.Compactification)))
theorem fact17 : AlexandrovDiscrete (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact18 : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  have h27 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h27
  have h28 : Nontrivial (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h27
    exact (TopologyByExample.nontrivial_of_uncountable X))
  let : Nontrivial (WithDiscreteTopology ℝ) := h28
  have h29 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h27
    let h_nontrivial := h28
    exact (inferInstance))
  let : Nonempty (WithDiscreteTopology ℝ) := h29
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h27
    let h_nontrivial := h28
    let h_nonempty := h29
    exact (inferInstance))
theorem fact19 : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact20 : SigmaCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact19 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact21 : ¬(Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  have h35 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h35
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h35
    exact (not_countable))
theorem fact22 : ¬(TopologyByExample.AnticompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic2 _ _ _ fact20 fact21 (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact23 : FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact17 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact24 : FrechetUrysohnSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact23 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact25 : SequentialSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact24 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact26 : TopologyByExample.CountablyTightSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact25 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact27 : CountablyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact19 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact28 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic10 _ _ fact18 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact29 : ¬(Finite (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic3 _ _ fact21 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact30 : ¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic14 _ _ _ fact17 fact28 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact31 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic3 _ _ fact30 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact32 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic1 _ _ fact31 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact33 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact18 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact34 : ¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic39 _ _ _ _ _ fact19 fact33 fact23 fact21 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact35 : ¬(TopologyByExample.KCSquare (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic35 _ _ _ fact19 fact34 (fun _ _ ↦ «conditional_rule.compact-kc-square-implies-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact36 : LocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact17 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact37 : TopologyByExample.UltraconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact38 : SeqCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic20 _ _ _ fact19 fact37 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact39 : ¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic16 _ _ _ fact38 fact29 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact40 : CompactSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.compactSpace
theorem fact41 : SigmaCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic4 _ _ fact40 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact42 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_hereditarilySeparableSpace
theorem fact43 : ¬(Countable TopologyByExample.FranklinCompact.Space) :=
  propLogic1 _ _ fact42 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact44 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic2 _ _ _ fact41 fact43 (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact45 : T2Space TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.t2Space
theorem fact46 : TopologyByExample.KCSpace TopologyByExample.FranklinCompact.Space :=
  propLogic0 _ _ fact45 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact47 : TopologyByExample.CoherentSpace TopologyByExample.FranklinCompact.Space :=
  propLogic0 _ _ fact46 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact48 : SequentialSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.sequentialSpace
theorem fact49 : TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space :=
  propLogic0 _ _ fact48 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact50 : CountablyCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic4 _ _ fact40 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact51 : ¬(TopologyByExample.DyadicSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_dyadicSpace
theorem fact52 : ¬(Finite TopologyByExample.FranklinCompact.Space) :=
  propLogic46 _ _ _ fact45 fact51 (fun _ _ ↦ «conditional_rule.finite-t2-implies-dyadic» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact53 : ¬(FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_frechetUrysohnSpace
theorem fact54 : ¬(FirstCountableTopology TopologyByExample.FranklinCompact.Space) :=
  propLogic1 _ _ fact53 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact55 : TopologyByExample.KCSquare TopologyByExample.FranklinCompact.Space :=
  propLogic0 _ _ fact45 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact56 : WeaklyLocallyCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic4 _ _ fact40 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact57 : RegularSpace TopologyByExample.FranklinCompact.Space :=
  propLogic17 _ _ _ fact45 fact56 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact58 : LocallyCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic17 _ _ _ fact57 fact56 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact59 : TopologyByExample.ScatteredSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.scatteredSpace
theorem fact60 : SeqCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic42 _ _ _ fact40 fact59 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact61 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic16 _ _ _ fact60 fact52 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact62 : T1Space TopologyByExample.FranklinCompact.Space :=
  propLogic0 _ _ fact45 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact63 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.FranklinCompact.Space :=
  propLogic4 _ _ fact46 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact64 : ¬(TopologyByExample.CoherentSpace TopologyByExample.MultiFan) := TopologyByExample.MultiFan.not_coherentSpace
theorem fact65 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.MultiFan) :=
  propLogic1 _ _ fact64 (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.MultiFan)))
theorem fact66 : CompactSpace TopologyByExample.MultiFan := TopologyByExample.MultiFan.instCompactSpace
theorem fact67 : FirstCountableTopology TopologyByExample.MultiFan := TopologyByExample.MultiFan.instFirstCountableTopology
theorem fact68 : FrechetUrysohnSpace TopologyByExample.MultiFan :=
  propLogic4 _ _ fact67 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.MultiFan)))
theorem fact69 : SequentialSpace TopologyByExample.MultiFan :=
  propLogic4 _ _ fact68 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.MultiFan)))
theorem fact70 : TopologyByExample.CountablyTightSpace TopologyByExample.MultiFan :=
  propLogic0 _ _ fact69 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.MultiFan)))
theorem fact71 : CountablyCompactSpace TopologyByExample.MultiFan :=
  propLogic4 _ _ fact66 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.MultiFan)))
theorem fact72 : ¬(TopologyByExample.KCSpace TopologyByExample.MultiFan) :=
  propLogic3 _ _ fact64 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.MultiFan)))
theorem fact73 : ¬(TopologyByExample.KCSquare TopologyByExample.MultiFan) :=
  propLogic3 _ _ fact72 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.MultiFan)))
theorem fact74 : ¬(LocallyCompactSpace TopologyByExample.MultiFan) := TopologyByExample.MultiFan.not_locallyCompactSpace
theorem fact75 : ¬(T2Space TopologyByExample.MultiFan) :=
  propLogic3 _ _ fact72 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.MultiFan)))
theorem fact76 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.MultiFan) :=
  propLogic14 _ _ _ fact67 fact75 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (TopologyByExample.MultiFan)))
theorem fact77 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.MultiFan) :=
  propLogic1 _ _ fact76 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-unique-sequential-limits» (X := (TopologyByExample.MultiFan)))
theorem fact78 : T1Space TopologyByExample.MultiFan := TopologyByExample.MultiFan.instT1Space
theorem fact79 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
theorem fact80 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
theorem fact81 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact80 (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1))
theorem fact82 : ¬(Finite TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact79 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact83 : FirstCountableTopology TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instFirstCountableTopology
theorem fact84 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact85 : SeqCompactSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h130 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.OmegaOne) → (SeqCompactSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.OmegaOne := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.OmegaOne)
    have h129 : SeqCompactSpace TopologyByExample.OmegaOne := propLogic7 (CountablyCompactSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (SeqCompactSpace TopologyByExample.OmegaOne) fact84 fact81 h130
    exact h129
theorem fact86 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OmegaOne :=
  propLogic47 _ _ _ fact85 fact82 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.OmegaOne)) (h2 := h2))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact87 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h134 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h133 : T2Space TopologyByExample.OmegaOne := propLogic4 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) fact84 h134
    exact h133
theorem fact88 : TopologyByExample.KCSpace TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact87 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.OmegaOne)))
theorem fact89 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
theorem fact90 : RegularSpace TopologyByExample.OmegaOne :=
  propLogic17 _ _ _ fact87 fact89 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact91 : LocallyCompactSpace TopologyByExample.OmegaOne :=
  propLogic17 _ _ _ fact90 fact89 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact92 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instCountablyParacompactSpace
theorem fact93 : ¬(TopologyByExample.FullyT4Space TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_fullyT4Space
theorem fact94 : ¬(DiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact93 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.OpenLongRay)))
theorem fact95 : FirstCountableTopology TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instFirstCountableTopology
theorem fact96 : FrechetUrysohnSpace TopologyByExample.OpenLongRay :=
  propLogic4 _ _ fact95 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.OpenLongRay)))
theorem fact97 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact98 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h147 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h146 : T2Space TopologyByExample.OpenLongRay := propLogic4 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) fact97 h147
    exact h146
theorem fact99 : T1Space TopologyByExample.OpenLongRay :=
  propLogic0 _ _ fact98 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
theorem fact100 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OpenLongRay) :=
  propLogic16 _ _ _ fact96 fact94 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact101 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OpenLongRay :=
  propLogic48 _ _ _ fact99 fact100 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.OpenLongRay)) (h2 := h2))
theorem fact102 : TopologyByExample.KCSpace TopologyByExample.OpenLongRay :=
  propLogic0 _ _ fact98 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.OpenLongRay)))
theorem fact103 : ¬(ParacompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_paracompactSpace
theorem fact104 : ¬(LindelofSpace TopologyByExample.OpenLongRay) :=
  propLogic22 _ _ _ fact92 fact103 (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.OpenLongRay)))
theorem fact105 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.locallyArcConnectedSpace
theorem fact106 : LocallyPathConnectedSpace TopologyByExample.OpenLongRay :=
  propLogic4 _ _ fact105 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact107 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OpenLongRay) :=
  propLogic16 _ _ _ fact106 fact94 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact108 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
theorem fact109 : ¬(WeaklyLocallyCompactSpace ℚ) := TopologyByExample.Rationals.not_weaklyLocallyCompactSpace
theorem fact110 : ¬(DiscreteTopology ℚ) :=
  propLogic1 _ _ fact109 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact111 : TopologicalSpace.MetrizableSpace ℚ := inferInstance
theorem fact112 : FirstCountableTopology ℚ :=
  propLogic0 _ _ fact111 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (ℚ)))
theorem fact113 : FrechetUrysohnSpace ℚ :=
  propLogic4 _ _ fact112 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (ℚ)))
theorem fact114 : T2Space ℚ :=
  propLogic4 _ _ fact111 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℚ)))
theorem fact115 : TopologyByExample.KCSpace ℚ :=
  propLogic0 _ _ fact114 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℚ)))
theorem fact116 : ¬(LocallyCompactSpace ℚ) :=
  propLogic1 _ _ fact109 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact117 : ¬(TopologyByExample.SequentiallyDiscreteSpace ℚ) :=
  propLogic16 _ _ _ fact113 fact110 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (ℚ)))
theorem fact118 : T1Space ℚ :=
  propLogic0 _ _ fact114 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℚ)))
theorem fact119 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact120 : T2Space ℝ :=
  propLogic4 _ _ fact119 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact121 : T2Space (ℝ × ℝ) :=
  propLogic31 _ _ fact120 fact120 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact122 : TopologyByExample.KCSpace (ℝ × ℝ) :=
  propLogic0 _ _ fact121 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℝ × ℝ)))
theorem fact123 : TopologyByExample.CoherentSpace (ℝ × ℝ) :=
  propLogic0 _ _ fact122 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℝ × ℝ)))
theorem fact124 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℕ) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_noetherianSpace
theorem fact125 : TopologyByExample.CoherentSpace (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact124 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (CofiniteTopology ℕ)))
theorem fact126 : TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)) :=
  propLogic25 _ _ _ fact123 fact125 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
theorem fact127 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition128 : Nonempty ℝ := by
  have h190 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h190
theorem fact129 : ¬(CompactSpace (ℝ × ℝ)) :=
  have _h191 : Nonempty ℝ := condition128
  have _h192 : Nonempty ℝ := condition128
  propLogic32 _ _ fact127 («conditional_rule.product-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact130 : ¬(CompactSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) :=
  propLogic24 _ _ _ fact129 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
theorem fact131 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact132 : SecondCountableTopology ℝ :=
  propLogic4 _ _ fact131 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact133 : TopologyByExample.HereditarilySeparableSpace ℝ :=
  propLogic0 _ _ fact132 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (ℝ)))
theorem fact134 : TopologyByExample.HereditarilySeparableSpace (ℝ × ℝ) :=
  propLogic40 _ _ _ fact133 fact132 («conditional_rule.product-hereditarily-separable-second-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact135 : TopologyByExample.CountablyTightSpace (ℝ × ℝ) :=
  propLogic0 _ _ fact134 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (ℝ × ℝ)))
theorem fact136 : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h207 : Countable ℕ := inferInstance
  let : Countable ℕ := h207
  (by
    let X := ℕ
    let h_countable := h207
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
theorem fact137 : TopologyByExample.HereditarilySeparableSpace (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact136 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (CofiniteTopology ℕ)))
theorem fact138 : TopologyByExample.CountablyTightSpace (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact137 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (CofiniteTopology ℕ)))
theorem fact139 : TopologyByExample.CountablyTightSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)) :=
  propLogic25 _ _ _ fact135 fact138 («conditional_rule.sum-countable-tightness» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
theorem fact140 : TopologyByExample.RealcompactSpace ℝ := inferInstance
theorem fact141 : ¬(TopologyByExample.PseudocompactSpace ℝ) :=
  propLogic21 _ _ _ fact140 fact127 (fun _ _ ↦ «conditional_rule.realcompact-pseudocompact-implies-compact» (X := (ℝ)))
theorem fact142 : ¬(CountablyCompactSpace ℝ) :=
  propLogic1 _ _ fact141 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (ℝ)))
theorem fact143 : ¬(CountablyCompactSpace (ℝ × ℝ)) :=
  have _h217 : Nonempty ℝ := condition128
  propLogic41 _ _ fact142 («conditional_rule.product-countably-compact-first-factor» (X := (ℝ)) (Y := (ℝ)))
theorem fact144 : ¬(CountablyCompactSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) :=
  propLogic24 _ _ _ fact143 («conditional_rule.sum-countably-compact» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
theorem fact145 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact146 : PreconnectedSpace ℝ :=
  propLogic0 _ _ fact145 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact147 : LocallyCompactSpace ℝ :=
  propLogic42 _ _ _ fact146 fact131 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (ℝ)))
theorem fact148 : LocallyCompactSpace (ℝ × ℝ) :=
  propLogic31 _ _ fact147 fact147 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact149 : PrespectralSpace (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact124 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (CofiniteTopology ℕ)))
theorem fact150 : LocallyCompactSpace (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact149 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact151 : LocallyCompactSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)) :=
  propLogic25 _ _ _ fact148 fact150 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
theorem fact152 : T1Space ℝ :=
  propLogic0 _ _ fact120 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact153 : T1Space (ℝ × ℝ) :=
  propLogic31 _ _ fact152 fact152 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact154 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact155 : T1Space ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)) :=
  propLogic25 _ _ _ fact153 fact154 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
theorem fact156 : FirstCountableTopology (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact136 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact157 : ¬(T2Space (CofiniteTopology ℕ)) :=
  have h244 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h244
  (by
    let X := ℕ
    let h_infinite := h244
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact158 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (CofiniteTopology ℕ)) :=
  propLogic14 _ _ _ fact156 fact157 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact159 : ¬(TopologyByExample.UniqueSequentialLimitsSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) :=
  propLogic23 _ _ _ fact158 («conditional_rule.sum-unique-sequential-limits» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
theorem fact160 : ¬(TopologyByExample.CoherentSpace TopologyByExample.Telophase) := TopologyByExample.DomainTheorySeedValues.telophase_not_coherentSpace
theorem fact161 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.Telophase) :=
  propLogic1 _ _ fact160 (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.Telophase)))
theorem fact162 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.Telophase) := TopologyByExample.Telophase.not_arcConnectedSpace
theorem fact163 : CompactSpace TopologyByExample.Telophase := TopologyByExample.Telophase.compactSpace
theorem fact164 : SecondCountableTopology TopologyByExample.Telophase := TopologyByExample.Telophase.secondCountableTopology
theorem fact165 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.Telophase :=
  propLogic0 _ _ fact164 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.Telophase)))
theorem fact166 : TopologyByExample.CountablyTightSpace TopologyByExample.Telophase :=
  propLogic0 _ _ fact165 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.Telophase)))
theorem fact167 : CountablyCompactSpace TopologyByExample.Telophase :=
  propLogic4 _ _ fact163 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Telophase)))
theorem fact168 : FirstCountableTopology TopologyByExample.Telophase :=
  propLogic0 _ _ fact164 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Telophase)))
theorem fact169 : FrechetUrysohnSpace TopologyByExample.Telophase :=
  propLogic4 _ _ fact168 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Telophase)))
theorem fact170 : ¬(TopologyByExample.KCSpace TopologyByExample.Telophase) :=
  propLogic3 _ _ fact160 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.Telophase)))
theorem fact171 : ¬(TopologyByExample.KCSquare TopologyByExample.Telophase) :=
  propLogic3 _ _ fact170 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.Telophase)))
theorem fact172 : LocallyCompactSpace TopologyByExample.Telophase := TopologyByExample.DomainTheorySeedValues.telophase_locallyCompactSpace
theorem fact173 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Telophase := TopologyByExample.Telophase.pathPreconnectedSpace
theorem fact174 : SequentialSpace TopologyByExample.Telophase :=
  propLogic4 _ _ fact169 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Telophase)))
theorem fact175 : ¬(Subsingleton TopologyByExample.Telophase) :=
  propLogic3 _ _ fact162 (fun _ ↦ «conditional_rule.subsingleton-implies-arc-connected» (X := (TopologyByExample.Telophase)))
theorem fact176 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Telophase) :=
  propLogic43 _ _ _ fact173 fact175 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.Telophase)))
theorem fact177 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Telophase) :=
  propLogic1 _ _ fact176 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.Telophase)))
theorem fact178 : T1Space TopologyByExample.Telophase := TopologyByExample.Telophase.t1Space
theorem fact179 : ¬(T2Space TopologyByExample.Telophase) :=
  propLogic16 _ _ _ fact173 fact162 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.Telophase)))
theorem fact180 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.Telophase) :=
  propLogic14 _ _ _ fact168 fact179 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (TopologyByExample.Telophase)))
theorem fact181 : TopologyByExample.AnticompactSpace TopologyByExample.TightNovak.Space := TopologyByExample.TightNovak.anticompactSpace
theorem fact182 : TopologyByExample.CoherentSpace TopologyByExample.TightNovak.Space :=
  propLogic4 _ _ fact181 (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.TightNovak.Space)))
theorem fact183 : ¬(Finite TopologyByExample.TightNovak.Space) := TopologyByExample.TightNovak.not_finite
theorem fact184 : ¬(CompactSpace TopologyByExample.TightNovak.Space) :=
  propLogic35 _ _ _ fact181 fact183 (fun _ _ ↦ «conditional_rule.anticompact-compact-implies-finite» (X := (TopologyByExample.TightNovak.Space)))
theorem fact185 : TopologyByExample.CountablyTightSpace TopologyByExample.TightNovak.Space := TopologyByExample.TightNovak.countablyTightSpace
theorem fact186 : CountablyCompactSpace TopologyByExample.TightNovak.Space := TopologyByExample.TightNovak.countablyCompactSpace
theorem fact187 : ¬(TopologyByExample.FullyT4Space TopologyByExample.TightNovak.Space) :=
  propLogic49 _ _ _ fact186 fact184 (fun _ _ ↦ «conditional_rule.countably-compact-fully-t4-implies-compact» (X := (TopologyByExample.TightNovak.Space)))
theorem fact188 : ¬(DiscreteTopology TopologyByExample.TightNovak.Space) :=
  propLogic1 _ _ fact187 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.TightNovak.Space)))
theorem fact189 : ¬(SeqCompactSpace TopologyByExample.TightNovak.Space) :=
  propLogic14 _ _ _ fact181 fact183 (fun _ _ ↦ «conditional_rule.anticompact-sequentially-compact-implies-finite» (X := (TopologyByExample.TightNovak.Space)))
theorem fact190 : ¬(SequentialSpace TopologyByExample.TightNovak.Space) :=
  propLogic22 _ _ _ fact186 fact189 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.TightNovak.Space)))
theorem fact191 : ¬(FrechetUrysohnSpace TopologyByExample.TightNovak.Space) :=
  propLogic1 _ _ fact190 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.TightNovak.Space)))
theorem fact192 : ¬(FirstCountableTopology TopologyByExample.TightNovak.Space) :=
  propLogic1 _ _ fact191 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.TightNovak.Space)))
theorem fact193 : T2Space TopologyByExample.TightNovak.Space := TopologyByExample.TightNovak.t2Space
theorem fact194 : TopologyByExample.KCSpace TopologyByExample.TightNovak.Space :=
  propLogic0 _ _ fact193 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.TightNovak.Space)))
theorem fact195 : TopologyByExample.KCSquare TopologyByExample.TightNovak.Space :=
  propLogic0 _ _ fact193 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (TopologyByExample.TightNovak.Space)))
theorem fact196 : T1Space TopologyByExample.TightNovak.Space :=
  propLogic0 _ _ fact193 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.TightNovak.Space)))
theorem fact197 : ¬(WeaklyLocallyCompactSpace TopologyByExample.TightNovak.Space) :=
  propLogic5 _ _ _ _ fact181 fact196 fact188 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (TopologyByExample.TightNovak.Space)))
theorem fact198 : ¬(LocallyCompactSpace TopologyByExample.TightNovak.Space) :=
  propLogic1 _ _ fact197 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.TightNovak.Space)))
theorem fact199 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.TightNovak.Space :=
  propLogic4 _ _ fact194 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.TightNovak.Space)))
theorem fact200 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) := TopologyByExample.VanDouwen.not_biconnectedSpace TopologyByExample.MADSlicing.labelledFamily
theorem fact201 : TopologyByExample.KCSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := TopologyByExample.OpenProblemFrontierSpaces.vanDouwen_kcSpace
theorem fact202 : TopologyByExample.CoherentSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic0 _ _ fact201 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact203 : CompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem fact204 : FrechetUrysohnSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem fact205 : SequentialSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic4 _ _ fact204 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact206 : TopologyByExample.CountablyTightSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic0 _ _ fact205 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact207 : PreirreducibleSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem fact208 : ¬(Subsingleton (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic3 _ _ fact200 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact209 : ¬(T2Space (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic14 _ _ _ fact207 fact208 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact210 : ¬(TopologyByExample.KCSquare (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic35 _ _ _ fact203 fact209 (fun _ _ ↦ «conditional_rule.compact-kc-square-implies-t2» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact211 : T1Space (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem fact212 : TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic4 _ _ fact201 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
end TopologyByExample.Slices.WeakSeparation.Witnesses.Shared02
