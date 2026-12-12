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
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CollapsedSpine
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.CrossFan
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.NoetherianMAD
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
public import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.VanDouwenCompact
public import TopologyByExample.Spaces.VanDouwenFrechet
public import TopologyByExample.Spaces.VanDouwenProperties
public import TopologyByExample.Spaces.VanDouwenTopology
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
Generated shared intermediate witness facts (shard 01).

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
namespace TopologyByExample.Slices.WeakSeparation.Witnesses.Shared01
open TopologyByExample.Slices.WeakSeparation.Witnesses.Core
theorem fact0 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CollapsedSpine.Compactification := TopologyByExample.CollapsedSpine.sequentiallyDiscreteSpace
theorem fact1 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CollapsedSpine.Compactification :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.CollapsedSpine.Compactification)))
theorem fact2 : T1Space TopologyByExample.CollapsedSpine.Compactification :=
  propLogic1 _ _ fact1 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.CollapsedSpine.Compactification)))
theorem fact3 : CompactSpace TopologyByExample.CollapsedSpine.Compactification := TopologyByExample.CollapsedSpine.compactSpace
theorem fact4 : ¬(T2Space TopologyByExample.CollapsedSpine.Compactification) := TopologyByExample.CollapsedSpine.not_t2Space
theorem fact5 : ¬(TopologyByExample.KCSquare TopologyByExample.CollapsedSpine.Compactification) :=
  propLogic7 _ _ _ fact3 fact4 (fun _ _ ↦ «conditional_rule.compact-kc-square-implies-t2» (X := (TopologyByExample.CollapsedSpine.Compactification)))
theorem fact6 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.CollapsedSpine.Compactification) :=
  propLogic28 _ _ _ fact2 fact5 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-square» (X := (TopologyByExample.CollapsedSpine.Compactification)))
theorem fact7 : TopologyByExample.KCSpace TopologyByExample.CollapsedSpine.Compactification := TopologyByExample.CollapsedSpine.kcSpace
theorem fact8 : TopologyByExample.CoherentSpace TopologyByExample.CollapsedSpine.Compactification :=
  propLogic1 _ _ fact7 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.CollapsedSpine.Compactification)))
theorem fact9 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CollapsedSpine.Compactification) := TopologyByExample.CollapsedSpine.not_countablyTightSpace
theorem fact10 : CountablyCompactSpace TopologyByExample.CollapsedSpine.Compactification :=
  propLogic0 _ _ fact3 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CollapsedSpine.Compactification)))
theorem fact11 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CollapsedSpine.Compactification :=
  propLogic0 _ _ fact7 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.CollapsedSpine.Compactification)))
theorem fact12 : ¬(FirstCountableTopology TopologyByExample.CollapsedSpine.Compactification) :=
  propLogic8 _ _ _ fact11 fact4 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (TopologyByExample.CollapsedSpine.Compactification)))
theorem fact13 : ¬(SequentialSpace TopologyByExample.CollapsedSpine.Compactification) :=
  propLogic9 _ _ fact9 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CollapsedSpine.Compactification)))
theorem fact14 : ¬(FrechetUrysohnSpace TopologyByExample.CollapsedSpine.Compactification) :=
  propLogic2 _ _ fact13 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CollapsedSpine.Compactification)))
theorem fact15 : TopologyByExample.WellFilteredSpace TopologyByExample.CollapsedSpine.Compactification :=
  propLogic0 _ _ fact7 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.CollapsedSpine.Compactification)))
theorem fact16 : ¬(LocallyCompactSpace TopologyByExample.CollapsedSpine.Compactification) :=
  propLogic29 _ _ _ _ _ fact2 fact15 fact8 fact4 (fun _ _ _ _ ↦ «conditional_rule.t1-well-filtered-coherent-locally-compact-implies-t2» (X := (TopologyByExample.CollapsedSpine.Compactification)))
theorem fact17 : TopologyByExample.KCSquare TopologyByExample.CrossFan := TopologyByExample.CrossFan.instKCSquare
theorem fact18 : TopologyByExample.KCSpace TopologyByExample.CrossFan :=
  propLogic1 _ _ fact17 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.CrossFan)))
