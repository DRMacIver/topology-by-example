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
public import TopologyByExample.Spaces.CoCompact
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.DiscreteNat
import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DoubleUltrafilter
public import TopologyByExample.Spaces.EitherOr
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OddEven
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.PuncturedFedorchuk
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
import TopologyByExample.Spaces.ThomasPlank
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
theorem fact0 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CoWeakPPointDeletion := TopologyByExample.CoWeakPPointDeletion.sequentiallyDiscreteSpace
theorem fact1 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CoWeakPPointDeletion :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.CoWeakPPointDeletion)))
theorem fact2 : T1Space TopologyByExample.CoWeakPPointDeletion :=
  propLogic2 _ _ fact1 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.CoWeakPPointDeletion)))
theorem fact3 : ¬(TopologyByExample.KCSpace TopologyByExample.CoWeakPPointDeletion) := TopologyByExample.CoWeakPPointDeletion.not_kcSpace
theorem fact4 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.CoWeakPPointDeletion) :=
  propLogic11 _ _ _ fact2 fact3 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-space» (X := (TopologyByExample.CoWeakPPointDeletion)))
theorem fact5 : TopologyByExample.CoherentSpace TopologyByExample.CoWeakPPointDeletion := TopologyByExample.CoWeakPPointDeletion.coherentSpace
theorem fact6 : CompactSpace TopologyByExample.CoWeakPPointDeletion := TopologyByExample.CoWeakPPointDeletion.compactSpace
theorem fact7 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CoWeakPPointDeletion) := TopologyByExample.CoWeakPPointDeletion.not_countablyTightSpace
theorem fact8 : CountablyCompactSpace TopologyByExample.CoWeakPPointDeletion :=
  propLogic1 _ _ fact6 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CoWeakPPointDeletion)))
theorem fact9 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CoWeakPPointDeletion :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-unique-sequential-limits» (X := (TopologyByExample.CoWeakPPointDeletion)))
theorem fact10 : ¬(T2Space TopologyByExample.CoWeakPPointDeletion) :=
  propLogic9 _ _ fact3 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.CoWeakPPointDeletion)))
theorem fact11 : ¬(FirstCountableTopology TopologyByExample.CoWeakPPointDeletion) :=
  propLogic11 _ _ _ fact9 fact10 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (TopologyByExample.CoWeakPPointDeletion)))
theorem fact12 : ¬(SequentialSpace TopologyByExample.CoWeakPPointDeletion) :=
  propLogic9 _ _ fact7 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CoWeakPPointDeletion)))
theorem fact13 : ¬(FrechetUrysohnSpace TopologyByExample.CoWeakPPointDeletion) :=
  propLogic5 _ _ fact12 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CoWeakPPointDeletion)))
theorem fact14 : ¬(TopologyByExample.KCSquare TopologyByExample.CoWeakPPointDeletion) :=
  propLogic9 _ _ fact3 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.CoWeakPPointDeletion)))
theorem fact15 : LocallyCompactSpace TopologyByExample.CoWeakPPointDeletion := TopologyByExample.CoWeakPPointDeletion.locallyCompactSpace
theorem fact16 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact17 : LocallyConnectedSpace ℕ :=
  propLogic1 _ _ fact16 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact18 : ZeroDimensionalSpace ℕ :=
  propLogic1 _ _ fact16 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact19 : AlexandrovDiscrete ℕ :=
  propLogic13 _ _ _ fact17 fact18 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (ℕ)))
theorem fact20 : TopologyByExample.BSpace ℕ :=
  propLogic1 _ _ fact19 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (ℕ)))
theorem fact21 : TopologyByExample.CSpace ℕ :=
  propLogic1 _ _ fact20 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (ℕ)))
theorem fact22 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic1 _ _ fact16 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact23 : T2Space ℕ :=
  propLogic1 _ _ fact22 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact24 : TopologyByExample.KCSpace ℕ :=
  propLogic2 _ _ fact23 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ)))
theorem fact25 : TopologyByExample.CoherentSpace ℕ :=
  propLogic2 _ _ fact24 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℕ)))
