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
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.CrossFan
public import TopologyByExample.Spaces.DiscreteNat
import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.EitherOr
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OddEven
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcPathTools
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
public import TopologyByExample.Theorems.PolishSpacesClassic1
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
theorem fact0 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact1 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
theorem fact2 : ¬(DiscreteTopology Circle) :=
  propLogic4 _ _ fact1 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (Circle)))
theorem fact3 : TopologyByExample.CountableDenseHomogeneousSpace Circle := TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous
theorem fact4 : ¬(Countable Circle) :=
  propLogic35 _ _ _ fact2 fact3 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (Circle)) (h2 := h2))
theorem fact5 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem fact6 : FirstCountableTopology Circle :=
  propLogic1 _ _ fact5 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (Circle)))
theorem fact7 : FrechetUrysohnSpace Circle :=
  propLogic0 _ _ fact6 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (Circle)))
theorem fact8 : SequentialSpace Circle :=
  propLogic0 _ _ fact7 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (Circle)))
theorem fact9 : TopologyByExample.CountablyTightSpace Circle :=
  propLogic1 _ _ fact8 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (Circle)))
theorem fact10 : CountablyCompactSpace Circle :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Circle)))
theorem fact11 : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
theorem fact12 : TopologyByExample.LocallyArcConnectedSpace Circle := TopologyByExample.locallyArcConnectedSpace_circle
theorem fact13 : LocallyCompactSpace Circle :=
  propLogic38 _ _ _ fact11 fact0 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (Circle)))
theorem fact14 : LocallyPathConnectedSpace Circle :=
  propLogic0 _ _ fact12 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Circle)))
theorem fact15 : SigmaCompactSpace Circle :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Circle)))
theorem fact16 : T2Space Circle :=
  propLogic0 _ _ fact5 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem fact17 : T1Space Circle :=
  propLogic1 _ _ fact16 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
theorem fact18 : ¬(TopologyByExample.TotallyPathDisconnectedSpace Circle) :=
  propLogic12 _ _ _ fact14 fact2 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (Circle)))
theorem fact19 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact20 : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℕ)) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_not_wellFilteredSpace
theorem fact21 : ¬(TopologyByExample.KCSpace (CofiniteTopology ℕ)) :=
  propLogic4 _ _ fact20 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact22 : ¬(TopologyByExample.AnticompactSpace (CofiniteTopology ℕ)) :=
  propLogic2 _ _ _ fact19 fact21 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-space» (X := (CofiniteTopology ℕ)))
theorem fact23 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℕ) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_noetherianSpace
theorem fact24 : TopologyByExample.CoherentSpace (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact23 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (CofiniteTopology ℕ)))
theorem fact25 : CompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact26 : PrespectralSpace (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact23 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (CofiniteTopology ℕ)))
theorem fact27 : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h40 : Countable ℕ := inferInstance
  let : Countable ℕ := h40
  (by
    let X := ℕ
    let h_countable := h40
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
theorem fact28 : TopologyByExample.HereditarilySeparableSpace (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact27 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (CofiniteTopology ℕ)))
theorem fact29 : TopologyByExample.CountablyTightSpace (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact28 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (CofiniteTopology ℕ)))
theorem fact30 : CountablyCompactSpace (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact25 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (CofiniteTopology ℕ)))
theorem fact31 : FirstCountableTopology (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact27 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact32 : FrechetUrysohnSpace (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact31 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (CofiniteTopology ℕ)))
theorem fact33 : ¬(T2Space (CofiniteTopology ℕ)) :=
  have h51 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h51
  (by
    let X := ℕ
    let h_infinite := h51
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact34 : ¬(TopologyByExample.KCSquare (CofiniteTopology ℕ)) :=
  propLogic5 _ _ _ fact25 fact33 (fun _ _ ↦ «conditional_rule.compact-kc-square-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact35 : LocallyCompactSpace (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact26 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact36 : SequentialSpace (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact32 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (CofiniteTopology ℕ)))
theorem fact37 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (CofiniteTopology ℕ)) :=
  propLogic10 _ _ _ fact31 fact33 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact38 : ¬(TopologyByExample.SequentiallyDiscreteSpace (CofiniteTopology ℕ)) :=
  propLogic4 _ _ fact37 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-unique-sequential-limits» (X := (CofiniteTopology ℕ)))
