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
public import TopologyByExample.Spaces.AppertSpace
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CoCompact
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.CrossFan
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.EitherOr
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.NoetherianMAD
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.PuncturedFedorchuk
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.TightNovak
public import TopologyByExample.Spaces.TightNovakSeparation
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
theorem fact0 : TopologyByExample.AnticompactSpace TopologyByExample.Appert := TopologyByExample.Appert.anticompactSpace
theorem fact1 : TopologyByExample.CoherentSpace TopologyByExample.Appert :=
  propLogic3 _ _ fact0 (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.Appert)))
theorem fact2 : TotallySeparatedSpace TopologyByExample.Appert := TopologyByExample.Appert.totallySeparatedSpace
theorem fact3 : T2Space TopologyByExample.Appert :=
  propLogic6 _ _ fact2 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Appert)))
theorem fact4 : T1Space TopologyByExample.Appert :=
  propLogic6 _ _ fact3 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Appert)))
theorem fact5 : ¬(ExtremallyDisconnected TopologyByExample.Appert) := TopologyByExample.Appert.not_extremallyDisconnected
theorem fact6 : ¬(DiscreteTopology TopologyByExample.Appert) :=
  propLogic0 _ _ fact5 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.Appert)))
theorem fact7 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Appert) :=
  propLogic47 _ _ _ _ fact0 fact4 fact6 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact8 : ¬(CompactSpace TopologyByExample.Appert) :=
  propLogic0 _ _ fact7 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Appert)))
theorem fact9 : Countable TopologyByExample.Appert := inferInstance
theorem fact10 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.Appert :=
  propLogic3 _ _ fact9 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.Appert)))
theorem fact11 : TopologyByExample.CountablyTightSpace TopologyByExample.Appert :=
  propLogic6 _ _ fact10 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.Appert)))
theorem fact12 : LindelofSpace TopologyByExample.Appert :=
  propLogic3 _ _ fact9 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.Appert)))
theorem fact13 : ¬(CountablyCompactSpace TopologyByExample.Appert) :=
  propLogic29 _ _ _ fact12 fact8 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.Appert)))
theorem fact14 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Appert :=
  propLogic23 _ _ _ fact0 fact4 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.Appert)))
theorem fact15 : ¬(FrechetUrysohnSpace TopologyByExample.Appert) :=
  propLogic29 _ _ _ fact14 fact6 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact16 : ¬(FirstCountableTopology TopologyByExample.Appert) :=
  propLogic0 _ _ fact15 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Appert)))
theorem fact17 : TopologyByExample.KCSpace TopologyByExample.Appert :=
  propLogic6 _ _ fact3 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.Appert)))
theorem fact18 : ¬(LocallyCompactSpace TopologyByExample.Appert) :=
  propLogic0 _ _ fact7 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.Appert)))
theorem fact19 : ¬(SequentialSpace TopologyByExample.Appert) :=
  propLogic38 _ _ _ fact14 fact6 (fun _ _ ↦ «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact20 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.Appert :=
  propLogic3 _ _ fact17 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.Appert)))
theorem fact21 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CoWeakPPointDeletion := TopologyByExample.CoWeakPPointDeletion.sequentiallyDiscreteSpace
theorem fact22 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CoWeakPPointDeletion :=
  propLogic3 _ _ fact21 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.CoWeakPPointDeletion)))
theorem fact23 : T1Space TopologyByExample.CoWeakPPointDeletion :=
  propLogic6 _ _ fact22 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.CoWeakPPointDeletion)))
theorem fact24 : ¬(TopologyByExample.KCSpace TopologyByExample.CoWeakPPointDeletion) := TopologyByExample.CoWeakPPointDeletion.not_kcSpace
theorem fact25 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.CoWeakPPointDeletion) :=
  propLogic37 _ _ _ fact23 fact24 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-space» (X := (TopologyByExample.CoWeakPPointDeletion)))
theorem fact26 : TopologyByExample.CoherentSpace TopologyByExample.CoWeakPPointDeletion := TopologyByExample.CoWeakPPointDeletion.coherentSpace
theorem fact27 : CompactSpace TopologyByExample.CoWeakPPointDeletion := TopologyByExample.CoWeakPPointDeletion.compactSpace
theorem fact28 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CoWeakPPointDeletion) := TopologyByExample.CoWeakPPointDeletion.not_countablyTightSpace
theorem fact29 : CountablyCompactSpace TopologyByExample.CoWeakPPointDeletion :=
  propLogic3 _ _ fact27 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CoWeakPPointDeletion)))