theorem fact26 : ¬(Finite ℕ) :=
  have h42 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h42
  (by
    let X := ℕ
    let h_infinite := h42
    exact (Infinite.not_finite))
theorem fact27 : ¬(CompactSpace ℕ) :=
  propLogic55 _ _ _ fact16 fact26 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact28 : Countable ℕ :=
  have h45 : Countable ℕ := inferInstance
  let : Countable ℕ := h45
  (by
    let X := ℕ
    let h_countable := h45
    exact (inferInstance))
theorem fact29 : LindelofSpace ℕ :=
  propLogic1 _ _ fact28 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (ℕ)))
theorem fact30 : ¬(CountablyCompactSpace ℕ) :=
  propLogic29 _ _ _ fact29 fact27 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (ℕ)))
theorem fact31 : T1Space ℕ :=
  propLogic2 _ _ fact23 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact32 : TopologyByExample.DSpace ℕ :=
  propLogic2 _ _ fact31 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℕ)))
theorem fact33 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact34 : SecondCountableTopology ℕ :=
  propLogic1 _ _ fact33 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact35 : FirstCountableTopology ℕ :=
  propLogic2 _ _ fact34 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℕ)))
theorem fact36 : LocallyCompactSpace ℕ :=
  propLogic51 _ _ _ fact17 fact33 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (ℕ)))
theorem fact37 : TopologyByExample.ScottTopologySpace ℕ :=
  propLogic22 _ _ _ fact21 fact32 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (ℕ)))
theorem fact38 : ¬(TopologyByExample.CoherentSpace TopologyByExample.DoubleUltrafilter.Space) := TopologyByExample.DoubleUltrafilter.not_coherentSpace
theorem fact39 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.DoubleUltrafilter.Space) :=
  propLogic5 _ _ fact38 (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.DoubleUltrafilter.Space)))
theorem fact40 : TopologyByExample.ContainsBetaNat TopologyByExample.DoubleUltrafilter.Space := TopologyByExample.DoubleUltrafilter.containsBetaNat
theorem fact41 : ¬(Cardinal.mk TopologyByExample.DoubleUltrafilter.Space ≤ Cardinal.continuum) :=
  propLogic63 _ _ fact40 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.DoubleUltrafilter.Space)))
theorem fact42 : CompactSpace TopologyByExample.DoubleUltrafilter.Space := TopologyByExample.DoubleUltrafilter.compactSpace
theorem fact43 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.DoubleUltrafilter.Space) :=
  propLogic34 _ _ fact40 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.DoubleUltrafilter.Space)))
theorem fact44 : CountablyCompactSpace TopologyByExample.DoubleUltrafilter.Space :=
  propLogic1 _ _ fact42 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.DoubleUltrafilter.Space)))
theorem fact45 : T1Space TopologyByExample.DoubleUltrafilter.Space := TopologyByExample.DoubleUltrafilter.t1Space
theorem fact46 : ¬(FirstCountableTopology TopologyByExample.DoubleUltrafilter.Space) :=
  propLogic35 _ _ _ _ fact42 fact45 fact41 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (TopologyByExample.DoubleUltrafilter.Space)))
theorem fact47 : ¬(SequentialSpace TopologyByExample.DoubleUltrafilter.Space) :=
  propLogic9 _ _ fact43 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.DoubleUltrafilter.Space)))
theorem fact48 : ¬(FrechetUrysohnSpace TopologyByExample.DoubleUltrafilter.Space) :=
  propLogic5 _ _ fact47 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.DoubleUltrafilter.Space)))
theorem fact49 : ¬(TopologyByExample.KCSpace TopologyByExample.DoubleUltrafilter.Space) :=
  propLogic9 _ _ fact38 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.DoubleUltrafilter.Space)))
theorem fact50 : ¬(TopologyByExample.KCSquare TopologyByExample.DoubleUltrafilter.Space) :=
  propLogic9 _ _ fact49 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.DoubleUltrafilter.Space)))
