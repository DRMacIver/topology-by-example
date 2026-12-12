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
import TopologyByExample.Operators.OpenExtension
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
public import TopologyByExample.Spaces.DoubleUltrafilter
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakNotNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.NovakSpace
public import TopologyByExample.Spaces.NovakTightness
public import TopologyByExample.Spaces.OddEven
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
public import TopologyByExample.Spaces.RankExtension
public import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Spaces.Telophase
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
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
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
public import TopologyByExample.Theorems.UltrafilterCardinalities
import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated shared intermediate witness facts (shard 00).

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
namespace TopologyByExample.Slices.WeakSeparation.Witnesses.Shared00
open TopologyByExample.Slices.WeakSeparation.Witnesses.Core
theorem fact0 : ¬(TopologyByExample.CoherentSpace TopologyByExample.DoubleUltrafilter.Space) := TopologyByExample.DoubleUltrafilter.not_coherentSpace
theorem fact1 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.DoubleUltrafilter.Space) :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.DoubleUltrafilter.Space)))
theorem fact2 : TopologyByExample.ContainsBetaNat TopologyByExample.DoubleUltrafilter.Space := TopologyByExample.DoubleUltrafilter.containsBetaNat
theorem fact3 : ¬(Cardinal.mk TopologyByExample.DoubleUltrafilter.Space ≤ Cardinal.continuum) :=
  propLogic1 _ _ fact2 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.DoubleUltrafilter.Space)))
theorem fact4 : CompactSpace TopologyByExample.DoubleUltrafilter.Space := TopologyByExample.DoubleUltrafilter.compactSpace
theorem fact5 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.DoubleUltrafilter.Space) :=
  propLogic2 _ _ fact2 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.DoubleUltrafilter.Space)))
theorem fact6 : CountablyCompactSpace TopologyByExample.DoubleUltrafilter.Space :=
  propLogic3 _ _ fact4 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.DoubleUltrafilter.Space)))
theorem fact7 : T1Space TopologyByExample.DoubleUltrafilter.Space := TopologyByExample.DoubleUltrafilter.t1Space
theorem fact8 : ¬(FirstCountableTopology TopologyByExample.DoubleUltrafilter.Space) :=
  propLogic4 _ _ _ _ fact4 fact7 fact3 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (TopologyByExample.DoubleUltrafilter.Space)))
theorem fact9 : ¬(SequentialSpace TopologyByExample.DoubleUltrafilter.Space) :=
  propLogic5 _ _ fact5 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.DoubleUltrafilter.Space)))
theorem fact10 : ¬(FrechetUrysohnSpace TopologyByExample.DoubleUltrafilter.Space) :=
  propLogic0 _ _ fact9 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.DoubleUltrafilter.Space)))
theorem fact11 : ¬(TopologyByExample.KCSpace TopologyByExample.DoubleUltrafilter.Space) :=
  propLogic5 _ _ fact0 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.DoubleUltrafilter.Space)))
theorem fact12 : ¬(TopologyByExample.KCSquare TopologyByExample.DoubleUltrafilter.Space) :=
  propLogic5 _ _ fact11 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.DoubleUltrafilter.Space)))
theorem fact13 : LocallyCompactSpace TopologyByExample.DoubleUltrafilter.Space := TopologyByExample.DoubleUltrafilter.locallyCompactSpace
theorem fact14 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DoubleUltrafilter.Space := TopologyByExample.DoubleUltrafilter.sequentiallyDiscreteSpace
theorem fact15 : ¬(T2Space TopologyByExample.DoubleUltrafilter.Space) :=
  propLogic5 _ _ fact11 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.DoubleUltrafilter.Space)))
theorem fact16 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.DoubleUltrafilter.Space :=
  propLogic3 _ _ fact14 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-unique-sequential-limits» (X := (TopologyByExample.DoubleUltrafilter.Space)))
theorem fact17 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact18 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h28 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h27 : T2Space TopologyByExample.OpenLongRay := propLogic3 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) fact17 h28
    exact h27
theorem fact19 : T1Space TopologyByExample.OpenLongRay :=
  propLogic6 _ _ fact18 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
theorem fact20 : FirstCountableTopology TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instFirstCountableTopology
theorem fact21 : FrechetUrysohnSpace TopologyByExample.OpenLongRay :=
  propLogic3 _ _ fact20 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.OpenLongRay)))
theorem fact22 : ¬(TopologyByExample.FullyT4Space TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_fullyT4Space
theorem fact23 : ¬(DiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact22 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.OpenLongRay)))
theorem fact24 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OpenLongRay) :=
  propLogic7 _ _ _ fact21 fact23 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact25 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OpenLongRay :=
  propLogic8 _ _ _ fact19 fact24 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.OpenLongRay)) (h2 := h2))