theorem fact30 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CoWeakPPointDeletion :=
  propLogic3 _ _ fact21 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-unique-sequential-limits» (X := (TopologyByExample.CoWeakPPointDeletion)))
theorem fact31 : ¬(T2Space TopologyByExample.CoWeakPPointDeletion) :=
  propLogic5 _ _ fact24 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.CoWeakPPointDeletion)))
theorem fact32 : ¬(FirstCountableTopology TopologyByExample.CoWeakPPointDeletion) :=
  propLogic37 _ _ _ fact30 fact31 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (TopologyByExample.CoWeakPPointDeletion)))
theorem fact33 : ¬(SequentialSpace TopologyByExample.CoWeakPPointDeletion) :=
  propLogic5 _ _ fact28 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CoWeakPPointDeletion)))
theorem fact34 : ¬(FrechetUrysohnSpace TopologyByExample.CoWeakPPointDeletion) :=
  propLogic0 _ _ fact33 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CoWeakPPointDeletion)))
theorem fact35 : ¬(TopologyByExample.KCSquare TopologyByExample.CoWeakPPointDeletion) :=
  propLogic5 _ _ fact24 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.CoWeakPPointDeletion)))
theorem fact36 : LocallyCompactSpace TopologyByExample.CoWeakPPointDeletion := TopologyByExample.CoWeakPPointDeletion.locallyCompactSpace
theorem fact37 : TopologyByExample.KCSquare TopologyByExample.CrossFan := TopologyByExample.CrossFan.instKCSquare
theorem fact38 : TopologyByExample.KCSpace TopologyByExample.CrossFan :=
  propLogic6 _ _ fact37 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.CrossFan)))
theorem fact39 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CrossFan :=
  propLogic3 _ _ fact38 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.CrossFan)))
theorem fact40 : T1Space TopologyByExample.CrossFan :=
  propLogic6 _ _ fact39 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.CrossFan)))
theorem fact41 : FrechetUrysohnSpace TopologyByExample.CrossFan := TopologyByExample.CrossFan.instFrechetUrysohnSpace
theorem fact42 : ¬(T2Space TopologyByExample.CrossFan) := TopologyByExample.CrossFan.not_t2Space
theorem fact43 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CrossFan) :=
  propLogic0 _ _ fact42 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CrossFan)))
theorem fact44 : ¬(DiscreteTopology TopologyByExample.CrossFan) :=
  propLogic0 _ _ fact43 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.CrossFan)))
theorem fact45 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CrossFan) :=
  propLogic7 _ _ _ fact41 fact44 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.CrossFan)))
theorem fact46 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.CrossFan) :=
  propLogic37 _ _ _ fact40 fact45 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.CrossFan)))
theorem fact47 : TopologyByExample.CoherentSpace TopologyByExample.CrossFan :=
  propLogic6 _ _ fact38 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.CrossFan)))
theorem fact48 : ¬(CountablyCompactSpace TopologyByExample.CrossFan) := TopologyByExample.CrossFan.not_countablyCompactSpace
theorem fact49 : ¬(CompactSpace TopologyByExample.CrossFan) :=
  propLogic0 _ _ fact48 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CrossFan)))
theorem fact50 : SequentialSpace TopologyByExample.CrossFan :=
  propLogic3 _ _ fact41 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CrossFan)))
theorem fact51 : TopologyByExample.CountablyTightSpace TopologyByExample.CrossFan :=
  propLogic6 _ _ fact50 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CrossFan)))
theorem fact52 : ¬(FirstCountableTopology TopologyByExample.CrossFan) :=
  propLogic37 _ _ _ fact39 fact42 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (TopologyByExample.CrossFan)))
theorem fact53 : TopologyByExample.WellFilteredSpace TopologyByExample.CrossFan :=
  propLogic3 _ _ fact38 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.CrossFan)))
theorem fact54 : ¬(LocallyCompactSpace TopologyByExample.CrossFan) :=
  propLogic50 _ _ _ _ _ fact40 fact53 fact47 fact42 (fun _ _ _ _ ↦ «conditional_rule.t1-well-filtered-coherent-locally-compact-implies-t2» (X := (TopologyByExample.CrossFan)))
theorem fact55 : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact56 : SigmaCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact55 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact57 : ¬(Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  have h89 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h89
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h89
    exact (not_countable))