theorem fact51 : LocallyCompactSpace TopologyByExample.DoubleUltrafilter.Space := TopologyByExample.DoubleUltrafilter.locallyCompactSpace
theorem fact52 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DoubleUltrafilter.Space := TopologyByExample.DoubleUltrafilter.sequentiallyDiscreteSpace
theorem fact53 : ¬(T2Space TopologyByExample.DoubleUltrafilter.Space) :=
  propLogic9 _ _ fact49 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.DoubleUltrafilter.Space)))
theorem fact54 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.DoubleUltrafilter.Space :=
  propLogic1 _ _ fact52 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-unique-sequential-limits» (X := (TopologyByExample.DoubleUltrafilter.Space)))
theorem fact55 : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact56 : SigmaCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact55 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact57 : ¬(Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  have h90 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h90
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h90
    exact (not_countable))
theorem fact58 : ¬(TopologyByExample.AnticompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic11 _ _ _ fact56 fact57 (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact59 : ¬(TopologyByExample.AnticompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic40 _ _ _ fact58 («conditional_rule.sum-anticompact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact60 : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := TopologyByExample.DomainTheorySeedValues.eitherOr_coherentSpace
theorem fact61 : Finite Bool :=
  have h96 : Finite Bool := inferInstance
  let : Finite Bool := h96
  (by
    let X := Bool
    let h_finite := h96
    exact (inferInstance))
theorem fact62 : CompactSpace Bool :=
  propLogic2 _ _ fact61 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact63 : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic36 _ _ _ fact55 fact62 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact64 : AlexandrovDiscrete (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact65 : FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact64 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact66 : FrechetUrysohnSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact65 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact67 : SequentialSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact66 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact68 : TopologyByExample.CountablyTightSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact67 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact69 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact70 : TopologyByExample.CWComplexSpace Bool :=
  propLogic2 _ _ fact69 (fun _ ↦ «conditional_rule.discrete-implies-cw-complex» (X := (Bool)))
theorem fact71 : SequentialSpace Bool :=
  propLogic1 _ _ fact70 (fun _ ↦ «conditional_rule.cw-complex-implies-sequential» (X := (Bool)))
theorem fact72 : TopologyByExample.CountablyTightSpace Bool :=
  propLogic2 _ _ fact71 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (Bool)))
theorem fact73 : TopologyByExample.CountablyTightSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic36 _ _ _ fact68 fact72 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact74 : CountablyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact55 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact75 : CountablyCompactSpace Bool :=
  propLogic1 _ _ fact62 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Bool)))
theorem fact76 : CountablyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic36 _ _ _ fact74 fact75 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact77 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact78 : SecondCountableTopology Bool :=
  propLogic1 _ _ fact77 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact79 : FirstCountableTopology Bool :=
  propLogic2 _ _ fact78 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact80 : FrechetUrysohnSpace Bool :=
  propLogic1 _ _ fact79 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (Bool)))
theorem fact81 : FrechetUrysohnSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic36 _ _ _ fact66 fact80 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact82 : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  have h137 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h137
  have h138 : Nontrivial (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h137
    exact (TopologyByExample.nontrivial_of_uncountable X))
  let : Nontrivial (WithDiscreteTopology ℝ) := h138
  have h139 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h137
    let h_nontrivial := h138
    exact (inferInstance))
  let : Nonempty (WithDiscreteTopology ℝ) := h139
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h137
    let h_nontrivial := h138
    let h_nonempty := h139
    exact (inferInstance))
theorem fact83 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic34 _ _ fact82 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact84 : ¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic39 _ _ _ fact64 fact83 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact85 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic9 _ _ fact84 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact86 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic5 _ _ fact85 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact87 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic40 _ _ _ fact86 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact88 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact82 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact89 : ¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic45 _ _ _ _ _ fact55 fact88 fact65 fact57 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact90 : ¬(TopologyByExample.KCSquare (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic17 _ _ _ fact55 fact89 (fun _ _ ↦ «conditional_rule.compact-kc-square-implies-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact91 : ¬(TopologyByExample.KCSquare (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic40 _ _ _ fact90 («conditional_rule.sum-kc-square» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact92 : LocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact64 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact93 : AlexandrovDiscrete Bool :=
  propLogic2 _ _ fact61 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Bool)))
theorem fact94 : LocallyCompactSpace Bool :=
  propLogic1 _ _ fact93 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Bool)))
