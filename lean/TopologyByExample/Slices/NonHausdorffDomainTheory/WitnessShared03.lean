/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.NonHausdorffDomainTheory.WitnessCore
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
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.KhalimskyLine
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MisraPart02
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.TwoLimitSequence
public import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedExamples
public import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedRayTopologies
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
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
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
public import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic1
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
public import TopologyByExample.Theorems.SpecializationPairs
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
Generated shared intermediate witness facts (shard 03).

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
namespace TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses.Shared03
open TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses.Core
theorem fact0 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem fact1 : T2Space Circle :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem fact2 : T1Space Circle :=
  propLogic1 _ _ fact1 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
theorem fact3 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
theorem fact4 : ¬(DiscreteTopology Circle) :=
  propLogic0 _ _ fact3 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (Circle)))
theorem fact5 : ¬(AlexandrovDiscrete Circle) :=
  propLogic15 _ _ _ fact2 fact4 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (Circle)))
theorem fact6 : TopologyByExample.KCSpace Circle :=
  propLogic1 _ _ fact1 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (Circle)))
theorem fact7 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact8 : ¬(ZeroDimensionalSpace Circle) :=
  propLogic92 _ _ _ _ _ fact7 fact1 fact0 fact3 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (Circle)))
theorem fact9 : ¬(PrespectralSpace Circle) :=
  propLogic7 _ _ _ fact6 fact8 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (Circle)))
theorem fact10 : ¬(TopologyByExample.BSpace Circle) :=
  propLogic0 _ _ fact9 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (Circle)))
theorem fact11 : CountablyCompactSpace Circle :=
  propLogic2 _ _ fact7 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Circle)))
theorem fact12 : RegularSpace Circle :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Circle)))
theorem fact13 : BaireSpace Circle :=
  propLogic46 _ _ _ fact11 fact12 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (Circle)))
theorem fact14 : TopologyByExample.TDSpace Circle :=
  propLogic1 _ _ fact2 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (Circle)))
theorem fact15 : ¬(TopologyByExample.CSpace Circle) :=
  propLogic12 _ _ _ fact14 fact5 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (Circle)))
theorem fact16 : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
theorem fact17 : LocallyCompactSpace Circle :=
  propLogic50 _ _ _ fact16 fact7 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (Circle)))
theorem fact18 : TopologyByExample.CoreCompactSpace Circle :=
  propLogic1 _ _ fact17 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Circle)))
theorem fact19 : TopologyByExample.CountableDenseHomogeneousSpace Circle := TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous
theorem fact20 : ¬(Countable Circle) :=
  propLogic90 _ _ _ fact4 fact19 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (Circle)) (h2 := h2))
theorem fact21 : TopologyByExample.DSpace Circle :=
  propLogic1 _ _ fact2 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Circle)))
theorem fact22 : FirstCountableTopology Circle :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (Circle)))
theorem fact23 : TopologicalSpace.SeparableSpace Circle :=
  propLogic50 _ _ _ fact16 fact7 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (Circle)))
theorem fact24 : T0Space Circle :=
  propLogic50 _ _ _ fact23 fact19 (fun _ _ ↦ «conditional_rule.separable-cdh-implies-t0» (X := (Circle)))
theorem fact25 : SecondCountableTopology Circle :=
  propLogic17 _ _ _ fact0 fact23 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (Circle)))
theorem fact26 : ¬(TopologicalSpace.NoetherianSpace Circle) :=
  propLogic74 _ _ _ _ fact24 fact25 fact20 (fun _ _ _ ↦ «conditional_rule.noetherian-second-countable-t0-implies-countable» (X := (Circle)))
theorem fact27 : ¬(TopologyByExample.ScottTopologySpace Circle) :=
  propLogic12 _ _ _ fact14 fact5 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (Circle)))
theorem fact28 : TopologyByExample.SoberSpace Circle :=
  propLogic1 _ _ fact1 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (Circle)))
theorem fact29 : TopologyByExample.WellFilteredSpace Circle :=
  propLogic2 _ _ fact6 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Circle)))
theorem fact30 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact31 : LocallyConnectedSpace ℕ :=
  propLogic2 _ _ fact30 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact32 : ZeroDimensionalSpace ℕ :=
  propLogic2 _ _ fact30 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact33 : AlexandrovDiscrete ℕ :=
  propLogic46 _ _ _ fact31 fact32 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (ℕ)))
theorem fact34 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogic1 _ _ fact30 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
theorem fact35 : BaireSpace ℕ :=
  propLogic1 _ _ fact34 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ)))
theorem fact36 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic2 _ _ fact30 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact37 : T2Space ℕ :=
  propLogic2 _ _ fact36 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact38 : TopologyByExample.KCSpace ℕ :=
  propLogic1 _ _ fact37 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ)))
theorem fact39 : TopologyByExample.CoherentSpace ℕ :=
  propLogic1 _ _ fact38 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℕ)))
theorem fact40 : ¬(Finite ℕ) :=
  have h72 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h72
  (by
    let X := ℕ
    let h_infinite := h72
    exact (Infinite.not_finite))
theorem fact41 : ¬(CompactSpace ℕ) :=
  propLogic7 _ _ _ fact30 fact40 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact42 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact43 : LocallyCompactSpace ℕ :=
  propLogic8 _ _ _ fact31 fact42 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (ℕ)))
theorem fact44 : PrespectralSpace ℕ :=
  propLogic60 _ _ _ fact32 fact43 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (ℕ)))
theorem fact45 : TopologyByExample.CoreCompactSpace ℕ :=
  propLogic1 _ _ fact43 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (ℕ)))
theorem fact46 : Countable ℕ :=
  have h81 : Countable ℕ := inferInstance
  let : Countable ℕ := h81
  (by
    let X := ℕ
    let h_countable := h81
    exact (inferInstance))
theorem fact47 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic2 _ _ fact46 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact48 : ∀ S : Set (Set ℕ), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic1 _ _ fact47 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (ℕ)))
theorem fact49 : T1Space ℕ :=
  propLogic1 _ _ fact37 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact50 : TopologyByExample.DSpace ℕ :=
  propLogic1 _ _ fact49 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℕ)))
theorem fact51 : SecondCountableTopology ℕ :=
  propLogic2 _ _ fact42 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact52 : FirstCountableTopology ℕ :=
  propLogic1 _ _ fact51 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℕ)))
theorem fact53 : ¬(TopologicalSpace.NoetherianSpace ℕ) :=
  propLogic3 _ _ fact41 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (ℕ)))
theorem fact54 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic2 _ _ fact30 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact55 : TopologyByExample.SoberSpace ℕ :=
  propLogic1 _ _ fact37 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (ℕ)))
theorem fact56 : T0Space ℕ :=
  propLogic2 _ _ fact54 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact57 : TopologyByExample.TDSpace ℕ :=
  propLogic8 _ _ _ fact56 fact33 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (ℕ)))
theorem fact58 : WeaklyLocallyCompactSpace ℕ :=
  propLogic2 _ _ fact30 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
theorem fact59 : DiscreteTopology (WithDiscreteTopology ℝ) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact60 : LocallyConnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact59 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact61 : ZeroDimensionalSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact59 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (WithDiscreteTopology ℝ)))
theorem fact62 : AlexandrovDiscrete (WithDiscreteTopology ℝ) :=
  propLogic46 _ _ _ fact60 fact61 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (WithDiscreteTopology ℝ)))
theorem fact63 : TopologyByExample.BSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact62 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (WithDiscreteTopology ℝ)))
theorem fact64 : TopologicalSpace.IsCompletelyMetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact59 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact65 : BaireSpace (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact64 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (WithDiscreteTopology ℝ)))
theorem fact66 : TopologyByExample.CSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact63 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (WithDiscreteTopology ℝ)))
theorem fact67 : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact59 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact68 : T2Space (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact67 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithDiscreteTopology ℝ)))
theorem fact69 : TopologyByExample.KCSpace (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact68 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (WithDiscreteTopology ℝ)))
theorem fact70 : TopologyByExample.CoherentSpace (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact69 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (WithDiscreteTopology ℝ)))
theorem fact71 : ¬(Finite (WithDiscreteTopology ℝ)) :=
  have h131 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h131
  have h132 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h131
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h132
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h131
    let h_infinite := h132
    exact (Infinite.not_finite))
theorem fact72 : ¬(CompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic7 _ _ _ fact59 fact71 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem fact73 : PrespectralSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact63 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (WithDiscreteTopology ℝ)))
theorem fact74 : RegularSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact67 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (WithDiscreteTopology ℝ)))
theorem fact75 : WeaklyLocallyCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact59 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact76 : LocallyCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic46 _ _ _ fact74 fact75 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact77 : TopologyByExample.CoreCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact76 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact78 : ¬(Countable (WithDiscreteTopology ℝ)) :=
  have h145 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h145
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h145
    exact (not_countable))
theorem fact79 : T1Space (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact68 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (WithDiscreteTopology ℝ)))
theorem fact80 : TopologyByExample.DSpace (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact79 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (WithDiscreteTopology ℝ)))
theorem fact81 : FirstCountableTopology (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact67 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact82 : ¬(TopologicalSpace.NoetherianSpace (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact72 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact83 : TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact59 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (WithDiscreteTopology ℝ)))
theorem fact84 : TopologyByExample.ScottTopologySpace (WithDiscreteTopology ℝ) :=
  propLogic21 _ _ _ fact66 fact80 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (WithDiscreteTopology ℝ)))
theorem fact85 : ¬(SecondCountableTopology (WithDiscreteTopology ℝ)) :=
  propLogic20 _ _ _ fact83 fact78 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact86 : TopologyByExample.SoberSpace (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact68 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (WithDiscreteTopology ℝ)))
theorem fact87 : T0Space (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact83 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithDiscreteTopology ℝ)))
theorem fact88 : TopologyByExample.TDSpace (WithDiscreteTopology ℝ) :=
  propLogic8 _ _ _ fact87 fact62 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (WithDiscreteTopology ℝ)))
theorem fact89 : TopologyByExample.WellFilteredSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact69 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (WithDiscreteTopology ℝ)))
theorem fact90 : AlexandrovDiscrete (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact91 : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  have h170 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h170
  have h171 : Nontrivial (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h170
    exact (TopologyByExample.nontrivial_of_uncountable X))
  let : Nontrivial (WithDiscreteTopology ℝ) := h171
  have h172 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h170
    let h_nontrivial := h171
    exact (inferInstance))
  let : Nonempty (WithDiscreteTopology ℝ) := h172
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h170
    let h_nontrivial := h171
    let h_nonempty := h172
    exact (inferInstance))
theorem fact92 : TopologyByExample.BSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact90 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact93 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact91 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact94 : BaireSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact93 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact95 : TopologyByExample.CSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact92 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact96 : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact97 : PrespectralSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact92 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact98 : TopologyByExample.UltraconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact99 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact98 (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact100 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) := TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_not_noetherianSpace
theorem fact101 : ¬(IndiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic0 _ _ fact100 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact102 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic11 _ _ _ fact99 fact101 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact103 : LocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact90 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact104 : TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact103 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact105 : ¬(Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  have h196 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h196
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h196
    exact (not_countable))
theorem fact106 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_dSpace
theorem fact107 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic83 _ _ fact91 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact108 : FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact90 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact109 : ¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic16 _ _ _ fact90 fact107 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact110 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic3 _ _ fact109 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact111 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic0 _ _ fact110 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact112 : TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic21 _ _ _ fact95 fact106 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact113 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic20 _ _ _ fact93 fact105 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact114 : TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic21 _ _ _ fact95 fact106 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact115 : T0Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact106 (fun _ ↦ «conditional_rule.d-space-implies-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact116 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic8 _ _ _ fact115 fact90 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact117 : ¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic84 _ _ _ _ _ fact96 fact93 fact108 fact105 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact118 : TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact114 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact119 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic3 _ _ fact102 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact120 : AlexandrovDiscrete TopologyByExample.KhalimskyLine := inferInstance
theorem fact121 : TopologyByExample.BSpace TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact120 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.KhalimskyLine)))
theorem fact122 : TopologyByExample.ScatteredSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.scatteredSpace
theorem fact123 : BaireSpace TopologyByExample.KhalimskyLine :=
  propLogic1 _ _ fact122 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.KhalimskyLine)))
theorem fact124 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.KhalimskyLine) := TopologyByExample.KhalimskyLine.not_biconnected
theorem fact125 : TopologyByExample.CSpace TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact121 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.KhalimskyLine)))
theorem fact126 : TopologyByExample.CoherentSpace TopologyByExample.KhalimskyLine := TopologyByExample.DomainTheorySeedValues.khalimskyLine_coherentSpace
theorem fact127 : ¬(∀ s : Set TopologyByExample.KhalimskyLine, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.KhalimskyLine.not_limitPointCompact
theorem fact128 : ¬(CountablyCompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic0 _ _ fact127 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact129 : ¬(CompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic0 _ _ fact128 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact130 : PrespectralSpace TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact121 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)))
theorem fact131 : PreconnectedSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.preconnectedSpace
theorem fact132 : LocallyCompactSpace TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact120 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact133 : TopologyByExample.CoreCompactSpace TopologyByExample.KhalimskyLine :=
  propLogic1 _ _ fact132 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact134 : Countable TopologyByExample.KhalimskyLine := inferInstance
theorem fact135 : TopologyByExample.DSpace TopologyByExample.KhalimskyLine := TopologyByExample.DomainTheorySeedValues.khalimskyLine_dSpace
theorem fact136 : ¬(Finite TopologyByExample.KhalimskyLine) :=
  propLogic3 _ _ fact129 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact137 : FirstCountableTopology TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact120 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact138 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic3 _ _ fact127 (fun _ ↦ «conditional_rule.ultraconnected-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact139 : ¬(IndiscreteTopology TopologyByExample.KhalimskyLine) :=
  propLogic0 _ _ fact138 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact140 : ¬(ZeroDimensionalSpace TopologyByExample.KhalimskyLine) :=
  propLogic16 _ _ _ fact131 fact139 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.KhalimskyLine)))