theorem fact58 : ¬(TopologyByExample.AnticompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic37 _ _ _ fact56 fact57 (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact59 : ¬(TopologyByExample.AnticompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic28 _ _ _ fact58 («conditional_rule.sum-anticompact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact60 : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := TopologyByExample.DomainTheorySeedValues.eitherOr_coherentSpace
theorem fact61 : Finite Bool :=
  have h95 : Finite Bool := inferInstance
  let : Finite Bool := h95
  (by
    let X := Bool
    let h_finite := h95
    exact (inferInstance))
theorem fact62 : CompactSpace Bool :=
  propLogic6 _ _ fact61 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact63 : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic60 _ _ _ fact55 fact62 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact64 : AlexandrovDiscrete (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact65 : FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact64 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact66 : FrechetUrysohnSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact65 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact67 : SequentialSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact66 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact68 : TopologyByExample.CountablyTightSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic6 _ _ fact67 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact69 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact70 : TopologyByExample.CWComplexSpace Bool :=
  propLogic6 _ _ fact69 (fun _ ↦ «conditional_rule.discrete-implies-cw-complex» (X := (Bool)))
theorem fact71 : SequentialSpace Bool :=
  propLogic3 _ _ fact70 (fun _ ↦ «conditional_rule.cw-complex-implies-sequential» (X := (Bool)))
theorem fact72 : TopologyByExample.CountablyTightSpace Bool :=
  propLogic6 _ _ fact71 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (Bool)))
theorem fact73 : TopologyByExample.CountablyTightSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic60 _ _ _ fact68 fact72 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact74 : CountablyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact55 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact75 : CountablyCompactSpace Bool :=
  propLogic3 _ _ fact62 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Bool)))
theorem fact76 : CountablyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic60 _ _ _ fact74 fact75 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact77 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact78 : SecondCountableTopology Bool :=
  propLogic3 _ _ fact77 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact79 : FirstCountableTopology Bool :=
  propLogic6 _ _ fact78 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact80 : FrechetUrysohnSpace Bool :=
  propLogic3 _ _ fact79 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (Bool)))
theorem fact81 : FrechetUrysohnSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic60 _ _ _ fact66 fact80 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact82 : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  have h136 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h136
  have h137 : Nontrivial (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h136
    exact (TopologyByExample.nontrivial_of_uncountable X))
  let : Nontrivial (WithDiscreteTopology ℝ) := h137
  have h138 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h136
    let h_nontrivial := h137
    exact (inferInstance))
  let : Nonempty (WithDiscreteTopology ℝ) := h138
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h136
    let h_nontrivial := h137
    let h_nonempty := h138
    exact (inferInstance))
theorem fact83 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic2 _ _ fact82 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact84 : ¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic24 _ _ _ fact64 fact83 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact85 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic5 _ _ fact84 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact86 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic0 _ _ fact85 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact87 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic28 _ _ _ fact86 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact88 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact82 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact89 : ¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic61 _ _ _ _ _ fact55 fact88 fact65 fact57 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact90 : ¬(TopologyByExample.KCSquare (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic46 _ _ _ fact55 fact89 (fun _ _ ↦ «conditional_rule.compact-kc-square-implies-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact91 : ¬(TopologyByExample.KCSquare (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic28 _ _ _ fact90 («conditional_rule.sum-kc-square» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact92 : LocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact64 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact93 : AlexandrovDiscrete Bool :=
  propLogic6 _ _ fact61 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Bool)))
theorem fact94 : LocallyCompactSpace Bool :=
  propLogic3 _ _ fact93 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Bool)))
