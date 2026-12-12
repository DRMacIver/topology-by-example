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
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.DiscreteNat
import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.EitherOr
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.IndiscretePair
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MultiFan
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OddEven
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
import TopologyByExample.Spaces.ThomasPlank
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
namespace TopologyByExample.Slices.WeakSeparation.Witnesses.Shared03
open TopologyByExample.Slices.WeakSeparation.Witnesses.Core
theorem fact0 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact1 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
theorem fact2 : ¬(DiscreteTopology Circle) :=
  propLogic2 _ _ fact1 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (Circle)))
theorem fact3 : TopologyByExample.CountableDenseHomogeneousSpace Circle := TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous
theorem fact4 : ¬(Countable Circle) :=
  propLogic57 _ _ _ fact2 fact3 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (Circle)) (h2 := h2))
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
theorem fact12 : TopologyByExample.EulerCharacteristicZeroSpace Circle := TopologyByExample.CWManifolds.circle_eulerCharacteristicZero
theorem fact13 : LocallyCompactSpace Circle :=
  propLogic45 _ _ _ fact11 fact0 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (Circle)))
theorem fact14 : SigmaCompactSpace Circle :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Circle)))
theorem fact15 : T2Space Circle :=
  propLogic0 _ _ fact5 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem fact16 : T1Space Circle :=
  propLogic1 _ _ fact15 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition17 : Nonempty Circle := by
  have h24 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h24
theorem fact18 : ¬(TopologyByExample.TotallyPathDisconnectedSpace Circle) :=
  have _h25 : Nonempty Circle := condition17
  propLogic60 _ _ fact12 (fun _ ↦ «conditional_rule.nonempty-totally-path-disconnected-implies-not-euler-characteristic-zero» (X := (Circle)))
theorem fact19 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact20 : LocallyConnectedSpace ℕ :=
  propLogic0 _ _ fact19 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact21 : ZeroDimensionalSpace ℕ :=
  propLogic0 _ _ fact19 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact22 : AlexandrovDiscrete ℕ :=
  propLogic22 _ _ _ fact20 fact21 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (ℕ)))
theorem fact23 : TopologyByExample.BSpace ℕ :=
  propLogic0 _ _ fact22 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (ℕ)))
theorem fact24 : TopologyByExample.CSpace ℕ :=
  propLogic0 _ _ fact23 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (ℕ)))
theorem fact25 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic0 _ _ fact19 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact26 : T2Space ℕ :=
  propLogic0 _ _ fact25 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact27 : TopologyByExample.KCSpace ℕ :=
  propLogic1 _ _ fact26 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ)))
theorem fact28 : TopologyByExample.CoherentSpace ℕ :=
  propLogic1 _ _ fact27 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℕ)))
theorem fact29 : ¬(Finite ℕ) :=
  have h48 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h48
  (by
    let X := ℕ
    let h_infinite := h48
    exact (Infinite.not_finite))
theorem fact30 : ¬(CompactSpace ℕ) :=
  propLogic61 _ _ _ fact19 fact29 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact31 : Countable ℕ :=
  have h51 : Countable ℕ := inferInstance
  let : Countable ℕ := h51
  (by
    let X := ℕ
    let h_countable := h51
    exact (inferInstance))
theorem fact32 : LindelofSpace ℕ :=
  propLogic0 _ _ fact31 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (ℕ)))
theorem fact33 : ¬(CountablyCompactSpace ℕ) :=
  propLogic4 _ _ _ fact32 fact30 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (ℕ)))
theorem fact34 : T1Space ℕ :=
  propLogic1 _ _ fact26 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact35 : TopologyByExample.DSpace ℕ :=
  propLogic1 _ _ fact34 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℕ)))
theorem fact36 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact37 : SecondCountableTopology ℕ :=
  propLogic0 _ _ fact36 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact38 : FirstCountableTopology ℕ :=
  propLogic1 _ _ fact37 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℕ)))