theorem fact26 : TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic6 _ _ fact25 (fun _ ↦ «conditional_rule.one-point-compactification-has-nontrivial-convergent-sequence» (X := (TopologyByExample.OpenLongRay)))
theorem fact27 : ¬(TopologyByExample.AnticompactSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic9 _ _ fact26 (fun _ ↦ «conditional_rule.anticompact-implies-no-injective-convergent-sequence» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact28 : TopologyByExample.CoherentSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic10 _ _ _ _ _ _ _ _ _ _ fact18 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
theorem fact29 : CompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic11 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact30 : TopologyByExample.KCSpace TopologyByExample.OpenLongRay :=
  propLogic6 _ _ fact18 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.OpenLongRay)))
theorem fact31 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
theorem fact32 : RegularSpace TopologyByExample.OpenLongRay :=
  propLogic12 _ _ _ fact18 fact31 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OpenLongRay)))
theorem fact33 : LocallyCompactSpace TopologyByExample.OpenLongRay :=
  propLogic12 _ _ _ fact32 fact31 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact34 : TopologyByExample.CoreCompactSpace TopologyByExample.OpenLongRay :=
  propLogic6 _ _ fact33 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact35 : TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic13 _ _ _ _ fact30 fact34 («conditional_rule.one-point-compactification-core-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact36 : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OpenLongRay)) := TopologyByExample.CompactHausdorff.longCircle_not_countablyTight
theorem fact37 : CountablyCompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact29 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact38 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instCountablyParacompactSpace
theorem fact39 : ¬(ParacompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_paracompactSpace
theorem fact40 : ¬(LindelofSpace TopologyByExample.OpenLongRay) :=
  propLogic14 _ _ _ fact38 fact39 (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.OpenLongRay)))
theorem fact41 : ¬(FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic15 _ _ _ fact19 fact40 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OpenLongRay)))
theorem fact42 : ¬(SequentialSpace (OnePoint TopologyByExample.OpenLongRay)) := TopologyByExample.LongCircle.not_sequentialSpace
theorem fact43 : ¬(FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic0 _ _ fact42 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact44 : TopologyByExample.SoberSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic16 _ _ _ _ _ _ _ _ _ _ fact18 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
theorem fact45 : LocallyCompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic17 _ _ _ fact44 fact35 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact46 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.locallyArcConnectedSpace
theorem fact47 : LocallyPathConnectedSpace TopologyByExample.OpenLongRay :=
  propLogic3 _ _ fact46 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact48 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OpenLongRay) :=
  propLogic7 _ _ _ fact47 fact23 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact49 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic18 _ _ fact48 («conditional_rule.one-point-compactification-totally-path-disconnected» (X := (TopologyByExample.OpenLongRay)))
theorem fact50 : ¬(TopologyByExample.SequentiallyDiscreteSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic0 _ _ fact49 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact51 : T1Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic19 _ _ fact19 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.OpenLongRay)))
theorem fact52 : TopologyByExample.UniqueSequentialLimitsSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic20 _ _ fact30 («conditional_rule.one-point-compactification-kc-implies-unique-sequential-limits» (X := (TopologyByExample.OpenLongRay)))
theorem fact53 : TopologyByExample.AnticompactSpace TopologyByExample.NovakSpace.Carrier := TopologyByExample.NovakSpace.anticompactSpace
theorem fact54 : ¬(Cardinal.mk TopologyByExample.NovakSpace.Carrier < Cardinal.continuum) := TopologyByExample.NovakSpace.not_cardinalityLessThanContinuum
theorem fact55 : ¬(Cardinal.mk TopologyByExample.NovakSpace.Carrier = Cardinal.continuum) := TopologyByExample.NovakSpace.not_cardinalityContinuum
theorem fact56 : ¬(Cardinal.mk TopologyByExample.NovakSpace.Carrier ≤ Cardinal.continuum) :=
  propLogic21 _ _ _ fact54 fact55 (fun h1 h2 ↦ «conditional_rule.cardinality-at-most-c-not-less-implies-cardinality-c» (X := (TopologyByExample.NovakSpace.Carrier)) (h1 := h1) (h2 := h2))