theorem fact95 : LocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic60 _ _ _ fact92 fact94 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact96 : SequentialSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic60 _ _ _ fact67 fact71 («conditional_rule.sum-sequential» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact97 : TopologyByExample.UltraconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact98 : SeqCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic23 _ _ _ fact55 fact97 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact99 : ¬(Finite (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic5 _ _ fact57 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact100 : ¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic7 _ _ _ fact98 fact99 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact101 : ¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic28 _ _ _ fact100 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact102 : ¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic28 _ _ _ fact84 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact103 : ¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic28 _ _ _ fact89 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact104 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic28 _ _ _ fact85 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact105 : T1Space TopologyByExample.NoetherianMAD.Space := TopologyByExample.NoetherianMAD.t1Space
theorem fact106 : TopologicalSpace.NoetherianSpace TopologyByExample.NoetherianMAD.Space := TopologyByExample.NoetherianMAD.noetherianSpace
theorem fact107 : CompactSpace TopologyByExample.NoetherianMAD.Space :=
  propLogic6 _ _ fact106 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem fact108 : WeaklyLocallyCompactSpace TopologyByExample.NoetherianMAD.Space :=
  propLogic3 _ _ fact107 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem fact109 : ¬(SequentialSpace TopologyByExample.NoetherianMAD.Space) := TopologyByExample.NoetherianMAD.not_sequentialSpace
theorem fact110 : ¬(TopologyByExample.CWComplexSpace TopologyByExample.NoetherianMAD.Space) :=
  propLogic0 _ _ fact109 (fun _ ↦ «conditional_rule.cw-complex-implies-sequential» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem fact111 : ¬(DiscreteTopology TopologyByExample.NoetherianMAD.Space) :=
  propLogic5 _ _ fact110 (fun _ ↦ «conditional_rule.discrete-implies-cw-complex» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem fact112 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.NoetherianMAD.Space) :=
  propLogic62 _ _ _ _ fact105 fact108 fact111 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem fact113 : TopologyByExample.CoherentSpace TopologyByExample.NoetherianMAD.Space :=
  propLogic6 _ _ fact106 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem fact114 : PrespectralSpace TopologyByExample.NoetherianMAD.Space :=
  propLogic6 _ _ fact106 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem fact115 : Countable TopologyByExample.NoetherianMAD.Space := TopologyByExample.NoetherianMAD.countable
theorem fact116 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.NoetherianMAD.Space :=
  propLogic3 _ _ fact115 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem fact117 : TopologyByExample.CountablyTightSpace TopologyByExample.NoetherianMAD.Space :=
  propLogic6 _ _ fact116 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem fact118 : CountablyCompactSpace TopologyByExample.NoetherianMAD.Space :=
  propLogic3 _ _ fact107 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem fact119 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.NoetherianMAD.Space) :=
  propLogic46 _ _ _ fact115 fact109 (fun _ _ ↦ «conditional_rule.countable-scott-implies-sequential» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem fact120 : ¬(Finite TopologyByExample.NoetherianMAD.Space) :=
  propLogic0 _ _ fact119 (fun _ ↦ «conditional_rule.finite-implies-scott» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem fact121 : ¬(FrechetUrysohnSpace TopologyByExample.NoetherianMAD.Space) :=
  propLogic0 _ _ fact109 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem fact122 : ¬(FirstCountableTopology TopologyByExample.NoetherianMAD.Space) :=
  propLogic0 _ _ fact121 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem fact123 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.NoetherianMAD.Space :=
  propLogic6 _ _ fact106 (fun _ ↦ «conditional_rule.noetherian-implies-hereditarily-paracompact» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem fact124 : ¬(TopologyByExample.KCSpace TopologyByExample.NoetherianMAD.Space) :=
  propLogic29 _ _ _ fact106 fact120 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem fact125 : ¬(T2Space TopologyByExample.NoetherianMAD.Space) :=
  propLogic63 _ _ _ _ fact107 fact123 fact121 (fun _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-implies-frechet-urysohn» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem fact126 : ¬(TopologyByExample.KCSquare TopologyByExample.NoetherianMAD.Space) :=
  propLogic46 _ _ _ fact107 fact125 (fun _ _ ↦ «conditional_rule.compact-kc-square-implies-t2» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem fact127 : LocallyCompactSpace TopologyByExample.NoetherianMAD.Space :=
  propLogic3 _ _ fact114 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem fact128 : SeqCompactSpace TopologyByExample.NoetherianMAD.Space :=
  propLogic3 _ _ fact106 (fun _ ↦ «conditional_rule.noetherian-implies-sequentially-compact» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem fact129 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.NoetherianMAD.Space) :=
  propLogic7 _ _ _ fact128 fact120 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem fact130 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.NoetherianMAD.Space) :=
  propLogic64 _ _ _ fact106 fact120 (fun _ _ ↦ «conditional_rule.noetherian-unique-sequential-limits-implies-finite» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem fact131 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact132 : SigmaCompactSpace ℝ :=
  propLogic6 _ _ fact131 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact133 : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem fact134 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition135 : Nonempty ℝ := by
  have h227 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h227
theorem fact136 : ¬(Subsingleton ℝ) :=
  have _h228 : Nonempty ℝ := condition135
  propLogic5 _ _ fact134 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact137 : ¬(Countable ℝ) :=
  propLogic14 _ _ _ fact133 fact136 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (ℝ)))
theorem fact138 : ¬(TopologyByExample.AnticompactSpace ℝ) :=
  propLogic37 _ _ _ fact132 fact137 (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (ℝ)))
theorem fact139 : ¬(TopologyByExample.AnticompactSpace (ℝ × ℝ)) :=
  have _h232 : Nonempty ℝ := condition135
  have _h233 : Nonempty ℝ := condition135
  propLogic42 _ _ fact138 («conditional_rule.product-anticompact» (X := (ℝ)) (Y := (ℝ)))
theorem fact140 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact141 : T2Space ℝ :=
  propLogic3 _ _ fact140 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact142 : T2Space (ℝ × ℝ) :=
  propLogic40 _ _ fact141 fact141 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact143 : TopologyByExample.KCSpace (ℝ × ℝ) :=
  propLogic6 _ _ fact142 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℝ × ℝ)))
theorem fact144 : TopologyByExample.CoherentSpace (ℝ × ℝ) :=
  propLogic6 _ _ fact143 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℝ × ℝ)))
