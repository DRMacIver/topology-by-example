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
public import TopologyByExample.Spaces.CrossFan
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MisraPart01
public import TopologyByExample.Spaces.MisraPart02
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OddEven
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.TightNovak
public import TopologyByExample.Spaces.TightNovakSeparation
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
import TopologyByExample.Theorems.FixedPointProperty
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
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PointGames
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
public import TopologyByExample.Theorems.PseudoProperties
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
theorem fact0 : TopologyByExample.KCSquare TopologyByExample.CrossFan := TopologyByExample.CrossFan.instKCSquare
theorem fact1 : TopologyByExample.KCSpace TopologyByExample.CrossFan :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.CrossFan)))
theorem fact2 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CrossFan :=
  propLogic1 _ _ fact1 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.CrossFan)))
theorem fact3 : T1Space TopologyByExample.CrossFan :=
  propLogic0 _ _ fact2 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.CrossFan)))
theorem fact4 : FrechetUrysohnSpace TopologyByExample.CrossFan := TopologyByExample.CrossFan.instFrechetUrysohnSpace
theorem fact5 : ¬(T2Space TopologyByExample.CrossFan) := TopologyByExample.CrossFan.not_t2Space
theorem fact6 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CrossFan) :=
  propLogic2 _ _ fact5 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CrossFan)))
theorem fact7 : ¬(DiscreteTopology TopologyByExample.CrossFan) :=
  propLogic2 _ _ fact6 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.CrossFan)))
theorem fact8 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CrossFan) :=
  propLogic3 _ _ _ fact4 fact7 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.CrossFan)))
theorem fact9 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.CrossFan) :=
  propLogic4 _ _ _ fact3 fact8 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.CrossFan)))
theorem fact10 : TopologyByExample.CoherentSpace TopologyByExample.CrossFan :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.CrossFan)))
theorem fact11 : ¬(CountablyCompactSpace TopologyByExample.CrossFan) := TopologyByExample.CrossFan.not_countablyCompactSpace
theorem fact12 : ¬(CompactSpace TopologyByExample.CrossFan) :=
  propLogic2 _ _ fact11 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CrossFan)))
theorem fact13 : SequentialSpace TopologyByExample.CrossFan :=
  propLogic1 _ _ fact4 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CrossFan)))
theorem fact14 : TopologyByExample.CountablyTightSpace TopologyByExample.CrossFan :=
  propLogic0 _ _ fact13 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CrossFan)))
theorem fact15 : ¬(FirstCountableTopology TopologyByExample.CrossFan) :=
  propLogic4 _ _ _ fact2 fact5 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (TopologyByExample.CrossFan)))
theorem fact16 : TopologyByExample.WellFilteredSpace TopologyByExample.CrossFan :=
  propLogic1 _ _ fact1 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.CrossFan)))
theorem fact17 : ¬(LocallyCompactSpace TopologyByExample.CrossFan) :=
  propLogic5 _ _ _ _ _ fact3 fact16 fact10 fact5 (fun _ _ _ _ ↦ «conditional_rule.t1-well-filtered-coherent-locally-compact-implies-t2» (X := (TopologyByExample.CrossFan)))
theorem fact18 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact19 : LocallyConnectedSpace ℕ :=
  propLogic1 _ _ fact18 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact20 : ZeroDimensionalSpace ℕ :=
  propLogic1 _ _ fact18 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact21 : AlexandrovDiscrete ℕ :=
  propLogic6 _ _ _ fact19 fact20 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (ℕ)))
theorem fact22 : TopologyByExample.BSpace ℕ :=
  propLogic1 _ _ fact21 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (ℕ)))
theorem fact23 : TopologyByExample.CSpace ℕ :=
  propLogic1 _ _ fact22 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (ℕ)))
theorem fact24 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic1 _ _ fact18 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact25 : T2Space ℕ :=
  propLogic1 _ _ fact24 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact26 : TopologyByExample.KCSpace ℕ :=
  propLogic0 _ _ fact25 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ)))