theorem fact39 : LocallyCompactSpace ℕ :=
  propLogic40 _ _ _ fact20 fact36 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (ℕ)))
theorem fact40 : TopologyByExample.ScottTopologySpace ℕ :=
  propLogic11 _ _ _ fact24 fact35 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (ℕ)))
theorem fact41 : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact42 : SigmaCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact41 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact43 : ¬(Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  have h74 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h74
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h74
    exact (not_countable))
theorem fact44 : ¬(TopologyByExample.AnticompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic8 _ _ _ fact42 fact43 (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact45 : ¬(TopologyByExample.AnticompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic26 _ _ _ fact44 («conditional_rule.sum-anticompact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact46 : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := TopologyByExample.DomainTheorySeedValues.eitherOr_coherentSpace
theorem fact47 : Finite Bool :=
  have h80 : Finite Bool := inferInstance
  let : Finite Bool := h80
  (by
    let X := Bool
    let h_finite := h80
    exact (inferInstance))
theorem fact48 : CompactSpace Bool :=
  propLogic1 _ _ fact47 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact49 : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic23 _ _ _ fact41 fact48 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact50 : AlexandrovDiscrete (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact51 : FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact50 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact52 : FrechetUrysohnSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact51 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact53 : SequentialSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact52 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact54 : TopologyByExample.CountablyTightSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact53 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact55 : Countable Bool :=
  propLogic1 _ _ fact47 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Bool)))
theorem fact56 : TopologyByExample.ScottTopologySpace Bool :=
  propLogic0 _ _ fact47 (fun _ ↦ «conditional_rule.finite-implies-scott» (X := (Bool)))
theorem fact57 : SequentialSpace Bool :=
  propLogic11 _ _ _ fact55 fact56 (fun _ _ ↦ «conditional_rule.countable-scott-implies-sequential» (X := (Bool)))
theorem fact58 : TopologyByExample.CountablyTightSpace Bool :=
  propLogic1 _ _ fact57 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (Bool)))
theorem fact59 : TopologyByExample.CountablyTightSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic23 _ _ _ fact54 fact58 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact60 : CountablyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact41 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact61 : CountablyCompactSpace Bool :=
  propLogic0 _ _ fact48 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Bool)))
theorem fact62 : CountablyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic23 _ _ _ fact60 fact61 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact63 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact64 : SecondCountableTopology Bool :=
  propLogic0 _ _ fact63 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact65 : FirstCountableTopology Bool :=
  propLogic1 _ _ fact64 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact66 : FrechetUrysohnSpace Bool :=
  propLogic0 _ _ fact65 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (Bool)))
theorem fact67 : FrechetUrysohnSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic23 _ _ _ fact52 fact66 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact68 : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  have h122 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h122
  have h123 : Nontrivial (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h122
    exact (TopologyByExample.nontrivial_of_uncountable X))
  let : Nontrivial (WithDiscreteTopology ℝ) := h123
  have h124 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h122
    let h_nontrivial := h123
    exact (inferInstance))
  let : Nonempty (WithDiscreteTopology ℝ) := h124
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h122
    let h_nontrivial := h123
    let h_nonempty := h124
    exact (inferInstance))
theorem fact69 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic20 _ _ fact68 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact70 : ¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic10 _ _ _ fact50 fact69 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact71 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic9 _ _ fact70 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact72 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic2 _ _ fact71 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact73 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic26 _ _ _ fact72 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact74 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact68 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact75 : ¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic48 _ _ _ _ _ fact41 fact74 fact51 fact43 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact76 : ¬(TopologyByExample.KCSquare (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic7 _ _ _ fact41 fact75 (fun _ _ ↦ «conditional_rule.compact-kc-square-implies-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact77 : ¬(TopologyByExample.KCSquare (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic26 _ _ _ fact76 («conditional_rule.sum-kc-square» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact78 : LocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact50 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact79 : AlexandrovDiscrete Bool :=
  propLogic1 _ _ fact47 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Bool)))
theorem fact80 : LocallyCompactSpace Bool :=
  propLogic0 _ _ fact79 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Bool)))
