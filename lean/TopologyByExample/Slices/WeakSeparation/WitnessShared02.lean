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
public import TopologyByExample.Spaces.ArensFort
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CoherentFan
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.DoubleUltrafilter
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.NoetherianMAD
public import TopologyByExample.Spaces.OpcArensFort
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.Torus
public import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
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
import TopologyByExample.Theorems.Connectedness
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
public import TopologyByExample.Theorems.PolishSpacesClassic1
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
theorem fact0 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact1 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
theorem fact2 : ¬(DiscreteTopology Circle) :=
  propLogic4 _ _ fact1 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (Circle)))
theorem fact3 : TopologyByExample.CountableDenseHomogeneousSpace Circle := TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous
theorem fact4 : ¬(Countable Circle) :=
  propLogic48 _ _ _ fact2 fact3 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (Circle)) (h2 := h2))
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
  propLogic14 _ _ _ fact11 fact0 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (Circle)))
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
  propLogic49 _ _ fact12 (fun _ ↦ «conditional_rule.nonempty-totally-path-disconnected-implies-not-euler-characteristic-zero» (X := (Circle)))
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
theorem fact39 : T1Space TopologyByExample.CoherentFan := TopologyByExample.CoherentFan.instT1Space
theorem fact40 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CoherentFan) := TopologyByExample.CoherentFan.not_uniqueSequentialLimitsSpace
theorem fact41 : ¬(TopologyByExample.KCSpace TopologyByExample.CoherentFan) :=
  propLogic4 _ _ fact40 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.CoherentFan)))
theorem fact42 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.CoherentFan) :=
  propLogic2 _ _ _ fact39 fact41 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-space» (X := (TopologyByExample.CoherentFan)))
theorem fact43 : TopologyByExample.CoherentSpace TopologyByExample.CoherentFan := TopologyByExample.CoherentFan.instCoherentSpace
theorem fact44 : CompactSpace TopologyByExample.CoherentFan := TopologyByExample.CoherentFan.instCompactSpace
theorem fact45 : FirstCountableTopology TopologyByExample.CoherentFan := TopologyByExample.CoherentFan.instFirstCountableTopology
theorem fact46 : FrechetUrysohnSpace TopologyByExample.CoherentFan :=
  propLogic0 _ _ fact45 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.CoherentFan)))
theorem fact47 : SequentialSpace TopologyByExample.CoherentFan :=
  propLogic0 _ _ fact46 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CoherentFan)))
theorem fact48 : TopologyByExample.CountablyTightSpace TopologyByExample.CoherentFan :=
  propLogic1 _ _ fact47 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CoherentFan)))
theorem fact49 : CountablyCompactSpace TopologyByExample.CoherentFan :=
  propLogic0 _ _ fact44 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CoherentFan)))
theorem fact50 : ¬(TopologyByExample.KCSquare TopologyByExample.CoherentFan) :=
  propLogic3 _ _ fact41 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.CoherentFan)))
theorem fact51 : ¬(LocallyCompactSpace TopologyByExample.CoherentFan) := TopologyByExample.CoherentFan.not_locallyCompactSpace
theorem fact52 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CoherentFan) :=
  propLogic4 _ _ fact40 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-unique-sequential-limits» (X := (TopologyByExample.CoherentFan)))
theorem fact53 : ¬(T2Space TopologyByExample.CoherentFan) :=
  propLogic3 _ _ fact41 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.CoherentFan)))
theorem fact54 : ¬(TopologyByExample.CoherentSpace TopologyByExample.DoubleUltrafilter.Space) := TopologyByExample.DoubleUltrafilter.not_coherentSpace
theorem fact55 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.DoubleUltrafilter.Space) :=
  propLogic4 _ _ fact54 (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.DoubleUltrafilter.Space)))