theorem fact141 : ¬(TopologyByExample.KCSpace TopologyByExample.KhalimskyLine) :=
  propLogic23 _ _ _ fact130 fact140 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)))
theorem fact142 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.KhalimskyLine) :=
  propLogic3 _ _ fact129 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact143 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic21 _ _ _ fact131 fact134 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact144 : ¬(NormalSpace TopologyByExample.KhalimskyLine) :=
  propLogic13 _ _ _ fact143 fact138 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact145 : ParacompactSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.paracompactSpace
theorem fact146 : TopologyByExample.ScottTopologySpace TopologyByExample.KhalimskyLine :=
  propLogic21 _ _ _ fact125 fact135 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.KhalimskyLine)))
theorem fact147 : SecondCountableTopology TopologyByExample.KhalimskyLine :=
  propLogic21 _ _ _ fact134 fact137 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact148 : TopologyByExample.SoberSpace TopologyByExample.KhalimskyLine :=
  propLogic21 _ _ _ fact125 fact135 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.KhalimskyLine)))
theorem fact149 : ¬(Subsingleton TopologyByExample.KhalimskyLine) :=
  propLogic3 _ _ fact124 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact150 : T0Space TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact122 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.KhalimskyLine)))
theorem fact151 : TopologyByExample.TDSpace TopologyByExample.KhalimskyLine :=
  propLogic8 _ _ _ fact150 fact120 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.KhalimskyLine)))
theorem fact152 : ¬(TotallyDisconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic16 _ _ _ fact131 fact149 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem fact153 : ¬(T1Space TopologyByExample.KhalimskyLine) :=
  propLogic40 _ _ _ fact122 fact152 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact154 : ¬(T2Space TopologyByExample.KhalimskyLine) :=
  propLogic22 _ _ _ fact145 fact144 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact155 : TopologyByExample.WellFilteredSpace TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact148 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.KhalimskyLine)))
theorem fact156 : ¬(PrespectralSpace (TopologyByExample.LineWithOrigins Bool)) := TopologyByExample.DomainTheorySeedValues.lineTwoOrigins_not_prespectralSpace
theorem fact157 : ¬(TopologyByExample.BSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic0 _ _ fact156 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact158 : ¬(AlexandrovDiscrete (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic0 _ _ fact157 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact159 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.LineWithOrigins Bool)) :=
  have h282 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h282
  (by
    let I := Bool
    let h_nontrivial := h282
    exact (TopologyByExample.not_arcConnectedSpace_lineWithOrigins))
theorem fact160 : BaireSpace (TopologyByExample.LineWithOrigins Bool) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.baireSpace))
theorem fact161 : T1Space (TopologyByExample.LineWithOrigins Bool) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.t1Space))
theorem fact162 : TopologyByExample.TDSpace (TopologyByExample.LineWithOrigins Bool) :=
  propLogic1 _ _ fact161 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact163 : ¬(TopologyByExample.CSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic12 _ _ _ fact162 fact158 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact164 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.LineWithOrigins Bool)) := TopologyByExample.DomainTheorySeedValues.lineTwoOrigins_not_coherentSpace
theorem fact165 : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.LineWithOrigins Bool)) :=
  have h292 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h292
  have h293 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h292
    exact (inferInstance))
  let : Nonempty Bool := h293
  (by
    let I := Bool
    let h_nontrivial := h292
    let h_nonempty := h293
    exact (TopologyByExample.LineWithOrigins.not_pseudocompactSpace))
theorem fact166 : ¬(CountablyCompactSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic0 _ _ fact165 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact167 : ¬(CompactSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic0 _ _ fact166 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact168 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.LineWithOrigins Bool) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.pathPreconnectedSpace))
theorem fact169 : PreconnectedSpace (TopologyByExample.LineWithOrigins Bool) :=
  propLogic1 _ _ fact168 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact170 : LocallyCompactSpace (TopologyByExample.LineWithOrigins Bool) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.locallyCompactSpace))