theorem fact81 : LocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic23 _ _ _ fact78 fact80 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact82 : SequentialSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic23 _ _ _ fact53 fact57 («conditional_rule.sum-sequential» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact83 : TopologyByExample.UltraconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact84 : SeqCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic5 _ _ _ fact41 fact83 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact85 : ¬(Finite (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic9 _ _ fact43 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact86 : ¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic30 _ _ _ fact84 fact85 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact87 : ¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic26 _ _ _ fact86 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact88 : ¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic26 _ _ _ fact70 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact89 : ¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic26 _ _ _ fact75 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact90 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic26 _ _ _ fact71 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact91 : Countable (WithTopology Bool ⊤) := inferInstance
theorem fact92 : ¬(Subsingleton (WithTopology Bool ⊤)) :=
  have h165 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h165
  (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h165
    exact (not_subsingleton X))
theorem fact93 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic61 _ _ _ fact91 fact92 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact94 : TopologyByExample.HasDispersionPoint (WithTopology Bool ⊤) := TopologyByExample.DispersionExamples.indiscrete_pair_dispersion
theorem fact95 : TopologyByExample.BiconnectedSpace (WithTopology Bool ⊤) :=
  propLogic1 _ _ fact94 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (WithTopology Bool ⊤)))
theorem fact96 : IndiscreteTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact97 : TopologicalSpace.NoetherianSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact96 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (WithTopology Bool ⊤)))
theorem fact98 : PrespectralSpace (WithTopology Bool ⊤) :=
  propLogic1 _ _ fact97 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (WithTopology Bool ⊤)))
theorem fact99 : ¬(DiscreteTopology (WithTopology Bool ⊤)) :=
  propLogic31 _ _ _ fact96 fact92 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact100 : ¬(T0Space (WithTopology Bool ⊤)) :=
  propLogic10 _ _ _ fact96 fact92 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact101 : Finite (WithTopology Bool ⊤) :=
  propLogic62 _ _ _ fact95 fact100 (fun _ h2 ↦ «conditional_rule.biconnected-not-t0-implies-finite» (X := (WithTopology Bool ⊤)) (h2 := h2))
theorem fact102 : SecondCountableTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact103 : FirstCountableTopology (WithTopology Bool ⊤) :=
  propLogic1 _ _ fact102 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (WithTopology Bool ⊤)))
theorem fact104 : ¬(T1Space (WithTopology Bool ⊤)) :=
  propLogic9 _ _ fact100 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact105 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (WithTopology Bool ⊤)) :=
  propLogic9 _ _ fact104 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (WithTopology Bool ⊤)))
theorem fact106 : ¬(TopologyByExample.KCSpace (WithTopology Bool ⊤)) :=
  propLogic2 _ _ fact105 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (WithTopology Bool ⊤)))
theorem fact107 : LocallyCompactSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact98 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (WithTopology Bool ⊤)))
theorem fact108 : LocallyPathConnectedSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact96 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact109 : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact96 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact110 : ¬(T2Space (WithTopology Bool ⊤)) :=
  propLogic30 _ _ _ fact109 fact93 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact111 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic30 _ _ _ fact108 fact99 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact112 : SeqCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instSeqCompactSpace
theorem fact113 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
theorem fact114 : ¬(Finite TopologyByExample.LongRay) :=
  propLogic9 _ _ fact113 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.LongRay)))
theorem fact115 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.LongRay) :=
  propLogic8 _ _ _ fact112 fact114 (fun _ _ ↦ «conditional_rule.anticompact-sequentially-compact-implies-finite» (X := (TopologyByExample.LongRay)))
theorem fact116 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact117 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h206 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h205 : T2Space TopologyByExample.LongRay := propLogic0 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact116 h206
    exact h205
theorem fact118 : TopologyByExample.KCSpace TopologyByExample.LongRay :=
  propLogic1 _ _ fact117 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.LongRay)))
