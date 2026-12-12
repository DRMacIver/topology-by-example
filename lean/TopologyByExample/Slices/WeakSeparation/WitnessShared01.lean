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
public import TopologyByExample.Spaces.CoCompact
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.DiscreteNat
import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.EitherOr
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
public import TopologyByExample.Spaces.NovakNotNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.NovakSpace
public import TopologyByExample.Spaces.NovakTightness
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.PuncturedFedorchuk
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
import TopologyByExample.Spaces.ThomasPlank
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
public import TopologyByExample.Theorems.PSpaces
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
theorem fact0 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CoWeakPPointDeletion := TopologyByExample.CoWeakPPointDeletion.sequentiallyDiscreteSpace
theorem fact1 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CoWeakPPointDeletion :=
  propLogic4 _ _ fact0 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.CoWeakPPointDeletion)))
theorem fact2 : T1Space TopologyByExample.CoWeakPPointDeletion :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.CoWeakPPointDeletion)))
theorem fact3 : ¬(TopologyByExample.KCSpace TopologyByExample.CoWeakPPointDeletion) := TopologyByExample.CoWeakPPointDeletion.not_kcSpace
theorem fact4 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.CoWeakPPointDeletion) :=
  propLogic2 _ _ _ fact2 fact3 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-space» (X := (TopologyByExample.CoWeakPPointDeletion)))
theorem fact5 : TopologyByExample.CoherentSpace TopologyByExample.CoWeakPPointDeletion := TopologyByExample.CoWeakPPointDeletion.coherentSpace
theorem fact6 : CompactSpace TopologyByExample.CoWeakPPointDeletion := TopologyByExample.CoWeakPPointDeletion.compactSpace
theorem fact7 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CoWeakPPointDeletion) := TopologyByExample.CoWeakPPointDeletion.not_countablyTightSpace
theorem fact8 : CountablyCompactSpace TopologyByExample.CoWeakPPointDeletion :=
  propLogic4 _ _ fact6 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CoWeakPPointDeletion)))
theorem fact9 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CoWeakPPointDeletion :=
  propLogic4 _ _ fact0 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-unique-sequential-limits» (X := (TopologyByExample.CoWeakPPointDeletion)))
theorem fact10 : ¬(T2Space TopologyByExample.CoWeakPPointDeletion) :=
  propLogic3 _ _ fact3 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.CoWeakPPointDeletion)))
theorem fact11 : ¬(FirstCountableTopology TopologyByExample.CoWeakPPointDeletion) :=
  propLogic2 _ _ _ fact9 fact10 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (TopologyByExample.CoWeakPPointDeletion)))
theorem fact12 : ¬(SequentialSpace TopologyByExample.CoWeakPPointDeletion) :=
  propLogic3 _ _ fact7 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CoWeakPPointDeletion)))
theorem fact13 : ¬(FrechetUrysohnSpace TopologyByExample.CoWeakPPointDeletion) :=
  propLogic1 _ _ fact12 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CoWeakPPointDeletion)))
theorem fact14 : ¬(TopologyByExample.KCSquare TopologyByExample.CoWeakPPointDeletion) :=
  propLogic3 _ _ fact3 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.CoWeakPPointDeletion)))
theorem fact15 : LocallyCompactSpace TopologyByExample.CoWeakPPointDeletion := TopologyByExample.CoWeakPPointDeletion.locallyCompactSpace
theorem fact16 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact17 : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℕ)) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_not_wellFilteredSpace
theorem fact18 : ¬(TopologyByExample.KCSpace (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact17 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact19 : ¬(TopologyByExample.AnticompactSpace (CofiniteTopology ℕ)) :=
  propLogic2 _ _ _ fact16 fact18 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-space» (X := (CofiniteTopology ℕ)))
theorem fact20 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℕ) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_noetherianSpace
theorem fact21 : TopologyByExample.CoherentSpace (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact20 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (CofiniteTopology ℕ)))
theorem fact22 : CompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact23 : PrespectralSpace (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact20 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (CofiniteTopology ℕ)))
theorem fact24 : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h34 : Countable ℕ := inferInstance
  let : Countable ℕ := h34
  (by
    let X := ℕ
    let h_countable := h34
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
theorem fact25 : TopologyByExample.HereditarilySeparableSpace (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact24 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (CofiniteTopology ℕ)))
theorem fact26 : TopologyByExample.CountablyTightSpace (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact25 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (CofiniteTopology ℕ)))
theorem fact27 : CountablyCompactSpace (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact22 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (CofiniteTopology ℕ)))
theorem fact28 : FirstCountableTopology (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact24 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact29 : FrechetUrysohnSpace (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact28 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (CofiniteTopology ℕ)))
theorem fact30 : ¬(T2Space (CofiniteTopology ℕ)) :=
  have h45 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h45
  (by
    let X := ℕ
    let h_infinite := h45
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact31 : ¬(TopologyByExample.KCSquare (CofiniteTopology ℕ)) :=
  propLogic35 _ _ _ fact22 fact30 (fun _ _ ↦ «conditional_rule.compact-kc-square-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact32 : LocallyCompactSpace (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact23 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact33 : SequentialSpace (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact29 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (CofiniteTopology ℕ)))
theorem fact34 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (CofiniteTopology ℕ)) :=
  propLogic14 _ _ _ fact28 fact30 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact35 : ¬(TopologyByExample.SequentiallyDiscreteSpace (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact34 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-unique-sequential-limits» (X := (CofiniteTopology ℕ)))
theorem fact36 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact37 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic4 _ _ fact36 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact38 : T2Space ℕ :=
  propLogic4 _ _ fact37 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact39 : TopologyByExample.KCSpace ℕ :=
  propLogic0 _ _ fact38 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ)))