theorem fact56 : TopologyByExample.ContainsBetaNat TopologyByExample.DoubleUltrafilter.Space := TopologyByExample.DoubleUltrafilter.containsBetaNat
theorem fact57 : ¬(Cardinal.mk TopologyByExample.DoubleUltrafilter.Space ≤ Cardinal.continuum) :=
  propLogic50 _ _ fact56 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.DoubleUltrafilter.Space)))
theorem fact58 : CompactSpace TopologyByExample.DoubleUltrafilter.Space := TopologyByExample.DoubleUltrafilter.compactSpace
theorem fact59 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.DoubleUltrafilter.Space) :=
  propLogic18 _ _ fact56 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.DoubleUltrafilter.Space)))
theorem fact60 : CountablyCompactSpace TopologyByExample.DoubleUltrafilter.Space :=
  propLogic0 _ _ fact58 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.DoubleUltrafilter.Space)))
theorem fact61 : T1Space TopologyByExample.DoubleUltrafilter.Space := TopologyByExample.DoubleUltrafilter.t1Space
theorem fact62 : ¬(FirstCountableTopology TopologyByExample.DoubleUltrafilter.Space) :=
  propLogic19 _ _ _ _ fact58 fact61 fact57 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (TopologyByExample.DoubleUltrafilter.Space)))
theorem fact63 : ¬(SequentialSpace TopologyByExample.DoubleUltrafilter.Space) :=
  propLogic3 _ _ fact59 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.DoubleUltrafilter.Space)))
theorem fact64 : ¬(FrechetUrysohnSpace TopologyByExample.DoubleUltrafilter.Space) :=
  propLogic4 _ _ fact63 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.DoubleUltrafilter.Space)))
theorem fact65 : ¬(TopologyByExample.KCSpace TopologyByExample.DoubleUltrafilter.Space) :=
  propLogic3 _ _ fact54 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.DoubleUltrafilter.Space)))
theorem fact66 : ¬(TopologyByExample.KCSquare TopologyByExample.DoubleUltrafilter.Space) :=
  propLogic3 _ _ fact65 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.DoubleUltrafilter.Space)))
theorem fact67 : LocallyCompactSpace TopologyByExample.DoubleUltrafilter.Space := TopologyByExample.DoubleUltrafilter.locallyCompactSpace
theorem fact68 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DoubleUltrafilter.Space := TopologyByExample.DoubleUltrafilter.sequentiallyDiscreteSpace
theorem fact69 : ¬(T2Space TopologyByExample.DoubleUltrafilter.Space) :=
  propLogic3 _ _ fact65 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.DoubleUltrafilter.Space)))
theorem fact70 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.DoubleUltrafilter.Space :=
  propLogic0 _ _ fact68 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-unique-sequential-limits» (X := (TopologyByExample.DoubleUltrafilter.Space)))