theorem fact119 : TopologyByExample.CoherentSpace TopologyByExample.LongRay :=
  propLogic1 _ _ fact118 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.LongRay)))
theorem fact120 : FirstCountableTopology TopologyByExample.LongRay := TopologyByExample.LongRay.instFirstCountableTopology
theorem fact121 : FrechetUrysohnSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact120 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.LongRay)))
theorem fact122 : SequentialSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact121 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.LongRay)))
theorem fact123 : TopologyByExample.CountablyTightSpace TopologyByExample.LongRay :=
  propLogic1 _ _ fact122 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.LongRay)))
theorem fact124 : CountablyCompactSpace TopologyByExample.LongRay :=
  propLogic1 _ _ fact112 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongRay)))
theorem fact125 : TopologyByExample.KCSquare TopologyByExample.LongRay :=
  propLogic1 _ _ fact117 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (TopologyByExample.LongRay)))
theorem fact126 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
theorem fact127 : RegularSpace TopologyByExample.LongRay :=
  propLogic22 _ _ _ fact117 fact126 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LongRay)))
theorem fact128 : LocallyCompactSpace TopologyByExample.LongRay :=
  propLogic22 _ _ _ fact127 fact126 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.LongRay)))
theorem fact129 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LongRay) :=
  propLogic30 _ _ _ fact112 fact114 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.LongRay)))
theorem fact130 : T1Space TopologyByExample.LongRay :=
  propLogic1 _ _ fact117 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
theorem fact131 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact118 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.LongRay)))
theorem fact132 : ¬(TopologyByExample.CoherentSpace TopologyByExample.MultiFan) := TopologyByExample.MultiFan.not_coherentSpace
theorem fact133 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.MultiFan) :=
  propLogic2 _ _ fact132 (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.MultiFan)))
theorem fact134 : CompactSpace TopologyByExample.MultiFan := TopologyByExample.MultiFan.instCompactSpace
theorem fact135 : FirstCountableTopology TopologyByExample.MultiFan := TopologyByExample.MultiFan.instFirstCountableTopology
theorem fact136 : FrechetUrysohnSpace TopologyByExample.MultiFan :=
  propLogic0 _ _ fact135 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.MultiFan)))
theorem fact137 : SequentialSpace TopologyByExample.MultiFan :=
  propLogic0 _ _ fact136 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.MultiFan)))
theorem fact138 : TopologyByExample.CountablyTightSpace TopologyByExample.MultiFan :=
  propLogic1 _ _ fact137 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.MultiFan)))
theorem fact139 : CountablyCompactSpace TopologyByExample.MultiFan :=
  propLogic0 _ _ fact134 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.MultiFan)))
theorem fact140 : ¬(TopologyByExample.KCSpace TopologyByExample.MultiFan) :=
  propLogic9 _ _ fact132 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.MultiFan)))
theorem fact141 : ¬(TopologyByExample.KCSquare TopologyByExample.MultiFan) :=
  propLogic9 _ _ fact140 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.MultiFan)))
theorem fact142 : ¬(LocallyCompactSpace TopologyByExample.MultiFan) := TopologyByExample.MultiFan.not_locallyCompactSpace
theorem fact143 : ¬(T2Space TopologyByExample.MultiFan) :=
  propLogic9 _ _ fact140 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.MultiFan)))
theorem fact144 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.MultiFan) :=
  propLogic10 _ _ _ fact135 fact143 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (TopologyByExample.MultiFan)))
theorem fact145 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.MultiFan) :=
  propLogic2 _ _ fact144 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-unique-sequential-limits» (X := (TopologyByExample.MultiFan)))
theorem fact146 : T1Space TopologyByExample.MultiFan := TopologyByExample.MultiFan.instT1Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition147 : Nonempty ℕ := by
  have h251 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h251
  have h250 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h251
    exact (inferInstance))
  exact h250
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition148 : Nonempty (WithTopology Bool ⊤) := by
  have h254 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h254
  have h253 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h254
    exact (inferInstance))
  exact h253