theorem fact39 : TopologyByExample.KCSquare TopologyByExample.CrossFan := TopologyByExample.CrossFan.instKCSquare
theorem fact40 : TopologyByExample.KCSpace TopologyByExample.CrossFan :=
  propLogic1 _ _ fact39 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.CrossFan)))
theorem fact41 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CrossFan :=
  propLogic0 _ _ fact40 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.CrossFan)))
theorem fact42 : T1Space TopologyByExample.CrossFan :=
  propLogic1 _ _ fact41 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.CrossFan)))
theorem fact43 : FrechetUrysohnSpace TopologyByExample.CrossFan := TopologyByExample.CrossFan.instFrechetUrysohnSpace
theorem fact44 : ¬(T2Space TopologyByExample.CrossFan) := TopologyByExample.CrossFan.not_t2Space
theorem fact45 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CrossFan) :=
  propLogic4 _ _ fact44 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CrossFan)))
theorem fact46 : ¬(DiscreteTopology TopologyByExample.CrossFan) :=
  propLogic4 _ _ fact45 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.CrossFan)))
theorem fact47 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CrossFan) :=
  propLogic12 _ _ _ fact43 fact46 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.CrossFan)))
theorem fact48 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.CrossFan) :=
  propLogic2 _ _ _ fact42 fact47 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.CrossFan)))
theorem fact49 : TopologyByExample.CoherentSpace TopologyByExample.CrossFan :=
  propLogic1 _ _ fact40 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.CrossFan)))
theorem fact50 : ¬(CountablyCompactSpace TopologyByExample.CrossFan) := TopologyByExample.CrossFan.not_countablyCompactSpace
theorem fact51 : ¬(CompactSpace TopologyByExample.CrossFan) :=
  propLogic4 _ _ fact50 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CrossFan)))
theorem fact52 : SequentialSpace TopologyByExample.CrossFan :=
  propLogic0 _ _ fact43 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CrossFan)))
theorem fact53 : TopologyByExample.CountablyTightSpace TopologyByExample.CrossFan :=
  propLogic1 _ _ fact52 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CrossFan)))
theorem fact54 : ¬(FirstCountableTopology TopologyByExample.CrossFan) :=
  propLogic2 _ _ _ fact41 fact44 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (TopologyByExample.CrossFan)))
theorem fact55 : TopologyByExample.WellFilteredSpace TopologyByExample.CrossFan :=
  propLogic0 _ _ fact40 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.CrossFan)))
theorem fact56 : ¬(LocallyCompactSpace TopologyByExample.CrossFan) :=
  propLogic7 _ _ _ _ _ fact42 fact55 fact49 fact44 (fun _ _ _ _ ↦ «conditional_rule.t1-well-filtered-coherent-locally-compact-implies-t2» (X := (TopologyByExample.CrossFan)))
theorem fact57 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact58 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic0 _ _ fact57 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact59 : T2Space ℕ :=
  propLogic0 _ _ fact58 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact60 : TopologyByExample.KCSpace ℕ :=
  propLogic1 _ _ fact59 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ)))
theorem fact61 : TopologyByExample.CoherentSpace ℕ :=
  propLogic1 _ _ fact60 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℕ)))
theorem fact62 : ¬(Finite ℕ) :=
  have h100 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h100
  (by
    let X := ℕ
    let h_infinite := h100
    exact (Infinite.not_finite))
theorem fact63 : ¬(CompactSpace ℕ) :=
  propLogic8 _ _ _ fact57 fact62 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact64 : Countable ℕ :=
  have h103 : Countable ℕ := inferInstance
  let : Countable ℕ := h103
  (by
    let X := ℕ
    let h_countable := h103
    exact (inferInstance))
theorem fact65 : LindelofSpace ℕ :=
  propLogic0 _ _ fact64 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (ℕ)))
theorem fact66 : ¬(CountablyCompactSpace ℕ) :=
  propLogic18 _ _ _ fact65 fact63 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (ℕ)))
theorem fact67 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact68 : SecondCountableTopology ℕ :=
  propLogic0 _ _ fact67 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact69 : FirstCountableTopology ℕ :=
  propLogic1 _ _ fact68 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℕ)))
theorem fact70 : LocallyConnectedSpace ℕ :=
  propLogic0 _ _ fact57 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact71 : LocallyCompactSpace ℕ :=
  propLogic39 _ _ _ fact70 fact67 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (ℕ)))