theorem fact27 : TopologyByExample.CoherentSpace ℕ :=
  propLogic0 _ _ fact26 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℕ)))
theorem fact28 : ¬(Finite ℕ) :=
  have h50 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h50
  (by
    let X := ℕ
    let h_infinite := h50
    exact (Infinite.not_finite))
theorem fact29 : ¬(CompactSpace ℕ) :=
  propLogic7 _ _ _ fact18 fact28 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact30 : Countable ℕ :=
  have h53 : Countable ℕ := inferInstance
  let : Countable ℕ := h53
  (by
    let X := ℕ
    let h_countable := h53
    exact (inferInstance))
theorem fact31 : LindelofSpace ℕ :=
  propLogic1 _ _ fact30 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (ℕ)))
theorem fact32 : ¬(CountablyCompactSpace ℕ) :=
  propLogic8 _ _ _ fact31 fact29 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (ℕ)))
theorem fact33 : T1Space ℕ :=
  propLogic0 _ _ fact25 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact34 : TopologyByExample.DSpace ℕ :=
  propLogic0 _ _ fact33 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℕ)))
theorem fact35 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact36 : SecondCountableTopology ℕ :=
  propLogic1 _ _ fact35 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact37 : FirstCountableTopology ℕ :=
  propLogic0 _ _ fact36 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℕ)))
theorem fact38 : LocallyCompactSpace ℕ :=
  propLogic9 _ _ _ fact19 fact35 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (ℕ)))
theorem fact39 : TopologyByExample.ScottTopologySpace ℕ :=
  propLogic10 _ _ _ fact23 fact34 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (ℕ)))
theorem fact40 : AlexandrovDiscrete (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact41 : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  have h72 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h72
  have h73 : Nontrivial (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h72
    exact (TopologyByExample.nontrivial_of_uncountable X))
  let : Nontrivial (WithDiscreteTopology ℝ) := h73
  have h74 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h72
    let h_nontrivial := h73
    exact (inferInstance))
  let : Nonempty (WithDiscreteTopology ℝ) := h74
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h72
    let h_nontrivial := h73
    let h_nonempty := h74
    exact (inferInstance))
theorem fact42 : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact43 : SigmaCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact42 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact44 : ¬(Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  have h80 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h80
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h80
    exact (not_countable))
theorem fact45 : ¬(TopologyByExample.AnticompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic4 _ _ _ fact43 fact44 (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact46 : TopologyByExample.BSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact40 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact47 : PrespectralSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact46 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact48 : TopologyByExample.FixedPointProperty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.OpenExtension.fixedPointProperty))
theorem fact49 : PreconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact48 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact50 : FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact40 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact51 : FrechetUrysohnSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact50 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact52 : SequentialSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact51 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact53 : TopologyByExample.CountablyTightSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact52 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact54 : CountablyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact42 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact55 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic11 _ _ fact41 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact56 : ¬(Finite (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic12 _ _ fact44 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact57 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) := TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_not_noetherianSpace
theorem fact58 : ¬(IndiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic2 _ _ fact57 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact59 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic13 _ _ _ fact49 fact58 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact60 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic14 _ _ _ fact47 fact59 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact61 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact41 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact62 : ¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic15 _ _ _ _ _ fact42 fact61 fact50 fact44 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact63 : ¬(TopologyByExample.KCSquare (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic16 _ _ _ fact42 fact62 (fun _ _ ↦ «conditional_rule.compact-kc-square-implies-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact64 : LocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact40 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact65 : TopologyByExample.UltraconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact66 : SeqCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic17 _ _ _ fact42 fact65 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact67 : ¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic3 _ _ _ fact66 fact56 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact68 : ¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic13 _ _ _ fact40 fact55 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact69 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic12 _ _ fact68 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact70 : Finite Bool :=
  have h128 : Finite Bool := inferInstance
  let : Finite Bool := h128
  (by
    let X := Bool
    let h_finite := h128
    exact (inferInstance))
theorem fact71 : AlexandrovDiscrete Bool :=
  propLogic0 _ _ fact70 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Bool)))
theorem fact72 : CompactSpace Bool :=
  propLogic0 _ _ fact70 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact73 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact74 : TopologyByExample.CWComplexSpace Bool :=
  propLogic0 _ _ fact73 (fun _ ↦ «conditional_rule.discrete-implies-cw-complex» (X := (Bool)))
theorem fact75 : SequentialSpace Bool :=
  propLogic1 _ _ fact74 (fun _ ↦ «conditional_rule.cw-complex-implies-sequential» (X := (Bool)))
theorem fact76 : TopologyByExample.CountablyTightSpace Bool :=
  propLogic0 _ _ fact75 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (Bool)))