theorem fact19 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CrossFan :=
  propLogic0 _ _ fact18 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.CrossFan)))
theorem fact20 : T1Space TopologyByExample.CrossFan :=
  propLogic1 _ _ fact19 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.CrossFan)))
theorem fact21 : FrechetUrysohnSpace TopologyByExample.CrossFan := TopologyByExample.CrossFan.instFrechetUrysohnSpace
theorem fact22 : ¬(T2Space TopologyByExample.CrossFan) := TopologyByExample.CrossFan.not_t2Space
theorem fact23 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CrossFan) :=
  propLogic2 _ _ fact22 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CrossFan)))
theorem fact24 : ¬(DiscreteTopology TopologyByExample.CrossFan) :=
  propLogic2 _ _ fact23 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.CrossFan)))
theorem fact25 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CrossFan) :=
  propLogic30 _ _ _ fact21 fact24 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.CrossFan)))
theorem fact26 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.CrossFan) :=
  propLogic8 _ _ _ fact20 fact25 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.CrossFan)))
theorem fact27 : TopologyByExample.CoherentSpace TopologyByExample.CrossFan :=
  propLogic1 _ _ fact18 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.CrossFan)))
theorem fact28 : ¬(CountablyCompactSpace TopologyByExample.CrossFan) := TopologyByExample.CrossFan.not_countablyCompactSpace
theorem fact29 : ¬(CompactSpace TopologyByExample.CrossFan) :=
  propLogic2 _ _ fact28 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CrossFan)))
theorem fact30 : SequentialSpace TopologyByExample.CrossFan :=
  propLogic0 _ _ fact21 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CrossFan)))
theorem fact31 : TopologyByExample.CountablyTightSpace TopologyByExample.CrossFan :=
  propLogic1 _ _ fact30 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CrossFan)))
theorem fact32 : ¬(FirstCountableTopology TopologyByExample.CrossFan) :=
  propLogic8 _ _ _ fact19 fact22 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (TopologyByExample.CrossFan)))
theorem fact33 : TopologyByExample.WellFilteredSpace TopologyByExample.CrossFan :=
  propLogic0 _ _ fact18 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.CrossFan)))
theorem fact34 : ¬(LocallyCompactSpace TopologyByExample.CrossFan) :=
  propLogic29 _ _ _ _ _ fact20 fact33 fact27 fact22 (fun _ _ _ _ ↦ «conditional_rule.t1-well-filtered-coherent-locally-compact-implies-t2» (X := (TopologyByExample.CrossFan)))
theorem fact35 : TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.eberleinCompactSpace
theorem fact36 : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact35 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact37 : CompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact36 (fun _ ↦ «conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact38 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) := TopologyByExample.FortTwoToC.not_weightAtMostContinuum
theorem fact39 : ¬(SecondCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic2 _ _ fact38 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact40 : ¬(Finite TopologyByExample.FortTwoToC.Space) :=
  propLogic2 _ _ fact39 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact41 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic31 _ _ _ fact37 fact40 (fun _ _ ↦ «conditional_rule.anticompact-compact-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact42 : T2Space TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact36 (fun _ ↦ «conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact43 : TopologyByExample.KCSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact42 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact44 : TopologyByExample.CoherentSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact43 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact45 : ¬(Countable TopologyByExample.FortTwoToC.Space) :=
  propLogic2 _ _ fact38 (fun _ ↦ «conditional_rule.countable-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact46 : FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact36 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact47 : SequentialSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact46 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact48 : TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact47 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact49 : CountablyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact37 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact50 : ¬(DiscreteTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic13 _ _ _ fact37 fact40 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact51 : TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.scatteredSpace
theorem fact52 : ¬(FirstCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic32 _ _ _ _ _ fact37 fact42 fact51 fact45 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact53 : TopologyByExample.KCSquare TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact42 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact54 : WeaklyLocallyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact37 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact55 : RegularSpace TopologyByExample.FortTwoToC.Space :=
  propLogic22 _ _ _ fact42 fact54 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact56 : LocallyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic22 _ _ _ fact55 fact54 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact57 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic30 _ _ _ fact46 fact50 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact58 : T1Space TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact42 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact59 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact43 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact60 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact61 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h102 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h101 : T2Space TopologyByExample.OpenLongRay := propLogic0 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) fact60 h102
    exact h101
theorem fact62 : T1Space TopologyByExample.OpenLongRay :=
  propLogic1 _ _ fact61 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
theorem fact63 : FirstCountableTopology TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instFirstCountableTopology
theorem fact64 : FrechetUrysohnSpace TopologyByExample.OpenLongRay :=
  propLogic0 _ _ fact63 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.OpenLongRay)))
theorem fact65 : ¬(TopologyByExample.FullyT4Space TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_fullyT4Space
theorem fact66 : ¬(DiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact65 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.OpenLongRay)))
theorem fact67 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OpenLongRay) :=
  propLogic30 _ _ _ fact64 fact66 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact68 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OpenLongRay :=
  propLogic33 _ _ _ fact62 fact67 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.OpenLongRay)) (h2 := h2))