theorem fact72 : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact73 : SigmaCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact72 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact74 : ¬(Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  have h122 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h122
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h122
    exact (not_countable))
theorem fact75 : ¬(TopologyByExample.AnticompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic2 _ _ _ fact73 fact74 (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact76 : ¬(TopologyByExample.AnticompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic40 _ _ _ fact75 («conditional_rule.sum-anticompact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact77 : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := TopologyByExample.DomainTheorySeedValues.eitherOr_coherentSpace
theorem fact78 : Finite Bool :=
  have h128 : Finite Bool := inferInstance
  let : Finite Bool := h128
  (by
    let X := Bool
    let h_finite := h128
    exact (inferInstance))
theorem fact79 : CompactSpace Bool :=
  propLogic1 _ _ fact78 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact80 : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic41 _ _ _ fact72 fact79 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact81 : AlexandrovDiscrete (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact82 : FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact81 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact83 : FrechetUrysohnSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact82 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact84 : SequentialSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact83 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact85 : TopologyByExample.CountablyTightSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact84 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact86 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact87 : SecondCountableTopology Bool :=
  propLogic0 _ _ fact86 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact88 : TopologyByExample.HereditarilySeparableSpace Bool :=
  propLogic1 _ _ fact87 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (Bool)))
theorem fact89 : TopologyByExample.CountablyTightSpace Bool :=
  propLogic1 _ _ fact88 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (Bool)))
theorem fact90 : TopologyByExample.CountablyTightSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic41 _ _ _ fact85 fact89 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact91 : CountablyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact72 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact92 : CountablyCompactSpace Bool :=
  propLogic0 _ _ fact79 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Bool)))
theorem fact93 : CountablyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic41 _ _ _ fact91 fact92 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact94 : FirstCountableTopology Bool :=
  propLogic1 _ _ fact87 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact95 : FrechetUrysohnSpace Bool :=
  propLogic0 _ _ fact94 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (Bool)))
theorem fact96 : FrechetUrysohnSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic41 _ _ _ fact83 fact95 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact97 : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  have h166 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h166
  have h167 : Nontrivial (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h166
    exact (TopologyByExample.nontrivial_of_uncountable X))
  let : Nontrivial (WithDiscreteTopology ℝ) := h167
  have h168 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h166
    let h_nontrivial := h167
    exact (inferInstance))
  let : Nonempty (WithDiscreteTopology ℝ) := h168
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h166
    let h_nontrivial := h167
    let h_nonempty := h168
    exact (inferInstance))
theorem fact98 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic24 _ _ fact97 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact99 : ¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic10 _ _ _ fact81 fact98 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact100 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic3 _ _ fact99 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact101 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic4 _ _ fact100 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact102 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic40 _ _ _ fact101 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact103 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact97 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact104 : ¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic42 _ _ _ _ _ fact72 fact103 fact82 fact74 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact105 : ¬(TopologyByExample.KCSquare (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic5 _ _ _ fact72 fact104 (fun _ _ ↦ «conditional_rule.compact-kc-square-implies-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact106 : ¬(TopologyByExample.KCSquare (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic40 _ _ _ fact105 («conditional_rule.sum-kc-square» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact107 : LocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact81 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact108 : AlexandrovDiscrete Bool :=
  propLogic1 _ _ fact78 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Bool)))
theorem fact109 : LocallyCompactSpace Bool :=
  propLogic0 _ _ fact108 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Bool)))
theorem fact110 : LocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic41 _ _ _ fact107 fact109 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact111 : SequentialSpace Bool :=
  propLogic0 _ _ fact95 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (Bool)))