theorem fact149 : TopologyByExample.CoherentSpace (ℕ × WithTopology Bool ⊤) :=
  have _h252 : Nonempty ℕ := condition147
  have _h255 : Nonempty (WithTopology Bool ⊤) := condition148
  propLogic63 _ _ _ _ _ fact28 fact101 («conditional_rule.product-coherent-transfers» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact150 : ¬(CompactSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h258 : Nonempty ℕ := condition147
  have _h259 : Nonempty (WithTopology Bool ⊤) := condition148
  propLogic26 _ _ _ fact30 («conditional_rule.product-compact» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact151 : Countable (ℕ × WithTopology Bool ⊤) := inferInstance
theorem fact152 : TopologyByExample.HereditarilySeparableSpace (ℕ × WithTopology Bool ⊤) :=
  propLogic0 _ _ fact151 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (ℕ × WithTopology Bool ⊤)))
theorem fact153 : TopologyByExample.CountablyTightSpace (ℕ × WithTopology Bool ⊤) :=
  propLogic1 _ _ fact152 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (ℕ × WithTopology Bool ⊤)))
theorem fact154 : ¬(CountablyCompactSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h266 : Nonempty (WithTopology Bool ⊤) := condition148
  propLogic16 _ _ fact33 («conditional_rule.product-countably-compact-first-factor» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact155 : FirstCountableTopology (ℕ × WithTopology Bool ⊤) :=
  propLogic45 _ _ _ fact38 fact103 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact156 : FrechetUrysohnSpace (ℕ × WithTopology Bool ⊤) :=
  propLogic0 _ _ fact155 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (ℕ × WithTopology Bool ⊤)))
theorem fact157 : ¬(TopologyByExample.KCSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h273 : Nonempty ℕ := condition147
  have _h274 : Nonempty (WithTopology Bool ⊤) := condition148
  propLogic64 _ _ _ fact106 («conditional_rule.product-kc-space-factors» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact158 : ¬(TopologyByExample.KCSquare (ℕ × WithTopology Bool ⊤)) :=
  propLogic9 _ _ fact157 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (ℕ × WithTopology Bool ⊤)))
theorem fact159 : LocallyCompactSpace (ℕ × WithTopology Bool ⊤) :=
  propLogic45 _ _ _ fact39 fact107 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact160 : TopologyByExample.ScottTopologySpace (ℕ × WithTopology Bool ⊤) :=
  have _h281 : Nonempty ℕ := condition147
  have _h282 : Nonempty (WithTopology Bool ⊤) := condition148
  propLogic65 _ _ _ _ _ fact40 fact101 («conditional_rule.product-scott-transfers» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact161 : SequentialSpace (ℕ × WithTopology Bool ⊤) :=
  propLogic11 _ _ _ fact151 fact160 (fun _ _ ↦ «conditional_rule.countable-scott-implies-sequential» (X := (ℕ × WithTopology Bool ⊤)))
theorem fact162 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h288 : Nonempty ℕ := condition147
  have _h289 : Nonempty (WithTopology Bool ⊤) := condition148
  propLogic66 _ _ _ fact111 («conditional_rule.product-totally-path-disconnected» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact163 : ¬(TopologyByExample.SequentiallyDiscreteSpace (ℕ × WithTopology Bool ⊤)) :=
  propLogic2 _ _ fact162 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (ℕ × WithTopology Bool ⊤)))
theorem fact164 : ¬(T1Space (ℕ × WithTopology Bool ⊤)) :=
  have _h293 : Nonempty ℕ := condition147
  have _h294 : Nonempty (WithTopology Bool ⊤) := condition148
  propLogic66 _ _ _ fact104 («conditional_rule.product-t1» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact165 : ¬(T2Space (ℕ × WithTopology Bool ⊤)) :=
  have _h297 : Nonempty ℕ := condition147
  have _h298 : Nonempty (WithTopology Bool ⊤) := condition148
  propLogic66 _ _ _ fact110 («conditional_rule.product-t2» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact166 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (ℕ × WithTopology Bool ⊤)) :=
  propLogic9 _ _ fact164 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (ℕ × WithTopology Bool ⊤)))