theorem fact95 : LocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic36 _ _ _ fact92 fact94 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact96 : SequentialSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic36 _ _ _ fact67 fact71 («conditional_rule.sum-sequential» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact97 : TopologyByExample.UltraconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact98 : SeqCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic6 _ _ _ fact55 fact97 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact99 : ¬(Finite (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic9 _ _ fact57 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact100 : ¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic10 _ _ _ fact98 fact99 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact101 : ¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic40 _ _ _ fact100 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact102 : ¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic40 _ _ _ fact84 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact103 : ¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic40 _ _ _ fact89 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact104 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic40 _ _ _ fact85 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact105 : CompactSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.compactSpace
theorem fact106 : SigmaCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic1 _ _ fact105 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact107 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_hereditarilySeparableSpace
theorem fact108 : ¬(Countable TopologyByExample.FranklinCompact.Space) :=
  propLogic5 _ _ fact107 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact109 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic11 _ _ _ fact106 fact108 (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact110 : T2Space TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.t2Space
theorem fact111 : TopologyByExample.KCSpace TopologyByExample.FranklinCompact.Space :=
  propLogic2 _ _ fact110 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact112 : TopologyByExample.CoherentSpace TopologyByExample.FranklinCompact.Space :=
  propLogic2 _ _ fact111 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact113 : SequentialSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.sequentialSpace
theorem fact114 : TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space :=
  propLogic2 _ _ fact113 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact115 : CountablyCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic1 _ _ fact105 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact116 : ¬(TopologyByExample.DyadicSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_dyadicSpace
theorem fact117 : ¬(Finite TopologyByExample.FranklinCompact.Space) :=
  propLogic44 _ _ _ fact110 fact116 (fun _ _ ↦ «conditional_rule.finite-t2-implies-dyadic» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact118 : ¬(FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_frechetUrysohnSpace
theorem fact119 : ¬(FirstCountableTopology TopologyByExample.FranklinCompact.Space) :=
  propLogic5 _ _ fact118 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact120 : TopologyByExample.KCSquare TopologyByExample.FranklinCompact.Space :=
  propLogic2 _ _ fact110 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact121 : WeaklyLocallyCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic1 _ _ fact105 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact122 : RegularSpace TopologyByExample.FranklinCompact.Space :=
  propLogic13 _ _ _ fact110 fact121 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact123 : LocallyCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic13 _ _ _ fact122 fact121 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact124 : TopologyByExample.ScatteredSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.scatteredSpace
theorem fact125 : SeqCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic22 _ _ _ fact105 fact124 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact126 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic10 _ _ _ fact125 fact117 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact127 : T1Space TopologyByExample.FranklinCompact.Space :=
  propLogic2 _ _ fact110 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact128 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.FranklinCompact.Space :=
  propLogic1 _ _ fact111 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact129 : TopologyByExample.HasDispersionPoint (WithTopology Bool ⊤) := TopologyByExample.DispersionExamples.indiscrete_pair_dispersion
theorem fact130 : TopologyByExample.BiconnectedSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact129 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (WithTopology Bool ⊤)))
theorem fact131 : IndiscreteTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact132 : ¬(Subsingleton (WithTopology Bool ⊤)) :=
  have h219 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h219
  (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h219
    exact (not_subsingleton X))
theorem fact133 : ¬(T0Space (WithTopology Bool ⊤)) :=
  propLogic39 _ _ _ fact131 fact132 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact134 : Finite (WithTopology Bool ⊤) :=
  propLogic56 _ _ _ fact130 fact133 (fun _ h2 ↦ «conditional_rule.biconnected-not-t0-implies-finite» (X := (WithTopology Bool ⊤)) (h2 := h2))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition135 : Nonempty ℕ := by
  have h223 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h223
  have h222 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h223
    exact (inferInstance))
  exact h222
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition136 : Nonempty (WithTopology Bool ⊤) := by
  have h226 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h226
  have h225 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h226
    exact (inferInstance))
  exact h225
theorem fact137 : TopologyByExample.CoherentSpace (ℕ × WithTopology Bool ⊤) :=
  have _h224 : Nonempty ℕ := condition135
  have _h227 : Nonempty (WithTopology Bool ⊤) := condition136
  propLogic64 _ _ _ _ _ fact25 fact134 («conditional_rule.product-coherent-transfers» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact138 : ¬(CompactSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h230 : Nonempty ℕ := condition135
  have _h231 : Nonempty (WithTopology Bool ⊤) := condition136
  propLogic40 _ _ _ fact27 («conditional_rule.product-compact» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact139 : Countable (ℕ × WithTopology Bool ⊤) := inferInstance
theorem fact140 : TopologyByExample.HereditarilySeparableSpace (ℕ × WithTopology Bool ⊤) :=
  propLogic1 _ _ fact139 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (ℕ × WithTopology Bool ⊤)))
theorem fact141 : TopologyByExample.CountablyTightSpace (ℕ × WithTopology Bool ⊤) :=
  propLogic2 _ _ fact140 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (ℕ × WithTopology Bool ⊤)))
theorem fact142 : ¬(CountablyCompactSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h238 : Nonempty (WithTopology Bool ⊤) := condition136
  propLogic30 _ _ fact30 («conditional_rule.product-countably-compact-first-factor» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact143 : SecondCountableTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact144 : FirstCountableTopology (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact143 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (WithTopology Bool ⊤)))
theorem fact145 : FirstCountableTopology (ℕ × WithTopology Bool ⊤) :=
  propLogic3 _ _ _ fact35 fact144 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact146 : FrechetUrysohnSpace (ℕ × WithTopology Bool ⊤) :=
  propLogic1 _ _ fact145 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (ℕ × WithTopology Bool ⊤)))
theorem fact147 : ¬(T1Space (WithTopology Bool ⊤)) :=
  propLogic9 _ _ fact133 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact148 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (WithTopology Bool ⊤)) :=
  propLogic9 _ _ fact147 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (WithTopology Bool ⊤)))