theorem fact112 : SequentialSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic41 _ _ _ fact84 fact111 («conditional_rule.sum-sequential» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact113 : TopologyByExample.UltraconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact114 : SeqCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic26 _ _ _ fact72 fact113 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact115 : ¬(Finite (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic3 _ _ fact74 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact116 : ¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic12 _ _ _ fact114 fact115 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact117 : ¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic40 _ _ _ fact116 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact118 : ¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic40 _ _ _ fact99 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact119 : ¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic40 _ _ _ fact104 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact120 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic40 _ _ _ fact100 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact121 : TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.eberleinCompactSpace
theorem fact122 : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact121 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact123 : CompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact122 (fun _ ↦ «conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact124 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) := TopologyByExample.FortTwoToC.not_weightAtMostContinuum
theorem fact125 : ¬(SecondCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic4 _ _ fact124 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact126 : ¬(Finite TopologyByExample.FortTwoToC.Space) :=
  propLogic4 _ _ fact125 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact127 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic9 _ _ _ fact123 fact126 (fun _ _ ↦ «conditional_rule.anticompact-compact-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact128 : T2Space TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact122 (fun _ ↦ «conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact129 : ¬(Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) :=
  propLogic30 _ _ _ _ fact123 fact128 fact124 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (h3 := h3))
theorem fact130 : TopologyByExample.KCSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact128 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact131 : TopologyByExample.CoherentSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact130 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact132 : FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact122 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact133 : SequentialSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact132 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact134 : TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact133 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact135 : CountablyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact123 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact136 : ¬(DiscreteTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic15 _ _ _ fact123 fact126 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact137 : T1Space TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact128 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact138 : ¬(FirstCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic25 _ _ _ _ fact123 fact137 fact129 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact139 : TopologyByExample.KCSquare TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact128 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact140 : WeaklyLocallyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact123 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact141 : RegularSpace TopologyByExample.FortTwoToC.Space :=
  propLogic13 _ _ _ fact128 fact140 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact142 : LocallyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic13 _ _ _ fact141 fact140 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact143 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic12 _ _ _ fact132 fact136 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact144 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact130 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact145 : TopologyByExample.HasDispersionPoint (WithTopology Bool ⊤) := TopologyByExample.DispersionExamples.indiscrete_pair_dispersion
theorem fact146 : TopologyByExample.BiconnectedSpace (WithTopology Bool ⊤) :=
  propLogic1 _ _ fact145 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (WithTopology Bool ⊤)))
theorem fact147 : IndiscreteTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact148 : ¬(Subsingleton (WithTopology Bool ⊤)) :=
  have h260 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h260
  (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h260
    exact (not_subsingleton X))
theorem fact149 : ¬(T0Space (WithTopology Bool ⊤)) :=
  propLogic10 _ _ _ fact147 fact148 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact150 : Finite (WithTopology Bool ⊤) :=
  propLogic11 _ _ _ fact146 fact149 (fun _ h2 ↦ «conditional_rule.biconnected-not-t0-implies-finite» (X := (WithTopology Bool ⊤)) (h2 := h2))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition151 : Nonempty ℕ := by
  have h264 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h264
  have h263 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h264
    exact (inferInstance))
  exact h263
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition152 : Nonempty (WithTopology Bool ⊤) := by
  have h267 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h267
  have h266 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h267
    exact (inferInstance))
  exact h266
theorem fact153 : TopologyByExample.CoherentSpace (ℕ × WithTopology Bool ⊤) :=
  have _h265 : Nonempty ℕ := condition151
  have _h268 : Nonempty (WithTopology Bool ⊤) := condition152
  propLogic43 _ _ _ _ _ fact61 fact150 («conditional_rule.product-coherent-transfers» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact154 : ¬(CompactSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h271 : Nonempty ℕ := condition151
  have _h272 : Nonempty (WithTopology Bool ⊤) := condition152
  propLogic40 _ _ _ fact63 («conditional_rule.product-compact» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact155 : Countable (ℕ × WithTopology Bool ⊤) := inferInstance
theorem fact156 : TopologyByExample.HereditarilySeparableSpace (ℕ × WithTopology Bool ⊤) :=
  propLogic0 _ _ fact155 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (ℕ × WithTopology Bool ⊤)))
theorem fact157 : TopologyByExample.CountablyTightSpace (ℕ × WithTopology Bool ⊤) :=
  propLogic1 _ _ fact156 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (ℕ × WithTopology Bool ⊤)))
theorem fact158 : ¬(CountablyCompactSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h279 : Nonempty (WithTopology Bool ⊤) := condition152
  propLogic19 _ _ fact66 («conditional_rule.product-countably-compact-first-factor» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact159 : SecondCountableTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact160 : FirstCountableTopology (WithTopology Bool ⊤) :=
  propLogic1 _ _ fact159 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (WithTopology Bool ⊤)))
theorem fact161 : FirstCountableTopology (ℕ × WithTopology Bool ⊤) :=
  propLogic38 _ _ _ fact69 fact160 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact162 : FrechetUrysohnSpace (ℕ × WithTopology Bool ⊤) :=
  propLogic0 _ _ fact161 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (ℕ × WithTopology Bool ⊤)))