theorem fact77 : CountablyCompactSpace Bool :=
  propLogic1 _ _ fact72 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Bool)))
theorem fact78 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact79 : SecondCountableTopology Bool :=
  propLogic1 _ _ fact78 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact80 : FirstCountableTopology Bool :=
  propLogic0 _ _ fact79 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact81 : FrechetUrysohnSpace Bool :=
  propLogic1 _ _ fact80 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (Bool)))
theorem fact82 : LocallyCompactSpace Bool :=
  propLogic1 _ _ fact71 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Bool)))
theorem fact83 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact84 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h154 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h153 : T2Space TopologyByExample.OpenLongRay := propLogic1 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) fact83 h154
    exact h153
theorem fact85 : T1Space TopologyByExample.OpenLongRay :=
  propLogic0 _ _ fact84 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
theorem fact86 : FirstCountableTopology TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instFirstCountableTopology
theorem fact87 : FrechetUrysohnSpace TopologyByExample.OpenLongRay :=
  propLogic1 _ _ fact86 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.OpenLongRay)))
theorem fact88 : ¬(TopologyByExample.FullyT4Space TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_fullyT4Space
theorem fact89 : ¬(DiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact88 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.OpenLongRay)))
theorem fact90 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ _ fact87 fact89 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact91 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OpenLongRay :=
  propLogic18 _ _ _ fact85 fact90 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.OpenLongRay)) (h2 := h2))
theorem fact92 : TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact91 (fun _ ↦ «conditional_rule.one-point-compactification-has-nontrivial-convergent-sequence» (X := (TopologyByExample.OpenLongRay)))
theorem fact93 : ¬(TopologyByExample.AnticompactSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic19 _ _ fact92 (fun _ ↦ «conditional_rule.anticompact-implies-no-injective-convergent-sequence» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact94 : TopologyByExample.CoherentSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic20 _ _ _ _ _ _ _ _ _ _ fact84 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
theorem fact95 : CompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic21 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact96 : TopologyByExample.KCSpace TopologyByExample.OpenLongRay :=
  propLogic0 _ _ fact84 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.OpenLongRay)))
theorem fact97 : TopologyByExample.EmbedsInWGroup TopologyByExample.OpenLongRay := TopologyByExample.PointGames.openLongRay.2
theorem fact98 : CompletelyRegularSpace TopologyByExample.OpenLongRay :=
  propLogic0 _ _ fact97 (fun _ ↦ «conditional_rule.embeds-in-w-group-implies-completely-regular» (X := (TopologyByExample.OpenLongRay)))
theorem fact99 : RegularSpace TopologyByExample.OpenLongRay :=
  propLogic1 _ _ fact98 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.OpenLongRay)))
theorem fact100 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
theorem fact101 : LocallyCompactSpace TopologyByExample.OpenLongRay :=
  propLogic6 _ _ _ fact99 fact100 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact102 : TopologyByExample.CoreCompactSpace TopologyByExample.OpenLongRay :=
  propLogic0 _ _ fact101 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact103 : TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic22 _ _ _ _ fact96 fact102 («conditional_rule.one-point-compactification-core-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact104 : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OpenLongRay)) := TopologyByExample.CompactHausdorff.longCircle_not_countablyTight