theorem fact69 : TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact68 (fun _ ↦ «conditional_rule.one-point-compactification-has-nontrivial-convergent-sequence» (X := (TopologyByExample.OpenLongRay)))
theorem fact70 : ¬(TopologyByExample.AnticompactSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic34 _ _ fact69 (fun _ ↦ «conditional_rule.anticompact-implies-no-injective-convergent-sequence» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact71 : TopologyByExample.CoherentSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic35 _ _ _ _ _ _ _ _ _ _ fact61 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
theorem fact72 : CompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic36 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact73 : TopologyByExample.KCSpace TopologyByExample.OpenLongRay :=
  propLogic1 _ _ fact61 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.OpenLongRay)))
theorem fact74 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
theorem fact75 : RegularSpace TopologyByExample.OpenLongRay :=
  propLogic22 _ _ _ fact61 fact74 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OpenLongRay)))
theorem fact76 : LocallyCompactSpace TopologyByExample.OpenLongRay :=
  propLogic22 _ _ _ fact75 fact74 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact77 : TopologyByExample.CoreCompactSpace TopologyByExample.OpenLongRay :=
  propLogic1 _ _ fact76 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact78 : TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic37 _ _ _ _ fact73 fact77 («conditional_rule.one-point-compactification-core-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact79 : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OpenLongRay)) := TopologyByExample.CompactHausdorff.longCircle_not_countablyTight
theorem fact80 : CountablyCompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact72 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact81 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instCountablyParacompactSpace
theorem fact82 : ¬(ParacompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_paracompactSpace
theorem fact83 : ¬(LindelofSpace TopologyByExample.OpenLongRay) :=
  propLogic13 _ _ _ fact81 fact82 (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.OpenLongRay)))
theorem fact84 : ¬(FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic38 _ _ _ fact62 fact83 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OpenLongRay)))
theorem fact85 : ¬(SequentialSpace (OnePoint TopologyByExample.OpenLongRay)) := TopologyByExample.LongCircle.not_sequentialSpace
theorem fact86 : ¬(FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic2 _ _ fact85 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact87 : TopologyByExample.SoberSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic39 _ _ _ _ _ _ _ _ _ _ fact61 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
theorem fact88 : LocallyCompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic40 _ _ _ fact87 fact78 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact89 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.locallyArcConnectedSpace
theorem fact90 : LocallyPathConnectedSpace TopologyByExample.OpenLongRay :=
  propLogic0 _ _ fact89 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact91 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OpenLongRay) :=
  propLogic30 _ _ _ fact90 fact66 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact92 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic41 _ _ fact91 («conditional_rule.one-point-compactification-totally-path-disconnected» (X := (TopologyByExample.OpenLongRay)))
theorem fact93 : ¬(TopologyByExample.SequentiallyDiscreteSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic2 _ _ fact92 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact94 : T1Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic42 _ _ fact62 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.OpenLongRay)))
theorem fact95 : TopologyByExample.UniqueSequentialLimitsSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic43 _ _ fact73 («conditional_rule.one-point-compactification-kc-implies-unique-sequential-limits» (X := (TopologyByExample.OpenLongRay)))
theorem fact96 : TopologicalSpace.NoetherianSpace TopologyByExample.NoetherianMAD.Space := TopologyByExample.NoetherianMAD.noetherianSpace
theorem fact97 : CompactSpace TopologyByExample.NoetherianMAD.Space :=
  propLogic1 _ _ fact96 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem fact98 : Countable TopologyByExample.NoetherianMAD.Space := TopologyByExample.NoetherianMAD.countable