theorem fact145 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact146 : ¬(CompactSpace (ℝ × ℝ)) :=
  have _h244 : Nonempty ℝ := condition135
  have _h245 : Nonempty ℝ := condition135
  propLogic42 _ _ fact145 («conditional_rule.product-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact147 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact148 : SecondCountableTopology ℝ :=
  propLogic3 _ _ fact147 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact149 : TopologyByExample.HereditarilySeparableSpace ℝ :=
  propLogic6 _ _ fact148 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (ℝ)))
theorem fact150 : TopologyByExample.HereditarilySeparableSpace (ℝ × ℝ) :=
  propLogic44 _ _ _ fact149 fact148 («conditional_rule.product-hereditarily-separable-second-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact151 : TopologyByExample.CountablyTightSpace (ℝ × ℝ) :=
  propLogic6 _ _ fact150 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (ℝ × ℝ)))
theorem fact152 : TopologyByExample.RealcompactSpace ℝ := inferInstance
theorem fact153 : ¬(TopologyByExample.PseudocompactSpace ℝ) :=
  propLogic29 _ _ _ fact152 fact145 (fun _ _ ↦ «conditional_rule.realcompact-pseudocompact-implies-compact» (X := (ℝ)))
theorem fact154 : ¬(CountablyCompactSpace ℝ) :=
  propLogic0 _ _ fact153 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (ℝ)))
theorem fact155 : ¬(CountablyCompactSpace (ℝ × ℝ)) :=
  have _h260 : Nonempty ℝ := condition135
  propLogic30 _ _ fact154 («conditional_rule.product-countably-compact-first-factor» (X := (ℝ)) (Y := (ℝ)))
theorem fact156 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact157 : PreconnectedSpace ℝ :=
  propLogic6 _ _ fact156 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact158 : LocallyCompactSpace ℝ :=
  propLogic33 _ _ _ fact157 fact147 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (ℝ)))
theorem fact159 : TopologyByExample.CWComplexSpace (ℝ × ℝ) :=
  propLogic65 _ _ _ fact140 fact140 fact158 («conditional_rule.product-cw-complex-locally-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact160 : FirstCountableTopology ℝ :=
  propLogic6 _ _ fact148 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℝ)))
theorem fact161 : FirstCountableTopology (ℝ × ℝ) :=
  propLogic40 _ _ fact160 fact160 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact162 : FrechetUrysohnSpace (ℝ × ℝ) :=
  propLogic3 _ _ fact161 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (ℝ × ℝ)))
theorem fact163 : TopologyByExample.KCSquare (ℝ × ℝ) :=
  propLogic6 _ _ fact142 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (ℝ × ℝ)))
theorem fact164 : LocallyCompactSpace (ℝ × ℝ) :=
  propLogic40 _ _ fact158 fact158 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact165 : SequentialSpace (ℝ × ℝ) :=
  propLogic3 _ _ fact159 (fun _ ↦ «conditional_rule.cw-complex-implies-sequential» (X := (ℝ × ℝ)))
theorem fact166 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ) :=
  propLogic45 _ _ _ fact156 fact136 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (ℝ)))