theorem fact149 : ¬(TopologyByExample.KCSpace (WithTopology Bool ⊤)) :=
  propLogic5 _ _ fact148 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (WithTopology Bool ⊤)))
theorem fact150 : ¬(TopologyByExample.KCSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h254 : Nonempty ℕ := condition135
  have _h255 : Nonempty (WithTopology Bool ⊤) := condition136
  propLogic65 _ _ _ fact149 («conditional_rule.product-kc-space-factors» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact151 : ¬(TopologyByExample.KCSquare (ℕ × WithTopology Bool ⊤)) :=
  propLogic9 _ _ fact150 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (ℕ × WithTopology Bool ⊤)))
theorem fact152 : TopologicalSpace.NoetherianSpace (WithTopology Bool ⊤) :=
  propLogic1 _ _ fact131 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (WithTopology Bool ⊤)))
theorem fact153 : PrespectralSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact152 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (WithTopology Bool ⊤)))
theorem fact154 : LocallyCompactSpace (WithTopology Bool ⊤) :=
  propLogic1 _ _ fact153 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (WithTopology Bool ⊤)))
theorem fact155 : LocallyCompactSpace (ℕ × WithTopology Bool ⊤) :=
  propLogic3 _ _ _ fact36 fact154 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact156 : TopologyByExample.ScottTopologySpace (ℕ × WithTopology Bool ⊤) :=
  have _h268 : Nonempty ℕ := condition135
  have _h269 : Nonempty (WithTopology Bool ⊤) := condition136
  propLogic66 _ _ _ _ _ fact37 fact134 («conditional_rule.product-scott-transfers» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact157 : SequentialSpace (ℕ × WithTopology Bool ⊤) :=
  propLogic22 _ _ _ fact139 fact156 (fun _ _ ↦ «conditional_rule.countable-scott-implies-sequential» (X := (ℕ × WithTopology Bool ⊤)))
theorem fact158 : LocallyPathConnectedSpace (WithTopology Bool ⊤) :=
  propLogic1 _ _ fact131 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact159 : ¬(DiscreteTopology (WithTopology Bool ⊤)) :=
  propLogic0 _ _ _ fact131 fact132 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact160 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic10 _ _ _ fact158 fact159 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact161 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h281 : Nonempty ℕ := condition135
  have _h282 : Nonempty (WithTopology Bool ⊤) := condition136
  propLogic67 _ _ _ fact160 («conditional_rule.product-totally-path-disconnected» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact162 : ¬(TopologyByExample.SequentiallyDiscreteSpace (ℕ × WithTopology Bool ⊤)) :=
  propLogic5 _ _ fact161 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (ℕ × WithTopology Bool ⊤)))