theorem fact40 : TopologyByExample.CoherentSpace ℕ :=
  propLogic0 _ _ fact39 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℕ)))
theorem fact41 : ¬(Finite ℕ) :=
  have h66 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h66
  (by
    let X := ℕ
    let h_infinite := h66
    exact (Infinite.not_finite))
theorem fact42 : ¬(CompactSpace ℕ) :=
  propLogic12 _ _ _ fact36 fact41 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact43 : Countable ℕ :=
  have h69 : Countable ℕ := inferInstance
  let : Countable ℕ := h69
  (by
    let X := ℕ
    let h_countable := h69
    exact (inferInstance))
theorem fact44 : LindelofSpace ℕ :=
  propLogic4 _ _ fact43 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (ℕ)))
theorem fact45 : ¬(CountablyCompactSpace ℕ) :=
  propLogic21 _ _ _ fact44 fact42 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (ℕ)))
theorem fact46 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact47 : SecondCountableTopology ℕ :=
  propLogic4 _ _ fact46 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact48 : FirstCountableTopology ℕ :=
  propLogic0 _ _ fact47 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℕ)))
theorem fact49 : LocallyConnectedSpace ℕ :=
  propLogic4 _ _ fact36 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact50 : LocallyCompactSpace ℕ :=
  propLogic36 _ _ _ fact49 fact46 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (ℕ)))
theorem fact51 : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact52 : SigmaCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact51 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact53 : ¬(Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  have h88 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h88
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h88
    exact (not_countable))
theorem fact54 : ¬(TopologyByExample.AnticompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic2 _ _ _ fact52 fact53 (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact55 : ¬(TopologyByExample.AnticompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic37 _ _ _ fact54 («conditional_rule.sum-anticompact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact56 : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := TopologyByExample.DomainTheorySeedValues.eitherOr_coherentSpace
theorem fact57 : Finite Bool :=
  have h94 : Finite Bool := inferInstance
  let : Finite Bool := h94
  (by
    let X := Bool
    let h_finite := h94
    exact (inferInstance))
theorem fact58 : CompactSpace Bool :=
  propLogic0 _ _ fact57 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact59 : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic38 _ _ _ fact51 fact58 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact60 : AlexandrovDiscrete (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact61 : FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact60 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact62 : FrechetUrysohnSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact61 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact63 : SequentialSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact62 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact64 : TopologyByExample.CountablyTightSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact63 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact65 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact66 : SecondCountableTopology Bool :=
  propLogic4 _ _ fact65 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact67 : TopologyByExample.HereditarilySeparableSpace Bool :=
  propLogic0 _ _ fact66 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (Bool)))
theorem fact68 : TopologyByExample.CountablyTightSpace Bool :=
  propLogic0 _ _ fact67 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (Bool)))
theorem fact69 : TopologyByExample.CountablyTightSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic38 _ _ _ fact64 fact68 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact70 : CountablyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact51 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact71 : CountablyCompactSpace Bool :=
  propLogic4 _ _ fact58 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Bool)))
theorem fact72 : CountablyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic38 _ _ _ fact70 fact71 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact73 : FirstCountableTopology Bool :=
  propLogic0 _ _ fact66 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact74 : FrechetUrysohnSpace Bool :=
  propLogic4 _ _ fact73 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (Bool)))