theorem fact167 : AlexandrovDiscrete TopologyByExample.PosetTwoZeros := inferInstance
theorem fact168 : ¬(TopologyByExample.CoherentSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_coherentSpace
theorem fact169 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.PosetTwoZeros) :=
  propLogic2 _ _ fact168 (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact170 : CompactSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.compactSpace
theorem fact171 : ¬(CompletelyNormalSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_completelyNormalSpace
theorem fact172 : Countable TopologyByExample.PosetTwoZeros := inferInstance
theorem fact173 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact172 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact174 : TopologyByExample.CountablyTightSpace TopologyByExample.PosetTwoZeros :=
  propLogic1 _ _ fact173 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact175 : CountablyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact170 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact176 : ¬(Finite TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_finite
theorem fact177 : FirstCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact167 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact178 : FrechetUrysohnSpace TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact177 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact179 : ¬(TopologyByExample.KCSpace TopologyByExample.PosetTwoZeros) :=
  propLogic9 _ _ fact168 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact180 : ¬(TopologyByExample.KCSquare TopologyByExample.PosetTwoZeros) :=
  propLogic9 _ _ fact179 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact181 : LocallyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact167 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact182 : NormalSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.normalSpace
theorem fact183 : ¬(PerfectlyNormalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic9 _ _ fact171 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact184 : TopologyByExample.ScatteredSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.scatteredSpace
theorem fact185 : SequentialSpace TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact178 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact186 : SeqCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic11 _ _ _ fact170 fact184 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact187 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.PosetTwoZeros) :=
  propLogic30 _ _ _ fact186 fact176 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact188 : ¬(T1Space TopologyByExample.PosetTwoZeros) :=
  propLogic55 _ _ _ _ fact172 fact182 fact183 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact189 : ¬(T2Space TopologyByExample.PosetTwoZeros) :=
  propLogic9 _ _ fact179 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact190 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.PosetTwoZeros) :=
  propLogic9 _ _ fact188 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact191 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℕ) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_noetherianSpace
theorem fact192 : TopologyByExample.CoherentSpace (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact191 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (CofiniteTopology ℕ)))
theorem fact193 : TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) :=
  propLogic24 _ _ _ fact119 fact192 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact194 : ¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) :=
  propLogic27 _ _ _ fact113 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact195 : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h344 : Countable ℕ := inferInstance
  let : Countable ℕ := h344
  (by
    let X := ℕ
    let h_countable := h344
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
theorem fact196 : TopologyByExample.HereditarilySeparableSpace (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact195 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (CofiniteTopology ℕ)))
theorem fact197 : TopologyByExample.CountablyTightSpace (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact196 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (CofiniteTopology ℕ)))
theorem fact198 : TopologyByExample.CountablyTightSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) :=
  propLogic24 _ _ _ fact123 fact197 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact199 : CompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact200 : CountablyCompactSpace (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact199 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (CofiniteTopology ℕ)))
theorem fact201 : CountablyCompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) :=
  propLogic24 _ _ _ fact124 fact200 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact202 : FirstCountableTopology (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact195 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact203 : FrechetUrysohnSpace (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact202 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (CofiniteTopology ℕ)))
theorem fact204 : FrechetUrysohnSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) :=
  propLogic24 _ _ _ fact121 fact203 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact205 : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℕ)) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_not_wellFilteredSpace