theorem fact171 : TopologyByExample.CoreCompactSpace (TopologyByExample.LineWithOrigins Bool) :=
  propLogic1 _ _ fact170 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact172 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic3 _ _ fact165 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact173 : ¬(Countable (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic40 _ _ _ fact169 fact172 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact174 : TopologyByExample.DSpace (TopologyByExample.LineWithOrigins Bool) :=
  propLogic1 _ _ fact161 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact175 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic3 _ _ fact164 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact176 : ¬(Finite (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic0 _ _ fact175 (fun _ ↦ «conditional_rule.finite-implies-noetherian» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact177 : ¬(TopologyByExample.KCSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic3 _ _ fact164 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact178 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic12 _ _ _ fact162 fact158 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact179 : TopologyByExample.SoberSpace (TopologyByExample.LineWithOrigins Bool) := TopologyByExample.DomainTheorySeedValues.lineTwoOrigins_soberSpace
theorem fact180 : T0Space (TopologyByExample.LineWithOrigins Bool) :=
  propLogic1 _ _ fact161 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact181 : ¬(T2Space (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic20 _ _ _ fact168 fact159 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact182 : ¬(ZeroDimensionalSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic20 _ _ _ fact170 fact156 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact183 : ¬(LocallyConnectedSpace TopologyByExample.MisraSparse.EnumeratedLimit) := TopologyByExample.MisraSparse.EnumeratedLimit.not_locallyConnectedSpace
theorem fact184 : ¬(LocallyPathConnectedSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic3 _ _ fact183 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact185 : ¬(AlexandrovDiscrete TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic0 _ _ fact184 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact186 : T2Space TopologyByExample.MisraSparse.EnumeratedLimit := inferInstance
theorem fact187 : T1Space TopologyByExample.MisraSparse.EnumeratedLimit :=
  propLogic1 _ _ fact186 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact188 : TopologyByExample.TDSpace TopologyByExample.MisraSparse.EnumeratedLimit :=
  propLogic1 _ _ fact187 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact189 : ¬(TopologyByExample.CSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic12 _ _ _ fact188 fact185 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact190 : ¬(TopologyByExample.BSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic0 _ _ fact189 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact191 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.MisraSparse.EnumeratedLimit)) := not_not_intro TopologyByExample.MisraSparse.EnumeratedLimit.isMeagre_univ
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition192 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := by
  have h335 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := inferInstance
  exact h335
theorem fact193 : ¬(BaireSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  have _h336 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition192
  propLogic0 _ _ fact191 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact194 : TopologyByExample.KCSpace TopologyByExample.MisraSparse.EnumeratedLimit :=
  propLogic1 _ _ fact186 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact195 : TopologyByExample.CoherentSpace TopologyByExample.MisraSparse.EnumeratedLimit :=
  propLogic1 _ _ fact194 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact196 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.MisraSparse.EnumeratedLimit) := TopologyByExample.MisraSparse.EnumeratedLimit.not_countablyParacompactSpace
theorem fact197 : ¬(CountablyCompactSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic0 _ _ fact196 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact198 : ¬(CompactSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic0 _ _ fact197 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact199 : TopologyByExample.PSpace TopologyByExample.MisraSparse.EnumeratedLimit := inferInstance
theorem fact200 : ¬(DiscreteTopology TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic0 _ _ fact183 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact201 : ¬(WeaklyLocallyCompactSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic93 _ _ _ _ fact199 fact187 fact200 (fun _ _ _ ↦ «conditional_rule.p-space-weakly-locally-compact-discrete» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact202 : ¬(LocallyCompactSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic0 _ _ fact201 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact203 : ¬(PrespectralSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic0 _ _ fact202 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact204 : TopologyByExample.SoberSpace TopologyByExample.MisraSparse.EnumeratedLimit :=
  propLogic1 _ _ fact186 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact205 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic11 _ _ _ fact204 fact202 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact206 : ¬(∀ S : Set (Set TopologyByExample.MisraSparse.EnumeratedLimit), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.MisraSparse.EnumeratedLimit.not_countableChainCondition
theorem fact207 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic3 _ _ fact206 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact208 : ¬(Countable TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic0 _ _ fact207 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact209 : TopologyByExample.DSpace TopologyByExample.MisraSparse.EnumeratedLimit :=
  propLogic1 _ _ fact187 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact210 : ¬(TopologyByExample.DyadicSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic3 _ _ fact206 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact211 : ¬(Finite TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic94 _ _ _ fact186 fact210 (fun _ _ ↦ «conditional_rule.finite-t2-implies-dyadic» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact212 : ¬(FirstCountableTopology TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic95 _ _ _ _ fact199 fact187 fact200 (fun _ _ _ ↦ «conditional_rule.p-space-first-countable-discrete» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact213 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic3 _ _ fact198 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact214 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic12 _ _ _ fact188 fact185 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact215 : ¬(SecondCountableTopology TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic0 _ _ fact207 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact216 : T0Space TopologyByExample.MisraSparse.EnumeratedLimit :=
  propLogic1 _ _ fact187 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact217 : ¬(T25Space TopologyByExample.MisraSparse.EnumeratedLimit) := TopologyByExample.MisraSparse.EnumeratedLimit.not_t25Space
theorem fact218 : ¬(TotallySeparatedSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic0 _ _ fact217 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact219 : TopologyByExample.WellFilteredSpace TopologyByExample.MisraSparse.EnumeratedLimit :=
  propLogic2 _ _ fact194 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact220 : ¬(ZeroDimensionalSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic5 _ _ _ fact216 fact218 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact221 : AlexandrovDiscrete TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instAlexandrovDiscrete
theorem fact222 : TopologyByExample.BSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic2 _ _ fact221 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact223 : BaireSpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instBaireSpace
theorem fact224 : TopologyByExample.CSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic2 _ _ fact222 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact225 : TopologicalSpace.NoetherianSpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instNoetherianSpace
theorem fact226 : TopologyByExample.CoherentSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic1 _ _ fact225 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact227 : CompactSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic1 _ _ fact225 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact228 : PrespectralSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic1 _ _ fact225 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact229 : LocallyCompactSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic2 _ _ fact221 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact230 : TopologyByExample.CoreCompactSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic1 _ _ fact229 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact231 : Countable TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instCountable
theorem fact232 : ¬(TopologyByExample.DSpace TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_dSpace
theorem fact233 : ¬(Finite TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_finite
theorem fact234 : FirstCountableTopology TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic2 _ _ fact221 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact235 : ¬(TopologyByExample.KCSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic12 _ _ _ fact225 fact233 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact236 : TopologyByExample.ScottTopologySpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instScottTopologySpace
theorem fact237 : SecondCountableTopology TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic21 _ _ _ fact231 fact234 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact238 : T0Space TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instT0Space
theorem fact239 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic22 _ _ _ fact238 fact232 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact240 : ¬(TopologyByExample.SoberSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic0 _ _ fact239 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact241 : TopologyByExample.TDSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic8 _ _ _ fact238 fact221 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact242 : ¬(T1Space TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_t1Space
theorem fact243 : ¬(T2Space TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic3 _ _ fact242 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact244 : ¬(TotallySeparatedSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic3 _ _ fact243 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact245 : ¬(ZeroDimensionalSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic5 _ _ _ fact238 fact244 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact246 : ¬(FirstCountableTopology TopologyByExample.OmegaOneSuccScottSpace) := TopologyByExample.OmegaOneSuccScottSpace.not_firstCountableTopology
theorem fact247 : ¬(AlexandrovDiscrete TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic0 _ _ fact246 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact248 : TopologyByExample.BSpace TopologyByExample.OmegaOneSuccScottSpace := inferInstance
theorem fact249 : TopologyByExample.CSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic2 _ _ fact248 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact250 : LocallyCompactSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic2 _ _ fact249 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact251 : TopologyByExample.DSpace TopologyByExample.OmegaOneSuccScottSpace := inferInstance
theorem fact252 : TopologyByExample.SoberSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic21 _ _ _ fact249 fact251 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact253 : TopologyByExample.WellFilteredSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic2 _ _ fact252 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact254 : BaireSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic46 _ _ _ fact250 fact253 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact255 : TopologicalSpace.NoetherianSpace TopologyByExample.OmegaOneSuccScottSpace := inferInstance
theorem fact256 : TopologyByExample.CoherentSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic1 _ _ fact255 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact257 : CompactSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic1 _ _ fact255 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact258 : TopologyByExample.CoreCompactSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic1 _ _ fact250 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact259 : ¬(Countable TopologyByExample.OmegaOneSuccScottSpace) := TopologyByExample.OmegaOneSuccScottSpace.not_countable
theorem fact260 : ¬(Finite TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic3 _ _ fact259 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact261 : ¬(TopologyByExample.KCSpace TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic12 _ _ _ fact255 fact260 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact262 : TopologyByExample.ScottTopologySpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic21 _ _ _ fact249 fact251 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact263 : ¬(SecondCountableTopology TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic3 _ _ fact246 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact264 : ¬(TopologyByExample.TDSpace TopologyByExample.OmegaOneSuccScottSpace) := TopologyByExample.OmegaOneSuccScottSpace.not_tdSpace
theorem fact265 : T0Space TopologyByExample.OmegaOneSuccScottSpace := inferInstance
theorem fact266 : ¬(T1Space TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic3 _ _ fact264 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact267 : ¬(T2Space TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic3 _ _ fact266 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact268 : ¬(TotallySeparatedSpace TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic3 _ _ fact267 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact269 : ¬(ZeroDimensionalSpace TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic5 _ _ _ fact265 fact268 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact270 : PreconnectedSpace (CofiniteTopology ℕ) :=
  have h454 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h454
  (by
    let X := ℕ
    let h_infinite := h454
    exact (inferInstance))
theorem fact271 : ¬(TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℕ)) :=
  have h456 : Countable ℕ := inferInstance
  let : Countable ℕ := h456
  have h457 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h457
  (by
    let X := ℕ
    let h_countable := h456
    let h_infinite := h457
    exact (fun h ↦ TopologyByExample.CofiniteTopology.not_forall_joined h.joined))
theorem fact272 : ¬(LocallyPathConnectedSpace (CofiniteTopology ℕ)) :=
  propLogic40 _ _ _ fact270 fact271 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact273 : ¬(AlexandrovDiscrete (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact272 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact274 : ¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic37 _ _ fact273 («conditional_rule.open-extension-alexandrov» (X := (CofiniteTopology ℕ)))
theorem fact275 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact276 : TopologyByExample.DSpace (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact275 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (CofiniteTopology ℕ)))
theorem fact277 : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℕ)) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_not_wellFilteredSpace
theorem fact278 : ¬(TopologyByExample.SoberSpace (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact277 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact279 : ¬(TopologyByExample.CSpace (CofiniteTopology ℕ)) :=
  propLogic13 _ _ _ fact276 fact278 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (CofiniteTopology ℕ)))
theorem fact280 : ¬(TopologyByExample.BSpace (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact279 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (CofiniteTopology ℕ)))
theorem fact281 : ¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic37 _ _ fact280 («conditional_rule.open-extension-b-space» (X := (CofiniteTopology ℕ)))
theorem fact282 : Countable (CofiniteTopology ℕ) :=
  have h476 : Countable ℕ := inferInstance
  let : Countable ℕ := h476
  (by
    let X := ℕ
    let h_countable := h476
    exact (TopologyByExample.CofiniteTopology.countable))
theorem fact283 : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℕ)) :=
  have h478 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h478
  (by
    let X := ℕ
    let h_infinite := h478
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
theorem fact284 : ¬(¬ IsMeagre (Set.univ : Set (CofiniteTopology ℕ))) :=
  propLogic56 _ _ _ _ fact282 fact275 fact283 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (CofiniteTopology ℕ)) (h3 := h3))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition285 : Nonempty (CofiniteTopology ℕ) := by
  have h481 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h481
  have h480 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h481
    exact (inferInstance))
  exact h480
theorem fact286 : ¬(BaireSpace (CofiniteTopology ℕ)) :=
  have _h482 : Nonempty (CofiniteTopology ℕ) := condition285
  propLogic0 _ _ fact284 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (CofiniteTopology ℕ)))
theorem fact287 : ¬(BaireSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic37 _ _ fact286 («conditional_rule.open-extension-baire» (X := (CofiniteTopology ℕ)))
theorem fact288 : ¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic37 _ _ fact279 («conditional_rule.open-extension-c-space» (X := (CofiniteTopology ℕ)))
theorem fact289 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℕ) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_noetherianSpace
theorem fact290 : TopologyByExample.CoherentSpace (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact289 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (CofiniteTopology ℕ)))
theorem fact291 : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic38 _ _ fact290 («conditional_rule.open-extension-coherent» (X := (CofiniteTopology ℕ)))
theorem fact292 : PrespectralSpace (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact289 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (CofiniteTopology ℕ)))
theorem fact293 : PrespectralSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic38 _ _ fact292 («conditional_rule.open-extension-compact-open-basis» (X := (CofiniteTopology ℕ)))
theorem fact294 : LocallyCompactSpace (CofiniteTopology ℕ) :=
  propLogic2 _ _ fact292 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact295 : TopologyByExample.CoreCompactSpace (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact294 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (CofiniteTopology ℕ)))
theorem fact296 : TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic38 _ _ fact295 («conditional_rule.open-extension-core-compact» (X := (CofiniteTopology ℕ)))
theorem fact297 : Countable (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic38 _ _ fact282 («conditional_rule.open-extension-countable» (X := (CofiniteTopology ℕ)))
theorem fact298 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic38 _ _ fact276 («conditional_rule.open-extension-d-space» (X := (CofiniteTopology ℕ)))
theorem fact299 : ¬(TopologyByExample.CountableHomeomorphismGroup (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_countableHomeo
theorem fact300 : ¬(TopologyByExample.FiniteHomeomorphismGroup (CofiniteTopology ℕ)) :=
  propLogic3 _ _ fact299 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (CofiniteTopology ℕ)))
theorem fact301 : ¬(Finite (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact300 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (CofiniteTopology ℕ)))
theorem fact302 : ¬(Finite (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic37 _ _ fact301 («conditional_rule.open-extension-finite» (X := (CofiniteTopology ℕ)))
theorem fact303 : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h514 : Countable ℕ := inferInstance
  let : Countable ℕ := h514
  (by
    let X := ℕ
    let h_countable := h514
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
theorem fact304 : FirstCountableTopology (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact303 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact305 : FirstCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic38 _ _ fact304 («conditional_rule.open-extension-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact306 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have _h518 : Nonempty (CofiniteTopology ℕ) := condition285
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (CofiniteTopology ℕ)))
theorem fact307 : LocallyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic38 _ _ fact294 («conditional_rule.open-extension-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact308 : TopologyByExample.TDSpace (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact275 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (CofiniteTopology ℕ)))
theorem fact309 : ¬(TopologyByExample.ScottTopologySpace (CofiniteTopology ℕ)) :=
  propLogic12 _ _ _ fact308 fact273 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (CofiniteTopology ℕ)))
theorem fact310 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic37 _ _ fact309 («conditional_rule.open-extension-scott» (X := (CofiniteTopology ℕ)))
theorem fact311 : SecondCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic38 _ _ fact303 («conditional_rule.open-extension-second-countable» (X := (CofiniteTopology ℕ)))
theorem fact312 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic37 _ _ fact278 («conditional_rule.open-extension-sober» (X := (CofiniteTopology ℕ)))
theorem fact313 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic38 _ _ fact308 («conditional_rule.open-extension-t-d» (X := (CofiniteTopology ℕ)))
theorem fact314 : T0Space (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact275 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℕ)))
theorem fact315 : T0Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic38 _ _ fact314 («conditional_rule.open-extension-t0» (X := (CofiniteTopology ℕ)))
theorem fact316 : ¬(T1Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have _h539 : Nonempty (CofiniteTopology ℕ) := condition285
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (CofiniteTopology ℕ)))
theorem fact317 : ¬(T2Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have _h542 : Nonempty (CofiniteTopology ℕ) := condition285
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (CofiniteTopology ℕ)))
theorem fact318 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic37 _ _ fact277 («conditional_rule.open-extension-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact319 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have _h547 : Nonempty (CofiniteTopology ℕ) := condition285
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (CofiniteTopology ℕ)))
theorem fact320 : T1Space TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact321 : ¬(ZeroDimensionalSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_zeroDimensionalSpace
theorem fact322 : ¬(DiscreteTopology TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic0 _ _ fact321 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact323 : ¬(AlexandrovDiscrete TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic15 _ _ _ fact320 fact322 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.CantorTwoOriginsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition324 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h556 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h556
theorem fact325 : ¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h555 : Nonempty (CofiniteTopology ℕ) := condition285
  have _h557 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition324
  propLogic47 _ _ _ fact323 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact326 : ¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic37 _ _ fact325 («conditional_rule.open-extension-alexandrov» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact327 : ¬(TopologyByExample.CSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_cSpace
theorem fact328 : ¬(TopologyByExample.BSpace TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic0 _ _ fact327 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact329 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h564 : Nonempty (CofiniteTopology ℕ) := condition285
  have _h565 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition324
  propLogic47 _ _ _ fact328 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact330 : ¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic37 _ _ fact329 («conditional_rule.open-extension-b-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact331 : ¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h570 : Nonempty (CofiniteTopology ℕ) := condition285
  have _h571 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition324
  propLogic45 _ _ _ _ _ _ _ fact286 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact332 : ¬(BaireSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic37 _ _ fact331 («conditional_rule.open-extension-baire» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact333 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h576 : Nonempty (CofiniteTopology ℕ) := condition285
  have _h577 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition324
  propLogic47 _ _ _ fact327 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact334 : ¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic37 _ _ fact333 («conditional_rule.open-extension-c-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact335 : ¬(TopologyByExample.CoherentSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_coherentSpace
theorem fact336 : ¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h582 : Nonempty (CofiniteTopology ℕ) := condition285
  have _h583 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition324
  propLogic52 _ _ _ _ _ fact335 («conditional_rule.product-coherent-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact337 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic37 _ _ fact336 («conditional_rule.open-extension-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact338 : ¬(Countable TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_countable
theorem fact339 : ¬(Countable ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h588 : Nonempty (CofiniteTopology ℕ) := condition285
  have _h589 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition324
  propLogic47 _ _ _ fact338 («conditional_rule.product-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact340 : ¬(Countable (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic37 _ _ fact339 («conditional_rule.open-extension-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact341 : TopologyByExample.DSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic1 _ _ fact320 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact342 : TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic46 _ _ _ fact276 fact341 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact343 : TopologyByExample.DSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic38 _ _ fact342 («conditional_rule.open-extension-d-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact344 : ¬(Finite TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic3 _ _ fact338 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact345 : ¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h602 : Nonempty (CofiniteTopology ℕ) := condition285
  have _h603 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition324
  propLogic47 _ _ _ fact344 («conditional_rule.product-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact346 : ¬(Finite (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic37 _ _ fact345 («conditional_rule.open-extension-finite» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact347 : SecondCountableTopology TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact348 : FirstCountableTopology TopologyByExample.CantorTwoOriginsSpace :=
  propLogic1 _ _ fact347 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact349 : FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic46 _ _ _ fact304 fact348 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact350 : FirstCountableTopology (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic38 _ _ fact349 («conditional_rule.open-extension-first-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition351 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) := by
  have h614 : Nonempty (CofiniteTopology ℕ) := condition285
  let : Nonempty (CofiniteTopology ℕ) := h614
  have h615 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition324
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h615
  have h613 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) := inferInstance
  exact h613
theorem fact352 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  have _h616 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) := condition351
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact353 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_noetherianSpace
theorem fact354 : ¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h620 : Nonempty (CofiniteTopology ℕ) := condition285
  have _h621 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition324
  propLogic47 _ _ _ fact353 («conditional_rule.product-noetherian» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact355 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic37 _ _ fact354 («conditional_rule.open-extension-noetherian» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact356 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_scottTopologySpace
theorem fact357 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h626 : Nonempty (CofiniteTopology ℕ) := condition285
  have _h627 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition324
  propLogic54 _ _ _ _ _ fact356 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact358 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic37 _ _ fact357 («conditional_rule.open-extension-scott» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact359 : SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic46 _ _ _ fact303 fact347 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact360 : SecondCountableTopology (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic38 _ _ fact359 («conditional_rule.open-extension-second-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact361 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h636 : Nonempty (CofiniteTopology ℕ) := condition285
  have _h637 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition324
  propLogic44 _ _ _ fact278 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact362 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic37 _ _ fact361 («conditional_rule.open-extension-sober» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact363 : TopologyByExample.TDSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic1 _ _ fact320 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact364 : TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic46 _ _ _ fact308 fact363 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact365 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic38 _ _ fact364 («conditional_rule.open-extension-t-d» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact366 : T0Space TopologyByExample.CantorTwoOriginsSpace :=
  propLogic1 _ _ fact320 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact367 : T0Space ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic46 _ _ _ fact314 fact366 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact368 : T0Space (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic38 _ _ fact367 («conditional_rule.open-extension-t0» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact369 : ¬(T1Space (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  have _h653 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) := condition351
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact370 : ¬(T2Space (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  have _h656 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) := condition351
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact371 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h660 : Nonempty (CofiniteTopology ℕ) := condition285
  have _h661 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition324
  propLogic51 _ _ _ _ _ fact277 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact372 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic37 _ _ fact371 («conditional_rule.open-extension-well-filtered» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact373 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  have _h665 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) := condition351
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact374 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact375 : T2Space ℝ :=
  propLogic2 _ _ fact374 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact376 : T1Space ℝ :=
  propLogic1 _ _ fact375 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact377 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact378 : PreconnectedSpace ℝ :=
  propLogic1 _ _ fact377 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact379 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition380 : Nonempty ℝ := by
  have h677 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h677
theorem fact381 : ¬(Subsingleton ℝ) :=
  have _h678 : Nonempty ℝ := condition380
  propLogic3 _ _ fact379 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact382 : ¬(DiscreteTopology ℝ) :=
  propLogic23 _ _ _ fact378 fact381 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact383 : ¬(AlexandrovDiscrete ℝ) :=
  propLogic15 _ _ _ fact376 fact382 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (ℝ)))
theorem fact384 : ¬(AlexandrovDiscrete (ℝ × ℝ)) :=
  have _h682 : Nonempty ℝ := condition380
  have _h683 : Nonempty ℝ := condition380
  propLogic91 _ _ fact383 («conditional_rule.product-alexandrov» (X := (ℝ)) (Y := (ℝ)))
theorem fact385 : TopologyByExample.KCSpace ℝ :=
  propLogic1 _ _ fact375 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℝ)))
theorem fact386 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact387 : ¬(IndiscreteTopology ℝ) :=
  propLogic3 _ _ fact386 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact388 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic16 _ _ _ fact378 fact387 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact389 : ¬(PrespectralSpace ℝ) :=
  propLogic7 _ _ _ fact385 fact388 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (ℝ)))
theorem fact390 : ¬(TopologyByExample.BSpace ℝ) :=
  propLogic0 _ _ fact389 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (ℝ)))
theorem fact391 : ¬(TopologyByExample.BSpace (ℝ × ℝ)) :=
  have _h696 : Nonempty ℝ := condition380
  have _h697 : Nonempty ℝ := condition380
  propLogic91 _ _ fact390 («conditional_rule.product-b-space» (X := (ℝ)) (Y := (ℝ)))
theorem fact392 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact393 : BaireSpace ℝ :=
  propLogic1 _ _ fact392 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℝ)))
theorem fact394 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact395 : LocallyCompactSpace ℝ :=
  propLogic21 _ _ _ fact378 fact394 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (ℝ)))
theorem fact396 : TopologyByExample.WellFilteredSpace ℝ :=
  propLogic2 _ _ fact385 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (ℝ)))
theorem fact397 : BaireSpace (ℝ × ℝ) :=
  have _h706 : Nonempty ℝ := condition380
  have _h707 : Nonempty ℝ := condition380
  propLogic88 _ _ _ _ _ fact393 fact395 fact396 («conditional_rule.product-baire-transfers» (X := (ℝ)) (Y := (ℝ)))
theorem fact398 : TopologyByExample.TDSpace ℝ :=
  propLogic1 _ _ fact376 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (ℝ)))
theorem fact399 : ¬(TopologyByExample.CSpace ℝ) :=
  propLogic12 _ _ _ fact398 fact383 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (ℝ)))
theorem fact400 : ¬(TopologyByExample.CSpace (ℝ × ℝ)) :=
  have _h714 : Nonempty ℝ := condition380
  have _h715 : Nonempty ℝ := condition380
  propLogic91 _ _ fact399 («conditional_rule.product-c-space» (X := (ℝ)) (Y := (ℝ)))
theorem fact401 : T2Space (ℝ × ℝ) :=
  propLogic89 _ _ fact375 fact375 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact402 : TopologyByExample.KCSpace (ℝ × ℝ) :=
  propLogic1 _ _ fact401 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℝ × ℝ)))
theorem fact403 : TopologyByExample.CoherentSpace (ℝ × ℝ) :=
  propLogic1 _ _ fact402 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℝ × ℝ)))
theorem fact404 : ¬(CompactSpace (ℝ × ℝ)) :=
  have _h724 : Nonempty ℝ := condition380
  have _h725 : Nonempty ℝ := condition380
  propLogic91 _ _ fact386 («conditional_rule.product-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact405 : ¬(PrespectralSpace (ℝ × ℝ)) :=
  have _h728 : Nonempty ℝ := condition380
  have _h729 : Nonempty ℝ := condition380
  propLogic91 _ _ fact389 («conditional_rule.product-compact-open-basis» (X := (ℝ)) (Y := (ℝ)))
theorem fact406 : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem fact407 : ¬(Countable ℝ) :=
  propLogic23 _ _ _ fact406 fact381 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (ℝ)))
theorem fact408 : ¬(Countable (ℝ × ℝ)) :=
  have _h734 : Nonempty ℝ := condition380
  have _h735 : Nonempty ℝ := condition380
  propLogic91 _ _ fact407 («conditional_rule.product-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact409 : TopologyByExample.DSpace ℝ :=
  propLogic1 _ _ fact376 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℝ)))
theorem fact410 : TopologyByExample.DSpace (ℝ × ℝ) :=
  propLogic89 _ _ fact409 fact409 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact411 : ¬(Finite ℝ) :=
  propLogic3 _ _ fact386 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (ℝ)))
theorem fact412 : ¬(Finite (ℝ × ℝ)) :=
  have _h744 : Nonempty ℝ := condition380
  have _h745 : Nonempty ℝ := condition380
  propLogic91 _ _ fact411 («conditional_rule.product-finite» (X := (ℝ)) (Y := (ℝ)))
theorem fact413 : ¬(TopologicalSpace.NoetherianSpace ℝ) :=
  propLogic3 _ _ fact386 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (ℝ)))
theorem fact414 : ¬(TopologicalSpace.NoetherianSpace (ℝ × ℝ)) :=
  have _h750 : Nonempty ℝ := condition380
  have _h751 : Nonempty ℝ := condition380
  propLogic91 _ _ fact413 («conditional_rule.product-noetherian» (X := (ℝ)) (Y := (ℝ)))
theorem fact415 : ¬(TopologyByExample.ScottTopologySpace ℝ) :=
  propLogic12 _ _ _ fact398 fact383 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (ℝ)))
theorem fact416 : ¬(TopologyByExample.ScottTopologySpace (ℝ × ℝ)) :=
  have _h756 : Nonempty ℝ := condition380
  have _h757 : Nonempty ℝ := condition380
  propLogic96 _ _ _ fact415 («conditional_rule.product-scott-transfers» (X := (ℝ)) (Y := (ℝ)))
theorem fact417 : TopologyByExample.SoberSpace ℝ :=
  propLogic1 _ _ fact375 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (ℝ)))
theorem fact418 : TopologyByExample.SoberSpace (ℝ × ℝ) :=
  propLogic89 _ _ fact417 fact417 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact419 : TopologyByExample.TDSpace (ℝ × ℝ) :=
  propLogic89 _ _ fact398 fact398 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact420 : T0Space ℝ :=
  propLogic1 _ _ fact376 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℝ)))
theorem fact421 : T0Space (ℝ × ℝ) :=
  propLogic89 _ _ fact420 fact420 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact422 : T1Space (ℝ × ℝ) :=
  propLogic89 _ _ fact376 fact376 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact423 : TopologyByExample.WellFilteredSpace (ℝ × ℝ) :=
  propLogic2 _ _ fact418 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (ℝ × ℝ)))
theorem fact424 : ¬(ZeroDimensionalSpace (ℝ × ℝ)) :=
  have _h774 : Nonempty ℝ := condition380
  have _h775 : Nonempty ℝ := condition380
  propLogic91 _ _ fact388 («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (ℝ)))
theorem fact425 : T0Space TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact426 : SecondCountableTopology TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact427 : ¬(Countable TopologyByExample.PowerNatScottSpace) := TopologyByExample.PowerNatScottSpace.not_countable
theorem fact428 : ¬(AlexandrovDiscrete TopologyByExample.PowerNatScottSpace) :=
  propLogic68 _ _ _ _ fact425 fact426 fact427 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact429 : TopologyByExample.BSpace TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact430 : TopologyByExample.CSpace TopologyByExample.PowerNatScottSpace :=
  propLogic2 _ _ fact429 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact431 : LocallyCompactSpace TopologyByExample.PowerNatScottSpace :=
  propLogic2 _ _ fact430 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact432 : TopologyByExample.DSpace TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact433 : TopologyByExample.SoberSpace TopologyByExample.PowerNatScottSpace :=
  propLogic21 _ _ _ fact430 fact432 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact434 : TopologyByExample.WellFilteredSpace TopologyByExample.PowerNatScottSpace :=
  propLogic2 _ _ fact433 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact435 : BaireSpace TopologyByExample.PowerNatScottSpace :=
  propLogic46 _ _ _ fact431 fact434 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact436 : TopologyByExample.CoherentSpace TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact437 : CompactSpace TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact438 : PrespectralSpace TopologyByExample.PowerNatScottSpace :=
  propLogic2 _ _ fact429 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact439 : TopologyByExample.CoreCompactSpace TopologyByExample.PowerNatScottSpace :=
  propLogic1 _ _ fact431 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact440 : ¬(Finite TopologyByExample.PowerNatScottSpace) :=
  propLogic3 _ _ fact427 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact441 : FirstCountableTopology TopologyByExample.PowerNatScottSpace :=
  propLogic1 _ _ fact426 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact442 : ¬(TopologyByExample.TDSpace TopologyByExample.PowerNatScottSpace) := TopologyByExample.PowerNatScottSpace.not_tdSpace
theorem fact443 : ¬(T1Space TopologyByExample.PowerNatScottSpace) :=
  propLogic3 _ _ fact442 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact444 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.PowerNatScottSpace) :=
  propLogic3 _ _ fact443 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact445 : ¬(TopologyByExample.KCSpace TopologyByExample.PowerNatScottSpace) :=
  propLogic0 _ _ fact444 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact446 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.PowerNatScottSpace) := TopologyByExample.PowerNatScottSpace.not_noetherianSpace
theorem fact447 : TopologyByExample.ScottTopologySpace TopologyByExample.PowerNatScottSpace :=
  propLogic21 _ _ _ fact430 fact432 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact448 : ¬(T2Space TopologyByExample.PowerNatScottSpace) :=
  propLogic3 _ _ fact443 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact449 : ¬(TotallySeparatedSpace TopologyByExample.PowerNatScottSpace) :=
  propLogic3 _ _ fact448 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact450 : ¬(ZeroDimensionalSpace TopologyByExample.PowerNatScottSpace) :=
  propLogic5 _ _ _ fact425 fact449 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact451 : T0Space TopologyByExample.NatTopScottSpace := inferInstance
theorem fact452 : ¬(TopologyByExample.TDSpace TopologyByExample.NatTopScottSpace) := TopologyByExample.NatTopScottSpace.not_tdSpace
theorem fact453 : ¬(AlexandrovDiscrete TopologyByExample.NatTopScottSpace) :=
  propLogic11 _ _ _ fact451 fact452 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NatTopScottSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition454 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := by
  have h815 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h816 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h815
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h816
  have h814 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h815
    let h_nonempty := h816
    exact (inferInstance))
  exact h814
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition455 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h818 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h818
theorem fact456 : ¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have _h817 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition454
  have _h819 : Nonempty TopologyByExample.NatTopScottSpace := condition455
  propLogic47 _ _ _ fact453 («conditional_rule.product-alexandrov» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact457 : AlexandrovDiscrete (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact458 : TopologyByExample.BSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact457 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact459 : TopologyByExample.BSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact460 : TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic46 _ _ _ fact458 fact459 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact461 : BaireSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have h828 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → BddAbove s := fun _ hs ↦ TopologyByExample.OmegaOne.bddAbove_of_countable hs
  (by
    let X := TopologyByExample.OmegaOne
    let h_countable_bounded := h828
    exact (TopologyByExample.ClosedRayTopologies.baireSpace h_countable_bounded))
theorem fact462 : TopologyByExample.CSpace TopologyByExample.NatTopScottSpace :=
  propLogic2 _ _ fact459 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact463 : LocallyCompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic2 _ _ fact462 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact464 : TopologyByExample.DSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact465 : TopologyByExample.SoberSpace TopologyByExample.NatTopScottSpace :=
  propLogic21 _ _ _ fact462 fact464 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact466 : TopologyByExample.WellFilteredSpace TopologyByExample.NatTopScottSpace :=
  propLogic2 _ _ fact465 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact467 : BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  have _h837 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition454
  have _h838 : Nonempty TopologyByExample.NatTopScottSpace := condition455
  propLogic48 _ _ _ _ _ _ _ fact461 fact463 fact466 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact468 : TopologyByExample.CSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact458 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact469 : TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic46 _ _ _ fact468 fact462 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact470 : TopologicalSpace.NoetherianSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_noetherianSpace
theorem fact471 : TopologicalSpace.NoetherianSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact472 : TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic46 _ _ _ fact470 fact471 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact473 : TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic1 _ _ fact472 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
theorem fact474 : CompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have h850 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h850
    exact (TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot))
theorem fact475 : CompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic1 _ _ fact471 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact476 : CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic46 _ _ _ fact474 fact475 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact477 : PrespectralSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact470 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact478 : PrespectralSpace TopologyByExample.NatTopScottSpace :=
  propLogic2 _ _ fact459 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact479 : PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic46 _ _ _ fact477 fact478 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact480 : LocallyCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact457 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact481 : TopologyByExample.CoreCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact480 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact482 : TopologyByExample.CoreCompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic1 _ _ fact463 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact483 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic46 _ _ _ fact481 fact482 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact484 : ¬(TopologicalSpace.SeparableSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  have h871 : NoMaxOrder TopologyByExample.OmegaOne := inferInstance
  let : NoMaxOrder TopologyByExample.OmegaOne := h871
  have h872 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → BddAbove s := fun _ hs ↦ TopologyByExample.OmegaOne.bddAbove_of_countable hs
  (by
    let X := TopologyByExample.OmegaOne
    let h_no_top := h871
    let h_countable_bounded := h872
    exact (TopologyByExample.ClosedRayTopologies.not_separableSpace h_countable_bounded))
theorem fact485 : ¬(Countable (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact484 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact486 : ¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have _h874 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition454
  have _h875 : Nonempty TopologyByExample.NatTopScottSpace := condition455
  propLogic44 _ _ _ fact485 («conditional_rule.product-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact487 : ¬(TopologyByExample.DSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_not_dSpace
theorem fact488 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have _h878 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition454
  have _h879 : Nonempty TopologyByExample.NatTopScottSpace := condition455
  propLogic44 _ _ _ fact487 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact489 : ¬(TopologyByExample.ScottTopologySpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_not_scottTopologySpace
theorem fact490 : ¬(Finite (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact489 (fun _ ↦ «conditional_rule.finite-implies-scott» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact491 : ¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have _h884 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition454
  have _h885 : Nonempty TopologyByExample.NatTopScottSpace := condition455
  propLogic44 _ _ _ fact490 («conditional_rule.product-finite» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact492 : FirstCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact457 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact493 : Countable TopologyByExample.NatTopScottSpace := inferInstance
theorem fact494 : SecondCountableTopology TopologyByExample.NatTopScottSpace :=
  propLogic50 _ _ _ fact493 fact462 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact495 : FirstCountableTopology TopologyByExample.NatTopScottSpace :=
  propLogic1 _ _ fact494 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact496 : FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic46 _ _ _ fact492 fact495 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact497 : T0Space (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact498 : ¬(TopologyByExample.WellFilteredSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic22 _ _ _ fact497 fact487 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact499 : ¬(TopologyByExample.KCSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact498 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact500 : ¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have _h901 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition454
  have _h902 : Nonempty TopologyByExample.NatTopScottSpace := condition455
  propLogic55 _ _ _ fact499 («conditional_rule.product-kc-space-factors» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact501 : LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic46 _ _ _ fact480 fact463 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact502 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have _h907 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition454
  have _h908 : Nonempty TopologyByExample.NatTopScottSpace := condition455
  propLogic51 _ _ _ _ _ fact489 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact503 : ¬(SecondCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact484 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact504 : ¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have _h913 : Nonempty TopologyByExample.NatTopScottSpace := condition455
  propLogic34 _ _ fact503 («conditional_rule.product-second-countable-first-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact505 : ¬(TopologyByExample.SoberSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact498 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact506 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have _h918 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition454
  have _h919 : Nonempty TopologyByExample.NatTopScottSpace := condition455
  propLogic44 _ _ _ fact505 («conditional_rule.product-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact507 : ¬(TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have _h922 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition454
  have _h923 : Nonempty TopologyByExample.NatTopScottSpace := condition455
  propLogic47 _ _ _ fact452 («conditional_rule.product-t-d» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact508 : T0Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic46 _ _ _ fact497 fact451 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact509 : ¬(T1Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact487 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact510 : ¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have _h930 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition454
  have _h931 : Nonempty TopologyByExample.NatTopScottSpace := condition455
  propLogic44 _ _ _ fact509 («conditional_rule.product-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact511 : ¬(T2Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact509 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact512 : ¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have _h936 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition454
  have _h937 : Nonempty TopologyByExample.NatTopScottSpace := condition455
  propLogic44 _ _ _ fact511 («conditional_rule.product-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact513 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have _h940 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition454
  have _h941 : Nonempty TopologyByExample.NatTopScottSpace := condition455
  propLogic51 _ _ _ _ _ fact498 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact514 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (TopologyByExample.ClosedRayTopologies.hereditarilyConnectedSpace))
theorem fact515 : PreirreducibleSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact514 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact516 : TopologyByExample.StronglyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact515 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact517 : ¬(IndiscreteTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact503 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact518 : ¬(CompletelyRegularSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic11 _ _ _ fact516 fact517 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact519 : ¬(ZeroDimensionalSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact518 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact520 : ¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have _h955 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition454
  have _h956 : Nonempty TopologyByExample.NatTopScottSpace := condition455
  propLogic44 _ _ _ fact519 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact521 : CompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact522 : CompactSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact523 : CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic46 _ _ _ fact521 fact522 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact524 : PrespectralSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact525 : PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic46 _ _ _ fact292 fact524 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact526 : LocallyCompactSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic2 _ _ fact524 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact527 : TopologyByExample.CoreCompactSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic1 _ _ fact526 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact528 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic46 _ _ _ fact295 fact527 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact529 : ¬(TopologyByExample.KCSpace TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic3 _ _ fact335 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact530 : ¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h972 : Nonempty (CofiniteTopology ℕ) := condition285
  have _h973 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition324
  propLogic53 _ _ _ fact529 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact531 : LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic46 _ _ _ fact294 fact526 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact532 : T1Space ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic46 _ _ _ fact275 fact320 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact533 : ¬(T2Space TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic3 _ _ fact529 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact534 : ¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h982 : Nonempty (CofiniteTopology ℕ) := condition285
  have _h983 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition324
  propLogic47 _ _ _ fact533 («conditional_rule.product-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact535 : ¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h986 : Nonempty (CofiniteTopology ℕ) := condition285
  have _h987 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition324
  propLogic47 _ _ _ fact321 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition536 : Nonempty TopologyByExample.NatUpperSpace := by
  have h991 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  exact h991
theorem fact537 : ¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have _h990 : Nonempty (CofiniteTopology ℕ) := condition285
  have _h992 : Nonempty TopologyByExample.NatUpperSpace := condition536
  propLogic44 _ _ _ fact273 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact538 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have _h995 : Nonempty (CofiniteTopology ℕ) := condition285
  have _h996 : Nonempty TopologyByExample.NatUpperSpace := condition536
  propLogic44 _ _ _ fact280 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact539 : ¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have _h999 : Nonempty (CofiniteTopology ℕ) := condition285
  have _h1000 : Nonempty TopologyByExample.NatUpperSpace := condition536
  propLogic45 _ _ _ _ _ _ _ fact286 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact540 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have _h1003 : Nonempty (CofiniteTopology ℕ) := condition285
  have _h1004 : Nonempty TopologyByExample.NatUpperSpace := condition536
  propLogic44 _ _ _ fact279 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact541 : TopologicalSpace.NoetherianSpace TopologyByExample.NatUpperSpace := inferInstance
theorem fact542 : TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic46 _ _ _ fact289 fact541 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact543 : TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic1 _ _ fact542 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
theorem fact544 : CompactSpace TopologyByExample.NatUpperSpace :=
  propLogic1 _ _ fact541 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact545 : CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic46 _ _ _ fact521 fact544 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact546 : PrespectralSpace TopologyByExample.NatUpperSpace :=
  propLogic1 _ _ fact541 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)))
theorem fact547 : PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic46 _ _ _ fact292 fact546 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact548 : AlexandrovDiscrete TopologyByExample.NatUpperSpace := inferInstance
theorem fact549 : LocallyCompactSpace TopologyByExample.NatUpperSpace :=
  propLogic2 _ _ fact548 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact550 : TopologyByExample.CoreCompactSpace TopologyByExample.NatUpperSpace :=
  propLogic1 _ _ fact549 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact551 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic46 _ _ _ fact295 fact550 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact552 : Countable TopologyByExample.NatUpperSpace := inferInstance
theorem fact553 : Countable ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic46 _ _ _ fact282 fact552 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact554 : ¬(TopologyByExample.DSpace TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_dSpace
theorem fact555 : ¬(TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have _h1027 : Nonempty (CofiniteTopology ℕ) := condition285
  have _h1028 : Nonempty TopologyByExample.NatUpperSpace := condition536
  propLogic47 _ _ _ fact554 («conditional_rule.product-d-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact556 : FirstCountableTopology TopologyByExample.NatUpperSpace :=
  propLogic2 _ _ fact548 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NatUpperSpace)))
theorem fact557 : FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic46 _ _ _ fact304 fact556 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact558 : LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic46 _ _ _ fact294 fact549 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact559 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have _h1037 : Nonempty (CofiniteTopology ℕ) := condition285
  have _h1038 : Nonempty TopologyByExample.NatUpperSpace := condition536
  propLogic51 _ _ _ _ _ fact309 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact560 : SecondCountableTopology TopologyByExample.NatUpperSpace :=
  propLogic21 _ _ _ fact552 fact556 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NatUpperSpace)))
theorem fact561 : SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic46 _ _ _ fact303 fact560 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact562 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have _h1045 : Nonempty (CofiniteTopology ℕ) := condition285
  have _h1046 : Nonempty TopologyByExample.NatUpperSpace := condition536
  propLogic44 _ _ _ fact278 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact563 : T0Space TopologyByExample.NatUpperSpace := inferInstance
theorem fact564 : TopologyByExample.TDSpace TopologyByExample.NatUpperSpace :=
  propLogic8 _ _ _ fact563 fact548 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NatUpperSpace)))
theorem fact565 : TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic46 _ _ _ fact308 fact564 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact566 : T0Space ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic46 _ _ _ fact314 fact563 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact567 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have _h1055 : Nonempty (CofiniteTopology ℕ) := condition285
  have _h1056 : Nonempty TopologyByExample.NatUpperSpace := condition536
  propLogic51 _ _ _ _ _ fact277 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition568 : Nonempty (CofiniteTopology ℝ) := by
  have h1060 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1061 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1060
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1061
  have h1062 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1060
    let h_uncountable := h1061
    exact (inferInstance))
  let : Infinite ℝ := h1062
  have h1059 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h1060
    let h_uncountable := h1061
    let h_infinite := h1062
    exact (inferInstance))
  exact h1059
theorem fact569 : ¬(AlexandrovDiscrete ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1063 : Nonempty (CofiniteTopology ℝ) := condition568
  have _h1064 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition324
  propLogic47 _ _ _ fact323 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact570 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1067 : Nonempty (CofiniteTopology ℝ) := condition568
  have _h1068 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition324
  propLogic47 _ _ _ fact328 («conditional_rule.product-b-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact571 : BaireSpace (CofiniteTopology ℝ) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_baireSpace
theorem fact572 : TopologyByExample.SoberSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact573 : TopologyByExample.WellFilteredSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic2 _ _ fact572 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact574 : BaireSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  have _h1073 : Nonempty (CofiniteTopology ℝ) := condition568
  have _h1074 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition324
  propLogic48 _ _ _ _ _ _ _ fact571 fact526 fact573 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact575 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1077 : Nonempty (CofiniteTopology ℝ) := condition568
  have _h1078 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition324
  propLogic47 _ _ _ fact327 («conditional_rule.product-c-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact576 : ¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1081 : Nonempty (CofiniteTopology ℝ) := condition568
  have _h1082 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition324
  propLogic52 _ _ _ _ _ fact335 («conditional_rule.product-coherent-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact577 : CompactSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact578 : CompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic46 _ _ _ fact577 fact522 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact579 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℝ) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_noetherianSpace
theorem fact580 : PrespectralSpace (CofiniteTopology ℝ) :=
  propLogic1 _ _ fact579 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (CofiniteTopology ℝ)))
theorem fact581 : PrespectralSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic46 _ _ _ fact580 fact524 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact582 : LocallyCompactSpace (CofiniteTopology ℝ) :=
  propLogic2 _ _ fact580 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (CofiniteTopology ℝ)))
theorem fact583 : TopologyByExample.CoreCompactSpace (CofiniteTopology ℝ) :=
  propLogic1 _ _ fact582 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (CofiniteTopology ℝ)))
theorem fact584 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic46 _ _ _ fact583 fact527 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact585 : ¬(Countable ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1098 : Nonempty (CofiniteTopology ℝ) := condition568
  have _h1099 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition324
  propLogic47 _ _ _ fact338 («conditional_rule.product-countable» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact586 : T1Space (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact587 : TopologyByExample.DSpace (CofiniteTopology ℝ) :=
  propLogic1 _ _ fact586 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (CofiniteTopology ℝ)))
theorem fact588 : TopologyByExample.DSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic46 _ _ _ fact587 fact341 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact589 : ¬(Finite ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1107 : Nonempty (CofiniteTopology ℝ) := condition568
  have _h1108 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition324
  propLogic47 _ _ _ fact344 («conditional_rule.product-finite» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact590 : ¬(FirstCountableTopology (CofiniteTopology ℝ)) :=
  have h1112 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1113 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1112
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1113
  (by
    let X := ℝ
    let h_continuum := h1112
    let h_uncountable := h1113
    exact (TopologyByExample.CofiniteTopology.not_firstCountableTopology))
theorem fact591 : ¬(FirstCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1114 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition324
  propLogic34 _ _ fact590 («conditional_rule.product-first-countable-first-factor» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact592 : ¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1117 : Nonempty (CofiniteTopology ℝ) := condition568
  have _h1118 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition324
  propLogic53 _ _ _ fact529 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact593 : LocallyCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic46 _ _ _ fact582 fact526 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact594 : ¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1123 : Nonempty (CofiniteTopology ℝ) := condition568
  have _h1124 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition324
  propLogic47 _ _ _ fact353 («conditional_rule.product-noetherian» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact595 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1127 : Nonempty (CofiniteTopology ℝ) := condition568
  have _h1128 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition324
  propLogic54 _ _ _ _ _ fact356 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact596 : ¬(SecondCountableTopology (CofiniteTopology ℝ)) :=
  propLogic3 _ _ fact590 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact597 : ¬(SecondCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1133 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition324
  propLogic34 _ _ fact596 («conditional_rule.product-second-countable-first-factor» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact598 : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_not_wellFilteredSpace
theorem fact599 : ¬(TopologyByExample.SoberSpace (CofiniteTopology ℝ)) :=
  propLogic0 _ _ fact598 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (CofiniteTopology ℝ)))
theorem fact600 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1138 : Nonempty (CofiniteTopology ℝ) := condition568
  have _h1139 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition324
  propLogic44 _ _ _ fact599 («conditional_rule.product-sober» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact601 : TopologyByExample.TDSpace (CofiniteTopology ℝ) :=
  propLogic1 _ _ fact586 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (CofiniteTopology ℝ)))
theorem fact602 : TopologyByExample.TDSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic46 _ _ _ fact601 fact363 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact603 : T0Space (CofiniteTopology ℝ) :=
  propLogic1 _ _ fact586 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℝ)))
theorem fact604 : T0Space ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic46 _ _ _ fact603 fact366 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact605 : T1Space ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic46 _ _ _ fact586 fact320 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact606 : ¬(T2Space ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1152 : Nonempty (CofiniteTopology ℝ) := condition568
  have _h1153 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition324
  propLogic47 _ _ _ fact533 («conditional_rule.product-t2» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact607 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1156 : Nonempty (CofiniteTopology ℝ) := condition568
  have _h1157 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition324
  propLogic51 _ _ _ _ _ fact598 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact608 : ¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1160 : Nonempty (CofiniteTopology ℝ) := condition568
  have _h1161 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition324
  propLogic47 _ _ _ fact321 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact609 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.scatteredSpace
theorem fact610 : BaireSpace TopologyByExample.OmegaOne :=
  propLogic1 _ _ fact609 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition611 : Nonempty TopologyByExample.OmegaOne := by
  have h1166 : Nonempty TopologyByExample.OmegaOne := inferInstance
  exact h1166
theorem fact612 : BaireSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  have _h1167 : Nonempty TopologyByExample.OmegaOne := condition611
  have _h1168 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition324
  propLogic58 _ _ _ _ _ _ _ fact610 fact526 fact573 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact613 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1171 : Nonempty TopologyByExample.OmegaOne := condition611
  have _h1172 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition324
  propLogic59 _ _ _ _ _ fact335 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact614 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
theorem fact615 : ¬(CompactSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1175 : Nonempty TopologyByExample.OmegaOne := condition611
  have _h1176 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition324
  propLogic43 _ _ _ fact614 («conditional_rule.product-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact616 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact617 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h1182 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h1181 : T2Space TopologyByExample.OmegaOne := propLogic2 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) fact616 h1182
    exact h1181
theorem fact618 : T1Space TopologyByExample.OmegaOne :=
  propLogic1 _ _ fact617 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)))
theorem fact619 : TotallyDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic21 _ _ _ fact609 fact618 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.OmegaOne)))
theorem fact620 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
theorem fact621 : ZeroDimensionalSpace TopologyByExample.OmegaOne :=
  propLogic86 _ _ _ _ fact617 fact619 fact620 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.OmegaOne)))
theorem fact622 : RegularSpace TopologyByExample.OmegaOne :=
  propLogic46 _ _ _ fact617 fact620 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact623 : LocallyCompactSpace TopologyByExample.OmegaOne :=
  propLogic46 _ _ _ fact622 fact620 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact624 : PrespectralSpace TopologyByExample.OmegaOne :=
  propLogic60 _ _ _ fact621 fact623 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.OmegaOne)))
theorem fact625 : PrespectralSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic60 _ _ _ fact624 fact524 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact626 : TopologyByExample.CoreCompactSpace TopologyByExample.OmegaOne :=
  propLogic1 _ _ fact623 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact627 : TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic60 _ _ _ fact626 fact527 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact628 : TopologyByExample.DSpace TopologyByExample.OmegaOne :=
  propLogic1 _ _ fact618 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.OmegaOne)))
theorem fact629 : TopologyByExample.DSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic60 _ _ _ fact628 fact341 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact630 : LocallyCompactSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic60 _ _ _ fact623 fact526 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact631 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1205 : Nonempty TopologyByExample.OmegaOne := condition611
  have _h1206 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition324
  propLogic41 _ _ _ fact353 («conditional_rule.product-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact632 : T0Space TopologyByExample.OmegaOne :=
  propLogic2 _ _ fact609 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.OmegaOne)))
theorem fact633 : T0Space ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic60 _ _ _ fact632 fact366 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact634 : AlexandrovDiscrete TopologyByExample.PosetTwoZeros := inferInstance
theorem fact635 : TopologyByExample.BSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact634 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact636 : TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic46 _ _ _ fact635 fact63 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact637 : TopologyByExample.ScatteredSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.scatteredSpace
theorem fact638 : BaireSpace TopologyByExample.PosetTwoZeros :=
  propLogic1 _ _ fact637 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.PosetTwoZeros)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition639 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h1219 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h1219
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition640 : Nonempty (WithDiscreteTopology ℝ) := by
  have h1222 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1222
  have h1223 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1222
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1223
  have h1221 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1222
    let h_infinite := h1223
    exact (inferInstance))
  exact h1221
theorem fact641 : BaireSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  have _h1220 : Nonempty TopologyByExample.PosetTwoZeros := condition639
  have _h1224 : Nonempty (WithDiscreteTopology ℝ) := condition640
  propLogic48 _ _ _ _ _ _ _ fact638 fact76 fact89 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact642 : TopologyByExample.CSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact635 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact643 : TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic46 _ _ _ fact642 fact66 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact644 : ¬(TopologyByExample.CoherentSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_coherentSpace
theorem fact645 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1231 : Nonempty TopologyByExample.PosetTwoZeros := condition639
  have _h1232 : Nonempty (WithDiscreteTopology ℝ) := condition640
  propLogic49 _ _ _ _ _ fact644 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact646 : ¬(CompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1235 : Nonempty TopologyByExample.PosetTwoZeros := condition639
  have _h1236 : Nonempty (WithDiscreteTopology ℝ) := condition640
  propLogic47 _ _ _ fact72 («conditional_rule.product-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact647 : PrespectralSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact635 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact648 : PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic46 _ _ _ fact647 fact73 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact649 : LocallyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact634 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact650 : TopologyByExample.CoreCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic1 _ _ fact649 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact651 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic46 _ _ _ fact650 fact77 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact652 : ¬(Countable ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1249 : Nonempty TopologyByExample.PosetTwoZeros := condition639
  have _h1250 : Nonempty (WithDiscreteTopology ℝ) := condition640
  propLogic47 _ _ _ fact78 («conditional_rule.product-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact653 : TopologyByExample.DSpace TopologyByExample.PosetTwoZeros := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_dSpace
theorem fact654 : TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic46 _ _ _ fact653 fact80 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact655 : ¬(Finite ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1255 : Nonempty TopologyByExample.PosetTwoZeros := condition639
  have _h1256 : Nonempty (WithDiscreteTopology ℝ) := condition640
  propLogic47 _ _ _ fact71 («conditional_rule.product-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact656 : FirstCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact634 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact657 : FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic46 _ _ _ fact656 fact81 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact658 : ¬(TopologyByExample.KCSpace TopologyByExample.PosetTwoZeros) :=
  propLogic3 _ _ fact644 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact659 : ¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1265 : Nonempty TopologyByExample.PosetTwoZeros := condition639
  have _h1266 : Nonempty (WithDiscreteTopology ℝ) := condition640
  propLogic55 _ _ _ fact658 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact660 : LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic46 _ _ _ fact649 fact76 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact661 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1271 : Nonempty TopologyByExample.PosetTwoZeros := condition639
  have _h1272 : Nonempty (WithDiscreteTopology ℝ) := condition640
  propLogic47 _ _ _ fact82 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact662 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic21 _ _ _ fact643 fact654 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact663 : ¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1277 : Nonempty TopologyByExample.PosetTwoZeros := condition639
  propLogic34 _ _ fact85 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact664 : TopologyByExample.SoberSpace TopologyByExample.PosetTwoZeros :=
  propLogic21 _ _ _ fact642 fact653 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact665 : TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic46 _ _ _ fact664 fact86 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact666 : T0Space TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact637 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact667 : T0Space ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic46 _ _ _ fact666 fact87 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact668 : Countable TopologyByExample.PosetTwoZeros := inferInstance
theorem fact669 : NormalSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.normalSpace
theorem fact670 : ¬(CompletelyNormalSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_completelyNormalSpace
theorem fact671 : ¬(PerfectlyNormalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic3 _ _ fact670 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact672 : ¬(T1Space TopologyByExample.PosetTwoZeros) :=
  propLogic4 _ _ _ _ fact668 fact669 fact671 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact673 : ¬(T1Space ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1292 : Nonempty TopologyByExample.PosetTwoZeros := condition639
  have _h1293 : Nonempty (WithDiscreteTopology ℝ) := condition640
  propLogic44 _ _ _ fact672 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact674 : ¬(T2Space TopologyByExample.PosetTwoZeros) :=
  propLogic3 _ _ fact658 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact675 : ¬(T2Space ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1298 : Nonempty TopologyByExample.PosetTwoZeros := condition639
  have _h1299 : Nonempty (WithDiscreteTopology ℝ) := condition640
  propLogic44 _ _ _ fact674 («conditional_rule.product-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact676 : TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact665 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact677 : PreirreducibleSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.preirreducibleSpace
theorem fact678 : LocallyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact677 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact679 : ¬(ZeroDimensionalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic16 _ _ _ fact678 fact671 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact680 : ¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1308 : Nonempty TopologyByExample.PosetTwoZeros := condition639
  have _h1309 : Nonempty (WithDiscreteTopology ℝ) := condition640
  propLogic44 _ _ _ fact679 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact681 : ¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1312 : Nonempty TopologyByExample.PosetTwoZeros := condition639
  have _h1313 : Nonempty TopologyByExample.NatTopScottSpace := condition455
  propLogic41 _ _ _ fact453 («conditional_rule.product-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact682 : TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic60 _ _ _ fact635 fact459 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact683 : BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  have _h1318 : Nonempty TopologyByExample.PosetTwoZeros := condition639
  have _h1319 : Nonempty TopologyByExample.NatTopScottSpace := condition455
  propLogic58 _ _ _ _ _ _ _ fact638 fact463 fact466 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact684 : TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic60 _ _ _ fact642 fact462 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact685 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1324 : Nonempty TopologyByExample.PosetTwoZeros := condition639
  have _h1325 : Nonempty TopologyByExample.NatTopScottSpace := condition455
  propLogic64 _ _ _ _ _ fact644 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact686 : CompactSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.compactSpace
theorem fact687 : CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic60 _ _ _ fact686 fact475 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact688 : PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic60 _ _ _ fact647 fact478 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact689 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic60 _ _ _ fact650 fact482 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact690 : Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic60 _ _ _ fact668 fact493 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact691 : TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic60 _ _ _ fact653 fact464 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact692 : ¬(Finite TopologyByExample.NatTopScottSpace) := TopologyByExample.NatTopScottSpace.not_finite
theorem fact693 : ¬(Finite ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1338 : Nonempty TopologyByExample.PosetTwoZeros := condition639
  have _h1339 : Nonempty TopologyByExample.NatTopScottSpace := condition455
  propLogic41 _ _ _ fact692 («conditional_rule.product-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact694 : FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic60 _ _ _ fact656 fact495 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact695 : ¬(TopologyByExample.KCSpace TopologyByExample.NatTopScottSpace) :=
  propLogic12 _ _ _ fact471 fact692 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact696 : ¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1346 : Nonempty TopologyByExample.PosetTwoZeros := condition639
  have _h1347 : Nonempty TopologyByExample.NatTopScottSpace := condition455
  propLogic61 _ _ _ fact695 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact697 : LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic60 _ _ _ fact649 fact463 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact698 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.PosetTwoZeros) :=
  propLogic3 _ _ fact644 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact699 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1354 : Nonempty TopologyByExample.PosetTwoZeros := condition639
  have _h1355 : Nonempty TopologyByExample.NatTopScottSpace := condition455
  propLogic43 _ _ _ fact698 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact700 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic21 _ _ _ fact684 fact691 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact701 : SecondCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic21 _ _ _ fact668 fact656 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact702 : SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic60 _ _ _ fact701 fact494 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact703 : TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic60 _ _ _ fact664 fact465 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact704 : ¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1366 : Nonempty TopologyByExample.PosetTwoZeros := condition639
  have _h1367 : Nonempty TopologyByExample.NatTopScottSpace := condition455
  propLogic41 _ _ _ fact452 («conditional_rule.product-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact705 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic60 _ _ _ fact666 fact451 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact706 : ¬(T1Space TopologyByExample.NatTopScottSpace) :=
  propLogic3 _ _ fact452 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact707 : ¬(T1Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1374 : Nonempty TopologyByExample.PosetTwoZeros := condition639
  have _h1375 : Nonempty TopologyByExample.NatTopScottSpace := condition455
  propLogic41 _ _ _ fact706 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact708 : ¬(T2Space TopologyByExample.NatTopScottSpace) :=
  propLogic3 _ _ fact706 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact709 : ¬(T2Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1380 : Nonempty TopologyByExample.PosetTwoZeros := condition639
  have _h1381 : Nonempty TopologyByExample.NatTopScottSpace := condition455
  propLogic41 _ _ _ fact708 («conditional_rule.product-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact710 : TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic2 _ _ fact703 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact711 : ¬(TotallySeparatedSpace TopologyByExample.NatTopScottSpace) :=
  propLogic3 _ _ fact708 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact712 : ¬(ZeroDimensionalSpace TopologyByExample.NatTopScottSpace) :=
  propLogic5 _ _ _ fact451 fact711 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact713 : ¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1390 : Nonempty TopologyByExample.PosetTwoZeros := condition639
  have _h1391 : Nonempty TopologyByExample.NatTopScottSpace := condition455
  propLogic41 _ _ _ fact712 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact714 : TopologicalSpace.NoetherianSpace TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instNoetherianSpace
theorem fact715 : PrespectralSpace TopologyByExample.SpecRealSpace :=
  propLogic1 _ _ fact714 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)))
theorem fact716 : LocallyCompactSpace TopologyByExample.SpecRealSpace :=
  propLogic2 _ _ fact715 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact717 : TopologyByExample.SoberSpace TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instSoberSpace
theorem fact718 : TopologyByExample.WellFilteredSpace TopologyByExample.SpecRealSpace :=
  propLogic2 _ _ fact717 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.SpecRealSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition719 : Nonempty TopologyByExample.SpecRealSpace := by
  have h1401 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h1401
theorem fact720 : BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  have _h1400 : Nonempty TopologyByExample.PosetTwoZeros := condition639
  have _h1402 : Nonempty TopologyByExample.SpecRealSpace := condition719
  propLogic48 _ _ _ _ _ _ _ fact638 fact716 fact718 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact721 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) :=
  have _h1405 : Nonempty TopologyByExample.PosetTwoZeros := condition639
  have _h1406 : Nonempty TopologyByExample.SpecRealSpace := condition719
  propLogic49 _ _ _ _ _ fact644 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact722 : PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  propLogic46 _ _ _ fact647 fact715 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact723 : TopologyByExample.CoreCompactSpace TopologyByExample.SpecRealSpace :=
  propLogic1 _ _ fact716 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact724 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  propLogic46 _ _ _ fact650 fact723 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact725 : T0Space TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instT0Space
theorem fact726 : TopologyByExample.DSpace TopologyByExample.SpecRealSpace :=
  propLogic46 _ _ _ fact725 fact718 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.SpecRealSpace)))
theorem fact727 : TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  propLogic46 _ _ _ fact653 fact726 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact728 : ¬(FirstCountableTopology TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_firstCountableTopology
theorem fact729 : ¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) :=
  have _h1419 : Nonempty TopologyByExample.PosetTwoZeros := condition639
  propLogic34 _ _ fact728 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact730 : ¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) :=
  have _h1422 : Nonempty TopologyByExample.PosetTwoZeros := condition639
  have _h1423 : Nonempty TopologyByExample.SpecRealSpace := condition719
  propLogic55 _ _ _ fact658 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact731 : LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  propLogic46 _ _ _ fact649 fact716 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact732 : TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  propLogic46 _ _ _ fact664 fact717 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact733 : ¬(TopologyByExample.TDSpace TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_tdSpace
theorem fact734 : ¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) :=
  have _h1430 : Nonempty TopologyByExample.PosetTwoZeros := condition639
  have _h1431 : Nonempty TopologyByExample.SpecRealSpace := condition719
  propLogic47 _ _ _ fact733 («conditional_rule.product-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact735 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  propLogic46 _ _ _ fact666 fact725 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact736 : ¬(T1Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) :=
  have _h1436 : Nonempty TopologyByExample.PosetTwoZeros := condition639
  have _h1437 : Nonempty TopologyByExample.SpecRealSpace := condition719
  propLogic44 _ _ _ fact672 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact737 : ¬(T2Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) :=
  have _h1440 : Nonempty TopologyByExample.PosetTwoZeros := condition639
  have _h1441 : Nonempty TopologyByExample.SpecRealSpace := condition719
  propLogic44 _ _ _ fact674 («conditional_rule.product-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact738 : TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  propLogic2 _ _ fact732 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
theorem fact739 : ¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) :=
  have _h1446 : Nonempty TopologyByExample.PosetTwoZeros := condition639
  have _h1447 : Nonempty TopologyByExample.SpecRealSpace := condition719
  propLogic44 _ _ _ fact679 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact740 : BaireSpace TopologyByExample.Telophase := TopologyByExample.Telophase.baireSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition741 : Nonempty TopologyByExample.Telophase := by
  have h1450 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h1450
theorem fact742 : BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) :=
  have _h1451 : Nonempty TopologyByExample.Telophase := condition741
  have _h1452 : Nonempty TopologyByExample.SpecRealSpace := condition719
  propLogic58 _ _ _ _ _ _ _ fact740 fact716 fact718 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact743 : ¬(TopologyByExample.CoherentSpace TopologyByExample.Telophase) := TopologyByExample.DomainTheorySeedValues.telophase_not_coherentSpace
theorem fact744 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) :=
  have _h1455 : Nonempty TopologyByExample.Telophase := condition741
  have _h1456 : Nonempty TopologyByExample.SpecRealSpace := condition719
  propLogic64 _ _ _ _ _ fact743 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact745 : ¬(Countable TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_countable
theorem fact746 : ¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) :=
  have _h1459 : Nonempty TopologyByExample.Telophase := condition741
  have _h1460 : Nonempty TopologyByExample.SpecRealSpace := condition719
  propLogic41 _ _ _ fact745 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact747 : T1Space TopologyByExample.Telophase := TopologyByExample.Telophase.t1Space
theorem fact748 : TopologyByExample.DSpace TopologyByExample.Telophase :=
  propLogic1 _ _ fact747 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.Telophase)))
theorem fact749 : TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) :=
  propLogic60 _ _ _ fact748 fact726 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact750 : ¬(Finite TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_finite
theorem fact751 : ¬(TopologyByExample.KCSpace TopologyByExample.SpecRealSpace) :=
  propLogic12 _ _ _ fact714 fact750 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.SpecRealSpace)))
theorem fact752 : ¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) :=
  have _h1469 : Nonempty TopologyByExample.Telophase := condition741
  have _h1470 : Nonempty TopologyByExample.SpecRealSpace := condition719
  propLogic61 _ _ _ fact751 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact753 : TopologyByExample.SoberSpace TopologyByExample.Telophase := TopologyByExample.DomainTheorySeedValues.telophase_soberSpace
theorem fact754 : TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) :=
  propLogic60 _ _ _ fact753 fact717 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact755 : ¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) :=
  have _h1475 : Nonempty TopologyByExample.Telophase := condition741
  have _h1476 : Nonempty TopologyByExample.SpecRealSpace := condition719
  propLogic41 _ _ _ fact733 («conditional_rule.product-t-d» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact756 : T0Space TopologyByExample.Telophase :=
  propLogic1 _ _ fact747 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Telophase)))
theorem fact757 : T0Space ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) :=
  propLogic60 _ _ _ fact756 fact725 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact758 : ¬(T1Space TopologyByExample.SpecRealSpace) :=
  propLogic3 _ _ fact733 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.SpecRealSpace)))
theorem fact759 : ¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) :=
  have _h1485 : Nonempty TopologyByExample.Telophase := condition741
  have _h1486 : Nonempty TopologyByExample.SpecRealSpace := condition719
  propLogic41 _ _ _ fact758 («conditional_rule.product-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact760 : ¬(T2Space TopologyByExample.SpecRealSpace) :=
  propLogic3 _ _ fact758 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.SpecRealSpace)))
theorem fact761 : ¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) :=
  have _h1491 : Nonempty TopologyByExample.Telophase := condition741
  have _h1492 : Nonempty TopologyByExample.SpecRealSpace := condition719
  propLogic41 _ _ _ fact760 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact762 : TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) :=
  propLogic2 _ _ fact754 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
theorem fact763 : T1Space TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instT1Space
theorem fact764 : ¬(ExtremallyDisconnected TopologyByExample.TwoLimitSequence) := TopologyByExample.TwoLimitSequence.not_extremallyDisconnected
theorem fact765 : ¬(DiscreteTopology TopologyByExample.TwoLimitSequence) :=
  propLogic0 _ _ fact764 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact766 : ¬(AlexandrovDiscrete TopologyByExample.TwoLimitSequence) :=
  propLogic15 _ _ _ fact763 fact765 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.TwoLimitSequence)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition767 : Nonempty TopologyByExample.TwoLimitSequence := by
  have h1502 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  exact h1502
theorem fact768 : ¬(AlexandrovDiscrete ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  have _h1503 : Nonempty TopologyByExample.TwoLimitSequence := condition767
  have _h1504 : Nonempty TopologyByExample.NatUpperSpace := condition536
  propLogic43 _ _ _ fact766 («conditional_rule.product-alexandrov» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact769 : ¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic41 _ _ _ fact768 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
theorem fact770 : TopologyByExample.TDSpace TopologyByExample.TwoLimitSequence :=
  propLogic1 _ _ fact763 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact771 : ¬(TopologyByExample.CSpace TopologyByExample.TwoLimitSequence) :=
  propLogic12 _ _ _ fact770 fact766 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact772 : ¬(TopologyByExample.BSpace TopologyByExample.TwoLimitSequence) :=
  propLogic0 _ _ fact771 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact773 : ¬(TopologyByExample.BSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  have _h1515 : Nonempty TopologyByExample.TwoLimitSequence := condition767
  have _h1516 : Nonempty TopologyByExample.NatUpperSpace := condition536
  propLogic43 _ _ _ fact772 («conditional_rule.product-b-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact774 : ¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic41 _ _ _ fact773 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
theorem fact775 : ¬(TopologyByExample.CSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  have _h1521 : Nonempty TopologyByExample.TwoLimitSequence := condition767
  have _h1522 : Nonempty TopologyByExample.NatUpperSpace := condition536
  propLogic43 _ _ _ fact771 («conditional_rule.product-c-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact776 : ¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic41 _ _ _ fact775 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
theorem fact777 : ¬(TopologyByExample.CoherentSpace TopologyByExample.TwoLimitSequence) := TopologyByExample.DomainTheorySeedValues.twoLimitSequence_not_coherentSpace
theorem fact778 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  have _h1527 : Nonempty TopologyByExample.TwoLimitSequence := condition767
  have _h1528 : Nonempty TopologyByExample.NatUpperSpace := condition536
  propLogic64 _ _ _ _ _ fact777 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact779 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic41 _ _ _ fact778 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
theorem fact780 : ¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic43 _ _ _ fact129 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
theorem fact781 : PrespectralSpace TopologyByExample.TwoLimitSequence := TopologyByExample.DomainTheorySeedValues.twoLimitSequence_prespectralSpace
theorem fact782 : PrespectralSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) :=
  propLogic60 _ _ _ fact781 fact546 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact783 : PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  propLogic42 _ _ _ fact130 fact782 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
theorem fact784 : LocallyCompactSpace TopologyByExample.TwoLimitSequence :=
  propLogic2 _ _ fact781 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact785 : TopologyByExample.CoreCompactSpace TopologyByExample.TwoLimitSequence :=
  propLogic1 _ _ fact784 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact786 : TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) :=
  propLogic60 _ _ _ fact785 fact550 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact787 : TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  propLogic42 _ _ _ fact133 fact786 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
theorem fact788 : SecondCountableTopology TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.secondCountableTopology
theorem fact789 : TopologyByExample.ScatteredSpace TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instScatteredSpace
theorem fact790 : Countable TopologyByExample.TwoLimitSequence :=
  propLogic60 _ _ _ fact788 fact789 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact791 : Countable ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) :=
  propLogic60 _ _ _ fact790 fact552 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact792 : Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  propLogic42 _ _ _ fact134 fact791 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
theorem fact793 : ¬(TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  have _h1553 : Nonempty TopologyByExample.TwoLimitSequence := condition767
  have _h1554 : Nonempty TopologyByExample.NatUpperSpace := condition536
  propLogic41 _ _ _ fact554 («conditional_rule.product-d-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact794 : ¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic41 _ _ _ fact793 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
theorem fact795 : ¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic43 _ _ _ fact136 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
theorem fact796 : FirstCountableTopology TopologyByExample.TwoLimitSequence :=
  propLogic1 _ _ fact788 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact797 : FirstCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) :=
  propLogic60 _ _ _ fact796 fact556 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact798 : FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  propLogic42 _ _ _ fact137 fact797 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
theorem fact799 : LocallyCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) :=
  propLogic60 _ _ _ fact784 fact549 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact800 : LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  propLogic42 _ _ _ fact132 fact799 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
theorem fact801 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic43 _ _ _ fact142 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
theorem fact802 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.TwoLimitSequence) :=
  propLogic12 _ _ _ fact770 fact766 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact803 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  have _h1575 : Nonempty TopologyByExample.TwoLimitSequence := condition767
  have _h1576 : Nonempty TopologyByExample.NatUpperSpace := condition536
  propLogic62 _ _ _ _ _ fact802 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact804 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic41 _ _ _ fact803 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
theorem fact805 : SecondCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) :=
  propLogic60 _ _ _ fact788 fact560 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact806 : SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  propLogic42 _ _ _ fact147 fact805 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
theorem fact807 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.NatUpperSpace) :=
  propLogic22 _ _ _ fact563 fact554 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact808 : ¬(TopologyByExample.SoberSpace TopologyByExample.NatUpperSpace) :=
  propLogic0 _ _ fact807 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatUpperSpace)))
theorem fact809 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  have _h1589 : Nonempty TopologyByExample.TwoLimitSequence := condition767
  have _h1590 : Nonempty TopologyByExample.NatUpperSpace := condition536
  propLogic41 _ _ _ fact808 («conditional_rule.product-sober» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact810 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic41 _ _ _ fact809 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
theorem fact811 : TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) :=
  propLogic60 _ _ _ fact770 fact564 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact812 : TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  propLogic42 _ _ _ fact151 fact811 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
theorem fact813 : T0Space TopologyByExample.TwoLimitSequence :=
  propLogic1 _ _ fact763 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact814 : T0Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) :=
  propLogic60 _ _ _ fact813 fact563 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact815 : T0Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  propLogic42 _ _ _ fact150 fact814 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
theorem fact816 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  have _h1605 : Nonempty TopologyByExample.TwoLimitSequence := condition767
  have _h1606 : Nonempty TopologyByExample.NatUpperSpace := condition536
  propLogic65 _ _ _ _ _ fact807 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact817 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic41 _ _ _ fact816 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
theorem fact818 : ¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) :=
  propLogic41 _ _ _ fact273 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact819 : ¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) :=
  propLogic41 _ _ _ fact280 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact820 : ¬(BaireSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) :=
  propLogic41 _ _ _ fact286 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact821 : ¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) :=
  propLogic41 _ _ _ fact279 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact822 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact823 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h1621 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h1620 : T2Space TopologyByExample.LongRay := propLogic2 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact822 h1621
    exact h1620
theorem fact824 : TopologyByExample.KCSpace TopologyByExample.LongRay :=
  propLogic1 _ _ fact823 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.LongRay)))