theorem fact163 : ¬(T1Space (WithTopology Bool ⊤)) :=
  propLogic3 _ _ fact149 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact164 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (WithTopology Bool ⊤)) :=
  propLogic3 _ _ fact163 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (WithTopology Bool ⊤)))
theorem fact165 : ¬(TopologyByExample.KCSpace (WithTopology Bool ⊤)) :=
  propLogic4 _ _ fact164 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (WithTopology Bool ⊤)))
theorem fact166 : ¬(TopologyByExample.KCSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h295 : Nonempty ℕ := condition151
  have _h296 : Nonempty (WithTopology Bool ⊤) := condition152
  propLogic44 _ _ _ fact165 («conditional_rule.product-kc-space-factors» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact167 : ¬(TopologyByExample.KCSquare (ℕ × WithTopology Bool ⊤)) :=
  propLogic3 _ _ fact166 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (ℕ × WithTopology Bool ⊤)))
theorem fact168 : TopologicalSpace.NoetherianSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact147 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (WithTopology Bool ⊤)))
theorem fact169 : PrespectralSpace (WithTopology Bool ⊤) :=
  propLogic1 _ _ fact168 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (WithTopology Bool ⊤)))
theorem fact170 : LocallyCompactSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact169 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (WithTopology Bool ⊤)))
theorem fact171 : LocallyCompactSpace (ℕ × WithTopology Bool ⊤) :=
  propLogic38 _ _ _ fact71 fact170 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact172 : SequentialSpace (ℕ × WithTopology Bool ⊤) :=
  propLogic0 _ _ fact162 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (ℕ × WithTopology Bool ⊤)))
theorem fact173 : LocallyPathConnectedSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact147 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact174 : ¬(DiscreteTopology (WithTopology Bool ⊤)) :=
  propLogic9 _ _ _ fact147 fact148 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact175 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic12 _ _ _ fact173 fact174 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact176 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h318 : Nonempty ℕ := condition151
  have _h319 : Nonempty (WithTopology Bool ⊤) := condition152
  propLogic45 _ _ _ fact175 («conditional_rule.product-totally-path-disconnected» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact177 : ¬(TopologyByExample.SequentiallyDiscreteSpace (ℕ × WithTopology Bool ⊤)) :=
  propLogic4 _ _ fact176 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (ℕ × WithTopology Bool ⊤)))
theorem fact178 : ¬(T1Space (ℕ × WithTopology Bool ⊤)) :=
  have _h323 : Nonempty ℕ := condition151
  have _h324 : Nonempty (WithTopology Bool ⊤) := condition152
  propLogic45 _ _ _ fact163 («conditional_rule.product-t1» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact179 : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact147 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact180 : Countable (WithTopology Bool ⊤) := inferInstance
theorem fact181 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic8 _ _ _ fact180 fact148 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact182 : ¬(T2Space (WithTopology Bool ⊤)) :=
  propLogic12 _ _ _ fact179 fact181 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact183 : ¬(T2Space (ℕ × WithTopology Bool ⊤)) :=
  have _h333 : Nonempty ℕ := condition151
  have _h334 : Nonempty (WithTopology Bool ⊤) := condition152
  propLogic45 _ _ _ fact182 («conditional_rule.product-t2» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact184 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (ℕ × WithTopology Bool ⊤)) :=
  propLogic3 _ _ fact178 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (ℕ × WithTopology Bool ⊤)))