theorem fact99 : ¬(SequentialSpace TopologyByExample.NoetherianMAD.Space) := TopologyByExample.NoetherianMAD.not_sequentialSpace
theorem fact100 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.NoetherianMAD.Space) :=
  propLogic7 _ _ _ fact98 fact99 (fun _ _ ↦ «conditional_rule.countable-scott-implies-sequential» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem fact101 : ¬(Finite TopologyByExample.NoetherianMAD.Space) :=
  propLogic2 _ _ fact100 (fun _ ↦ «conditional_rule.finite-implies-scott» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem fact102 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.NoetherianMAD.Space) :=
  propLogic31 _ _ _ fact97 fact101 (fun _ _ ↦ «conditional_rule.anticompact-compact-implies-finite» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem fact103 : TopologyByExample.CoherentSpace TopologyByExample.NoetherianMAD.Space :=
  propLogic1 _ _ fact96 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem fact104 : PrespectralSpace TopologyByExample.NoetherianMAD.Space :=
  propLogic1 _ _ fact96 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem fact105 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.NoetherianMAD.Space :=
  propLogic0 _ _ fact98 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem fact106 : TopologyByExample.CountablyTightSpace TopologyByExample.NoetherianMAD.Space :=
  propLogic1 _ _ fact105 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem fact107 : CountablyCompactSpace TopologyByExample.NoetherianMAD.Space :=
  propLogic0 _ _ fact97 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem fact108 : ¬(FrechetUrysohnSpace TopologyByExample.NoetherianMAD.Space) :=
  propLogic2 _ _ fact99 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem fact109 : ¬(FirstCountableTopology TopologyByExample.NoetherianMAD.Space) :=
  propLogic2 _ _ fact108 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem fact110 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.NoetherianMAD.Space :=
  propLogic1 _ _ fact96 (fun _ ↦ «conditional_rule.noetherian-implies-hereditarily-paracompact» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem fact111 : ¬(TopologyByExample.KCSpace TopologyByExample.NoetherianMAD.Space) :=
  propLogic4 _ _ _ fact96 fact101 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem fact112 : ¬(T2Space TopologyByExample.NoetherianMAD.Space) :=
  propLogic44 _ _ _ _ fact97 fact110 fact108 (fun _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-implies-frechet-urysohn» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem fact113 : ¬(TopologyByExample.KCSquare TopologyByExample.NoetherianMAD.Space) :=
  propLogic7 _ _ _ fact97 fact112 (fun _ _ ↦ «conditional_rule.compact-kc-square-implies-t2» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem fact114 : LocallyCompactSpace TopologyByExample.NoetherianMAD.Space :=
  propLogic0 _ _ fact104 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem fact115 : SeqCompactSpace TopologyByExample.NoetherianMAD.Space :=
  propLogic11 _ _ _ fact97 fact98 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem fact116 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.NoetherianMAD.Space) :=
  propLogic30 _ _ _ fact115 fact101 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem fact117 : T1Space TopologyByExample.NoetherianMAD.Space := TopologyByExample.NoetherianMAD.t1Space
theorem fact118 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
theorem fact119 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
theorem fact120 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogic1 _ _ fact119 (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1))
theorem fact121 : ¬(Finite TopologyByExample.OmegaOne) :=
  propLogic9 _ _ fact118 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact122 : FirstCountableTopology TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instFirstCountableTopology
theorem fact123 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact124 : SeqCompactSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h193 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.OmegaOne) → (SeqCompactSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.OmegaOne := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.OmegaOne)
    have h192 : SeqCompactSpace TopologyByExample.OmegaOne := propLogic45 (CountablyCompactSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (SeqCompactSpace TopologyByExample.OmegaOne) fact123 fact120 h193
    exact h192
theorem fact125 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OmegaOne :=
  propLogic46 _ _ _ fact124 fact121 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.OmegaOne)) (h2 := h2))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact126 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h197 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h196 : T2Space TopologyByExample.OmegaOne := propLogic0 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) fact123 h197
    exact h196