theorem fact75 : FrechetUrysohnSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic38 _ _ _ fact62 fact74 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact76 : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  have h132 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h132
  have h133 : Nontrivial (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h132
    exact (TopologyByExample.nontrivial_of_uncountable X))
  let : Nontrivial (WithDiscreteTopology ℝ) := h133
  have h134 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h132
    let h_nontrivial := h133
    exact (inferInstance))
  let : Nonempty (WithDiscreteTopology ℝ) := h134
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h132
    let h_nontrivial := h133
    let h_nonempty := h134
    exact (inferInstance))
theorem fact77 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic10 _ _ fact76 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact78 : ¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic14 _ _ _ fact60 fact77 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact79 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic3 _ _ fact78 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact80 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic1 _ _ fact79 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact81 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic37 _ _ _ fact80 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact82 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact76 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact83 : ¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic39 _ _ _ _ _ fact51 fact82 fact61 fact53 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact84 : ¬(TopologyByExample.KCSquare (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic35 _ _ _ fact51 fact83 (fun _ _ ↦ «conditional_rule.compact-kc-square-implies-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact85 : ¬(TopologyByExample.KCSquare (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic37 _ _ _ fact84 («conditional_rule.sum-kc-square» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact86 : LocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact60 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact87 : AlexandrovDiscrete Bool :=
  propLogic0 _ _ fact57 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Bool)))
theorem fact88 : LocallyCompactSpace Bool :=
  propLogic4 _ _ fact87 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Bool)))
theorem fact89 : LocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic38 _ _ _ fact86 fact88 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact90 : SequentialSpace Bool :=
  propLogic4 _ _ fact74 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (Bool)))
theorem fact91 : SequentialSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic38 _ _ _ fact63 fact90 («conditional_rule.sum-sequential» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact92 : TopologyByExample.UltraconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact93 : SeqCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic20 _ _ _ fact51 fact92 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact94 : ¬(Finite (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic3 _ _ fact53 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact95 : ¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic16 _ _ _ fact93 fact94 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact96 : ¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic37 _ _ _ fact95 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact97 : ¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic37 _ _ _ fact78 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact98 : ¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic37 _ _ _ fact83 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact99 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic37 _ _ _ fact79 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact100 : TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.eberleinCompactSpace
theorem fact101 : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact100 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact102 : CompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact101 (fun _ ↦ «conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact103 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) := TopologyByExample.FortTwoToC.not_weightAtMostContinuum
theorem fact104 : ¬(SecondCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic1 _ _ fact103 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact105 : ¬(Finite TopologyByExample.FortTwoToC.Space) :=
  propLogic1 _ _ fact104 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact106 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic13 _ _ _ fact102 fact105 (fun _ _ ↦ «conditional_rule.anticompact-compact-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact107 : T2Space TopologyByExample.FortTwoToC.Space :=
  propLogic4 _ _ fact101 (fun _ ↦ «conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact108 : ¬(Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) :=
  propLogic26 _ _ _ _ fact102 fact107 fact103 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (h3 := h3))
theorem fact109 : TopologyByExample.KCSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact107 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact110 : TopologyByExample.CoherentSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact109 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact111 : FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space :=
  propLogic4 _ _ fact101 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact112 : SequentialSpace TopologyByExample.FortTwoToC.Space :=
  propLogic4 _ _ fact111 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact113 : TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact112 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact114 : CountablyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic4 _ _ fact102 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact115 : ¬(DiscreteTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic22 _ _ _ fact102 fact105 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact116 : T1Space TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact107 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact117 : ¬(FirstCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic11 _ _ _ _ fact102 fact116 fact108 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact118 : TopologyByExample.KCSquare TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact107 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact119 : WeaklyLocallyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic4 _ _ fact102 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact120 : RegularSpace TopologyByExample.FortTwoToC.Space :=
  propLogic17 _ _ _ fact107 fact119 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact121 : LocallyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic17 _ _ _ fact120 fact119 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact122 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic16 _ _ _ fact111 fact115 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact123 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.FortTwoToC.Space :=
  propLogic4 _ _ fact109 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact124 : T2Space TopologyByExample.MisraE0 := inferInstance
theorem fact125 : TopologyByExample.KCSpace TopologyByExample.MisraE0 :=
  propLogic0 _ _ fact124 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.MisraE0)))
theorem fact126 : TopologyByExample.CoherentSpace TopologyByExample.MisraE0 :=
  propLogic0 _ _ fact125 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.MisraE0)))
theorem fact127 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.MisraE0) := TopologyByExample.MisraE0.not_countablyParacompactSpace
theorem fact128 : ¬(CountablyCompactSpace TopologyByExample.MisraE0) :=
  propLogic1 _ _ fact127 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.MisraE0)))