theorem fact825 : TopologyByExample.CoherentSpace TopologyByExample.LongRay :=
  propLogic1 _ _ fact824 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.LongRay)))
theorem fact826 : TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) :=
  propLogic42 _ _ _ fact825 fact290 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact827 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
theorem fact828 : ¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) :=
  propLogic43 _ _ _ fact827 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact829 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instPathPreconnectedSpace
theorem fact830 : PreconnectedSpace TopologyByExample.LongRay :=
  propLogic1 _ _ fact829 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongRay)))
theorem fact831 : ¬(PerfectlyNormalSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_perfectlyNormalSpace
theorem fact832 : ¬(IndiscreteTopology TopologyByExample.LongRay) :=
  propLogic0 _ _ fact831 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact833 : ¬(ZeroDimensionalSpace TopologyByExample.LongRay) :=
  propLogic16 _ _ _ fact830 fact832 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.LongRay)))
theorem fact834 : ¬(PrespectralSpace TopologyByExample.LongRay) :=
  propLogic7 _ _ _ fact824 fact833 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.LongRay)))
theorem fact835 : ¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) :=
  propLogic43 _ _ _ fact834 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact836 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
theorem fact837 : RegularSpace TopologyByExample.LongRay :=
  propLogic46 _ _ _ fact823 fact836 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LongRay)))