theorem fact71 : CompactSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.compactSpace
theorem fact72 : SigmaCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic0 _ _ fact71 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact73 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_hereditarilySeparableSpace
theorem fact74 : ¬(Countable TopologyByExample.FranklinCompact.Space) :=
  propLogic4 _ _ fact73 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact75 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic2 _ _ _ fact72 fact74 (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact76 : T2Space TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.t2Space
theorem fact77 : TopologyByExample.KCSpace TopologyByExample.FranklinCompact.Space :=
  propLogic1 _ _ fact76 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact78 : TopologyByExample.CoherentSpace TopologyByExample.FranklinCompact.Space :=
  propLogic1 _ _ fact77 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact79 : SequentialSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.sequentialSpace
theorem fact80 : TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space :=
  propLogic1 _ _ fact79 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact81 : CountablyCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic0 _ _ fact71 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact82 : ¬(TopologyByExample.DyadicSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_dyadicSpace
theorem fact83 : ¬(Finite TopologyByExample.FranklinCompact.Space) :=
  propLogic47 _ _ _ fact76 fact82 (fun _ _ ↦ «conditional_rule.finite-t2-implies-dyadic» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact84 : ¬(FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_frechetUrysohnSpace
theorem fact85 : ¬(FirstCountableTopology TopologyByExample.FranklinCompact.Space) :=
  propLogic4 _ _ fact84 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact86 : TopologyByExample.KCSquare TopologyByExample.FranklinCompact.Space :=
  propLogic1 _ _ fact76 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact87 : WeaklyLocallyCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic0 _ _ fact71 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact88 : RegularSpace TopologyByExample.FranklinCompact.Space :=
  propLogic13 _ _ _ fact76 fact87 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact89 : LocallyCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic13 _ _ _ fact88 fact87 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact90 : TopologyByExample.ScatteredSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.scatteredSpace
theorem fact91 : SeqCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic29 _ _ _ fact71 fact90 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact92 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic12 _ _ _ fact91 fact83 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact93 : T1Space TopologyByExample.FranklinCompact.Space :=
  propLogic1 _ _ fact76 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact94 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.FranklinCompact.Space :=
  propLogic0 _ _ fact77 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact95 : T1Space TopologyByExample.NoetherianMAD.Space := TopologyByExample.NoetherianMAD.t1Space
theorem fact96 : TopologicalSpace.NoetherianSpace TopologyByExample.NoetherianMAD.Space := TopologyByExample.NoetherianMAD.noetherianSpace
theorem fact97 : CompactSpace TopologyByExample.NoetherianMAD.Space :=
  propLogic1 _ _ fact96 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem fact98 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.NoetherianMAD.Space :=
  propLogic1 _ _ fact96 (fun _ ↦ «conditional_rule.noetherian-implies-hereditarily-paracompact» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem fact99 : ¬(SequentialSpace TopologyByExample.NoetherianMAD.Space) := TopologyByExample.NoetherianMAD.not_sequentialSpace
theorem fact100 : ¬(FrechetUrysohnSpace TopologyByExample.NoetherianMAD.Space) :=
  propLogic4 _ _ fact99 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem fact101 : ¬(T2Space TopologyByExample.NoetherianMAD.Space) :=
  propLogic51 _ _ _ _ fact97 fact98 fact100 (fun _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-implies-frechet-urysohn» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem fact102 : ¬(TopologyByExample.KCSquare TopologyByExample.NoetherianMAD.Space) :=
  propLogic5 _ _ _ fact97 fact101 (fun _ _ ↦ «conditional_rule.compact-kc-square-implies-t2» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem fact103 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.NoetherianMAD.Space) :=
  propLogic6 _ _ _ fact95 fact102 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-square» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem fact104 : TopologyByExample.CoherentSpace TopologyByExample.NoetherianMAD.Space :=
  propLogic1 _ _ fact96 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem fact105 : PrespectralSpace TopologyByExample.NoetherianMAD.Space :=
  propLogic1 _ _ fact96 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem fact106 : Countable TopologyByExample.NoetherianMAD.Space := TopologyByExample.NoetherianMAD.countable
theorem fact107 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.NoetherianMAD.Space :=
  propLogic0 _ _ fact106 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem fact108 : TopologyByExample.CountablyTightSpace TopologyByExample.NoetherianMAD.Space :=
  propLogic1 _ _ fact107 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem fact109 : CountablyCompactSpace TopologyByExample.NoetherianMAD.Space :=
  propLogic0 _ _ fact97 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem fact110 : ¬(FirstCountableTopology TopologyByExample.NoetherianMAD.Space) :=
  propLogic4 _ _ fact100 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem fact111 : ¬(SecondCountableTopology TopologyByExample.NoetherianMAD.Space) :=
  propLogic3 _ _ fact110 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem fact112 : ¬(Finite TopologyByExample.NoetherianMAD.Space) :=
  propLogic4 _ _ fact111 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem fact113 : LocallyCompactSpace TopologyByExample.NoetherianMAD.Space :=
  propLogic0 _ _ fact105 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem fact114 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.NoetherianMAD.Space) :=
  propLogic51 _ _ _ _ fact106 fact113 fact110 (fun _ _ _ ↦ «conditional_rule.countable-well-filtered-locally-compact-implies-first-countable» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem fact115 : ¬(TopologyByExample.KCSpace TopologyByExample.NoetherianMAD.Space) :=
  propLogic4 _ _ fact114 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem fact116 : SeqCompactSpace TopologyByExample.NoetherianMAD.Space :=
  propLogic29 _ _ _ fact97 fact106 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem fact117 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.NoetherianMAD.Space) :=
  propLogic12 _ _ _ fact116 fact112 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem fact118 : T2Space TopologyByExample.ArensFort := TopologyByExample.ArensFort.instT2Space
theorem fact119 : T1Space TopologyByExample.ArensFort :=
  propLogic1 _ _ fact118 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ArensFort)))
theorem fact120 : T1Space (OnePoint TopologyByExample.ArensFort) :=
  propLogic44 _ _ fact119 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.ArensFort)))