theorem fact206 : ¬(TopologyByExample.KCSpace (CofiniteTopology ℕ)) :=
  propLogic2 _ _ fact205 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact207 : ¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) :=
  propLogic25 _ _ _ fact206 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact208 : ¬(T2Space (CofiniteTopology ℕ)) :=
  have h366 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h366
  (by
    let X := ℕ
    let h_infinite := h366
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact209 : ¬(TopologyByExample.KCSquare (CofiniteTopology ℕ)) :=
  propLogic7 _ _ _ fact199 fact208 (fun _ _ ↦ «conditional_rule.compact-kc-square-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact210 : ¬(TopologyByExample.KCSquare ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) :=
  propLogic25 _ _ _ fact209 («conditional_rule.sum-kc-square» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact211 : PrespectralSpace (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact191 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (CofiniteTopology ℕ)))
theorem fact212 : LocallyCompactSpace (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact211 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact213 : LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) :=
  propLogic24 _ _ _ fact128 fact212 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact214 : SequentialSpace (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact203 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (CofiniteTopology ℕ)))
theorem fact215 : SequentialSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) :=
  propLogic24 _ _ _ fact122 fact214 («conditional_rule.sum-sequential» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact216 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact217 : T1Space ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) :=
  propLogic24 _ _ _ fact130 fact216 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact218 : ¬(T2Space ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) :=
  propLogic25 _ _ _ fact208 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact219 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (CofiniteTopology ℕ)) :=
  propLogic10 _ _ _ fact202 fact208 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact220 : ¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) :=
  propLogic25 _ _ _ fact219 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact221 : CompactSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.compactSpace
theorem fact222 : SigmaCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic0 _ _ fact221 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact223 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_hereditarilySeparableSpace
theorem fact224 : ¬(Countable TopologyByExample.FranklinCompact.Space) :=
  propLogic2 _ _ fact223 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact225 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic8 _ _ _ fact222 fact224 (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact226 : ¬(TopologyByExample.AnticompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic25 _ _ _ fact225 («conditional_rule.sum-anticompact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact227 : T2Space TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.t2Space
theorem fact228 : TopologyByExample.KCSpace TopologyByExample.FranklinCompact.Space :=
  propLogic1 _ _ fact227 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact229 : TopologyByExample.CoherentSpace TopologyByExample.FranklinCompact.Space :=
  propLogic1 _ _ fact228 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact230 : TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic24 _ _ _ fact119 fact229 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact231 : ¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic27 _ _ _ fact113 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact232 : SequentialSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.sequentialSpace
theorem fact233 : TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space :=
  propLogic1 _ _ fact232 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact234 : TopologyByExample.CountablyTightSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic24 _ _ _ fact123 fact233 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact235 : CountablyCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic0 _ _ fact221 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact236 : CountablyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic24 _ _ _ fact124 fact235 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact237 : ¬(FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_frechetUrysohnSpace
theorem fact238 : ¬(FirstCountableTopology TopologyByExample.FranklinCompact.Space) :=
  propLogic2 _ _ fact237 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact239 : ¬(FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic25 _ _ _ fact238 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact240 : ¬(FrechetUrysohnSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic25 _ _ _ fact237 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact241 : WeaklyLocallyCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic0 _ _ fact221 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact242 : RegularSpace TopologyByExample.FranklinCompact.Space :=
  propLogic22 _ _ _ fact227 fact241 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact243 : LocallyCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic22 _ _ _ fact242 fact241 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact244 : LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic24 _ _ _ fact128 fact243 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact245 : SequentialSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic24 _ _ _ fact122 fact232 («conditional_rule.sum-sequential» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact246 : TopologyByExample.ScatteredSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.scatteredSpace
theorem fact247 : SeqCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic11 _ _ _ fact221 fact246 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact248 : ¬(TopologyByExample.DyadicSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_dyadicSpace
theorem fact249 : ¬(Finite TopologyByExample.FranklinCompact.Space) :=
  propLogic6 _ _ _ fact227 fact248 (fun _ _ ↦ «conditional_rule.finite-t2-implies-dyadic» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact250 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic30 _ _ _ fact247 fact249 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact251 : ¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic25 _ _ _ fact250 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact252 : T1Space TopologyByExample.FranklinCompact.Space :=
  propLogic1 _ _ fact227 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact253 : T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic24 _ _ _ fact130 fact252 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
end TopologyByExample.Slices.WeakSeparation.Witnesses.Shared03