theorem fact57 : TopologyByExample.CoherentSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic3 _ _ fact53 (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact58 : ¬(SigmaCompactSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_sigmaCompactSpace
theorem fact59 : ¬(CompactSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic0 _ _ fact58 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact60 : TopologicalSpace.SeparableSpace TopologyByExample.NovakSpace.Carrier := TopologyByExample.NovakSpace.separableSpace
theorem fact61 : ∀ S : Set (Set TopologyByExample.NovakSpace.Carrier), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic6 _ _ fact60 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact62 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_countablyTightSpace
theorem fact63 : CountablyCompactSpace TopologyByExample.NovakSpace.Carrier := inferInstance
theorem fact64 : ExtremallyDisconnected TopologyByExample.NovakSpace.Carrier := TopologyByExample.NovakSpace.extremallyDisconnected
theorem fact65 : T2Space TopologyByExample.NovakSpace.Carrier := inferInstance
theorem fact66 : ¬(FirstCountableTopology TopologyByExample.NovakSpace.Carrier) :=
  propLogic22 _ _ _ _ fact65 fact61 fact56 (fun _ h2 _ ↦ «conditional_rule.first-countable-ccc-hausdorff-cardinality» (X := (TopologyByExample.NovakSpace.Carrier)) (h2 := h2))
theorem fact67 : ¬(SequentialSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic5 _ _ fact62 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact68 : ¬(FrechetUrysohnSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic0 _ _ fact67 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact69 : TopologyByExample.KCSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic6 _ _ fact65 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact70 : TopologyByExample.KCSquare TopologyByExample.NovakSpace.Carrier :=
  propLogic6 _ _ fact65 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact71 : ¬(WeaklyLocallyCompactSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_weaklyLocallyCompactSpace
theorem fact72 : ¬(LocallyCompactSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic0 _ _ fact71 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact73 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic23 _ _ _ fact64 fact65 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact74 : T1Space TopologyByExample.NovakSpace.Carrier :=
  propLogic6 _ _ fact65 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact75 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic3 _ _ fact69 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact76 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact77 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic3 _ _ fact76 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact78 : T2Space ℕ :=
  propLogic3 _ _ fact77 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact79 : TopologyByExample.KCSpace ℕ :=
  propLogic6 _ _ fact78 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ)))
theorem fact80 : TopologyByExample.CoherentSpace ℕ :=
  propLogic6 _ _ fact79 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℕ)))
theorem fact81 : TopologyByExample.HasDispersionPoint (WithTopology Bool ⊤) := TopologyByExample.DispersionExamples.indiscrete_pair_dispersion
theorem fact82 : TopologyByExample.BiconnectedSpace (WithTopology Bool ⊤) :=
  propLogic6 _ _ fact81 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (WithTopology Bool ⊤)))
theorem fact83 : IndiscreteTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact84 : ¬(Subsingleton (WithTopology Bool ⊤)) :=
  have h119 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h119
  (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h119
    exact (not_subsingleton X))
theorem fact85 : ¬(T0Space (WithTopology Bool ⊤)) :=
  propLogic24 _ _ _ fact83 fact84 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact86 : Finite (WithTopology Bool ⊤) :=
  propLogic25 _ _ _ fact82 fact85 (fun _ h2 ↦ «conditional_rule.biconnected-not-t0-implies-finite» (X := (WithTopology Bool ⊤)) (h2 := h2))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition87 : Nonempty ℕ := by
  have h123 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h123
  have h122 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h123
    exact (inferInstance))
  exact h122
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition88 : Nonempty (WithTopology Bool ⊤) := by
  have h126 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h126
  have h125 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h126
    exact (inferInstance))
  exact h125
theorem fact89 : TopologyByExample.CoherentSpace (ℕ × WithTopology Bool ⊤) :=
  have _h124 : Nonempty ℕ := condition87
  have _h127 : Nonempty (WithTopology Bool ⊤) := condition88
  propLogic26 _ _ _ _ _ fact80 fact86 («conditional_rule.product-coherent-transfers» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact90 : ¬(Finite ℕ) :=
  have h132 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h132
  (by
    let X := ℕ
    let h_infinite := h132
    exact (Infinite.not_finite))
theorem fact91 : ¬(CompactSpace ℕ) :=
  propLogic27 _ _ _ fact76 fact90 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact92 : ¬(CompactSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h134 : Nonempty ℕ := condition87
  have _h135 : Nonempty (WithTopology Bool ⊤) := condition88
  propLogic28 _ _ _ fact91 («conditional_rule.product-compact» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact93 : Countable (ℕ × WithTopology Bool ⊤) := inferInstance
theorem fact94 : TopologyByExample.HereditarilySeparableSpace (ℕ × WithTopology Bool ⊤) :=
  propLogic3 _ _ fact93 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (ℕ × WithTopology Bool ⊤)))
theorem fact95 : TopologyByExample.CountablyTightSpace (ℕ × WithTopology Bool ⊤) :=
  propLogic6 _ _ fact94 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (ℕ × WithTopology Bool ⊤)))