theorem fact163 : ¬(T1Space (ℕ × WithTopology Bool ⊤)) :=
  have _h286 : Nonempty ℕ := condition135
  have _h287 : Nonempty (WithTopology Bool ⊤) := condition136
  propLogic67 _ _ _ fact147 («conditional_rule.product-t1» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact164 : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic1 _ _ fact131 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact165 : Countable (WithTopology Bool ⊤) := inferInstance
theorem fact166 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic55 _ _ _ fact165 fact132 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact167 : ¬(T2Space (WithTopology Bool ⊤)) :=
  propLogic10 _ _ _ fact164 fact166 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact168 : ¬(T2Space (ℕ × WithTopology Bool ⊤)) :=
  have _h296 : Nonempty ℕ := condition135
  have _h297 : Nonempty (WithTopology Bool ⊤) := condition136
  propLogic67 _ _ _ fact167 («conditional_rule.product-t2» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact169 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h300 : Nonempty ℕ := condition135
  have _h301 : Nonempty (WithTopology Bool ⊤) := condition136
  propLogic67 _ _ _ fact148 («conditional_rule.product-unique-sequential-limits» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact170 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact171 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h307 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h306 : T2Space TopologyByExample.OpenLongRay := propLogic1 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) fact170 h307
    exact h306
theorem fact172 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
theorem fact173 : RegularSpace TopologyByExample.OpenLongRay :=
  propLogic13 _ _ _ fact171 fact172 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OpenLongRay)))
theorem fact174 : LocallyCompactSpace TopologyByExample.OpenLongRay :=
  propLogic13 _ _ _ fact173 fact172 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact175 : TopologyByExample.CoreCompactSpace TopologyByExample.OpenLongRay :=
  propLogic2 _ _ fact174 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact176 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instCountablyParacompactSpace
theorem fact177 : ¬(TopologyByExample.FullyT4Space TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_fullyT4Space
theorem fact178 : ¬(DiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic5 _ _ fact177 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.OpenLongRay)))
theorem fact179 : FirstCountableTopology TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instFirstCountableTopology
theorem fact180 : FrechetUrysohnSpace TopologyByExample.OpenLongRay :=
  propLogic1 _ _ fact179 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.OpenLongRay)))
theorem fact181 : T1Space TopologyByExample.OpenLongRay :=
  propLogic2 _ _ fact171 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
theorem fact182 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OpenLongRay) :=
  propLogic10 _ _ _ fact180 fact178 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact183 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OpenLongRay :=
  propLogic12 _ _ _ fact181 fact182 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.OpenLongRay)) (h2 := h2))
theorem fact184 : TopologyByExample.KCSpace TopologyByExample.OpenLongRay :=
  propLogic2 _ _ fact171 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.OpenLongRay)))
theorem fact185 : ¬(ParacompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_paracompactSpace
theorem fact186 : ¬(LindelofSpace TopologyByExample.OpenLongRay) :=
  propLogic25 _ _ _ fact176 fact185 (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.OpenLongRay)))
theorem fact187 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.locallyArcConnectedSpace
theorem fact188 : LocallyPathConnectedSpace TopologyByExample.OpenLongRay :=
  propLogic1 _ _ fact187 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact189 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OpenLongRay) :=
  propLogic10 _ _ _ fact188 fact178 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact190 : AlexandrovDiscrete TopologyByExample.PosetTwoZeros := inferInstance