theorem fact121 : ¬(TopologyByExample.KCSpace (OnePoint TopologyByExample.ArensFort)) := TopologyByExample.DomainTheorySeedValues.opcArensFort_not_kcSpace
theorem fact122 : ¬(TopologyByExample.AnticompactSpace (OnePoint TopologyByExample.ArensFort)) :=
  propLogic2 _ _ _ fact120 fact121 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-space» (X := (OnePoint TopologyByExample.ArensFort)))
theorem fact123 : TopologyByExample.CoherentSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic37 _ _ _ _ _ _ _ _ _ _ fact118 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ArensFort)))
theorem fact124 : CompactSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic38 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.ArensFort)))
theorem fact125 : Countable TopologyByExample.ArensFort := inferInstance
theorem fact126 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.ArensFort :=
  propLogic0 _ _ fact125 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.ArensFort)))
theorem fact127 : TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic44 _ _ fact126 («conditional_rule.one-point-compactification-hereditarily-separable» (X := (TopologyByExample.ArensFort)))
theorem fact128 : TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic1 _ _ fact127 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (OnePoint TopologyByExample.ArensFort)))
theorem fact129 : CountablyCompactSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic0 _ _ fact124 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint TopologyByExample.ArensFort)))
theorem fact130 : ¬(ExtremallyDisconnected TopologyByExample.ArensFort) := TopologyByExample.ArensFort.not_extremallyDisconnected
theorem fact131 : ¬(DiscreteTopology TopologyByExample.ArensFort) :=
  propLogic4 _ _ fact130 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.ArensFort)))
theorem fact132 : ¬(AlexandrovDiscrete TopologyByExample.ArensFort) :=
  propLogic2 _ _ _ fact119 fact131 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.ArensFort)))
theorem fact133 : ¬(Finite TopologyByExample.ArensFort) :=
  propLogic3 _ _ fact132 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (TopologyByExample.ArensFort)))
theorem fact134 : ¬(Finite (OnePoint TopologyByExample.ArensFort)) :=
  propLogic52 _ _ fact133 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.ArensFort)))
theorem fact135 : ¬(SequentialSpace TopologyByExample.ArensFort) := TopologyByExample.ArensFort.not_sequentialSpace
theorem fact136 : ¬(FrechetUrysohnSpace TopologyByExample.ArensFort) :=
  propLogic4 _ _ fact135 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ArensFort)))
theorem fact137 : ¬(FirstCountableTopology TopologyByExample.ArensFort) :=
  propLogic4 _ _ fact136 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ArensFort)))
theorem fact138 : ¬(FirstCountableTopology (OnePoint TopologyByExample.ArensFort)) :=
  propLogic43 _ _ fact137 («conditional_rule.one-point-compactification-first-countable» (X := (TopologyByExample.ArensFort)))