theorem fact167 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × ℝ)) :=
  have _h284 : Nonempty ℝ := condition135
  have _h285 : Nonempty ℝ := condition135
  propLogic42 _ _ fact166 («conditional_rule.product-totally-path-disconnected» (X := (ℝ)) (Y := (ℝ)))
theorem fact168 : ¬(TopologyByExample.SequentiallyDiscreteSpace (ℝ × ℝ)) :=
  propLogic0 _ _ fact167 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (ℝ × ℝ)))
theorem fact169 : T1Space ℝ :=
  propLogic6 _ _ fact141 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact170 : T1Space (ℝ × ℝ) :=
  propLogic40 _ _ fact169 fact169 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact171 : TopologyByExample.KCSpace ℝ :=
  propLogic6 _ _ fact141 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℝ)))
theorem fact172 : TopologyByExample.UniqueSequentialLimitsSpace ℝ :=
  propLogic3 _ _ fact171 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (ℝ)))
theorem fact173 : TopologyByExample.UniqueSequentialLimitsSpace (ℝ × ℝ) :=
  propLogic40 _ _ fact172 fact172 (fun _ _ ↦ «conditional_rule.product-unique-sequential-limits.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact174 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact175 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h302 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h301 : T2Space TopologyByExample.LongRay := propLogic3 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact174 h302
    exact h301
theorem fact176 : TopologyByExample.KCSpace TopologyByExample.LongRay :=
  propLogic6 _ _ fact175 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.LongRay)))
theorem fact177 : TopologyByExample.CoherentSpace TopologyByExample.LongRay :=
  propLogic6 _ _ fact176 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.LongRay)))
theorem fact178 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℕ) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_noetherianSpace
theorem fact179 : TopologyByExample.CoherentSpace (CofiniteTopology ℕ) :=
  propLogic6 _ _ fact178 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (CofiniteTopology ℕ)))
theorem fact180 : TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) :=
  propLogic41 _ _ _ fact177 fact179 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact181 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
theorem fact182 : ¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) :=
  propLogic43 _ _ _ fact181 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact183 : FirstCountableTopology TopologyByExample.LongRay := TopologyByExample.LongRay.instFirstCountableTopology
theorem fact184 : FrechetUrysohnSpace TopologyByExample.LongRay :=
  propLogic3 _ _ fact183 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.LongRay)))
theorem fact185 : SequentialSpace TopologyByExample.LongRay :=
  propLogic3 _ _ fact184 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.LongRay)))
theorem fact186 : TopologyByExample.CountablyTightSpace TopologyByExample.LongRay :=
  propLogic6 _ _ fact185 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.LongRay)))
theorem fact187 : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h320 : Countable ℕ := inferInstance
  let : Countable ℕ := h320
  (by
    let X := ℕ
    let h_countable := h320
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
theorem fact188 : TopologyByExample.HereditarilySeparableSpace (CofiniteTopology ℕ) :=
  propLogic6 _ _ fact187 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (CofiniteTopology ℕ)))
theorem fact189 : TopologyByExample.CountablyTightSpace (CofiniteTopology ℕ) :=
  propLogic6 _ _ fact188 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (CofiniteTopology ℕ)))
theorem fact190 : TopologyByExample.CountablyTightSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) :=
  propLogic41 _ _ _ fact186 fact189 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact191 : SeqCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instSeqCompactSpace
theorem fact192 : CountablyCompactSpace TopologyByExample.LongRay :=
  propLogic6 _ _ fact191 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongRay)))
theorem fact193 : CompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact194 : CountablyCompactSpace (CofiniteTopology ℕ) :=
  propLogic3 _ _ fact193 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (CofiniteTopology ℕ)))
theorem fact195 : CountablyCompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) :=
  propLogic41 _ _ _ fact192 fact194 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact196 : FirstCountableTopology (CofiniteTopology ℕ) :=
  propLogic6 _ _ fact187 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact197 : FrechetUrysohnSpace (CofiniteTopology ℕ) :=
  propLogic3 _ _ fact196 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (CofiniteTopology ℕ)))
theorem fact198 : FrechetUrysohnSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) :=
  propLogic41 _ _ _ fact184 fact197 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact199 : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℕ)) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_not_wellFilteredSpace