theorem fact191 : ¬(TopologyByExample.CoherentSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_coherentSpace
theorem fact192 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.PosetTwoZeros) :=
  propLogic5 _ _ fact191 (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact193 : CompactSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.compactSpace
theorem fact194 : ¬(CompletelyNormalSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_completelyNormalSpace
theorem fact195 : Countable TopologyByExample.PosetTwoZeros := inferInstance
theorem fact196 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.PosetTwoZeros :=
  propLogic1 _ _ fact195 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact197 : TopologyByExample.CountablyTightSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact196 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact198 : CountablyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic1 _ _ fact193 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact199 : ¬(Finite TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_finite
theorem fact200 : FirstCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic1 _ _ fact190 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact201 : FrechetUrysohnSpace TopologyByExample.PosetTwoZeros :=
  propLogic1 _ _ fact200 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact202 : ¬(TopologyByExample.KCSpace TopologyByExample.PosetTwoZeros) :=
  propLogic9 _ _ fact191 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact203 : ¬(TopologyByExample.KCSquare TopologyByExample.PosetTwoZeros) :=
  propLogic9 _ _ fact202 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact204 : LocallyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic1 _ _ fact190 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact205 : NormalSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.normalSpace
theorem fact206 : ¬(PerfectlyNormalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic9 _ _ fact194 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact207 : TopologyByExample.ScatteredSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.scatteredSpace
theorem fact208 : SequentialSpace TopologyByExample.PosetTwoZeros :=
  propLogic1 _ _ fact201 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact209 : SeqCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic22 _ _ _ fact193 fact207 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact210 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.PosetTwoZeros) :=
  propLogic10 _ _ _ fact209 fact199 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact211 : ¬(T1Space TopologyByExample.PosetTwoZeros) :=
  propLogic62 _ _ _ _ fact195 fact205 fact206 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact212 : ¬(T2Space TopologyByExample.PosetTwoZeros) :=
  propLogic9 _ _ fact202 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact213 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.PosetTwoZeros) :=
  propLogic9 _ _ fact211 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact214 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact215 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h365 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h364 : T2Space TopologyByExample.LongRay := propLogic1 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact214 h365
    exact h364
theorem fact216 : TopologyByExample.KCSpace TopologyByExample.LongRay :=
  propLogic2 _ _ fact215 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.LongRay)))
theorem fact217 : TopologyByExample.CoherentSpace TopologyByExample.LongRay :=
  propLogic2 _ _ fact216 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.LongRay)))
theorem fact218 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℕ) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_noetherianSpace
theorem fact219 : TopologyByExample.CoherentSpace (CofiniteTopology ℕ) :=
  propLogic2 _ _ fact218 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (CofiniteTopology ℕ)))
theorem fact220 : TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) :=
  propLogic37 _ _ _ fact217 fact219 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact221 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
theorem fact222 : ¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) :=
  propLogic41 _ _ _ fact221 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact223 : FirstCountableTopology TopologyByExample.LongRay := TopologyByExample.LongRay.instFirstCountableTopology
theorem fact224 : FrechetUrysohnSpace TopologyByExample.LongRay :=
  propLogic1 _ _ fact223 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.LongRay)))
theorem fact225 : SequentialSpace TopologyByExample.LongRay :=
  propLogic1 _ _ fact224 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.LongRay)))
theorem fact226 : TopologyByExample.CountablyTightSpace TopologyByExample.LongRay :=
  propLogic2 _ _ fact225 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.LongRay)))
theorem fact227 : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h383 : Countable ℕ := inferInstance
  let : Countable ℕ := h383
  (by
    let X := ℕ
    let h_countable := h383
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
theorem fact228 : TopologyByExample.HereditarilySeparableSpace (CofiniteTopology ℕ) :=
  propLogic2 _ _ fact227 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (CofiniteTopology ℕ)))