theorem fact96 : Countable ℕ :=
  have h145 : Countable ℕ := inferInstance
  let : Countable ℕ := h145
  (by
    let X := ℕ
    let h_countable := h145
    exact (inferInstance))
theorem fact97 : LindelofSpace ℕ :=
  propLogic3 _ _ fact96 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (ℕ)))
theorem fact98 : ¬(CountablyCompactSpace ℕ) :=
  propLogic29 _ _ _ fact97 fact91 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (ℕ)))
theorem fact99 : ¬(CountablyCompactSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h148 : Nonempty (WithTopology Bool ⊤) := condition88
  propLogic30 _ _ fact98 («conditional_rule.product-countably-compact-first-factor» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact100 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact101 : SecondCountableTopology ℕ :=
  propLogic3 _ _ fact100 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact102 : FirstCountableTopology ℕ :=
  propLogic6 _ _ fact101 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℕ)))
theorem fact103 : SecondCountableTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact104 : FirstCountableTopology (WithTopology Bool ⊤) :=
  propLogic6 _ _ fact103 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (WithTopology Bool ⊤)))
theorem fact105 : FirstCountableTopology (ℕ × WithTopology Bool ⊤) :=
  propLogic31 _ _ _ fact102 fact104 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact106 : FrechetUrysohnSpace (ℕ × WithTopology Bool ⊤) :=
  propLogic3 _ _ fact105 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (ℕ × WithTopology Bool ⊤)))
theorem fact107 : ¬(T1Space (WithTopology Bool ⊤)) :=
  propLogic5 _ _ fact85 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact108 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (WithTopology Bool ⊤)) :=
  propLogic5 _ _ fact107 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (WithTopology Bool ⊤)))
theorem fact109 : ¬(TopologyByExample.KCSpace (WithTopology Bool ⊤)) :=
  propLogic0 _ _ fact108 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (WithTopology Bool ⊤)))
theorem fact110 : ¬(TopologyByExample.KCSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h168 : Nonempty ℕ := condition87
  have _h169 : Nonempty (WithTopology Bool ⊤) := condition88
  propLogic32 _ _ _ fact109 («conditional_rule.product-kc-space-factors» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact111 : ¬(TopologyByExample.KCSquare (ℕ × WithTopology Bool ⊤)) :=
  propLogic5 _ _ fact110 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (ℕ × WithTopology Bool ⊤)))
theorem fact112 : LocallyConnectedSpace ℕ :=
  propLogic3 _ _ fact76 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact113 : LocallyCompactSpace ℕ :=
  propLogic17 _ _ _ fact112 fact100 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (ℕ)))
theorem fact114 : TopologicalSpace.NoetherianSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact83 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (WithTopology Bool ⊤)))
theorem fact115 : PrespectralSpace (WithTopology Bool ⊤) :=
  propLogic6 _ _ fact114 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (WithTopology Bool ⊤)))
theorem fact116 : LocallyCompactSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact115 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (WithTopology Bool ⊤)))
theorem fact117 : LocallyCompactSpace (ℕ × WithTopology Bool ⊤) :=
  propLogic31 _ _ _ fact113 fact116 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact118 : ZeroDimensionalSpace ℕ :=
  propLogic3 _ _ fact76 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact119 : AlexandrovDiscrete ℕ :=
  propLogic12 _ _ _ fact112 fact118 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (ℕ)))
theorem fact120 : TopologyByExample.BSpace ℕ :=
  propLogic3 _ _ fact119 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (ℕ)))
theorem fact121 : TopologyByExample.CSpace ℕ :=
  propLogic3 _ _ fact120 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (ℕ)))
theorem fact122 : T1Space ℕ :=
  propLogic6 _ _ fact78 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact123 : TopologyByExample.DSpace ℕ :=
  propLogic6 _ _ fact122 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℕ)))
theorem fact124 : TopologyByExample.ScottTopologySpace ℕ :=
  propLogic33 _ _ _ fact121 fact123 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (ℕ)))
theorem fact125 : TopologyByExample.ScottTopologySpace (ℕ × WithTopology Bool ⊤) :=
  have _h200 : Nonempty ℕ := condition87
  have _h201 : Nonempty (WithTopology Bool ⊤) := condition88
  propLogic34 _ _ _ _ _ fact124 fact86 («conditional_rule.product-scott-transfers» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact126 : SequentialSpace (ℕ × WithTopology Bool ⊤) :=
  propLogic33 _ _ _ fact93 fact125 (fun _ _ ↦ «conditional_rule.countable-scott-implies-sequential» (X := (ℕ × WithTopology Bool ⊤)))
theorem fact127 : LocallyPathConnectedSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact83 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact128 : ¬(DiscreteTopology (WithTopology Bool ⊤)) :=
  propLogic35 _ _ _ fact83 fact84 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact129 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic7 _ _ _ fact127 fact128 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact130 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h213 : Nonempty ℕ := condition87
  have _h214 : Nonempty (WithTopology Bool ⊤) := condition88
  propLogic36 _ _ _ fact129 («conditional_rule.product-totally-path-disconnected» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact131 : ¬(TopologyByExample.SequentiallyDiscreteSpace (ℕ × WithTopology Bool ⊤)) :=
  propLogic0 _ _ fact130 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (ℕ × WithTopology Bool ⊤)))