theorem fact200 : ¬(TopologyByExample.KCSpace (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact199 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact201 : ¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) :=
  propLogic55 _ _ _ fact200 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact202 : ¬(T2Space (CofiniteTopology ℕ)) :=
  have h344 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h344
  (by
    let X := ℕ
    let h_infinite := h344
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact203 : ¬(TopologyByExample.KCSquare (CofiniteTopology ℕ)) :=
  propLogic46 _ _ _ fact193 fact202 (fun _ _ ↦ «conditional_rule.compact-kc-square-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact204 : ¬(TopologyByExample.KCSquare ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) :=
  propLogic55 _ _ _ fact203 («conditional_rule.sum-kc-square» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact205 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
theorem fact206 : RegularSpace TopologyByExample.LongRay :=
  propLogic12 _ _ _ fact175 fact205 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LongRay)))
theorem fact207 : LocallyCompactSpace TopologyByExample.LongRay :=
  propLogic12 _ _ _ fact206 fact205 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.LongRay)))
theorem fact208 : PrespectralSpace (CofiniteTopology ℕ) :=
  propLogic6 _ _ fact178 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (CofiniteTopology ℕ)))
theorem fact209 : LocallyCompactSpace (CofiniteTopology ℕ) :=
  propLogic3 _ _ fact208 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact210 : LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) :=
  propLogic41 _ _ _ fact207 fact209 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact211 : SequentialSpace (CofiniteTopology ℕ) :=
  propLogic3 _ _ fact197 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (CofiniteTopology ℕ)))
theorem fact212 : SequentialSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) :=
  propLogic41 _ _ _ fact185 fact211 («conditional_rule.sum-sequential» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact213 : T1Space TopologyByExample.LongRay :=
  propLogic6 _ _ fact175 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
theorem fact214 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact215 : T1Space ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) :=
  propLogic41 _ _ _ fact213 fact214 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact216 : ¬(T2Space ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) :=
  propLogic55 _ _ _ fact202 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact217 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (CofiniteTopology ℕ)) :=
  propLogic24 _ _ _ fact196 fact202 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact218 : ¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) :=
  propLogic55 _ _ _ fact217 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact219 : CompactSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.compactSpace