theorem fact139 : ¬(FrechetUrysohnSpace (OnePoint TopologyByExample.ArensFort)) :=
  propLogic43 _ _ fact136 («conditional_rule.one-point-compactification-frechet-urysohn-reflection» (X := (TopologyByExample.ArensFort)))
theorem fact140 : ¬(TopologyByExample.KCSquare (OnePoint TopologyByExample.ArensFort)) :=
  propLogic3 _ _ fact121 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (OnePoint TopologyByExample.ArensFort)))
theorem fact141 : TopologyByExample.AnticompactSpace TopologyByExample.ArensFort := ⟨fun _ h ↦ TopologyByExample.ArensFort.finite_of_isCompact h⟩
theorem fact142 : ¬(WeaklyLocallyCompactSpace TopologyByExample.ArensFort) :=
  propLogic32 _ _ _ _ fact141 fact119 fact131 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (TopologyByExample.ArensFort)))
theorem fact143 : ¬(LocallyCompactSpace TopologyByExample.ArensFort) :=
  propLogic4 _ _ fact142 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.ArensFort)))
theorem fact144 : ¬(LocallyCompactSpace (OnePoint TopologyByExample.ArensFort)) :=
  propLogic53 _ _ _ _ _ _ _ _ _ _ fact143 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ArensFort)))
theorem fact145 : TopologyByExample.ScatteredSpace TopologyByExample.ArensFort := TopologyByExample.ArensFort.scatteredSpace
theorem fact146 : TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic44 _ _ fact145 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.ArensFort)))
theorem fact147 : ¬(SequentialSpace (OnePoint TopologyByExample.ArensFort)) :=
  propLogic43 _ _ fact135 («conditional_rule.one-point-compactification-sequential-reflection» (X := (TopologyByExample.ArensFort)))
theorem fact148 : SeqCompactSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic29 _ _ _ fact124 fact146 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (OnePoint TopologyByExample.ArensFort)))
theorem fact149 : ¬(TopologyByExample.SequentiallyDiscreteSpace (OnePoint TopologyByExample.ArensFort)) :=
  propLogic12 _ _ _ fact148 fact134 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (OnePoint TopologyByExample.ArensFort)))
theorem fact150 : ¬(T2Space (OnePoint TopologyByExample.ArensFort)) :=
  propLogic54 _ _ _ fact142 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.ArensFort)))
theorem fact151 : TopologyByExample.KCSpace TopologyByExample.ArensFort :=
  propLogic1 _ _ fact118 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.ArensFort)))
theorem fact152 : TopologyByExample.UniqueSequentialLimitsSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic45 _ _ fact151 («conditional_rule.one-point-compactification-kc-implies-unique-sequential-limits» (X := (TopologyByExample.ArensFort)))
theorem fact153 : TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.eberleinCompactSpace
theorem fact154 : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact153 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact155 : CompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact154 (fun _ ↦ «conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact156 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) := TopologyByExample.FortTwoToC.not_weightAtMostContinuum
theorem fact157 : ¬(SecondCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic4 _ _ fact156 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact158 : ¬(Finite TopologyByExample.FortTwoToC.Space) :=
  propLogic4 _ _ fact157 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact159 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic9 _ _ _ fact155 fact158 (fun _ _ ↦ «conditional_rule.anticompact-compact-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact160 : ¬(TopologyByExample.AnticompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))) :=
  propLogic30 _ _ _ fact159 («conditional_rule.sum-anticompact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact161 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
theorem fact162 : ¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))) :=
  propLogic26 _ _ _ fact161 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact163 : FirstCountableTopology TopologyByExample.LongRay := TopologyByExample.LongRay.instFirstCountableTopology
theorem fact164 : FrechetUrysohnSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact163 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.LongRay)))
theorem fact165 : SequentialSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact164 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.LongRay)))
theorem fact166 : TopologyByExample.CountablyTightSpace TopologyByExample.LongRay :=
  propLogic1 _ _ fact165 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.LongRay)))