theorem fact127 : TopologyByExample.KCSpace TopologyByExample.OmegaOne :=
  propLogic1 _ _ fact126 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.OmegaOne)))
theorem fact128 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
theorem fact129 : RegularSpace TopologyByExample.OmegaOne :=
  propLogic22 _ _ _ fact126 fact128 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact130 : LocallyCompactSpace TopologyByExample.OmegaOne :=
  propLogic22 _ _ _ fact129 fact128 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact131 : ¬(WeaklyLocallyCompactSpace ℚ) := TopologyByExample.Rationals.not_weaklyLocallyCompactSpace
theorem fact132 : ¬(DiscreteTopology ℚ) :=
  propLogic2 _ _ fact131 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact133 : TopologicalSpace.MetrizableSpace ℚ := inferInstance
theorem fact134 : FirstCountableTopology ℚ :=
  propLogic1 _ _ fact133 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (ℚ)))
theorem fact135 : FrechetUrysohnSpace ℚ :=
  propLogic0 _ _ fact134 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (ℚ)))
theorem fact136 : T2Space ℚ :=
  propLogic0 _ _ fact133 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℚ)))
theorem fact137 : TopologyByExample.KCSpace ℚ :=
  propLogic1 _ _ fact136 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℚ)))
theorem fact138 : ¬(LocallyCompactSpace ℚ) :=
  propLogic2 _ _ fact131 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact139 : ¬(TopologyByExample.SequentiallyDiscreteSpace ℚ) :=
  propLogic30 _ _ _ fact135 fact132 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (ℚ)))
theorem fact140 : T1Space ℚ :=
  propLogic1 _ _ fact136 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℚ)))
theorem fact141 : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem fact142 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact143 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact144 : PreconnectedSpace ℝ :=
  propLogic1 _ _ fact143 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact145 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition146 : Nonempty ℝ := by
  have h223 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h223
theorem fact147 : ¬(Subsingleton ℝ) :=
  have _h224 : Nonempty ℝ := condition146
  propLogic9 _ _ fact145 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact148 : ¬(Countable ℝ) :=
  propLogic13 _ _ _ fact141 fact147 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (ℝ)))
theorem fact149 : TopologyByExample.RealcompactSpace ℝ := inferInstance
theorem fact150 : ¬(TopologyByExample.PseudocompactSpace ℝ) :=
  propLogic4 _ _ _ fact149 fact142 (fun _ _ ↦ «conditional_rule.realcompact-pseudocompact-implies-compact» (X := (ℝ)))
theorem fact151 : ¬(CountablyCompactSpace ℝ) :=
  propLogic2 _ _ fact150 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (ℝ)))
theorem fact152 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact153 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact154 : SecondCountableTopology ℝ :=
  propLogic0 _ _ fact153 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact155 : FirstCountableTopology ℝ :=
  propLogic1 _ _ fact154 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℝ)))
theorem fact156 : TopologyByExample.HereditarilySeparableSpace ℝ :=
  propLogic1 _ _ fact154 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (ℝ)))
theorem fact157 : LocallyCompactSpace ℝ :=
  propLogic11 _ _ _ fact144 fact153 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (ℝ)))
theorem fact158 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact159 : SigmaCompactSpace ℝ :=
  propLogic1 _ _ fact158 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact160 : T2Space ℝ :=
  propLogic0 _ _ fact152 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact161 : T1Space ℝ :=
  propLogic1 _ _ fact160 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact162 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ) :=
  propLogic17 _ _ _ fact143 fact147 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (ℝ)))
theorem fact163 : T2Space (ℝ × ℝ) :=
  propLogic12 _ _ fact160 fact160 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact164 : TopologyByExample.KCSpace (ℝ × ℝ) :=
  propLogic1 _ _ fact163 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℝ × ℝ)))
theorem fact165 : TopologyByExample.CoherentSpace (ℝ × ℝ) :=
  propLogic1 _ _ fact164 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℝ × ℝ)))