theorem fact129 : TopologyByExample.KCSquare TopologyByExample.MisraE0 :=
  propLogic0 _ _ fact124 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (TopologyByExample.MisraE0)))
theorem fact130 : TopologyByExample.PSpace TopologyByExample.MisraE0 := inferInstance
theorem fact131 : T1Space TopologyByExample.MisraE0 :=
  propLogic0 _ _ fact124 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MisraE0)))
theorem fact132 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.MisraE0 :=
  propLogic20 _ _ _ fact130 fact131 (fun _ _ ↦ «conditional_rule.p-space-sequentially-discrete» (X := (TopologyByExample.MisraE0)))
theorem fact133 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.MisraE0 :=
  propLogic4 _ _ fact125 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.MisraE0)))
theorem fact134 : TopologyByExample.AnticompactSpace TopologyByExample.NovakSpace.Carrier := TopologyByExample.NovakSpace.anticompactSpace
theorem fact135 : TopologyByExample.CoherentSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic4 _ _ fact134 (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact136 : ¬(SigmaCompactSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_sigmaCompactSpace
theorem fact137 : ¬(CompactSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic1 _ _ fact136 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact138 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_countablyTightSpace
theorem fact139 : CountablyCompactSpace TopologyByExample.NovakSpace.Carrier := inferInstance
theorem fact140 : ExtremallyDisconnected TopologyByExample.NovakSpace.Carrier := TopologyByExample.NovakSpace.extremallyDisconnected
theorem fact141 : ¬(SequentialSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic3 _ _ fact138 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact142 : ¬(FrechetUrysohnSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic1 _ _ fact141 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact143 : ¬(FirstCountableTopology TopologyByExample.NovakSpace.Carrier) :=
  propLogic1 _ _ fact142 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact144 : T2Space TopologyByExample.NovakSpace.Carrier := inferInstance
theorem fact145 : TopologyByExample.KCSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic0 _ _ fact144 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact146 : TopologyByExample.KCSquare TopologyByExample.NovakSpace.Carrier :=
  propLogic0 _ _ fact144 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact147 : ¬(WeaklyLocallyCompactSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_weaklyLocallyCompactSpace
theorem fact148 : ¬(LocallyCompactSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic1 _ _ fact147 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact149 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic20 _ _ _ fact140 fact144 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact150 : T1Space TopologyByExample.NovakSpace.Carrier :=
  propLogic0 _ _ fact144 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact151 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic4 _ _ fact145 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact152 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact153 : SigmaCompactSpace ℝ :=
  propLogic0 _ _ fact152 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact154 : SigmaCompactSpace (ℝ × ℝ) :=
  propLogic31 _ _ fact153 fact153 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact155 : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem fact156 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition157 : Nonempty ℝ := by
  have h263 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h263
theorem fact158 : ¬(Subsingleton ℝ) :=
  have _h264 : Nonempty ℝ := condition157
  propLogic3 _ _ fact156 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact159 : ¬(Countable ℝ) :=
  propLogic22 _ _ _ fact155 fact158 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (ℝ)))
theorem fact160 : ¬(Countable (ℝ × ℝ)) :=
  have _h267 : Nonempty ℝ := condition157
  have _h268 : Nonempty ℝ := condition157
  propLogic32 _ _ fact159 («conditional_rule.product-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact161 : ¬(TopologyByExample.AnticompactSpace (ℝ × ℝ)) :=
  propLogic2 _ _ _ fact154 fact160 (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (ℝ × ℝ)))
theorem fact162 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact163 : T2Space ℝ :=
  propLogic4 _ _ fact162 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact164 : T2Space (ℝ × ℝ) :=
  propLogic31 _ _ fact163 fact163 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact165 : TopologyByExample.KCSpace (ℝ × ℝ) :=
  propLogic0 _ _ fact164 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℝ × ℝ)))
theorem fact166 : TopologyByExample.CoherentSpace (ℝ × ℝ) :=
  propLogic0 _ _ fact165 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℝ × ℝ)))