theorem fact167 : FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact154 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact168 : SequentialSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact167 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact169 : TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact168 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact170 : TopologyByExample.CountablyTightSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space)) :=
  propLogic24 _ _ _ fact166 fact169 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact171 : SeqCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instSeqCompactSpace
theorem fact172 : CountablyCompactSpace TopologyByExample.LongRay :=
  propLogic1 _ _ fact171 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongRay)))
theorem fact173 : CountablyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact155 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact174 : CountablyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space)) :=
  propLogic24 _ _ _ fact172 fact173 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact175 : T2Space TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact154 (fun _ ↦ «conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact176 : T1Space TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact175 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact177 : ¬(Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) :=
  propLogic34 _ _ _ _ fact155 fact175 fact156 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (h3 := h3))
theorem fact178 : ¬(FirstCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic19 _ _ _ _ fact155 fact176 fact177 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact179 : ¬(FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))) :=
  propLogic30 _ _ _ fact178 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact180 : FrechetUrysohnSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space)) :=
  propLogic24 _ _ _ fact164 fact167 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact181 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact182 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h279 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h278 : T2Space TopologyByExample.LongRay := propLogic0 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact181 h279
    exact h278
theorem fact183 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
theorem fact184 : RegularSpace TopologyByExample.LongRay :=
  propLogic13 _ _ _ fact182 fact183 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LongRay)))
theorem fact185 : LocallyCompactSpace TopologyByExample.LongRay :=
  propLogic13 _ _ _ fact184 fact183 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.LongRay)))
theorem fact186 : WeaklyLocallyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact155 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact187 : RegularSpace TopologyByExample.FortTwoToC.Space :=
  propLogic13 _ _ _ fact175 fact186 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact188 : LocallyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic13 _ _ _ fact187 fact186 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact189 : LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space)) :=
  propLogic24 _ _ _ fact185 fact188 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact190 : SequentialSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space)) :=
  propLogic24 _ _ _ fact165 fact168 («conditional_rule.sum-sequential» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact191 : ¬(DiscreteTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic22 _ _ _ fact155 fact158 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact192 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic12 _ _ _ fact167 fact191 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact193 : ¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))) :=
  propLogic30 _ _ _ fact192 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact194 : T1Space TopologyByExample.LongRay :=
  propLogic1 _ _ fact182 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
theorem fact195 : T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space)) :=
  propLogic24 _ _ _ fact194 fact176 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact196 : ¬(TopologyByExample.CoherentSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_coherentSpace
theorem fact197 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic55 _ _ _ fact196 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact198 : ¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic56 _ _ _ fact161 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact199 : Countable TopologyByExample.PosetTwoZeros := inferInstance
theorem fact200 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact199 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact201 : TopologyByExample.CountablyTightSpace TopologyByExample.PosetTwoZeros :=
  propLogic1 _ _ fact200 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact202 : TopologyByExample.CountablyTightSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)) :=
  propLogic57 _ _ _ fact166 fact201 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact203 : CompactSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.compactSpace
theorem fact204 : CountablyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact203 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact205 : CountablyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)) :=
  propLogic57 _ _ _ fact172 fact204 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact206 : AlexandrovDiscrete TopologyByExample.PosetTwoZeros := inferInstance