theorem fact166 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℕ) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_noetherianSpace
theorem fact167 : TopologyByExample.CoherentSpace (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact166 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (CofiniteTopology ℕ)))
theorem fact168 : TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)) :=
  propLogic24 _ _ _ fact165 fact167 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
theorem fact169 : ¬(CompactSpace (ℝ × ℝ)) :=
  have _h259 : Nonempty ℝ := condition146
  have _h260 : Nonempty ℝ := condition146
  propLogic14 _ _ fact142 («conditional_rule.product-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact170 : ¬(CompactSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) :=
  propLogic27 _ _ _ fact169 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
theorem fact171 : TopologyByExample.HereditarilySeparableSpace (ℝ × ℝ) :=
  propLogic15 _ _ _ fact156 fact154 («conditional_rule.product-hereditarily-separable-second-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact172 : TopologyByExample.CountablyTightSpace (ℝ × ℝ) :=
  propLogic1 _ _ fact171 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (ℝ × ℝ)))
theorem fact173 : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h271 : Countable ℕ := inferInstance
  let : Countable ℕ := h271
  (by
    let X := ℕ
    let h_countable := h271
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
theorem fact174 : TopologyByExample.HereditarilySeparableSpace (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact173 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (CofiniteTopology ℕ)))
theorem fact175 : TopologyByExample.CountablyTightSpace (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact174 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (CofiniteTopology ℕ)))
theorem fact176 : TopologyByExample.CountablyTightSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)) :=
  propLogic24 _ _ _ fact172 fact175 («conditional_rule.sum-countable-tightness» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
theorem fact177 : ¬(CountablyCompactSpace (ℝ × ℝ)) :=
  have _h277 : Nonempty ℝ := condition146
  propLogic16 _ _ fact151 («conditional_rule.product-countably-compact-first-factor» (X := (ℝ)) (Y := (ℝ)))
theorem fact178 : ¬(CountablyCompactSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) :=
  propLogic27 _ _ _ fact177 («conditional_rule.sum-countably-compact» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
theorem fact179 : LocallyCompactSpace (ℝ × ℝ) :=
  propLogic12 _ _ fact157 fact157 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact180 : PrespectralSpace (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact166 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (CofiniteTopology ℕ)))
theorem fact181 : LocallyCompactSpace (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact180 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact182 : LocallyCompactSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)) :=
  propLogic24 _ _ _ fact179 fact181 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
theorem fact183 : T1Space (ℝ × ℝ) :=
  propLogic12 _ _ fact161 fact161 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact184 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact185 : T1Space ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)) :=
  propLogic24 _ _ _ fact183 fact184 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
theorem fact186 : FirstCountableTopology (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact173 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact187 : ¬(T2Space (CofiniteTopology ℕ)) :=
  have h298 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h298
  (by
    let X := ℕ
    let h_infinite := h298
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact188 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (CofiniteTopology ℕ)) :=
  propLogic10 _ _ _ fact186 fact187 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact189 : ¬(TopologyByExample.UniqueSequentialLimitsSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) :=
  propLogic25 _ _ _ fact188 («conditional_rule.sum-unique-sequential-limits» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
theorem fact190 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) := TopologyByExample.VanDouwen.not_biconnectedSpace TopologyByExample.MADSlicing.labelledFamily
theorem fact191 : TopologyByExample.KCSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := TopologyByExample.OpenProblemFrontierSpaces.vanDouwen_kcSpace
theorem fact192 : TopologyByExample.CoherentSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic1 _ _ fact191 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact193 : CompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem fact194 : FrechetUrysohnSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem fact195 : SequentialSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic0 _ _ fact194 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact196 : TopologyByExample.CountablyTightSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic1 _ _ fact195 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact197 : PreirreducibleSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem fact198 : ¬(Subsingleton (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic9 _ _ fact190 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact199 : ¬(T2Space (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic10 _ _ _ fact197 fact198 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact200 : ¬(TopologyByExample.KCSquare (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic7 _ _ _ fact193 fact199 (fun _ _ ↦ «conditional_rule.compact-kc-square-implies-t2» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact201 : T1Space (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem fact202 : TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic0 _ _ fact191 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
end TopologyByExample.Slices.WeakSeparation.Witnesses.Shared01