theorem fact132 : ¬(T1Space (ℕ × WithTopology Bool ⊤)) :=
  have _h218 : Nonempty ℕ := condition87
  have _h219 : Nonempty (WithTopology Bool ⊤) := condition88
  propLogic36 _ _ _ fact107 («conditional_rule.product-t1» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact133 : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact83 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact134 : Countable (WithTopology Bool ⊤) := inferInstance
theorem fact135 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic27 _ _ _ fact134 fact84 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact136 : ¬(T2Space (WithTopology Bool ⊤)) :=
  propLogic7 _ _ _ fact133 fact135 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact137 : ¬(T2Space (ℕ × WithTopology Bool ⊤)) :=
  have _h228 : Nonempty ℕ := condition87
  have _h229 : Nonempty (WithTopology Bool ⊤) := condition88
  propLogic36 _ _ _ fact136 («conditional_rule.product-t2» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact138 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h232 : Nonempty ℕ := condition87
  have _h233 : Nonempty (WithTopology Bool ⊤) := condition88
  propLogic36 _ _ _ fact108 («conditional_rule.product-unique-sequential-limits» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact139 : ¬(TopologyByExample.CoherentSpace TopologyByExample.RankExtension) := TopologyByExample.RankExtension.not_coherentSpace
theorem fact140 : CompactSpace TopologyByExample.RankExtension := TopologyByExample.RankExtension.compactSpace
theorem fact141 : TopologyByExample.CountablyTightSpace TopologyByExample.RankExtension := TopologyByExample.RankExtension.countablyTightSpace
theorem fact142 : CountablyCompactSpace TopologyByExample.RankExtension :=
  propLogic3 _ _ fact140 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.RankExtension)))
theorem fact143 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.RankExtension := TopologyByExample.RankExtension.uniqueSequentialLimitsSpace
theorem fact144 : ¬(TopologyByExample.KCSpace TopologyByExample.RankExtension) :=
  propLogic5 _ _ fact139 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.RankExtension)))
theorem fact145 : ¬(T2Space TopologyByExample.RankExtension) :=
  propLogic5 _ _ fact144 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.RankExtension)))
theorem fact146 : ¬(FirstCountableTopology TopologyByExample.RankExtension) :=
  propLogic37 _ _ _ fact143 fact145 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (TopologyByExample.RankExtension)))
theorem fact147 : ¬(SequentialSpace TopologyByExample.RankExtension) :=
  propLogic38 _ _ _ fact143 fact144 (fun _ _ ↦ «conditional_rule.sequential-unique-sequential-limits-implies-kc» (X := (TopologyByExample.RankExtension)))
theorem fact148 : ¬(FrechetUrysohnSpace TopologyByExample.RankExtension) :=
  propLogic0 _ _ fact147 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.RankExtension)))
theorem fact149 : ¬(TopologyByExample.KCSquare TopologyByExample.RankExtension) :=
  propLogic5 _ _ fact144 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.RankExtension)))
theorem fact150 : ¬(LocallyCompactSpace TopologyByExample.RankExtension) := TopologyByExample.RankExtension.not_locallyCompactSpace
theorem fact151 : T1Space TopologyByExample.RankExtension :=
  propLogic6 _ _ fact143 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.RankExtension)))
theorem fact152 : ¬(WeaklyLocallyCompactSpace ℚ) := TopologyByExample.Rationals.not_weaklyLocallyCompactSpace
theorem fact153 : ¬(DiscreteTopology ℚ) :=
  propLogic0 _ _ fact152 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact154 : TopologicalSpace.MetrizableSpace ℚ := inferInstance
theorem fact155 : FirstCountableTopology ℚ :=
  propLogic6 _ _ fact154 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (ℚ)))
theorem fact156 : FrechetUrysohnSpace ℚ :=
  propLogic3 _ _ fact155 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (ℚ)))
theorem fact157 : T2Space ℚ :=
  propLogic3 _ _ fact154 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℚ)))
theorem fact158 : TopologyByExample.KCSpace ℚ :=
  propLogic6 _ _ fact157 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℚ)))