theorem fact207 : FirstCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact206 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact208 : FrechetUrysohnSpace TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact207 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact209 : FrechetUrysohnSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)) :=
  propLogic57 _ _ _ fact164 fact208 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact210 : ¬(TopologyByExample.KCSpace TopologyByExample.PosetTwoZeros) :=
  propLogic3 _ _ fact196 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact211 : ¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic55 _ _ _ fact210 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact212 : ¬(TopologyByExample.KCSquare TopologyByExample.PosetTwoZeros) :=
  propLogic3 _ _ fact210 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact213 : ¬(TopologyByExample.KCSquare ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic55 _ _ _ fact212 («conditional_rule.sum-kc-square» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact214 : LocallyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact206 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact215 : LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)) :=
  propLogic57 _ _ _ fact185 fact214 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact216 : SequentialSpace TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact208 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact217 : SequentialSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)) :=
  propLogic57 _ _ _ fact165 fact216 («conditional_rule.sum-sequential» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact218 : NormalSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.normalSpace
theorem fact219 : ¬(CompletelyNormalSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_completelyNormalSpace
theorem fact220 : ¬(PerfectlyNormalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic3 _ _ fact219 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact221 : ¬(T1Space TopologyByExample.PosetTwoZeros) :=
  propLogic58 _ _ _ _ fact199 fact218 fact220 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact222 : ¬(T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic55 _ _ _ fact221 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact223 : ¬(T2Space TopologyByExample.PosetTwoZeros) :=
  propLogic3 _ _ fact210 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact224 : ¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic55 _ _ _ fact223 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact225 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.PosetTwoZeros) :=
  propLogic3 _ _ fact221 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact226 : ¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic55 _ _ _ fact225 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact227 : SigmaCompactSpace (Circle × Circle) :=
  propLogic23 _ _ fact14 fact14 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Circle)) (Y := (Circle)))
theorem fact228 : ¬(Countable (Circle × Circle)) :=
  have _h355 : Nonempty Circle := condition17
  have _h356 : Nonempty Circle := condition17
  propLogic25 _ _ fact4 («conditional_rule.product-countable» (X := (Circle)) (Y := (Circle)))
theorem fact229 : ¬(TopologyByExample.AnticompactSpace (Circle × Circle)) :=
  propLogic2 _ _ _ fact227 fact228 (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (Circle × Circle)))
theorem fact230 : T2Space (Circle × Circle) :=
  propLogic23 _ _ fact15 fact15 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (Circle)))
theorem fact231 : TopologyByExample.KCSpace (Circle × Circle) :=
  propLogic1 _ _ fact230 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (Circle × Circle)))
theorem fact232 : TopologyByExample.CoherentSpace (Circle × Circle) :=
  propLogic1 _ _ fact231 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (Circle × Circle)))
theorem fact233 : CompactSpace (Circle × Circle) :=
  propLogic23 _ _ fact0 fact0 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (Circle)))
theorem fact234 : TopologyByExample.CountablyTightSpace (Circle × Circle) :=
  propLogic59 _ _ _ _ fact0 fact15 fact9 fact9 («conditional_rule.product-countable-tightness-compact-t2» (X := (Circle)) (Y := (Circle)))
theorem fact235 : CountablyCompactSpace (Circle × Circle) :=
  propLogic60 _ _ _ fact0 fact10 («conditional_rule.product-countably-compact-compact-factor» (X := (Circle)) (Y := (Circle)))
theorem fact236 : TopologyByExample.KCSquare (Circle × Circle) :=
  propLogic1 _ _ fact230 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (Circle × Circle)))
theorem fact237 : LocallyCompactSpace (Circle × Circle) :=
  propLogic23 _ _ fact13 fact13 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Circle)) (Y := (Circle)))
theorem fact238 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Circle × Circle)) :=
  have _h377 : Nonempty Circle := condition17
  have _h378 : Nonempty Circle := condition17
  propLogic25 _ _ fact18 («conditional_rule.product-totally-path-disconnected» (X := (Circle)) (Y := (Circle)))
theorem fact239 : ¬(TopologyByExample.SequentiallyDiscreteSpace (Circle × Circle)) :=
  propLogic4 _ _ fact238 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (Circle × Circle)))
theorem fact240 : T1Space (Circle × Circle) :=
  propLogic23 _ _ fact16 fact16 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (Circle)))
theorem fact241 : TopologyByExample.UniqueSequentialLimitsSpace (Circle × Circle) :=
  propLogic0 _ _ fact231 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (Circle × Circle)))
end TopologyByExample.Slices.WeakSeparation.Witnesses.Shared02