theorem fact105 : CountablyCompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact95 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact106 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instCountablyParacompactSpace
theorem fact107 : ¬(ParacompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_paracompactSpace
theorem fact108 : ¬(LindelofSpace TopologyByExample.OpenLongRay) :=
  propLogic14 _ _ _ fact106 fact107 (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.OpenLongRay)))
theorem fact109 : ¬(FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic23 _ _ _ fact85 fact108 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OpenLongRay)))
theorem fact110 : ¬(SequentialSpace (OnePoint TopologyByExample.OpenLongRay)) := TopologyByExample.LongCircle.not_sequentialSpace
theorem fact111 : ¬(FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic2 _ _ fact110 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact112 : TopologyByExample.SoberSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic24 _ _ _ _ _ _ _ _ _ _ fact84 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
theorem fact113 : LocallyCompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic9 _ _ _ fact112 fact103 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact114 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.locallyArcConnectedSpace
theorem fact115 : LocallyPathConnectedSpace TopologyByExample.OpenLongRay :=
  propLogic1 _ _ fact114 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact116 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ _ fact115 fact89 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact117 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic25 _ _ fact116 («conditional_rule.one-point-compactification-totally-path-disconnected» (X := (TopologyByExample.OpenLongRay)))
theorem fact118 : ¬(TopologyByExample.SequentiallyDiscreteSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic2 _ _ fact117 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact119 : T1Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic26 _ _ fact85 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.OpenLongRay)))
theorem fact120 : TopologyByExample.UniqueSequentialLimitsSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic27 _ _ fact96 («conditional_rule.one-point-compactification-kc-implies-unique-sequential-limits» (X := (TopologyByExample.OpenLongRay)))
theorem fact121 : T2Space TopologyByExample.MisraE0 := inferInstance
theorem fact122 : TopologyByExample.KCSpace TopologyByExample.MisraE0 :=
  propLogic0 _ _ fact121 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.MisraE0)))
theorem fact123 : TopologyByExample.CoherentSpace TopologyByExample.MisraE0 :=
  propLogic0 _ _ fact122 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.MisraE0)))
theorem fact124 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.MisraE0) := TopologyByExample.MisraE0.not_countablyParacompactSpace
theorem fact125 : ¬(CountablyCompactSpace TopologyByExample.MisraE0) :=
  propLogic2 _ _ fact124 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.MisraE0)))
theorem fact126 : TopologyByExample.KCSquare TopologyByExample.MisraE0 :=
  propLogic0 _ _ fact121 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (TopologyByExample.MisraE0)))
theorem fact127 : TopologyByExample.PSpace TopologyByExample.MisraE0 := inferInstance
theorem fact128 : T1Space TopologyByExample.MisraE0 :=
  propLogic0 _ _ fact121 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MisraE0)))
theorem fact129 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.MisraE0 :=
  propLogic17 _ _ _ fact127 fact128 (fun _ _ ↦ «conditional_rule.p-space-sequentially-discrete» (X := (TopologyByExample.MisraE0)))
theorem fact130 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.MisraE0 :=
  propLogic1 _ _ fact122 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.MisraE0)))
theorem fact131 : TopologyByExample.HasDispersionPoint (WithTopology Bool ⊤) := TopologyByExample.DispersionExamples.indiscrete_pair_dispersion
theorem fact132 : TopologyByExample.BiconnectedSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact131 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (WithTopology Bool ⊤)))
theorem fact133 : IndiscreteTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact134 : ¬(Subsingleton (WithTopology Bool ⊤)) :=
  have h226 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h226
  (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h226
    exact (not_subsingleton X))
theorem fact135 : ¬(T0Space (WithTopology Bool ⊤)) :=
  propLogic13 _ _ _ fact133 fact134 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact136 : Finite (WithTopology Bool ⊤) :=
  propLogic28 _ _ _ fact132 fact135 (fun _ h2 ↦ «conditional_rule.biconnected-not-t0-implies-finite» (X := (WithTopology Bool ⊤)) (h2 := h2))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition137 : Nonempty ℕ := by
  have h230 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h230
  have h229 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h230
    exact (inferInstance))
  exact h229
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition138 : Nonempty (WithTopology Bool ⊤) := by
  have h233 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h233
  have h232 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h233
    exact (inferInstance))
  exact h232