theorem fact229 : TopologyByExample.CountablyTightSpace (CofiniteTopology ℕ) :=
  propLogic2 _ _ fact228 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (CofiniteTopology ℕ)))
theorem fact230 : TopologyByExample.CountablyTightSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) :=
  propLogic37 _ _ _ fact226 fact229 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact231 : SeqCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instSeqCompactSpace
theorem fact232 : CountablyCompactSpace TopologyByExample.LongRay :=
  propLogic2 _ _ fact231 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongRay)))
theorem fact233 : CompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact234 : CountablyCompactSpace (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact233 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (CofiniteTopology ℕ)))
theorem fact235 : CountablyCompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) :=
  propLogic37 _ _ _ fact232 fact234 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact236 : FirstCountableTopology (CofiniteTopology ℕ) :=
  propLogic2 _ _ fact227 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact237 : FrechetUrysohnSpace (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact236 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (CofiniteTopology ℕ)))
theorem fact238 : FrechetUrysohnSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) :=
  propLogic37 _ _ _ fact224 fact237 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact239 : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℕ)) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_not_wellFilteredSpace
theorem fact240 : ¬(TopologyByExample.KCSpace (CofiniteTopology ℕ)) :=
  propLogic5 _ _ fact239 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact241 : ¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) :=
  propLogic38 _ _ _ fact240 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact242 : ¬(T2Space (CofiniteTopology ℕ)) :=
  have h407 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h407
  (by
    let X := ℕ
    let h_infinite := h407
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact243 : ¬(TopologyByExample.KCSquare (CofiniteTopology ℕ)) :=
  propLogic17 _ _ _ fact233 fact242 (fun _ _ ↦ «conditional_rule.compact-kc-square-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact244 : ¬(TopologyByExample.KCSquare ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) :=
  propLogic38 _ _ _ fact243 («conditional_rule.sum-kc-square» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact245 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
theorem fact246 : RegularSpace TopologyByExample.LongRay :=
  propLogic13 _ _ _ fact215 fact245 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LongRay)))
theorem fact247 : LocallyCompactSpace TopologyByExample.LongRay :=
  propLogic13 _ _ _ fact246 fact245 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.LongRay)))
theorem fact248 : PrespectralSpace (CofiniteTopology ℕ) :=
  propLogic2 _ _ fact218 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (CofiniteTopology ℕ)))
theorem fact249 : LocallyCompactSpace (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact248 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact250 : LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) :=
  propLogic37 _ _ _ fact247 fact249 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact251 : SequentialSpace (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact237 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (CofiniteTopology ℕ)))
theorem fact252 : SequentialSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) :=
  propLogic37 _ _ _ fact225 fact251 («conditional_rule.sum-sequential» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact253 : T1Space TopologyByExample.LongRay :=
  propLogic2 _ _ fact215 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
theorem fact254 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact255 : T1Space ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) :=
  propLogic37 _ _ _ fact253 fact254 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact256 : ¬(T2Space ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) :=
  propLogic38 _ _ _ fact242 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact257 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (CofiniteTopology ℕ)) :=
  propLogic39 _ _ _ fact236 fact242 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact258 : ¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) :=
  propLogic38 _ _ _ fact257 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact259 : ¬(TopologyByExample.AnticompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic38 _ _ _ fact109 («conditional_rule.sum-anticompact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact260 : TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic37 _ _ _ fact217 fact112 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact261 : ¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic41 _ _ _ fact221 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact262 : TopologyByExample.CountablyTightSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic37 _ _ _ fact226 fact114 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact263 : CountablyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic37 _ _ _ fact232 fact115 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact264 : ¬(FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic38 _ _ _ fact119 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact265 : ¬(FrechetUrysohnSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic38 _ _ _ fact118 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact266 : LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic37 _ _ _ fact247 fact123 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact267 : SequentialSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic37 _ _ _ fact225 fact113 («conditional_rule.sum-sequential» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact268 : ¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic38 _ _ _ fact126 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact269 : T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic37 _ _ _ fact253 fact127 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
end TopologyByExample.Slices.WeakSeparation.Witnesses.Shared03