theorem fact159 : ¬(LocallyCompactSpace ℚ) :=
  propLogic0 _ _ fact152 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact160 : ¬(TopologyByExample.SequentiallyDiscreteSpace ℚ) :=
  propLogic7 _ _ _ fact156 fact153 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (ℚ)))
theorem fact161 : T1Space ℚ :=
  propLogic6 _ _ fact157 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℚ)))
theorem fact162 : CompactSpace (Ultrafilter ℕ) := inferInstance
theorem fact163 : SigmaCompactSpace (Ultrafilter ℕ) :=
  propLogic3 _ _ fact162 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Ultrafilter ℕ)))
theorem fact164 : ¬(Cardinal.mk (Ultrafilter ℕ) < Cardinal.continuum) := TopologyByExample.UltrafilterCardinalities.stoneCech_not_less
theorem fact165 : ¬(Countable (Ultrafilter ℕ)) :=
  propLogic5 _ _ fact164 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (Ultrafilter ℕ)))
theorem fact166 : ¬(TopologyByExample.AnticompactSpace (Ultrafilter ℕ)) :=
  propLogic37 _ _ _ fact163 fact165 (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (Ultrafilter ℕ)))
theorem fact167 : ¬(Cardinal.mk (Ultrafilter ℕ) = Cardinal.continuum) := TopologyByExample.UltrafilterCardinalities.stoneCech_not_continuum
theorem fact168 : ¬(Cardinal.mk (Ultrafilter ℕ) ≤ Cardinal.continuum) :=
  propLogic21 _ _ _ fact164 fact167 (fun h1 h2 ↦ «conditional_rule.cardinality-at-most-c-not-less-implies-cardinality-c» (X := (Ultrafilter ℕ)) (h1 := h1) (h2 := h2))
theorem fact169 : T2Space (Ultrafilter ℕ) := inferInstance
theorem fact170 : TopologyByExample.KCSpace (Ultrafilter ℕ) :=
  propLogic6 _ _ fact169 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (Ultrafilter ℕ)))
theorem fact171 : TopologyByExample.CoherentSpace (Ultrafilter ℕ) :=
  propLogic6 _ _ fact170 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (Ultrafilter ℕ)))
theorem fact172 : ExtremallyDisconnected (Ultrafilter ℕ) := TopologyByExample.StoneCechNaturals.extremallyDisconnected
theorem fact173 : TopologyByExample.FSpace (Ultrafilter ℕ) :=
  propLogic3 _ _ fact172 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (Ultrafilter ℕ)))
theorem fact174 : ¬(Finite (Ultrafilter ℕ)) :=
  propLogic5 _ _ fact165 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Ultrafilter ℕ)))
theorem fact175 : TopologyByExample.ContainsBetaNat (Ultrafilter ℕ) :=
  propLogic39 _ _ _ _ _ fact173 fact162 fact169 fact174 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (Ultrafilter ℕ)) (h4 := h4))
theorem fact176 : ¬(TopologyByExample.CountablyTightSpace (Ultrafilter ℕ)) :=
  propLogic2 _ _ fact175 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (Ultrafilter ℕ)))
theorem fact177 : CountablyCompactSpace (Ultrafilter ℕ) :=
  propLogic3 _ _ fact162 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Ultrafilter ℕ)))
theorem fact178 : ¬(TopologyByExample.ScatteredSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_scatteredSpace
theorem fact179 : ¬(DiscreteTopology (Ultrafilter ℕ)) :=
  propLogic0 _ _ fact178 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Ultrafilter ℕ)))
theorem fact180 : T1Space (Ultrafilter ℕ) :=
  propLogic6 _ _ fact169 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Ultrafilter ℕ)))
theorem fact181 : ¬(FirstCountableTopology (Ultrafilter ℕ)) :=
  propLogic4 _ _ _ _ fact162 fact180 fact168 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (Ultrafilter ℕ)))
theorem fact182 : TopologyByExample.SequentiallyDiscreteSpace (Ultrafilter ℕ) :=
  propLogic23 _ _ _ fact172 fact169 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (Ultrafilter ℕ)))
theorem fact183 : ¬(FrechetUrysohnSpace (Ultrafilter ℕ)) :=
  propLogic29 _ _ _ fact182 fact179 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (Ultrafilter ℕ)))
theorem fact184 : TopologyByExample.KCSquare (Ultrafilter ℕ) :=
  propLogic6 _ _ fact169 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (Ultrafilter ℕ)))
theorem fact185 : WeaklyLocallyCompactSpace (Ultrafilter ℕ) :=
  propLogic3 _ _ fact162 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Ultrafilter ℕ)))