theorem fact139 : TopologyByExample.CoherentSpace (ℕ × WithTopology Bool ⊤) :=
  have _h231 : Nonempty ℕ := condition137
  have _h234 : Nonempty (WithTopology Bool ⊤) := condition138
  propLogic29 _ _ _ _ _ fact27 fact136 («conditional_rule.product-coherent-transfers» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact140 : ¬(CompactSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h237 : Nonempty ℕ := condition137
  have _h238 : Nonempty (WithTopology Bool ⊤) := condition138
  propLogic30 _ _ _ fact29 («conditional_rule.product-compact» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact141 : Countable (ℕ × WithTopology Bool ⊤) := inferInstance
theorem fact142 : TopologyByExample.HereditarilySeparableSpace (ℕ × WithTopology Bool ⊤) :=
  propLogic1 _ _ fact141 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (ℕ × WithTopology Bool ⊤)))
theorem fact143 : TopologyByExample.CountablyTightSpace (ℕ × WithTopology Bool ⊤) :=
  propLogic0 _ _ fact142 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (ℕ × WithTopology Bool ⊤)))
theorem fact144 : ¬(CountablyCompactSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h245 : Nonempty (WithTopology Bool ⊤) := condition138
  propLogic31 _ _ fact32 («conditional_rule.product-countably-compact-first-factor» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact145 : SecondCountableTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact146 : FirstCountableTopology (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact145 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (WithTopology Bool ⊤)))
theorem fact147 : FirstCountableTopology (ℕ × WithTopology Bool ⊤) :=
  propLogic32 _ _ _ fact37 fact146 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact148 : FrechetUrysohnSpace (ℕ × WithTopology Bool ⊤) :=
  propLogic1 _ _ fact147 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (ℕ × WithTopology Bool ⊤)))
theorem fact149 : ¬(T1Space (WithTopology Bool ⊤)) :=
  propLogic12 _ _ fact135 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact150 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (WithTopology Bool ⊤)) :=
  propLogic12 _ _ fact149 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (WithTopology Bool ⊤)))
theorem fact151 : ¬(TopologyByExample.KCSpace (WithTopology Bool ⊤)) :=
  propLogic2 _ _ fact150 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (WithTopology Bool ⊤)))
theorem fact152 : ¬(TopologyByExample.KCSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h261 : Nonempty ℕ := condition137
  have _h262 : Nonempty (WithTopology Bool ⊤) := condition138
  propLogic33 _ _ _ fact151 («conditional_rule.product-kc-space-factors» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact153 : ¬(TopologyByExample.KCSquare (ℕ × WithTopology Bool ⊤)) :=
  propLogic12 _ _ fact152 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (ℕ × WithTopology Bool ⊤)))
theorem fact154 : TopologyByExample.PartitionTopologySpace (WithTopology Bool ⊤) :=
  propLogic1 _ _ fact133 (fun _ ↦ «conditional_rule.indiscrete-implies-partition-topology» (X := (WithTopology Bool ⊤)))
theorem fact155 : AlexandrovDiscrete (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact154 (fun _ ↦ «conditional_rule.partition-topology-implies-alexandrov» (X := (WithTopology Bool ⊤)))
theorem fact156 : LocallyCompactSpace (WithTopology Bool ⊤) :=
  propLogic1 _ _ fact155 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (WithTopology Bool ⊤)))