theorem fact838 : LocallyCompactSpace TopologyByExample.LongRay :=
  propLogic46 _ _ _ fact837 fact836 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.LongRay)))
theorem fact839 : TopologyByExample.CoreCompactSpace TopologyByExample.LongRay :=
  propLogic1 _ _ fact838 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.LongRay)))
theorem fact840 : TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) :=
  propLogic42 _ _ _ fact839 fact295 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact841 : ¬(∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongRay.not_countableChainCondition
theorem fact842 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongRay) :=
  propLogic3 _ _ fact841 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongRay)))
theorem fact843 : ¬(Countable TopologyByExample.LongRay) :=
  propLogic0 _ _ fact842 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.LongRay)))
theorem fact844 : ¬(Countable ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) :=
  propLogic43 _ _ _ fact843 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact845 : T1Space TopologyByExample.LongRay :=
  propLogic1 _ _ fact823 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
theorem fact846 : TopologyByExample.DSpace TopologyByExample.LongRay :=
  propLogic1 _ _ fact845 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.LongRay)))
theorem fact847 : TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) :=
  propLogic42 _ _ _ fact846 fact276 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact848 : ¬(Finite ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) :=
  propLogic41 _ _ _ fact301 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact849 : FirstCountableTopology TopologyByExample.LongRay := TopologyByExample.LongRay.instFirstCountableTopology