theorem fact186 : RegularSpace (Ultrafilter ℕ) :=
  propLogic12 _ _ _ fact169 fact185 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (Ultrafilter ℕ)))
theorem fact187 : LocallyCompactSpace (Ultrafilter ℕ) :=
  propLogic12 _ _ _ fact186 fact185 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (Ultrafilter ℕ)))
theorem fact188 : ¬(SeqCompactSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_seqCompactSpace
theorem fact189 : ¬(SequentialSpace (Ultrafilter ℕ)) :=
  propLogic14 _ _ _ fact177 fact188 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (Ultrafilter ℕ)))
theorem fact190 : TopologyByExample.UniqueSequentialLimitsSpace (Ultrafilter ℕ) :=
  propLogic3 _ _ fact170 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (Ultrafilter ℕ)))
theorem fact191 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact192 : T2Space ℝ :=
  propLogic3 _ _ fact191 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact193 : T2Space (ℝ × ℝ) :=
  propLogic40 _ _ fact192 fact192 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact194 : TopologyByExample.KCSpace (ℝ × ℝ) :=
  propLogic6 _ _ fact193 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℝ × ℝ)))
theorem fact195 : TopologyByExample.CoherentSpace (ℝ × ℝ) :=
  propLogic6 _ _ fact194 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℝ × ℝ)))
theorem fact196 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℕ) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_noetherianSpace
theorem fact197 : TopologyByExample.CoherentSpace (CofiniteTopology ℕ) :=
  propLogic6 _ _ fact196 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (CofiniteTopology ℕ)))
theorem fact198 : TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)) :=
  propLogic41 _ _ _ fact195 fact197 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
theorem fact199 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition200 : Nonempty ℝ := by
  have h325 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h325
theorem fact201 : ¬(CompactSpace (ℝ × ℝ)) :=
  have _h326 : Nonempty ℝ := condition200
  have _h327 : Nonempty ℝ := condition200
  propLogic42 _ _ fact199 («conditional_rule.product-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact202 : ¬(CompactSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) :=
  propLogic43 _ _ _ fact201 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
theorem fact203 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact204 : SecondCountableTopology ℝ :=
  propLogic3 _ _ fact203 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact205 : TopologyByExample.HereditarilySeparableSpace ℝ :=
  propLogic6 _ _ fact204 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (ℝ)))
theorem fact206 : TopologyByExample.HereditarilySeparableSpace (ℝ × ℝ) :=
  propLogic44 _ _ _ fact205 fact204 («conditional_rule.product-hereditarily-separable-second-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact207 : TopologyByExample.CountablyTightSpace (ℝ × ℝ) :=
  propLogic6 _ _ fact206 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (ℝ × ℝ)))
theorem fact208 : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h342 : Countable ℕ := inferInstance
  let : Countable ℕ := h342
  (by
    let X := ℕ
    let h_countable := h342
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
theorem fact209 : TopologyByExample.HereditarilySeparableSpace (CofiniteTopology ℕ) :=
  propLogic6 _ _ fact208 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (CofiniteTopology ℕ)))
theorem fact210 : TopologyByExample.CountablyTightSpace (CofiniteTopology ℕ) :=
  propLogic6 _ _ fact209 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (CofiniteTopology ℕ)))
theorem fact211 : TopologyByExample.CountablyTightSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)) :=
  propLogic41 _ _ _ fact207 fact210 («conditional_rule.sum-countable-tightness» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
theorem fact212 : TopologyByExample.RealcompactSpace ℝ := inferInstance
theorem fact213 : ¬(TopologyByExample.PseudocompactSpace ℝ) :=
  propLogic29 _ _ _ fact212 fact199 (fun _ _ ↦ «conditional_rule.realcompact-pseudocompact-implies-compact» (X := (ℝ)))
theorem fact214 : ¬(CountablyCompactSpace ℝ) :=
  propLogic0 _ _ fact213 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (ℝ)))
theorem fact215 : ¬(CountablyCompactSpace (ℝ × ℝ)) :=
  have _h352 : Nonempty ℝ := condition200
  propLogic30 _ _ fact214 («conditional_rule.product-countably-compact-first-factor» (X := (ℝ)) (Y := (ℝ)))
theorem fact216 : ¬(CountablyCompactSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) :=
  propLogic43 _ _ _ fact215 («conditional_rule.sum-countably-compact» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
theorem fact217 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact218 : PreconnectedSpace ℝ :=
  propLogic6 _ _ fact217 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact219 : LocallyCompactSpace ℝ :=
  propLogic33 _ _ _ fact218 fact203 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (ℝ)))
theorem fact220 : LocallyCompactSpace (ℝ × ℝ) :=
  propLogic40 _ _ fact219 fact219 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact221 : PrespectralSpace (CofiniteTopology ℕ) :=
  propLogic6 _ _ fact196 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (CofiniteTopology ℕ)))