theorem fact167 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact168 : ¬(CompactSpace (ℝ × ℝ)) :=
  have _h280 : Nonempty ℝ := condition157
  have _h281 : Nonempty ℝ := condition157
  propLogic32 _ _ fact167 («conditional_rule.product-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact169 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact170 : SecondCountableTopology ℝ :=
  propLogic4 _ _ fact169 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact171 : TopologyByExample.HereditarilySeparableSpace ℝ :=
  propLogic0 _ _ fact170 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (ℝ)))
theorem fact172 : TopologyByExample.HereditarilySeparableSpace (ℝ × ℝ) :=
  propLogic40 _ _ _ fact171 fact170 («conditional_rule.product-hereditarily-separable-second-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact173 : TopologyByExample.CountablyTightSpace (ℝ × ℝ) :=
  propLogic0 _ _ fact172 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (ℝ × ℝ)))
theorem fact174 : TopologyByExample.RealcompactSpace ℝ := inferInstance
theorem fact175 : ¬(TopologyByExample.PseudocompactSpace ℝ) :=
  propLogic21 _ _ _ fact174 fact167 (fun _ _ ↦ «conditional_rule.realcompact-pseudocompact-implies-compact» (X := (ℝ)))
theorem fact176 : ¬(CountablyCompactSpace ℝ) :=
  propLogic1 _ _ fact175 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (ℝ)))
theorem fact177 : ¬(CountablyCompactSpace (ℝ × ℝ)) :=
  have _h296 : Nonempty ℝ := condition157
  propLogic41 _ _ fact176 («conditional_rule.product-countably-compact-first-factor» (X := (ℝ)) (Y := (ℝ)))
theorem fact178 : FirstCountableTopology ℝ :=
  propLogic0 _ _ fact170 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℝ)))
theorem fact179 : FirstCountableTopology (ℝ × ℝ) :=
  propLogic31 _ _ fact178 fact178 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact180 : FrechetUrysohnSpace (ℝ × ℝ) :=
  propLogic4 _ _ fact179 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (ℝ × ℝ)))
theorem fact181 : TopologyByExample.KCSquare (ℝ × ℝ) :=
  propLogic0 _ _ fact164 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (ℝ × ℝ)))
theorem fact182 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact183 : PreconnectedSpace ℝ :=
  propLogic0 _ _ fact182 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact184 : LocallyCompactSpace ℝ :=
  propLogic42 _ _ _ fact183 fact169 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (ℝ)))
theorem fact185 : LocallyCompactSpace (ℝ × ℝ) :=
  propLogic31 _ _ fact184 fact184 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact186 : SequentialSpace (ℝ × ℝ) :=
  propLogic4 _ _ fact180 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (ℝ × ℝ)))
theorem fact187 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ) :=
  propLogic43 _ _ _ fact182 fact158 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (ℝ)))
theorem fact188 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × ℝ)) :=
  have _h318 : Nonempty ℝ := condition157
  have _h319 : Nonempty ℝ := condition157
  propLogic32 _ _ fact187 («conditional_rule.product-totally-path-disconnected» (X := (ℝ)) (Y := (ℝ)))
theorem fact189 : ¬(TopologyByExample.SequentiallyDiscreteSpace (ℝ × ℝ)) :=
  propLogic1 _ _ fact188 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (ℝ × ℝ)))
theorem fact190 : T1Space ℝ :=
  propLogic0 _ _ fact163 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact191 : T1Space (ℝ × ℝ) :=
  propLogic31 _ _ fact190 fact190 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact192 : TopologyByExample.UniqueSequentialLimitsSpace (ℝ × ℝ) :=
  propLogic4 _ _ fact165 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (ℝ × ℝ)))