theorem fact850 : FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) :=
  propLogic42 _ _ _ fact849 fact304 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact851 : LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) :=
  propLogic42 _ _ _ fact838 fact294 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact852 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.LongRay) :=
  propLogic3 _ _ fact827 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.LongRay)))
theorem fact853 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) :=
  propLogic43 _ _ _ fact852 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact854 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) :=
  propLogic41 _ _ _ fact309 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact855 : ¬(SecondCountableTopology TopologyByExample.LongRay) :=
  propLogic0 _ _ fact842 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LongRay)))
theorem fact856 : ¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) :=
  propLogic43 _ _ _ fact855 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact857 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) :=
  propLogic41 _ _ _ fact278 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact858 : TopologyByExample.TDSpace TopologyByExample.LongRay :=
  propLogic1 _ _ fact845 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.LongRay)))
theorem fact859 : TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) :=
  propLogic42 _ _ _ fact858 fact308 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact860 : T0Space TopologyByExample.LongRay :=
  propLogic1 _ _ fact845 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongRay)))
theorem fact861 : T0Space ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) :=
  propLogic42 _ _ _ fact860 fact314 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact862 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) :=
  propLogic41 _ _ _ fact277 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact863 : ¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic44 _ _ _ fact453 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact864 : TopologyByExample.BSpace TopologyByExample.NatUpperSpace :=
  propLogic2 _ _ fact548 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact865 : TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic79 _ _ _ fact459 fact864 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact866 : ¬(BaireSpace TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_baireSpace
theorem fact867 : ¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic47 _ _ _ fact866 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact868 : TopologyByExample.CSpace TopologyByExample.NatUpperSpace :=
  propLogic2 _ _ fact864 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact869 : TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic79 _ _ _ fact462 fact868 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact870 : TopologyByExample.CoherentSpace TopologyByExample.NatTopScottSpace :=
  propLogic1 _ _ fact471 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact871 : TopologyByExample.CoherentSpace TopologyByExample.NatUpperSpace :=
  propLogic1 _ _ fact541 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NatUpperSpace)))