theorem fact157 : LocallyCompactSpace (ℕ × WithTopology Bool ⊤) :=
  propLogic32 _ _ _ fact38 fact156 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact158 : TopologyByExample.ScottTopologySpace (ℕ × WithTopology Bool ⊤) :=
  have _h275 : Nonempty ℕ := condition137
  have _h276 : Nonempty (WithTopology Bool ⊤) := condition138
  propLogic34 _ _ _ _ _ fact39 fact136 («conditional_rule.product-scott-transfers» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact159 : SequentialSpace (ℕ × WithTopology Bool ⊤) :=
  propLogic10 _ _ _ fact141 fact158 (fun _ _ ↦ «conditional_rule.countable-scott-implies-sequential» (X := (ℕ × WithTopology Bool ⊤)))
theorem fact160 : LocallyPathConnectedSpace (WithTopology Bool ⊤) :=
  propLogic1 _ _ fact133 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact161 : ¬(DiscreteTopology (WithTopology Bool ⊤)) :=
  propLogic35 _ _ _ fact133 fact134 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact162 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic3 _ _ _ fact160 fact161 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact163 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h288 : Nonempty ℕ := condition137
  have _h289 : Nonempty (WithTopology Bool ⊤) := condition138
  propLogic36 _ _ _ fact162 («conditional_rule.product-totally-path-disconnected» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact164 : ¬(TopologyByExample.SequentiallyDiscreteSpace (ℕ × WithTopology Bool ⊤)) :=
  propLogic2 _ _ fact163 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (ℕ × WithTopology Bool ⊤)))
theorem fact165 : ¬(T1Space (ℕ × WithTopology Bool ⊤)) :=
  have _h293 : Nonempty ℕ := condition137
  have _h294 : Nonempty (WithTopology Bool ⊤) := condition138
  propLogic36 _ _ _ fact149 («conditional_rule.product-t1» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact166 : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic1 _ _ fact133 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact167 : Countable (WithTopology Bool ⊤) := inferInstance
theorem fact168 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic7 _ _ _ fact167 fact134 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact169 : ¬(T2Space (WithTopology Bool ⊤)) :=
  propLogic3 _ _ _ fact166 fact168 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact170 : ¬(T2Space (ℕ × WithTopology Bool ⊤)) :=
  have _h303 : Nonempty ℕ := condition137
  have _h304 : Nonempty (WithTopology Bool ⊤) := condition138
  propLogic36 _ _ _ fact169 («conditional_rule.product-t2» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact171 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h307 : Nonempty ℕ := condition137
  have _h308 : Nonempty (WithTopology Bool ⊤) := condition138
  propLogic36 _ _ _ fact150 («conditional_rule.product-unique-sequential-limits» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact172 : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic37 _ _ _ fact42 fact72 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact173 : CompactSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.compactSpace
theorem fact174 : CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic38 _ _ _ fact172 fact173 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact175 : TopologyByExample.CountablyTightSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic37 _ _ _ fact53 fact76 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact176 : SequentialSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.sequentialSpace
theorem fact177 : TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space :=
  propLogic0 _ _ fact176 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact178 : TopologyByExample.CountablyTightSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic38 _ _ _ fact175 fact177 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact179 : CountablyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic37 _ _ _ fact54 fact77 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact180 : CountablyCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic1 _ _ fact173 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact181 : CountablyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic38 _ _ _ fact179 fact180 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact182 : ¬(FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_frechetUrysohnSpace
theorem fact183 : ¬(FirstCountableTopology TopologyByExample.FranklinCompact.Space) :=
  propLogic2 _ _ fact182 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact184 : ¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic39 _ _ _ fact183 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact185 : ¬(FrechetUrysohnSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic39 _ _ _ fact182 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact186 : SequentialSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic37 _ _ _ fact52 fact75 («conditional_rule.sum-sequential» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact187 : SequentialSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic38 _ _ _ fact186 fact176 («conditional_rule.sum-sequential» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact188 : ¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic30 _ _ _ fact68 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact189 : ¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic40 _ _ _ fact188 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact190 : TopologyByExample.AnticompactSpace TopologyByExample.TightNovak.Space := TopologyByExample.TightNovak.anticompactSpace
theorem fact191 : ¬(Cardinal.mk TopologyByExample.TightNovak.Space ≤ Cardinal.continuum) := TopologyByExample.TightNovak.not_cardinalityAtMostContinuum
theorem fact192 : TopologyByExample.CoherentSpace TopologyByExample.TightNovak.Space :=
  propLogic1 _ _ fact190 (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.TightNovak.Space)))
theorem fact193 : ¬(Finite TopologyByExample.TightNovak.Space) := TopologyByExample.TightNovak.not_finite
theorem fact194 : ¬(CompactSpace TopologyByExample.TightNovak.Space) :=
  propLogic16 _ _ _ fact190 fact193 (fun _ _ ↦ «conditional_rule.anticompact-compact-implies-finite» (X := (TopologyByExample.TightNovak.Space)))
theorem fact195 : TopologyByExample.CountablyTightSpace TopologyByExample.TightNovak.Space := TopologyByExample.TightNovak.countablyTightSpace
theorem fact196 : CountablyCompactSpace TopologyByExample.TightNovak.Space := TopologyByExample.TightNovak.countablyCompactSpace
theorem fact197 : T2Space TopologyByExample.TightNovak.Space := TopologyByExample.TightNovak.t2Space
theorem fact198 : ¬(RegularSpace TopologyByExample.TightNovak.Space) := TopologyByExample.TightNovak.not_regularSpace
theorem fact199 : ¬(FirstCountableTopology TopologyByExample.TightNovak.Space) :=
  propLogic41 _ _ _ _ fact197 fact196 fact198 (fun _ _ _ ↦ «conditional_rule.first-countable-t2-countably-compact-implies-regular» (X := (TopologyByExample.TightNovak.Space)))
theorem fact200 : TopologicalSpace.SeparableSpace TopologyByExample.TightNovak.Space := TopologyByExample.TightNovak.separableSpace
theorem fact201 : ¬(TopologyByExample.RadialSpace TopologyByExample.TightNovak.Space) :=
  propLogic42 _ _ _ _ fact197 fact200 fact191 (fun _ _ _ ↦ «conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.TightNovak.Space)))
theorem fact202 : ¬(FrechetUrysohnSpace TopologyByExample.TightNovak.Space) :=
  propLogic2 _ _ fact201 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.TightNovak.Space)))