theorem fact185 : AlexandrovDiscrete TopologyByExample.PosetTwoZeros := inferInstance
theorem fact186 : ¬(TopologyByExample.CoherentSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_coherentSpace
theorem fact187 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.PosetTwoZeros) :=
  propLogic4 _ _ fact186 (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact188 : CompactSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.compactSpace
theorem fact189 : ¬(CompletelyNormalSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_completelyNormalSpace
theorem fact190 : Countable TopologyByExample.PosetTwoZeros := inferInstance
theorem fact191 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact190 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact192 : TopologyByExample.CountablyTightSpace TopologyByExample.PosetTwoZeros :=
  propLogic1 _ _ fact191 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact193 : CountablyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact188 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact194 : ¬(Finite TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_finite
theorem fact195 : FirstCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact185 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact196 : FrechetUrysohnSpace TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact195 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact197 : ¬(TopologyByExample.KCSpace TopologyByExample.PosetTwoZeros) :=
  propLogic3 _ _ fact186 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact198 : ¬(TopologyByExample.KCSquare TopologyByExample.PosetTwoZeros) :=
  propLogic3 _ _ fact197 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact199 : LocallyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact185 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact200 : NormalSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.normalSpace
theorem fact201 : ¬(PerfectlyNormalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic3 _ _ fact189 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact202 : TopologyByExample.ScatteredSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.scatteredSpace
theorem fact203 : SequentialSpace TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact196 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact204 : SeqCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic20 _ _ _ fact188 fact202 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact205 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.PosetTwoZeros) :=
  propLogic12 _ _ _ fact204 fact194 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact206 : ¬(T1Space TopologyByExample.PosetTwoZeros) :=
  propLogic34 _ _ _ _ fact190 fact200 fact201 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact207 : ¬(T2Space TopologyByExample.PosetTwoZeros) :=
  propLogic3 _ _ fact197 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact208 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.PosetTwoZeros) :=
  propLogic3 _ _ fact206 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact209 : ¬(WeaklyLocallyCompactSpace ℚ) := TopologyByExample.Rationals.not_weaklyLocallyCompactSpace
theorem fact210 : ¬(DiscreteTopology ℚ) :=
  propLogic4 _ _ fact209 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact211 : TopologicalSpace.MetrizableSpace ℚ := inferInstance
theorem fact212 : FirstCountableTopology ℚ :=
  propLogic1 _ _ fact211 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (ℚ)))
theorem fact213 : FrechetUrysohnSpace ℚ :=
  propLogic0 _ _ fact212 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (ℚ)))
theorem fact214 : T2Space ℚ :=
  propLogic0 _ _ fact211 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℚ)))
theorem fact215 : TopologyByExample.KCSpace ℚ :=
  propLogic1 _ _ fact214 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℚ)))
theorem fact216 : ¬(LocallyCompactSpace ℚ) :=
  propLogic4 _ _ fact209 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact217 : ¬(TopologyByExample.SequentiallyDiscreteSpace ℚ) :=
  propLogic12 _ _ _ fact213 fact210 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (ℚ)))
theorem fact218 : T1Space ℚ :=
  propLogic1 _ _ fact214 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℚ)))
theorem fact219 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact220 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h390 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h389 : T2Space TopologyByExample.LongRay := propLogic0 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact219 h390
    exact h389
theorem fact221 : TopologyByExample.KCSpace TopologyByExample.LongRay :=
  propLogic1 _ _ fact220 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.LongRay)))
theorem fact222 : TopologyByExample.CoherentSpace TopologyByExample.LongRay :=
  propLogic1 _ _ fact221 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.LongRay)))
theorem fact223 : TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) :=
  propLogic29 _ _ _ fact222 fact24 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact224 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
theorem fact225 : ¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) :=
  propLogic28 _ _ _ fact224 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact226 : FirstCountableTopology TopologyByExample.LongRay := TopologyByExample.LongRay.instFirstCountableTopology
theorem fact227 : FrechetUrysohnSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact226 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.LongRay)))
theorem fact228 : SequentialSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact227 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.LongRay)))
theorem fact229 : TopologyByExample.CountablyTightSpace TopologyByExample.LongRay :=
  propLogic1 _ _ fact228 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.LongRay)))
theorem fact230 : TopologyByExample.CountablyTightSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) :=
  propLogic29 _ _ _ fact229 fact29 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact231 : SeqCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instSeqCompactSpace
theorem fact232 : CountablyCompactSpace TopologyByExample.LongRay :=
  propLogic1 _ _ fact231 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongRay)))
theorem fact233 : CountablyCompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) :=
  propLogic29 _ _ _ fact232 fact30 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact234 : FrechetUrysohnSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) :=
  propLogic29 _ _ _ fact227 fact32 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact235 : ¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) :=
  propLogic27 _ _ _ fact21 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact236 : ¬(TopologyByExample.KCSquare ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) :=
  propLogic27 _ _ _ fact34 («conditional_rule.sum-kc-square» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact237 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
theorem fact238 : RegularSpace TopologyByExample.LongRay :=
  propLogic13 _ _ _ fact220 fact237 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LongRay)))
theorem fact239 : LocallyCompactSpace TopologyByExample.LongRay :=
  propLogic13 _ _ _ fact238 fact237 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.LongRay)))