theorem fact872 : TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic79 _ _ _ fact870 fact871 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact873 : CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic79 _ _ _ fact475 fact544 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact874 : PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic79 _ _ _ fact478 fact546 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact875 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic79 _ _ _ fact482 fact550 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact876 : Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic79 _ _ _ fact493 fact552 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact877 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic47 _ _ _ fact554 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact878 : FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic79 _ _ _ fact495 fact556 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact879 : ¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic44 _ _ _ fact695 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact880 : LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic79 _ _ _ fact463 fact549 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact881 : TopologyByExample.ScottTopologySpace TopologyByExample.NatTopScottSpace :=
  propLogic21 _ _ _ fact462 fact464 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact882 : TopologyByExample.ScottTopologySpace TopologyByExample.NatUpperSpace := inferInstance
theorem fact883 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic79 _ _ _ fact881 fact882 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact884 : SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic79 _ _ _ fact494 fact560 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact885 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic47 _ _ _ fact808 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact886 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic44 _ _ _ fact452 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact887 : T0Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic79 _ _ _ fact451 fact563 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact888 : ¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic44 _ _ _ fact706 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact889 : ¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic44 _ _ _ fact708 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact890 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic47 _ _ _ fact807 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact891 : ¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic44 _ _ _ fact712 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact892 : BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic42 _ _ _ fact223 fact683 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact893 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic41 _ _ _ fact685 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact894 : Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic42 _ _ _ fact231 fact690 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact895 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic43 _ _ _ fact232 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact896 : FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic42 _ _ _ fact234 fact694 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact897 : ¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic43 _ _ _ fact235 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact898 : SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic42 _ _ _ fact237 fact702 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact899 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic43 _ _ _ fact240 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact900 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic41 _ _ _ fact704 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact901 : T0Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic42 _ _ _ fact238 fact705 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact902 : ¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic43 _ _ _ fact242 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact903 : ¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic43 _ _ _ fact243 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact904 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic43 _ _ _ fact239 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact905 : ¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic43 _ _ _ fact245 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact906 : T0Space TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instT0Space
theorem fact907 : ¬(TopologyByExample.TDSpace TopologyByExample.TwoChainsTopScottSpace) := TopologyByExample.TwoChainsTopScottSpace.not_tdSpace
theorem fact908 : ¬(AlexandrovDiscrete TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic11 _ _ _ fact906 fact907 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact909 : ¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic47 _ _ _ fact908 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact910 : ¬(TopologyByExample.CSpace TopologyByExample.TwoChainsTopScottSpace) := TopologyByExample.TwoChainsTopScottSpace.not_cSpace
theorem fact911 : ¬(TopologyByExample.BSpace TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic0 _ _ fact910 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact912 : ¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic47 _ _ _ fact911 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact913 : ¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic44 _ _ _ fact866 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact914 : ¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic47 _ _ _ fact910 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact915 : TopologicalSpace.NoetherianSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instNoetherianSpace
theorem fact916 : TopologyByExample.CoherentSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic1 _ _ fact915 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact917 : TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic79 _ _ _ fact871 fact916 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact918 : CompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic1 _ _ fact915 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact919 : CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic79 _ _ _ fact544 fact918 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact920 : PrespectralSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic1 _ _ fact915 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact921 : PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic79 _ _ _ fact546 fact920 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact922 : LocallyCompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic2 _ _ fact920 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact923 : TopologyByExample.CoreCompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic1 _ _ fact922 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact924 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic79 _ _ _ fact550 fact923 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact925 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic44 _ _ _ fact554 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact926 : SecondCountableTopology TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instSecondCountableTopology
theorem fact927 : FirstCountableTopology TopologyByExample.TwoChainsTopScottSpace :=
  propLogic1 _ _ fact926 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact928 : FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic79 _ _ _ fact556 fact927 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact929 : LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic79 _ _ _ fact549 fact922 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact930 : TopologyByExample.ScottTopologySpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instScottTopologySpace
theorem fact931 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic79 _ _ _ fact882 fact930 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact932 : SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic79 _ _ _ fact560 fact926 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact933 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic44 _ _ _ fact808 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact934 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic47 _ _ _ fact907 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact935 : T0Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic79 _ _ _ fact563 fact906 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact936 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic44 _ _ _ fact807 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact937 : T0Space TopologyByExample.RealScottSpace := inferInstance
theorem fact938 : SecondCountableTopology TopologyByExample.RealScottSpace := inferInstance
theorem fact939 : ¬(Countable TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_countable
theorem fact940 : ¬(AlexandrovDiscrete TopologyByExample.RealScottSpace) :=
  propLogic68 _ _ _ _ fact937 fact938 fact939 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (TopologyByExample.RealScottSpace)))
theorem fact941 : ¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic44 _ _ _ fact940 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact942 : ¬(PrespectralSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_prespectralSpace
theorem fact943 : ¬(TopologyByExample.BSpace TopologyByExample.RealScottSpace) :=
  propLogic0 _ _ fact942 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.RealScottSpace)))