theorem fact220 : SigmaCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic3 _ _ fact219 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact221 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_hereditarilySeparableSpace
theorem fact222 : ¬(Countable TopologyByExample.FranklinCompact.Space) :=
  propLogic0 _ _ fact221 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact223 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic37 _ _ _ fact220 fact222 (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact224 : ¬(TopologyByExample.AnticompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic55 _ _ _ fact223 («conditional_rule.sum-anticompact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact225 : T2Space TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.t2Space
theorem fact226 : TopologyByExample.KCSpace TopologyByExample.FranklinCompact.Space :=
  propLogic6 _ _ fact225 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact227 : TopologyByExample.CoherentSpace TopologyByExample.FranklinCompact.Space :=
  propLogic6 _ _ fact226 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact228 : TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic41 _ _ _ fact177 fact227 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact229 : ¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic43 _ _ _ fact181 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact230 : SequentialSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.sequentialSpace
theorem fact231 : TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space :=
  propLogic6 _ _ fact230 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact232 : TopologyByExample.CountablyTightSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic41 _ _ _ fact186 fact231 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact233 : CountablyCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic3 _ _ fact219 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact234 : CountablyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic41 _ _ _ fact192 fact233 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact235 : ¬(FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_frechetUrysohnSpace
theorem fact236 : ¬(FirstCountableTopology TopologyByExample.FranklinCompact.Space) :=
  propLogic0 _ _ fact235 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact237 : ¬(FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic55 _ _ _ fact236 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact238 : ¬(FrechetUrysohnSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic55 _ _ _ fact235 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact239 : WeaklyLocallyCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic3 _ _ fact219 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact240 : RegularSpace TopologyByExample.FranklinCompact.Space :=
  propLogic12 _ _ _ fact225 fact239 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact241 : LocallyCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic12 _ _ _ fact240 fact239 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact242 : LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic41 _ _ _ fact207 fact241 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact243 : SequentialSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic41 _ _ _ fact185 fact230 («conditional_rule.sum-sequential» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact244 : TopologyByExample.ScatteredSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.scatteredSpace
theorem fact245 : SeqCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic33 _ _ _ fact219 fact244 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact246 : ¬(TopologyByExample.DyadicSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_dyadicSpace
theorem fact247 : ¬(Finite TopologyByExample.FranklinCompact.Space) :=
  propLogic38 _ _ _ fact225 fact246 (fun _ _ ↦ «conditional_rule.finite-t2-implies-dyadic» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact248 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic7 _ _ _ fact245 fact247 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact249 : ¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic55 _ _ _ fact248 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact250 : T1Space TopologyByExample.FranklinCompact.Space :=
  propLogic6 _ _ fact225 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact251 : T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic41 _ _ _ fact213 fact250 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact252 : TopologyByExample.AnticompactSpace TopologyByExample.TightNovak.Space := TopologyByExample.TightNovak.anticompactSpace
theorem fact253 : ¬(Cardinal.mk TopologyByExample.TightNovak.Space ≤ Cardinal.continuum) := TopologyByExample.TightNovak.not_cardinalityAtMostContinuum
theorem fact254 : TopologyByExample.CoherentSpace TopologyByExample.TightNovak.Space :=
  propLogic3 _ _ fact252 (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.TightNovak.Space)))
theorem fact255 : ¬(Finite TopologyByExample.TightNovak.Space) := TopologyByExample.TightNovak.not_finite
theorem fact256 : ¬(CompactSpace TopologyByExample.TightNovak.Space) :=
  propLogic46 _ _ _ fact252 fact255 (fun _ _ ↦ «conditional_rule.anticompact-compact-implies-finite» (X := (TopologyByExample.TightNovak.Space)))
theorem fact257 : TopologyByExample.CountablyTightSpace TopologyByExample.TightNovak.Space := TopologyByExample.TightNovak.countablyTightSpace
theorem fact258 : CountablyCompactSpace TopologyByExample.TightNovak.Space := TopologyByExample.TightNovak.countablyCompactSpace
theorem fact259 : T2Space TopologyByExample.TightNovak.Space := TopologyByExample.TightNovak.t2Space
theorem fact260 : ¬(RegularSpace TopologyByExample.TightNovak.Space) := TopologyByExample.TightNovak.not_regularSpace
theorem fact261 : ¬(FirstCountableTopology TopologyByExample.TightNovak.Space) :=
  propLogic66 _ _ _ _ fact259 fact258 fact260 (fun _ _ _ ↦ «conditional_rule.first-countable-t2-countably-compact-implies-regular» (X := (TopologyByExample.TightNovak.Space)))
theorem fact262 : TopologicalSpace.SeparableSpace TopologyByExample.TightNovak.Space := TopologyByExample.TightNovak.separableSpace
theorem fact263 : ¬(TopologyByExample.RadialSpace TopologyByExample.TightNovak.Space) :=
  propLogic67 _ _ _ _ fact259 fact262 fact253 (fun _ _ _ ↦ «conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.TightNovak.Space)))
theorem fact264 : ¬(FrechetUrysohnSpace TopologyByExample.TightNovak.Space) :=
  propLogic0 _ _ fact263 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.TightNovak.Space)))
theorem fact265 : TopologyByExample.KCSpace TopologyByExample.TightNovak.Space :=
  propLogic6 _ _ fact259 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.TightNovak.Space)))
theorem fact266 : TopologyByExample.KCSquare TopologyByExample.TightNovak.Space :=
  propLogic6 _ _ fact259 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (TopologyByExample.TightNovak.Space)))
theorem fact267 : ¬(WeaklyLocallyCompactSpace TopologyByExample.TightNovak.Space) :=
  propLogic64 _ _ _ fact259 fact260 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.TightNovak.Space)))
theorem fact268 : ¬(LocallyCompactSpace TopologyByExample.TightNovak.Space) :=
  propLogic0 _ _ fact267 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.TightNovak.Space)))
theorem fact269 : ¬(SeqCompactSpace TopologyByExample.TightNovak.Space) :=
  propLogic24 _ _ _ fact252 fact255 (fun _ _ ↦ «conditional_rule.anticompact-sequentially-compact-implies-finite» (X := (TopologyByExample.TightNovak.Space)))
theorem fact270 : ¬(SequentialSpace TopologyByExample.TightNovak.Space) :=
  propLogic14 _ _ _ fact258 fact269 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.TightNovak.Space)))
theorem fact271 : T1Space TopologyByExample.TightNovak.Space :=
  propLogic6 _ _ fact259 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.TightNovak.Space)))
theorem fact272 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.TightNovak.Space :=
  propLogic3 _ _ fact265 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.TightNovak.Space)))
end TopologyByExample.Slices.WeakSeparation.Witnesses.Shared02