theorem fact203 : TopologyByExample.KCSpace TopologyByExample.TightNovak.Space :=
  propLogic0 _ _ fact197 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.TightNovak.Space)))
theorem fact204 : TopologyByExample.KCSquare TopologyByExample.TightNovak.Space :=
  propLogic0 _ _ fact197 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (TopologyByExample.TightNovak.Space)))
theorem fact205 : ¬(WeaklyLocallyCompactSpace TopologyByExample.TightNovak.Space) :=
  propLogic43 _ _ _ fact197 fact198 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.TightNovak.Space)))
theorem fact206 : ¬(LocallyCompactSpace TopologyByExample.TightNovak.Space) :=
  propLogic2 _ _ fact205 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.TightNovak.Space)))
theorem fact207 : ¬(SeqCompactSpace TopologyByExample.TightNovak.Space) :=
  propLogic13 _ _ _ fact190 fact193 (fun _ _ ↦ «conditional_rule.anticompact-sequentially-compact-implies-finite» (X := (TopologyByExample.TightNovak.Space)))
theorem fact208 : ¬(SequentialSpace TopologyByExample.TightNovak.Space) :=
  propLogic14 _ _ _ fact196 fact207 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.TightNovak.Space)))
theorem fact209 : T1Space TopologyByExample.TightNovak.Space :=
  propLogic0 _ _ fact197 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.TightNovak.Space)))
theorem fact210 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.TightNovak.Space :=
  propLogic1 _ _ fact203 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.TightNovak.Space)))
theorem fact211 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact212 : ¬(Finite Circle) := TopologyByExample.Circle.not_finite
theorem fact213 : ¬(TopologyByExample.AnticompactSpace Circle) :=
  propLogic35 _ _ _ fact211 fact212 (fun _ _ ↦ «conditional_rule.anticompact-compact-implies-finite» (X := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition214 : Nonempty Circle := by
  have h369 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h369
theorem fact215 : ¬(TopologyByExample.AnticompactSpace (Circle × Circle)) :=
  have _h370 : Nonempty Circle := condition214
  have _h371 : Nonempty Circle := condition214
  propLogic44 _ _ fact213 («conditional_rule.product-anticompact» (X := (Circle)) (Y := (Circle)))
theorem fact216 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem fact217 : T2Space Circle :=
  propLogic1 _ _ fact216 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem fact218 : T2Space (Circle × Circle) :=
  propLogic45 _ _ fact217 fact217 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (Circle)))