theorem fact240 : LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) :=
  propLogic29 _ _ _ fact239 fact35 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact241 : SequentialSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) :=
  propLogic29 _ _ _ fact228 fact36 («conditional_rule.sum-sequential» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact242 : T1Space TopologyByExample.LongRay :=
  propLogic1 _ _ fact220 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
theorem fact243 : T1Space ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) :=
  propLogic29 _ _ _ fact242 fact19 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact244 : ¬(T2Space ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) :=
  propLogic27 _ _ _ fact33 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact245 : ¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) :=
  propLogic27 _ _ _ fact37 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact246 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact247 : T2Space ℝ :=
  propLogic0 _ _ fact246 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact248 : T2Space (ℝ × ℝ) :=
  propLogic14 _ _ fact247 fact247 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact249 : TopologyByExample.KCSpace (ℝ × ℝ) :=
  propLogic1 _ _ fact248 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℝ × ℝ)))
theorem fact250 : TopologyByExample.CoherentSpace (ℝ × ℝ) :=
  propLogic1 _ _ fact249 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℝ × ℝ)))
theorem fact251 : TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)) :=
  propLogic29 _ _ _ fact250 fact24 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
theorem fact252 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition253 : Nonempty ℝ := by
  have h442 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h442
theorem fact254 : ¬(CompactSpace (ℝ × ℝ)) :=
  have _h443 : Nonempty ℝ := condition253
  have _h444 : Nonempty ℝ := condition253
  propLogic16 _ _ fact252 («conditional_rule.product-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact255 : ¬(CompactSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) :=
  propLogic28 _ _ _ fact254 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
theorem fact256 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact257 : SecondCountableTopology ℝ :=
  propLogic0 _ _ fact256 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact258 : TopologyByExample.HereditarilySeparableSpace ℝ :=
  propLogic1 _ _ fact257 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (ℝ)))
theorem fact259 : TopologyByExample.HereditarilySeparableSpace (ℝ × ℝ) :=
  propLogic17 _ _ _ fact258 fact257 («conditional_rule.product-hereditarily-separable-second-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact260 : TopologyByExample.CountablyTightSpace (ℝ × ℝ) :=
  propLogic1 _ _ fact259 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (ℝ × ℝ)))
theorem fact261 : TopologyByExample.CountablyTightSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)) :=
  propLogic29 _ _ _ fact260 fact29 («conditional_rule.sum-countable-tightness» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
theorem fact262 : TopologyByExample.RealcompactSpace ℝ := inferInstance
theorem fact263 : ¬(TopologyByExample.PseudocompactSpace ℝ) :=
  propLogic18 _ _ _ fact262 fact252 (fun _ _ ↦ «conditional_rule.realcompact-pseudocompact-implies-compact» (X := (ℝ)))
theorem fact264 : ¬(CountablyCompactSpace ℝ) :=
  propLogic4 _ _ fact263 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (ℝ)))
theorem fact265 : ¬(CountablyCompactSpace (ℝ × ℝ)) :=
  have _h463 : Nonempty ℝ := condition253
  propLogic19 _ _ fact264 («conditional_rule.product-countably-compact-first-factor» (X := (ℝ)) (Y := (ℝ)))
theorem fact266 : ¬(CountablyCompactSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) :=
  propLogic28 _ _ _ fact265 («conditional_rule.sum-countably-compact» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
theorem fact267 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact268 : PreconnectedSpace ℝ :=
  propLogic1 _ _ fact267 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact269 : LocallyCompactSpace ℝ :=
  propLogic20 _ _ _ fact268 fact256 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (ℝ)))
theorem fact270 : LocallyCompactSpace (ℝ × ℝ) :=
  propLogic14 _ _ fact269 fact269 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact271 : LocallyCompactSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)) :=
  propLogic29 _ _ _ fact270 fact35 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
theorem fact272 : T1Space ℝ :=
  propLogic1 _ _ fact247 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact273 : T1Space (ℝ × ℝ) :=
  propLogic14 _ _ fact272 fact272 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact274 : T1Space ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)) :=
  propLogic29 _ _ _ fact273 fact19 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
theorem fact275 : ¬(TopologyByExample.UniqueSequentialLimitsSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) :=
  propLogic27 _ _ _ fact37 («conditional_rule.sum-unique-sequential-limits» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
end TopologyByExample.Slices.WeakSeparation.Witnesses.Shared01