theorem fact222 : LocallyCompactSpace (CofiniteTopology ℕ) :=
  propLogic3 _ _ fact221 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact223 : LocallyCompactSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)) :=
  propLogic41 _ _ _ fact220 fact222 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
theorem fact224 : T1Space ℝ :=
  propLogic6 _ _ fact192 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact225 : T1Space (ℝ × ℝ) :=
  propLogic40 _ _ fact224 fact224 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact226 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact227 : T1Space ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)) :=
  propLogic41 _ _ _ fact225 fact226 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
theorem fact228 : ¬(TopologyByExample.CoherentSpace TopologyByExample.Telophase) := TopologyByExample.DomainTheorySeedValues.telophase_not_coherentSpace
theorem fact229 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.Telophase) :=
  propLogic0 _ _ fact228 (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.Telophase)))
theorem fact230 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.Telophase) := TopologyByExample.Telophase.not_arcConnectedSpace
theorem fact231 : CompactSpace TopologyByExample.Telophase := TopologyByExample.Telophase.compactSpace
theorem fact232 : SecondCountableTopology TopologyByExample.Telophase := TopologyByExample.Telophase.secondCountableTopology
theorem fact233 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.Telophase :=
  propLogic6 _ _ fact232 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.Telophase)))
theorem fact234 : TopologyByExample.CountablyTightSpace TopologyByExample.Telophase :=
  propLogic6 _ _ fact233 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.Telophase)))
theorem fact235 : CountablyCompactSpace TopologyByExample.Telophase :=
  propLogic3 _ _ fact231 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Telophase)))
theorem fact236 : FirstCountableTopology TopologyByExample.Telophase :=
  propLogic6 _ _ fact232 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Telophase)))
theorem fact237 : FrechetUrysohnSpace TopologyByExample.Telophase :=
  propLogic3 _ _ fact236 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Telophase)))
theorem fact238 : ¬(TopologyByExample.KCSpace TopologyByExample.Telophase) :=
  propLogic5 _ _ fact228 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.Telophase)))
theorem fact239 : ¬(TopologyByExample.KCSquare TopologyByExample.Telophase) :=
  propLogic5 _ _ fact238 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.Telophase)))
theorem fact240 : LocallyCompactSpace TopologyByExample.Telophase := TopologyByExample.DomainTheorySeedValues.telophase_locallyCompactSpace
theorem fact241 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Telophase := TopologyByExample.Telophase.pathPreconnectedSpace
theorem fact242 : SequentialSpace TopologyByExample.Telophase :=
  propLogic3 _ _ fact237 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Telophase)))
theorem fact243 : ¬(Subsingleton TopologyByExample.Telophase) :=
  propLogic5 _ _ fact230 (fun _ ↦ «conditional_rule.subsingleton-implies-arc-connected» (X := (TopologyByExample.Telophase)))
theorem fact244 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Telophase) :=
  propLogic45 _ _ _ fact241 fact243 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.Telophase)))
theorem fact245 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Telophase) :=
  propLogic0 _ _ fact244 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.Telophase)))
theorem fact246 : T1Space TopologyByExample.Telophase := TopologyByExample.Telophase.t1Space
theorem fact247 : ¬(T2Space TopologyByExample.Telophase) :=
  propLogic7 _ _ _ fact241 fact230 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.Telophase)))
theorem fact248 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.Telophase) :=
  propLogic24 _ _ _ fact236 fact247 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (TopologyByExample.Telophase)))
theorem fact249 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) := TopologyByExample.VanDouwen.not_biconnectedSpace TopologyByExample.MADSlicing.labelledFamily
theorem fact250 : TopologyByExample.KCSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := TopologyByExample.OpenProblemFrontierSpaces.vanDouwen_kcSpace
theorem fact251 : TopologyByExample.CoherentSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic6 _ _ fact250 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact252 : CompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem fact253 : FrechetUrysohnSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem fact254 : SequentialSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic3 _ _ fact253 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact255 : TopologyByExample.CountablyTightSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic6 _ _ fact254 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact256 : PreirreducibleSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem fact257 : ¬(Subsingleton (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic5 _ _ fact249 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact258 : ¬(T2Space (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic24 _ _ _ fact256 fact257 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact259 : ¬(TopologyByExample.KCSquare (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic46 _ _ _ fact252 fact258 (fun _ _ ↦ «conditional_rule.compact-kc-square-implies-t2» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact260 : T1Space (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem fact261 : TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic3 _ _ fact250 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
end TopologyByExample.Slices.WeakSeparation.Witnesses.Shared00