theorem fact193 : AlexandrovDiscrete TopologyByExample.PosetTwoZeros := inferInstance
theorem fact194 : ¬(TopologyByExample.CoherentSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_coherentSpace
theorem fact195 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.PosetTwoZeros) :=
  propLogic1 _ _ fact194 (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact196 : CompactSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.compactSpace
theorem fact197 : ¬(CompletelyNormalSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_completelyNormalSpace
theorem fact198 : Countable TopologyByExample.PosetTwoZeros := inferInstance
theorem fact199 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact198 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact200 : TopologyByExample.CountablyTightSpace TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact199 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact201 : CountablyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact196 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact202 : ¬(Finite TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_finite
theorem fact203 : FirstCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact193 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact204 : FrechetUrysohnSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact203 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact205 : ¬(TopologyByExample.KCSpace TopologyByExample.PosetTwoZeros) :=
  propLogic3 _ _ fact194 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact206 : ¬(TopologyByExample.KCSquare TopologyByExample.PosetTwoZeros) :=
  propLogic3 _ _ fact205 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact207 : LocallyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact193 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact208 : NormalSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.normalSpace
theorem fact209 : ¬(PerfectlyNormalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic3 _ _ fact197 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact210 : TopologyByExample.ScatteredSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.scatteredSpace
theorem fact211 : SequentialSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact204 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact212 : SeqCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic42 _ _ _ fact196 fact210 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact213 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.PosetTwoZeros) :=
  propLogic16 _ _ _ fact212 fact202 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact214 : ¬(T1Space TopologyByExample.PosetTwoZeros) :=
  propLogic30 _ _ _ _ fact198 fact208 fact209 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact215 : ¬(T2Space TopologyByExample.PosetTwoZeros) :=
  propLogic3 _ _ fact205 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact216 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.PosetTwoZeros) :=
  propLogic3 _ _ fact214 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact217 : CompactSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.compactSpace
theorem fact218 : CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic25 _ _ _ fact59 fact217 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact219 : SequentialSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.sequentialSpace
theorem fact220 : TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space :=
  propLogic0 _ _ fact219 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact221 : TopologyByExample.CountablyTightSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic25 _ _ _ fact69 fact220 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact222 : CountablyCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic4 _ _ fact217 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact223 : CountablyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic25 _ _ _ fact72 fact222 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact224 : ¬(FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_frechetUrysohnSpace
theorem fact225 : ¬(FirstCountableTopology TopologyByExample.FranklinCompact.Space) :=
  propLogic1 _ _ fact224 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact226 : ¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic23 _ _ _ fact225 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact227 : ¬(FrechetUrysohnSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic23 _ _ _ fact224 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact228 : SequentialSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic25 _ _ _ fact91 fact219 («conditional_rule.sum-sequential» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact229 : ¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic24 _ _ _ fact97 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact230 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact231 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h384 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h383 : T2Space TopologyByExample.LongRay := propLogic4 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact230 h384
    exact h383
theorem fact232 : TopologyByExample.KCSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact231 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.LongRay)))
theorem fact233 : TopologyByExample.CoherentSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact232 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.LongRay)))
theorem fact234 : TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) :=
  propLogic25 _ _ _ fact233 fact21 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact235 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
theorem fact236 : ¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) :=
  propLogic24 _ _ _ fact235 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact237 : FirstCountableTopology TopologyByExample.LongRay := TopologyByExample.LongRay.instFirstCountableTopology
theorem fact238 : FrechetUrysohnSpace TopologyByExample.LongRay :=
  propLogic4 _ _ fact237 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.LongRay)))
theorem fact239 : SequentialSpace TopologyByExample.LongRay :=
  propLogic4 _ _ fact238 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.LongRay)))
theorem fact240 : TopologyByExample.CountablyTightSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact239 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.LongRay)))
theorem fact241 : TopologyByExample.CountablyTightSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) :=
  propLogic25 _ _ _ fact240 fact26 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact242 : SeqCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instSeqCompactSpace
theorem fact243 : CountablyCompactSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact242 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongRay)))
theorem fact244 : CountablyCompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) :=
  propLogic25 _ _ _ fact243 fact27 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact245 : FrechetUrysohnSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) :=
  propLogic25 _ _ _ fact238 fact29 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact246 : ¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) :=
  propLogic23 _ _ _ fact18 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact247 : ¬(TopologyByExample.KCSquare ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) :=
  propLogic23 _ _ _ fact31 («conditional_rule.sum-kc-square» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact248 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
theorem fact249 : RegularSpace TopologyByExample.LongRay :=
  propLogic17 _ _ _ fact231 fact248 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LongRay)))
theorem fact250 : LocallyCompactSpace TopologyByExample.LongRay :=
  propLogic17 _ _ _ fact249 fact248 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.LongRay)))
theorem fact251 : LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) :=
  propLogic25 _ _ _ fact250 fact32 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact252 : SequentialSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) :=
  propLogic25 _ _ _ fact239 fact33 («conditional_rule.sum-sequential» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact253 : T1Space TopologyByExample.LongRay :=
  propLogic0 _ _ fact231 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
theorem fact254 : T1Space ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) :=
  propLogic25 _ _ _ fact253 fact16 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact255 : ¬(T2Space ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) :=
  propLogic23 _ _ _ fact30 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact256 : ¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) :=
  propLogic23 _ _ _ fact34 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
end TopologyByExample.Slices.WeakSeparation.Witnesses.Shared01