theorem fact944 : ¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic44 _ _ _ fact943 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact945 : ¬(BaireSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_baireSpace
theorem fact946 : ¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic44 _ _ _ fact945 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact947 : ¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic47 _ _ _ fact910 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact948 : TopologyByExample.CoherentSpace TopologyByExample.RealScottSpace := inferInstance
theorem fact949 : TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic79 _ _ _ fact948 fact916 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact950 : ¬(CompactSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_compactSpace
theorem fact951 : ¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic44 _ _ _ fact950 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact952 : ¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic44 _ _ _ fact942 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact953 : TopologyByExample.CSpace TopologyByExample.RealScottSpace := inferInstance
theorem fact954 : LocallyCompactSpace TopologyByExample.RealScottSpace :=
  propLogic2 _ _ fact953 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.RealScottSpace)))
theorem fact955 : TopologyByExample.CoreCompactSpace TopologyByExample.RealScottSpace :=
  propLogic1 _ _ fact954 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.RealScottSpace)))
theorem fact956 : TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic79 _ _ _ fact955 fact923 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact957 : ¬(TopologyByExample.DSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_dSpace
theorem fact958 : ¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic44 _ _ _ fact957 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact959 : FirstCountableTopology TopologyByExample.RealScottSpace :=
  propLogic1 _ _ fact938 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.RealScottSpace)))
theorem fact960 : FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic79 _ _ _ fact959 fact927 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact961 : LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic79 _ _ _ fact954 fact922 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact962 : TopologyByExample.ScottTopologySpace TopologyByExample.RealScottSpace := inferInstance
theorem fact963 : TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic79 _ _ _ fact962 fact930 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact964 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.RealScottSpace) :=
  propLogic22 _ _ _ fact937 fact957 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.RealScottSpace)))
theorem fact965 : ¬(TopologyByExample.SoberSpace TopologyByExample.RealScottSpace) :=
  propLogic0 _ _ fact964 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.RealScottSpace)))
theorem fact966 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic44 _ _ _ fact965 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact967 : ¬(TopologyByExample.TDSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_tdSpace
theorem fact968 : ¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic44 _ _ _ fact967 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact969 : T0Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic79 _ _ _ fact937 fact906 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact970 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic44 _ _ _ fact964 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact971 : ¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic43 _ _ _ fact908 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact972 : ¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic43 _ _ _ fact911 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact973 : BaireSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instBaireSpace
theorem fact974 : BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic42 _ _ _ fact973 fact223 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact975 : ¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic43 _ _ _ fact910 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact976 : TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic42 _ _ _ fact916 fact226 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact977 : CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic42 _ _ _ fact918 fact227 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact978 : PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic42 _ _ _ fact920 fact228 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact979 : TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic42 _ _ _ fact923 fact230 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact980 : ¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic41 _ _ _ fact232 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact981 : ¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic41 _ _ _ fact233 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact982 : FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic42 _ _ _ fact927 fact234 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact983 : ¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic41 _ _ _ fact235 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact984 : LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic42 _ _ _ fact922 fact229 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact985 : TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic42 _ _ _ fact930 fact236 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact986 : SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic42 _ _ _ fact926 fact237 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact987 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic41 _ _ _ fact240 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact988 : ¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic43 _ _ _ fact907 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact989 : T0Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic42 _ _ _ fact906 fact238 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact990 : ¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic41 _ _ _ fact242 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact991 : ¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic41 _ _ _ fact243 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact992 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic41 _ _ _ fact239 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact993 : ¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic41 _ _ _ fact245 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact994 : ¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic41 _ _ _ fact247 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact995 : ¬(PrespectralSpace TopologyByExample.UnitIntervalScottSpace) := TopologyByExample.UnitIntervalScottSpace.not_prespectralSpace
theorem fact996 : ¬(TopologyByExample.BSpace TopologyByExample.UnitIntervalScottSpace) :=
  propLogic0 _ _ fact995 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact997 : ¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic43 _ _ _ fact996 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact998 : TopologyByExample.CSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact999 : LocallyCompactSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic2 _ _ fact998 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1000 : TopologyByExample.DSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1001 : TopologyByExample.SoberSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic21 _ _ _ fact998 fact1000 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1002 : TopologyByExample.WellFilteredSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic2 _ _ fact1001 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1003 : BaireSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic46 _ _ _ fact999 fact1002 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1004 : BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic42 _ _ _ fact1003 fact254 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1005 : TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic42 _ _ _ fact998 fact249 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1006 : TopologyByExample.CoherentSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1007 : TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic42 _ _ _ fact1006 fact256 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1008 : ¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic43 _ _ _ fact995 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1009 : TopologyByExample.CoreCompactSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic1 _ _ fact999 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1010 : TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic42 _ _ _ fact1009 fact258 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1011 : TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic42 _ _ _ fact1000 fact251 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1012 : ¬(FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic41 _ _ _ fact246 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1013 : ¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic41 _ _ _ fact261 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1014 : LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic42 _ _ _ fact999 fact250 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1015 : TopologyByExample.ScottTopologySpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic21 _ _ _ fact998 fact1000 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1016 : TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic42 _ _ _ fact1015 fact262 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1017 : TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic42 _ _ _ fact1001 fact252 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1018 : ¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic41 _ _ _ fact264 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1019 : T0Space TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1020 : T0Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic42 _ _ _ fact1019 fact265 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1021 : ¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic41 _ _ _ fact266 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1022 : ¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic41 _ _ _ fact267 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1023 : TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic42 _ _ _ fact1002 fact253 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1024 : ¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic41 _ _ _ fact269 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1025 : TopologyByExample.DSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instDSpace
theorem fact1026 : ¬(Finite TopologyByExample.TwoChainsTopScottSpace) := TopologyByExample.TwoChainsTopScottSpace.not_finite
theorem fact1027 : ¬(TopologyByExample.KCSpace TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic12 _ _ _ fact915 fact1026 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1028 : TopologyByExample.SoberSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instSoberSpace
theorem fact1029 : ¬(T1Space TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic3 _ _ fact907 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1030 : ¬(T2Space TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic3 _ _ fact1029 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1031 : ¬(TotallySeparatedSpace TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic3 _ _ fact1030 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1032 : TopologyByExample.WellFilteredSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic2 _ _ fact1028 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1033 : ¬(ZeroDimensionalSpace TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic5 _ _ _ fact906 fact1031 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.TwoChainsTopScottSpace)))
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses.Shared03