theorem fact219 : TopologyByExample.KCSpace (Circle × Circle) :=
  propLogic0 _ _ fact218 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (Circle × Circle)))
theorem fact220 : TopologyByExample.CoherentSpace (Circle × Circle) :=
  propLogic0 _ _ fact219 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (Circle × Circle)))
theorem fact221 : CompactSpace (Circle × Circle) :=
  propLogic45 _ _ fact211 fact211 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (Circle)))
theorem fact222 : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
theorem fact223 : SequentialSpace Circle :=
  propLogic1 _ _ fact222 (fun _ ↦ «conditional_rule.cw-complex-implies-sequential» (X := (Circle)))
theorem fact224 : TopologyByExample.CountablyTightSpace Circle :=
  propLogic0 _ _ fact223 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (Circle)))
theorem fact225 : TopologyByExample.CountablyTightSpace (Circle × Circle) :=
  propLogic46 _ _ _ _ fact211 fact217 fact224 fact224 («conditional_rule.product-countable-tightness-compact-t2» (X := (Circle)) (Y := (Circle)))
theorem fact226 : CountablyCompactSpace Circle :=
  propLogic1 _ _ fact211 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Circle)))
theorem fact227 : CountablyCompactSpace (Circle × Circle) :=
  propLogic47 _ _ _ fact211 fact226 («conditional_rule.product-countably-compact-compact-factor» (X := (Circle)) (Y := (Circle)))
theorem fact228 : TopologyByExample.KCSquare (Circle × Circle) :=
  propLogic0 _ _ fact218 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (Circle × Circle)))
theorem fact229 : LocallyCompactSpace Circle :=
  propLogic32 _ _ _ fact222 fact211 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (Circle)))
theorem fact230 : LocallyCompactSpace (Circle × Circle) :=
  propLogic45 _ _ fact229 fact229 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Circle)) (Y := (Circle)))
theorem fact231 : TopologyByExample.EulerCharacteristicZeroSpace Circle := TopologyByExample.CWManifolds.circle_eulerCharacteristicZero
theorem fact232 : ¬(TopologyByExample.TotallyPathDisconnectedSpace Circle) :=
  have _h402 : Nonempty Circle := condition214
  propLogic48 _ _ fact231 (fun _ ↦ «conditional_rule.nonempty-totally-path-disconnected-implies-not-euler-characteristic-zero» (X := (Circle)))
theorem fact233 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Circle × Circle)) :=
  have _h404 : Nonempty Circle := condition214
  have _h405 : Nonempty Circle := condition214
  propLogic44 _ _ fact232 («conditional_rule.product-totally-path-disconnected» (X := (Circle)) (Y := (Circle)))
theorem fact234 : ¬(TopologyByExample.SequentiallyDiscreteSpace (Circle × Circle)) :=
  propLogic2 _ _ fact233 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (Circle × Circle)))
theorem fact235 : T1Space Circle :=
  propLogic0 _ _ fact217 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
theorem fact236 : T1Space (Circle × Circle) :=
  propLogic45 _ _ fact235 fact235 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (Circle)))
theorem fact237 : TopologyByExample.KCSpace Circle :=
  propLogic0 _ _ fact217 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (Circle)))
theorem fact238 : TopologyByExample.UniqueSequentialLimitsSpace Circle :=
  propLogic1 _ _ fact237 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (Circle)))
theorem fact239 : TopologyByExample.UniqueSequentialLimitsSpace (Circle × Circle) :=
  propLogic45 _ _ fact238 fact238 (fun _ _ ↦ «conditional_rule.product-unique-sequential-limits.forward» (X := (Circle)) (Y := (Circle)))
end TopologyByExample.Slices.WeakSeparation.Witnesses.Shared00
