/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.PolishSpaces.WitnessCore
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
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.DisjointCubes
public import TopologyByExample.Spaces.HilbertCube
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.PuncturedInterval
public import TopologyByExample.Spaces.RSWPol
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.UnitInterval
public import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedExamples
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
public import TopologyByExample.Theorems.CompactHausdorffBatch2Harvest
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.ConvexLocalArcs
public import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
import TopologyByExample.Theorems.DiscreteNaturalsPower
import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.HomeomorphismGroupExamples2
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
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
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesCDHAndTail
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesClassic3
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesGlue
public import TopologyByExample.Theorems.PolishSpacesKeller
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
namespace TopologyByExample.Slices.PolishSpaces.Witnesses.Shared01
open TopologyByExample.Slices.PolishSpaces.Witnesses.Core
theorem fact0 : TopologyByExample.AdmitsTopologicalGroupStructure Circle := TopologyByExample.PolishSpaces.circle_admitsTopologicalGroupStructure
theorem fact1 : TopologyByExample.ArcConnectedSpace Circle := TopologyByExample.arcConnectedSpace_circle
theorem fact2 : TopologyByExample.BihomogeneousSpace Circle :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Circle)))
theorem fact3 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact4 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem fact5 : WeaklyLocallyCompactSpace Circle :=
  propLogic1 _ _ fact3 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Circle)))
theorem fact6 : TopologicalSpace.IsCompletelyMetrizableSpace Circle :=
  propLogic12 _ _ _ fact4 fact5 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (Circle)))
theorem fact7 : TopologyByExample.PathPreconnectedSpace Circle :=
  propLogic1 _ _ fact1 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Circle)))
theorem fact8 : PreconnectedSpace Circle :=
  propLogic2 _ _ fact7 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Circle)))
theorem fact9 : ¬(ContractibleSpace Circle) := TopologyByExample.PolishSpaces.circle_not_contractible
theorem fact10 : TopologyByExample.CountableDenseHomogeneousSpace Circle := TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous
theorem fact11 : TopologyByExample.DimAtMostOneSpace Circle := TopologyByExample.CWManifolds.circle_dimAtMostOne
theorem fact12 : TopologyByExample.FiniteDimensionalSpace Circle :=
  propLogic1 _ _ fact11 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Circle)))
theorem fact13 : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
theorem fact14 : TopologicalSpace.SeparableSpace Circle :=
  propLogic11 _ _ _ fact13 fact3 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (Circle)))
theorem fact15 : SecondCountableTopology Circle :=
  propLogic10 _ _ _ fact4 fact14 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (Circle)))
theorem fact16 : RegularSpace Circle :=
  propLogic1 _ _ fact4 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Circle)))
theorem fact17 : TopologyByExample.CountableDimensionalSpace Circle :=
  propLogic68 _ _ _ _ fact12 fact15 fact16 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (Circle)))
theorem fact18 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
theorem fact19 : ¬(DiscreteTopology Circle) :=
  propLogic4 _ _ fact18 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (Circle)))
theorem fact20 : ¬(TopologyByExample.EmbeddableInRealLine Circle) := TopologyByExample.PolishSpaces.circle_not_embeddableInRealLine
theorem fact21 : TopologyByExample.EulerCharacteristicZeroSpace Circle := TopologyByExample.CWManifolds.circle_eulerCharacteristicZero
theorem fact22 : ¬(TopologyByExample.TorsionHomeomorphismGroup Circle) := TopologyByExample.HomeoGroups.circle_not_torsion
theorem fact23 : ¬(TopologyByExample.FiniteHomeomorphismGroup Circle) :=
  propLogic4 _ _ fact22 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition24 : Nonempty Circle := by
  have h27 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h27
theorem fact25 : ¬(Subsingleton Circle) :=
  have _h28 : Nonempty Circle := condition24
  propLogic3 _ _ fact9 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (Circle)))
theorem fact26 : ¬(TopologyByExample.FixedPointProperty Circle) :=
  propLogic8 _ _ _ fact0 fact25 (fun _ _ ↦ «conditional_rule.admits-topological-group-structure-fixed-point-property-implies-subsingleton» (X := (Circle)))
theorem fact27 : TopologyByExample.HasCountableDispersionSet Circle := TopologyByExample.PolishSpaces.circle_hasCountableDispersionSet
theorem fact28 : TopologyByExample.HomogeneousSpace Circle :=
  propLogic1 _ _ fact2 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Circle)))
theorem fact29 : ¬(TopologyByExample.HasIsolatedPoint Circle) :=
  propLogic25 _ _ _ fact28 fact19 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (Circle)))
theorem fact30 : TopologyByExample.LocallyArcConnectedSpace Circle := TopologyByExample.locallyArcConnectedSpace_circle
theorem fact31 : LocallyCompactSpace Circle :=
  propLogic11 _ _ _ fact13 fact3 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (Circle)))
theorem fact32 : LocallyConnectedSpace Circle :=
  propLogic1 _ _ fact13 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Circle)))
theorem fact33 : T2Space Circle :=
  propLogic1 _ _ fact4 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem fact34 : NormalSpace Circle :=
  propLogic10 _ _ _ fact3 fact33 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (Circle)))
theorem fact35 : ¬(TopologyByExample.NowhereLocallyCompactSpace Circle) := TopologyByExample.PolishSpaces.circle_not_nowhereLocallyCompact
theorem fact36 : PerfectlyNormalSpace Circle :=
  propLogic1 _ _ fact4 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (Circle)))
theorem fact37 : ¬(TopologyByExample.PunctiformSpace Circle) := TopologyByExample.PolishSpaces.circle_not_punctiform
theorem fact38 : ¬(TopologyByExample.RigidSpace Circle) :=
  propLogic3 _ _ fact23 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (Circle)))
theorem fact39 : ¬(TopologyByExample.ScatteredSpace Circle) :=
  propLogic43 _ _ _ fact30 fact19 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (Circle)))
theorem fact40 : SigmaCompactSpace Circle :=
  propLogic1 _ _ fact3 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Circle)))
theorem fact41 : T1Space Circle :=
  propLogic2 _ _ fact33 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
theorem fact42 : ¬(TotallyDisconnectedSpace Circle) :=
  propLogic3 _ _ fact37 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (Circle)))
theorem fact43 : ¬(TopologyByExample.TotallyPathDisconnectedSpace Circle) :=
  have _h56 : Nonempty Circle := condition24
  propLogic69 _ _ fact21 (fun _ ↦ «conditional_rule.nonempty-totally-path-disconnected-implies-not-euler-characteristic-zero» (X := (Circle)))
theorem fact44 : ¬(TotallySeparatedSpace Circle) :=
  propLogic3 _ _ fact42 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Circle)))
theorem fact45 : TopologyByExample.WeaklyInfiniteDimensionalSpace Circle :=
  propLogic11 _ _ _ fact34 fact12 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (Circle)))
theorem fact46 : ¬(ZeroDimensionalSpace Circle) :=
  propLogic70 _ _ _ _ _ fact3 fact33 fact4 fact18 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (Circle)))
theorem fact47 : CompactSpace TopologyByExample.CompactCubes := TopologyByExample.CompactCubes.compactSpace
theorem fact48 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CompactCubes := TopologyByExample.CompactCubes.isCompletelyMetrizableSpace
theorem fact49 : TopologicalSpace.MetrizableSpace TopologyByExample.CompactCubes :=
  propLogic1 _ _ fact48 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.CompactCubes)))
theorem fact50 : PerfectlyNormalSpace TopologyByExample.CompactCubes :=
  propLogic1 _ _ fact49 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CompactCubes)))
theorem fact51 : CompletelyNormalSpace TopologyByExample.CompactCubes :=
  propLogic2 _ _ fact50 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CompactCubes)))
theorem fact52 : ¬(PreconnectedSpace TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_preconnectedSpace
theorem fact53 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CompactCubes) :=
  propLogic3 _ _ fact52 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CompactCubes)))
theorem fact54 : ¬(ContractibleSpace TopologyByExample.CompactCubes) :=
  propLogic4 _ _ fact53 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.CompactCubes)))
theorem fact55 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.CompactCubes) := TopologyByExample.PolishSpaces.compactCubes_not_countableDenseHomogeneous
theorem fact56 : TopologyByExample.CountableDimensionalSpace TopologyByExample.CompactCubes := TopologyByExample.CompactCubes.countableDimensionalSpace
theorem fact57 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.CompactCubes) := TopologyByExample.PolishSpaces.compactCubes_not_finiteDimensional
theorem fact58 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.CompactCubes) :=
  propLogic4 _ _ fact57 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.CompactCubes)))
theorem fact59 : ¬(LocallyConnectedSpace TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_locallyConnectedSpace
theorem fact60 : ¬(DiscreteTopology TopologyByExample.CompactCubes) :=
  propLogic4 _ _ fact59 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.CompactCubes)))
theorem fact61 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_embeddableInRealLine
theorem fact62 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.CompactCubes) :=
  propLogic3 _ _ fact52 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.CompactCubes)))
theorem fact63 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_hasCountableDispersionSet
theorem fact64 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_hasIsolatedPoint
theorem fact65 : SecondCountableTopology TopologyByExample.CompactCubes := TopologyByExample.CompactCubes.secondCountableTopology
theorem fact66 : LindelofSpace TopologyByExample.CompactCubes :=
  propLogic2 _ _ fact65 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.CompactCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact67 : ¬(∃ o : LinearOrder TopologyByExample.CompactCubes, @OrderTopology TopologyByExample.CompactCubes _ o.toPreorder) := by
  have h83 : (SecondCountableTopology TopologyByExample.CompactCubes) → (∃ o : LinearOrder TopologyByExample.CompactCubes, @OrderTopology TopologyByExample.CompactCubes _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes) := by
    clear * -
    let X : Type _ := TopologyByExample.CompactCubes
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.CompactCubes := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes)
  have h82 : ¬(∃ o : LinearOrder TopologyByExample.CompactCubes, @OrderTopology TopologyByExample.CompactCubes _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes) (∃ o : LinearOrder TopologyByExample.CompactCubes, @OrderTopology TopologyByExample.CompactCubes _ o.toPreorder) (SecondCountableTopology TopologyByExample.CompactCubes) fact65 fact61 h83
  exact h82
theorem fact68 : RegularSpace TopologyByExample.CompactCubes :=
  propLogic1 _ _ fact49 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CompactCubes)))
theorem fact69 : WeaklyLocallyCompactSpace TopologyByExample.CompactCubes :=
  propLogic1 _ _ fact47 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CompactCubes)))
theorem fact70 : LocallyCompactSpace TopologyByExample.CompactCubes :=
  propLogic12 _ _ _ fact68 fact69 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.CompactCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition71 : Nonempty TopologyByExample.CompactCubes := by
  have h91 : Nonempty TopologyByExample.CompactCubes := inferInstance
  exact h91
theorem fact72 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CompactCubes) :=
  have _h92 : Nonempty TopologyByExample.CompactCubes := condition71
  propLogic9 _ _ fact69 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.CompactCubes)))
theorem fact73 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_punctiformSpace
theorem fact74 : ¬(TopologyByExample.RigidSpace TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_rigidSpace
theorem fact75 : T2Space TopologyByExample.CompactCubes := TopologyByExample.CompactCubes.t2Space
theorem fact76 : T1Space TopologyByExample.CompactCubes :=
  propLogic2 _ _ fact75 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CompactCubes)))
theorem fact77 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CompactCubes) := TopologyByExample.PolishSpaces.compactCubes_not_totallyPathDisconnected
theorem fact78 : ¬(TotallyDisconnectedSpace TopologyByExample.CompactCubes) :=
  propLogic4 _ _ fact77 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.CompactCubes)))
theorem fact79 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CompactCubes) :=
  propLogic14 _ _ _ fact76 fact78 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.CompactCubes)))
theorem fact80 : TopologicalSpace.SeparableSpace TopologyByExample.CompactCubes :=
  propLogic1 _ _ fact65 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CompactCubes)))
theorem fact81 : SigmaCompactSpace TopologyByExample.CompactCubes :=
  propLogic1 _ _ fact47 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CompactCubes)))
theorem fact82 : ¬(TotallySeparatedSpace TopologyByExample.CompactCubes) :=
  propLogic3 _ _ fact78 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CompactCubes)))
theorem fact83 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.CompactCubes :=
  propLogic17 _ _ _ _ fact65 fact51 fact56 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.CompactCubes)))
theorem fact84 : ¬(ZeroDimensionalSpace TopologyByExample.CompactCubes) :=
  propLogic43 _ _ _ fact66 fact58 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.CompactCubes)))
theorem fact85 : TopologyByExample.BihomogeneousSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_bihomogeneous
theorem fact86 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
theorem fact87 : CompactSpace (ℕ → unitInterval) :=
  propLogic28 _ _ fact86 («conditional_rule.countable-power-compact» (X := (unitInterval)))
theorem fact88 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
theorem fact89 : WeaklyLocallyCompactSpace unitInterval :=
  propLogic1 _ _ fact86 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (unitInterval)))
theorem fact90 : TopologicalSpace.IsCompletelyMetrizableSpace unitInterval :=
  propLogic12 _ _ _ fact88 fact89 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (unitInterval)))
theorem fact91 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → unitInterval) :=
  propLogic28 _ _ fact90 («conditional_rule.countable-power-completely-metrizable» (X := (unitInterval)))
theorem fact92 : TopologyByExample.FixedPointProperty unitInterval := TopologyByExample.PolishSpaces.unitInterval_fixedPointProperty
theorem fact93 : PreconnectedSpace unitInterval :=
  propLogic2 _ _ fact92 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (unitInterval)))
theorem fact94 : PreconnectedSpace (ℕ → unitInterval) :=
  propLogic28 _ _ fact93 («conditional_rule.countable-power-connected» (X := (unitInterval)))
theorem fact95 : ContractibleSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_contractible
theorem fact96 : T2Space unitInterval :=
  propLogic1 _ _ fact88 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
theorem fact97 : TopologyByExample.LocallyArcConnectedSpace unitInterval := TopologyByExample.locallyArcConnectedSpace_unitInterval
theorem fact98 : LocallyPathConnectedSpace unitInterval :=
  propLogic1 _ _ fact97 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (unitInterval)))
theorem fact99 : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous
theorem fact100 : ¬(DiscreteTopology unitInterval) :=
  propLogic3 _ _ fact99 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (unitInterval)))
theorem fact101 : ¬(TopologyByExample.TotallyPathDisconnectedSpace unitInterval) :=
  propLogic6 _ _ _ fact98 fact100 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (unitInterval)))
theorem fact102 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → unitInterval)) :=
  propLogic30 _ _ _ _ _ fact96 fact101 («conditional_rule.countable-power-closed-arc-dimension» (X := (unitInterval)))
theorem fact103 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → unitInterval)) :=
  propLogic32 _ _ _ _ _ fact96 fact101 («conditional_rule.countable-power-closed-arc-dimension» (X := (unitInterval)))
theorem fact104 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → unitInterval)) :=
  propLogic4 _ _ fact103 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → unitInterval)))
theorem fact105 : ¬(TopologyByExample.AbelianHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_abelian
theorem fact106 : ¬(Subsingleton unitInterval) :=
  propLogic3 _ _ fact105 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (unitInterval)))
theorem fact107 : ¬(DiscreteTopology (ℕ → unitInterval)) :=
  propLogic33 _ _ fact106 («conditional_rule.countable-power-discrete» (X := (unitInterval)))
theorem fact108 : ¬(TopologyByExample.EmbeddableInRealLine (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_embeddableInRealLine
theorem fact109 : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_hasCountableDispersionSet
theorem fact110 : TopologyByExample.HomogeneousSpace (ℕ → unitInterval) :=
  propLogic1 _ _ fact85 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ → unitInterval)))
theorem fact111 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → unitInterval)) :=
  propLogic25 _ _ _ fact110 fact107 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → unitInterval)))
theorem fact112 : ¬(∃ o : LinearOrder (ℕ → unitInterval), @OrderTopology (ℕ → unitInterval) _ o.toPreorder) := TopologyByExample.CompactHausdorff.hilbertCube_not_linearlyOrderable
theorem fact113 : TopologyByExample.CWComplexSpace unitInterval := TopologyByExample.CWManifolds.unitInterval_cwComplexSpace
theorem fact114 : LocallyCompactSpace unitInterval :=
  propLogic11 _ _ _ fact113 fact86 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (unitInterval)))
theorem fact115 : LocallyCompactSpace (ℕ → unitInterval) :=
  propLogic37 _ _ _ fact114 fact86 («conditional_rule.countable-power-locally-compact» (X := (unitInterval)))
theorem fact116 : LocallyConnectedSpace unitInterval :=
  propLogic1 _ _ fact113 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (unitInterval)))
theorem fact117 : LocallyConnectedSpace (ℕ → unitInterval) :=
  propLogic37 _ _ _ fact116 fact93 («conditional_rule.countable-power-locally-connected» (X := (unitInterval)))
theorem fact118 : WeaklyLocallyCompactSpace (ℕ → unitInterval) :=
  propLogic38 _ _ fact86 («conditional_rule.countable-power-weakly-locally-compact» (X := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition119 : Nonempty (ℕ → unitInterval) := by
  have h155 : Nonempty (ℕ → unitInterval) := inferInstance
  exact h155
theorem fact120 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → unitInterval)) :=
  have _h156 : Nonempty (ℕ → unitInterval) := condition119
  propLogic9 _ _ fact118 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (ℕ → unitInterval)))
theorem fact121 : TopologyByExample.ArcConnectedSpace unitInterval := TopologyByExample.arcConnectedSpace_unitInterval
theorem fact122 : TopologyByExample.PathPreconnectedSpace unitInterval :=
  propLogic1 _ _ fact121 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (unitInterval)))
theorem fact123 : TopologyByExample.PathPreconnectedSpace (ℕ → unitInterval) :=
  propLogic28 _ _ fact122 («conditional_rule.countable-power-path-connected» (X := (unitInterval)))
theorem fact124 : ¬(TopologyByExample.PunctiformSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_punctiform
theorem fact125 : ¬(TopologyByExample.PunctiformSpace (ℕ → unitInterval)) :=
  propLogic40 _ _ fact124 («conditional_rule.countable-power-punctiform-reflection» (X := (unitInterval)))
theorem fact126 : ¬(TopologyByExample.RigidSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_rigid
theorem fact127 : ¬(TopologyByExample.ScatteredSpace (ℕ → unitInterval)) :=
  propLogic33 _ _ fact106 («conditional_rule.countable-power-scattered» (X := (unitInterval)))
theorem fact128 : TopologyByExample.EmbeddableInRealLine unitInterval := TopologyByExample.PolishSpaces.unitInterval_embeddableInRealLine
theorem fact129 : SecondCountableTopology unitInterval :=
  propLogic1 _ _ fact128 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (unitInterval)))
theorem fact130 : SecondCountableTopology (ℕ → unitInterval) :=
  propLogic28 _ _ fact129 («conditional_rule.countable-power-second-countable» (X := (unitInterval)))
theorem fact131 : TopologicalSpace.SeparableSpace unitInterval :=
  propLogic41 _ _ fact99 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (unitInterval)) (h1 := h1))
theorem fact132 : TopologicalSpace.SeparableSpace (ℕ → unitInterval) :=
  propLogic28 _ _ fact131 («conditional_rule.countable-power-separable» (X := (unitInterval)))
theorem fact133 : SigmaCompactSpace (ℕ → unitInterval) :=
  propLogic38 _ _ fact86 («conditional_rule.countable-power-sigma-compact» (X := (unitInterval)))
theorem fact134 : ¬(Subsingleton (ℕ → unitInterval)) :=
  propLogic3 _ _ fact107 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (ℕ → unitInterval)))
theorem fact135 : T2Space (ℕ → unitInterval) :=
  propLogic28 _ _ fact96 («conditional_rule.countable-power-t2» (X := (unitInterval)))
theorem fact136 : ¬(TotallyDisconnectedSpace unitInterval) :=
  propLogic3 _ _ fact124 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (unitInterval)))
theorem fact137 : ¬(TotallyDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic42 _ _ fact136 («conditional_rule.countable-power-totally-disconnected» (X := (unitInterval)))
theorem fact138 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic42 _ _ fact101 («conditional_rule.countable-power-totally-path-disconnected» (X := (unitInterval)))
theorem fact139 : ¬(TotallySeparatedSpace unitInterval) :=
  propLogic3 _ _ fact136 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (unitInterval)))
theorem fact140 : ¬(TotallySeparatedSpace (ℕ → unitInterval)) :=
  propLogic42 _ _ fact139 («conditional_rule.countable-power-totally-separated» (X := (unitInterval)))
theorem fact141 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.not_weaklyInfiniteDimensionalSpace_hilbertCube
theorem fact142 : T1Space unitInterval :=
  propLogic2 _ _ fact96 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (unitInterval)))
theorem fact143 : T0Space unitInterval :=
  propLogic2 _ _ fact142 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (unitInterval)))
theorem fact144 : ¬(ZeroDimensionalSpace unitInterval) :=
  propLogic16 _ _ _ fact143 fact139 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (unitInterval)))
theorem fact145 : ¬(ZeroDimensionalSpace (ℕ → unitInterval)) :=
  propLogic42 _ _ fact144 («conditional_rule.countable-power-zero-dimensional» (X := (unitInterval)))
theorem fact146 : CompactSpace (OnePoint (ℕ)) :=
  propLogic49 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
theorem fact147 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact148 : Countable ℕ :=
  have h205 : Countable ℕ := inferInstance
  let : Countable ℕ := h205
  (by
    let X := ℕ
    let h_countable := h205
    exact (inferInstance))
theorem fact149 : TopologyByExample.EmbeddableInRealLine (OnePoint (ℕ)) :=
  propLogic48 _ _ _ _ _ _ _ _ fact147 fact148 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem fact150 : TopologicalSpace.MetrizableSpace (OnePoint (ℕ)) :=
  propLogic1 _ _ fact149 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-metrizable» (X := (OnePoint (ℕ))))
theorem fact151 : WeaklyLocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic1 _ _ fact146 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint (ℕ))))
theorem fact152 : TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint (ℕ)) :=
  propLogic12 _ _ _ fact150 fact151 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (OnePoint (ℕ))))
theorem fact153 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic1 _ _ fact147 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact154 : T2Space ℕ :=
  propLogic1 _ _ fact153 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact155 : TopologyByExample.KCSpace ℕ :=
  propLogic2 _ _ fact154 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ)))
theorem fact156 : LocallyConnectedSpace ℕ :=
  propLogic1 _ _ fact147 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact157 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact158 : LocallyCompactSpace ℕ :=
  propLogic5 _ _ _ fact156 fact157 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (ℕ)))
theorem fact159 : TopologyByExample.CoreCompactSpace ℕ :=
  propLogic2 _ _ fact158 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (ℕ)))
theorem fact160 : TopologyByExample.CoreCompactSpace (OnePoint (ℕ)) :=
  propLogic60 _ _ _ _ fact155 fact159 («conditional_rule.one-point-compactification-core-compact» (X := (ℕ)))
theorem fact161 : Countable (OnePoint (ℕ)) :=
  propLogic57 _ _ fact148 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
theorem fact162 : TopologyByExample.CountableDimensionalSpace ℕ :=
  propLogic1 _ _ fact148 (fun _ ↦ «conditional_rule.countable-implies-countable-dimensional» (X := (ℕ)))
theorem fact163 : TopologyByExample.CountableDimensionalSpace (OnePoint (ℕ)) :=
  propLogic51 _ _ fact162 («conditional_rule.one-point-compactification-countable-dimensional» (X := (ℕ)))
theorem fact164 : WeaklyLocallyCompactSpace ℕ :=
  propLogic1 _ _ fact147 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
theorem fact165 : TopologyByExample.DimAtMostOneSpace ℕ :=
  propLogic2 _ _ fact157 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ)))
theorem fact166 : TopologyByExample.DimAtMostOneSpace (OnePoint (ℕ)) :=
  propLogic52 _ _ _ _ fact154 fact164 fact165 («conditional_rule.one-point-compactification-dim-at-most-one» (X := (ℕ)))
theorem fact167 : ¬(Finite ℕ) :=
  have h240 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h240
  (by
    let X := ℕ
    let h_infinite := h240
    exact (Infinite.not_finite))
theorem fact168 : ¬(CompactSpace ℕ) :=
  propLogic0 _ _ _ fact147 fact167 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact169 : ¬(DiscreteTopology (OnePoint (ℕ))) :=
  propLogic40 _ _ fact168 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
theorem fact170 : ¬(Finite (OnePoint (ℕ))) :=
  propLogic71 _ _ fact167 («conditional_rule.one-point-compactification-finite» (X := (ℕ)))
theorem fact171 : TopologyByExample.FiniteDimensionalSpace ℕ :=
  propLogic1 _ _ fact165 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ)))
theorem fact172 : TopologyByExample.FiniteDimensionalSpace (OnePoint (ℕ)) :=
  propLogic2 _ _ fact171 (fun _ ↦ «conditional_rule.one-point-compactification-finite-dimensional» (X := (ℕ)))
theorem fact173 : T1Space ℕ :=
  propLogic2 _ _ fact154 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact174 : T1Space (OnePoint (ℕ)) :=
  propLogic57 _ _ fact173 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
theorem fact175 : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic24 _ _ _ fact161 fact174 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (OnePoint (ℕ))))
theorem fact176 : ¬(TopologyByExample.FinitelyGeneratedHomologySpace (OnePoint (ℕ))) :=
  propLogic25 _ _ _ fact175 fact170 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-finitely-generated-homology-implies-finite» (X := (OnePoint (ℕ))))
theorem fact177 : TopologyByExample.HasCountableDispersionSet ℕ :=
  propLogic1 _ _ fact148 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (ℕ)))
theorem fact178 : TopologyByExample.HasCountableDispersionSet (OnePoint (ℕ)) :=
  propLogic54 _ _ _ _ _ _ _ _ fact177 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem fact179 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic1 _ _ fact147 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact180 : TopologyByExample.ScatteredSpace (OnePoint (ℕ)) :=
  propLogic57 _ _ fact179 («conditional_rule.one-point-compactification-scattered» (X := (ℕ)))
theorem fact181 : ¬(TopologyByExample.NowhereLocallyCompactSpace (OnePoint (ℕ))) :=
  propLogic72 _ _ _ _ _ _ _ _ («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem fact182 : TopologyByExample.HasIsolatedPoint (OnePoint (ℕ)) :=
  propLogic73 _ _ _ fact180 fact181 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-nowhere-locally-compact» (X := (OnePoint (ℕ))) (h2 := h2))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact183 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h270 : (((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℕ
      exact («conditional_rule.one-point-compactification-countable-discrete-linearly-orderable» (X := X) : ((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder)))
    have h269 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := propLogic74 (Countable ℕ) (DiscreteTopology ℕ) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) fact148 fact147 h270
    exact h269
theorem fact184 : TopologyByExample.SoberSpace (OnePoint (ℕ)) :=
  propLogic59 _ _ _ _ _ _ _ _ _ _ fact154 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℕ)))
theorem fact185 : LocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic5 _ _ _ fact184 fact160 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (OnePoint (ℕ))))
theorem fact186 : TotallyDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic24 _ _ _ fact180 fact174 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (ℕ))))
theorem fact187 : ¬(LocallyConnectedSpace (OnePoint (ℕ))) :=
  propLogic13 _ _ _ fact186 fact169 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (OnePoint (ℕ))))
theorem fact188 : NormalSpace (OnePoint (ℕ)) :=
  propLogic75 _ _ _ _ fact154 fact164 («conditional_rule.one-point-compactification-normal» (X := (ℕ)))
theorem fact189 : TopologyByExample.PunctiformSpace (OnePoint (ℕ)) :=
  propLogic2 _ _ fact186 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (OnePoint (ℕ))))
theorem fact190 : ¬(TopologyByExample.AbelianHomeomorphismGroup ℕ) :=
  propLogic0 _ _ _ fact147 fact167 (fun _ _ ↦ «conditional_rule.discrete-abelian-homeo-implies-finite» (X := (ℕ)))
theorem fact191 : ¬(TopologyByExample.RigidSpace ℕ) :=
  propLogic3 _ _ fact190 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (ℕ)))
theorem fact192 : ¬(TopologyByExample.RigidSpace (OnePoint (ℕ))) :=
  propLogic34 _ _ fact191 («conditional_rule.one-point-compactification-rigid» (X := (ℕ)))
theorem fact193 : SecondCountableTopology (OnePoint (ℕ)) :=
  propLogic1 _ _ fact149 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (OnePoint (ℕ))))
theorem fact194 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic1 _ _ fact148 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact195 : TopologicalSpace.SeparableSpace (OnePoint (ℕ)) :=
  propLogic57 _ _ fact194 («conditional_rule.one-point-compactification-separable» (X := (ℕ)))
theorem fact196 : SigmaCompactSpace (OnePoint (ℕ)) :=
  propLogic1 _ _ fact146 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (OnePoint (ℕ))))
theorem fact197 : T0Space ℕ :=
  propLogic1 _ _ fact179 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact198 : T0Space (OnePoint (ℕ)) :=
  propLogic57 _ _ fact197 («conditional_rule.one-point-compactification-t0» (X := (ℕ)))
theorem fact199 : T2Space (OnePoint (ℕ)) :=
  propLogic76 _ _ _ fact154 fact164 («conditional_rule.one-point-compactification-t2» (X := (ℕ)))
theorem fact200 : ZeroDimensionalSpace ℕ :=
  propLogic1 _ _ fact147 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact201 : ZeroDimensionalSpace (OnePoint (ℕ)) :=
  propLogic56 _ _ _ fact200 fact164 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (ℕ)))
theorem fact202 : TotallySeparatedSpace (OnePoint (ℕ)) :=
  propLogic5 _ _ _ fact201 fact198 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (OnePoint (ℕ))))
theorem fact203 : TopologyByExample.FullyT4Space ℕ :=
  propLogic1 _ _ fact147 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (ℕ)))
theorem fact204 : NormalSpace ℕ :=
  propLogic1 _ _ fact203 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (ℕ)))
theorem fact205 : TopologyByExample.WeaklyInfiniteDimensionalSpace ℕ :=
  propLogic11 _ _ _ fact204 fact171 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (ℕ)))
theorem fact206 : TopologyByExample.WeaklyInfiniteDimensionalSpace (OnePoint (ℕ)) :=
  propLogic61 _ _ _ _ fact154 fact164 fact205 («conditional_rule.one-point-compactification-weakly-infinite-dimensional» (X := (ℕ)))
theorem fact207 : TopologyByExample.RigidSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.rigidSpace
theorem fact208 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact207 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact209 : ¬(CompactSpace TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_compactSpace
theorem fact210 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.isCompletelyMetrizableSpace
theorem fact211 : ContractibleSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.contractibleSpace
theorem fact212 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenRigidDendrite :=
  propLogic1 _ _ fact211 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact213 : PreconnectedSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact212 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact214 : SecondCountableTopology TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.secondCountableTopology
theorem fact215 : LindelofSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact214 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact216 : LocallyCompactSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.locallyCompactSpace
theorem fact217 : WeaklyLocallyCompactSpace TopologyByExample.OpenRigidDendrite :=
  propLogic1 _ _ fact216 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact218 : SigmaCompactSpace TopologyByExample.OpenRigidDendrite :=
  propLogic10 _ _ _ fact215 fact217 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact219 : TopologicalSpace.MetrizableSpace TopologyByExample.OpenRigidDendrite :=
  propLogic1 _ _ fact210 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact220 : RegularSpace TopologyByExample.OpenRigidDendrite :=
  propLogic1 _ _ fact219 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact221 : T2Space TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.t2Space
theorem fact222 : T1Space TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact221 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact223 : TopologyByExample.HasCountableDispersionSet TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.hasCountableDispersionSet
theorem fact224 : TopologyByExample.DimAtMostOneSpace TopologyByExample.OpenRigidDendrite :=
  propLogic77 _ _ _ _ _ fact218 fact220 fact222 fact223 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact225 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic1 _ _ fact224 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact226 : TopologyByExample.CountableDimensionalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic68 _ _ _ _ fact225 fact214 fact220 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact227 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_embeddableInRealLine
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact228 : ¬(∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) := by
  have h343 : (SecondCountableTopology TopologyByExample.OpenRigidDendrite) → (∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenRigidDendrite
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.OpenRigidDendrite := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite)
  have h342 : ¬(∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) (∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) (SecondCountableTopology TopologyByExample.OpenRigidDendrite) fact214 fact227 h343
  exact h342
theorem fact229 : ¬(DiscreteTopology TopologyByExample.OpenRigidDendrite) :=
  propLogic4 _ _ fact228 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact230 : ¬(Finite TopologyByExample.OpenRigidDendrite) :=
  propLogic3 _ _ fact209 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact231 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition232 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h349 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h349
theorem fact233 : ¬(Subsingleton TopologyByExample.OpenRigidDendrite) :=
  have _h350 : Nonempty TopologyByExample.OpenRigidDendrite := condition232
  propLogic3 _ _ fact231 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact234 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.OpenRigidDendrite) :=
  propLogic15 _ _ _ _ fact213 fact222 fact233 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact235 : LocallyConnectedSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.locallyConnectedSpace
theorem fact236 : ParacompactSpace TopologyByExample.OpenRigidDendrite :=
  propLogic1 _ _ fact219 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact237 : NormalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic12 _ _ _ fact236 fact221 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact238 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.OpenRigidDendrite) :=
  have _h358 : Nonempty TopologyByExample.OpenRigidDendrite := condition232
  propLogic9 _ _ fact217 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact239 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic16 _ _ _ fact212 fact233 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact240 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic4 _ _ fact239 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact241 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic78 _ _ _ _ fact222 fact208 fact230 (fun _ _ _ ↦ «conditional_rule.scattered-t1-abelian-homeo-implies-finite» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact242 : TopologicalSpace.SeparableSpace TopologyByExample.OpenRigidDendrite :=
  propLogic1 _ _ fact214 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact243 : ¬(TotallyDisconnectedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic4 _ _ fact239 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact244 : ¬(TotallySeparatedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic3 _ _ fact243 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact245 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic11 _ _ _ fact237 fact225 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact246 : ¬(ZeroDimensionalSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic26 _ _ _ _ fact214 fact222 fact227 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact247 : CompactSpace TopologyByExample.PolCompactum := TopologyByExample.polCompactum_compact
theorem fact248 : TopologicalSpace.MetrizableSpace TopologyByExample.PolCompactum := TopologyByExample.polCompactum_metrizable
theorem fact249 : WeaklyLocallyCompactSpace TopologyByExample.PolCompactum :=
  propLogic1 _ _ fact247 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PolCompactum)))
theorem fact250 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PolCompactum :=
  propLogic12 _ _ _ fact248 fact249 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.PolCompactum)))
theorem fact251 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.PolCompactum) := TopologyByExample.polCompactum_not_countableDenseHomogeneous
theorem fact252 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.PolCompactum) := TopologyByExample.polCompactum_not_countableDimensional
theorem fact253 : TopologicalSpace.SeparableSpace TopologyByExample.PolCompactum :=
  propLogic41 _ _ fact251 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.PolCompactum)) (h1 := h1))
theorem fact254 : SecondCountableTopology TopologyByExample.PolCompactum :=
  propLogic10 _ _ _ fact248 fact253 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.PolCompactum)))
theorem fact255 : RegularSpace TopologyByExample.PolCompactum :=
  propLogic1 _ _ fact248 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PolCompactum)))
theorem fact256 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.PolCompactum) :=
  propLogic79 _ _ _ _ fact254 fact255 fact252 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.PolCompactum)))
theorem fact257 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.PolCompactum) :=
  propLogic4 _ _ fact256 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.PolCompactum)))
theorem fact258 : SigmaCompactSpace TopologyByExample.PolCompactum :=
  propLogic1 _ _ fact247 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.PolCompactum)))
theorem fact259 : T2Space TopologyByExample.PolCompactum :=
  propLogic1 _ _ fact248 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.PolCompactum)))
theorem fact260 : T1Space TopologyByExample.PolCompactum :=
  propLogic2 _ _ fact259 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.PolCompactum)))
theorem fact261 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.PolCompactum) :=
  propLogic80 _ _ _ _ _ fact258 fact255 fact260 fact257 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.PolCompactum)))
theorem fact262 : TopologyByExample.HasIsolatedPoint TopologyByExample.PolCompactum := TopologyByExample.polCompactum_hasIsolatedPoint
theorem fact263 : LocallyCompactSpace TopologyByExample.PolCompactum :=
  propLogic12 _ _ _ fact255 fact249 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.PolCompactum)))
theorem fact264 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.PolCompactum := TopologyByExample.polCompactum_weaklyInfiniteDimensional
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition265 : Nonempty (ℕ → Bool) := by
  have h401 : Nonempty (ℕ → Bool) := inferInstance
  exact h401
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition266 : Nonempty ℕ := by
  have h404 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h404
  have h403 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h404
    exact (inferInstance))
  exact h403
theorem fact267 : ¬(CompactSpace ((ℕ → Bool) × (ℕ))) :=
  have _h402 : Nonempty (ℕ → Bool) := condition265
  have _h405 : Nonempty ℕ := condition266
  propLogic27 _ _ _ fact168 («conditional_rule.product-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact268 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact269 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic2 _ _ fact268 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem fact270 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic28 _ _ fact269 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
theorem fact271 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogic2 _ _ fact147 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
theorem fact272 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic29 _ _ _ fact270 fact271 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact273 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact274 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h418 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * -
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h417 : CompletelyNormalSpace (ℕ → Bool) := propLogic2 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact273 h418
    exact h417
theorem fact275 : CompletelyNormalSpace ((ℕ → Bool) × (ℕ)) :=
  have _h419 : Nonempty ℕ := condition266
  propLogic81 _ _ _ fact147 fact274 («conditional_rule.product-with-discrete-second-factor-completely-normal» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact276 : TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → Bool) := TopologyByExample.HomeoGroups.cantor_slh
theorem fact277 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) :=
  propLogic10 _ _ _ fact270 fact276 (fun _ _ ↦ «conditional_rule.completely-metrizable-strongly-locally-homogeneous-implies-cdh» (X := (ℕ → Bool)))
theorem fact278 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic82 _ _ _ _ _ fact277 fact147 («conditional_rule.product-discrete-cdh» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact279 : TopologyByExample.EmbeddableInRealLine (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_embeddableInRealLine
theorem fact280 : TopologyByExample.CountableDimensionalSpace (ℕ → Bool) :=
  propLogic2 _ _ fact279 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ → Bool)))
theorem fact281 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic29 _ _ _ fact280 fact162 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact282 : Finite Bool :=
  have h434 : Finite Bool := inferInstance
  let : Finite Bool := h434
  (by
    let X := Bool
    let h_finite := h434
    exact (inferInstance))
theorem fact283 : CompactSpace Bool :=
  propLogic2 _ _ fact282 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact284 : CompactSpace (ℕ → Bool) :=
  propLogic28 _ _ fact283 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact285 : LindelofSpace ℕ :=
  propLogic1 _ _ fact148 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (ℕ)))
theorem fact286 : LindelofSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic83 _ _ _ _ _ fact284 fact285 («conditional_rule.product-lindelof-compact-factor» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact287 : ZeroDimensionalSpace Bool :=
  propLogic1 _ _ fact268 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact288 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic28 _ _ fact287 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact289 : ZeroDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic29 _ _ _ fact288 fact200 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact290 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic12 _ _ _ fact286 fact289 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := ((ℕ → Bool) × (ℕ))))
theorem fact291 : ¬(Subsingleton Bool) :=
  have h450 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h450
  (by
    let X := Bool
    let h_nontrivial := h450
    exact (not_subsingleton X))
theorem fact292 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic33 _ _ fact291 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact293 : ¬(DiscreteTopology ((ℕ → Bool) × (ℕ))) :=
  have _h452 : Nonempty ℕ := condition266
  propLogic34 _ _ fact292 («conditional_rule.product-discrete-first-factor» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact294 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact295 : SecondCountableTopology Bool :=
  propLogic1 _ _ fact294 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact296 : SecondCountableTopology (ℕ → Bool) :=
  propLogic28 _ _ fact295 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact297 : SecondCountableTopology ℕ :=
  propLogic1 _ _ fact157 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact298 : SecondCountableTopology ((ℕ → Bool) × (ℕ)) :=
  propLogic29 _ _ _ fact296 fact297 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact299 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic1 _ _ fact268 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact300 : T2Space Bool :=
  propLogic1 _ _ fact299 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact301 : T1Space Bool :=
  propLogic2 _ _ fact300 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact302 : T1Space (ℕ → Bool) :=
  propLogic28 _ _ fact301 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact303 : T1Space ((ℕ → Bool) × (ℕ)) :=
  propLogic29 _ _ _ fact302 fact173 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact304 : TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) × (ℕ)) :=
  propLogic58 _ _ _ _ fact289 fact298 fact303 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := ((ℕ → Bool) × (ℕ))))
theorem fact305 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic1 _ _ fact290 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := ((ℕ → Bool) × (ℕ))))
theorem fact306 : TopologyByExample.HasCountableDispersionSet (ℕ → Bool) :=
  propLogic1 _ _ fact279 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℕ → Bool)))
theorem fact307 : TotallySeparatedSpace ℕ :=
  propLogic5 _ _ _ fact200 fact197 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem fact308 : TotallyDisconnectedSpace ℕ :=
  propLogic2 _ _ fact307 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem fact309 : TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) × (ℕ)) :=
  have _h483 : Nonempty (ℕ → Bool) := condition265
  have _h484 : Nonempty ℕ := condition266
  propLogic84 _ _ _ _ _ _ _ _ _ _ _ _ _ fact306 fact148 fact308 («conditional_rule.product-cds-polish-clauses» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact310 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact311 : TopologyByExample.BihomogeneousSpace Bool :=
  propLogic1 _ _ fact310 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Bool)))
theorem fact312 : TopologyByExample.HomogeneousSpace Bool :=
  propLogic1 _ _ fact311 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Bool)))
theorem fact313 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic1 _ _ fact312 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
theorem fact314 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic25 _ _ _ fact313 fact292 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
theorem fact315 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (ℕ))) :=
  propLogic36 _ _ _ fact314 («conditional_rule.product-has-isolated-point» (X := (ℕ → Bool)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact316 : ∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h497 : (ZeroDimensionalSpace ((ℕ → Bool) × (ℕ))) → (SecondCountableTopology ((ℕ → Bool) × (ℕ))) → (T1Space ((ℕ → Bool) × (ℕ))) → (∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder) := by
      clear * -
      let X : Type _ := (ℕ → Bool) × (ℕ)
      intro h1 h2 h3
      let : ZeroDimensionalSpace ((ℕ → Bool) × (ℕ)) := h1
      let : SecondCountableTopology ((ℕ → Bool) × (ℕ)) := h2
      let : T1Space ((ℕ → Bool) × (ℕ)) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder)
    have h496 : ∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder := propLogic58 (∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder) (SecondCountableTopology ((ℕ → Bool) × (ℕ))) (T1Space ((ℕ → Bool) × (ℕ))) (ZeroDimensionalSpace ((ℕ → Bool) × (ℕ))) fact289 fact298 fact303 h497
    exact h496
theorem fact317 : AlexandrovDiscrete Bool :=
  propLogic2 _ _ fact282 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Bool)))
theorem fact318 : LocallyCompactSpace Bool :=
  propLogic1 _ _ fact317 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Bool)))
theorem fact319 : LocallyCompactSpace (ℕ → Bool) :=
  propLogic37 _ _ _ fact318 fact283 («conditional_rule.countable-power-locally-compact» (X := (Bool)))
theorem fact320 : LocallyCompactSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic29 _ _ _ fact319 fact158 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact321 : ¬(PreconnectedSpace Bool) :=
  propLogic0 _ _ _ fact268 fact291 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact322 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic64 _ _ _ fact321 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
theorem fact323 : ¬(LocallyConnectedSpace ((ℕ → Bool) × (ℕ))) :=
  have _h511 : Nonempty (ℕ → Bool) := condition265
  have _h512 : Nonempty ℕ := condition266
  propLogic36 _ _ _ fact322 («conditional_rule.product-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact324 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic38 _ _ fact283 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
theorem fact325 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → Bool)) :=
  have _h518 : Nonempty (ℕ → Bool) := condition265
  propLogic9 _ _ fact324 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (ℕ → Bool)))
theorem fact326 : ¬(TopologyByExample.NowhereLocallyCompactSpace ℕ) :=
  have _h521 : Nonempty ℕ := condition266
  propLogic9 _ _ fact164 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (ℕ)))
theorem fact327 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (ℕ))) :=
  propLogic39 _ _ _ fact325 fact326 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact328 : ¬(TopologyByExample.RigidSpace (ℕ → Bool)) :=
  propLogic85 _ _ _ _ _ fact288 fact270 fact296 fact292 (fun _ _ _ _ ↦ «conditional_rule.zero-dim-polish-rigid-implies-discrete» (X := (ℕ → Bool)))
theorem fact329 : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (ℕ))) :=
  have _h527 : Nonempty (ℕ → Bool) := condition265
  have _h528 : Nonempty ℕ := condition266
  propLogic31 _ _ _ fact328 («conditional_rule.product-rigid-reflects» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact330 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic33 _ _ fact291 («conditional_rule.countable-power-scattered» (X := (Bool)))
theorem fact331 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (ℕ))) :=
  have _h533 : Nonempty (ℕ → Bool) := condition265
  have _h534 : Nonempty ℕ := condition266
  propLogic36 _ _ _ fact330 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact332 : TopologicalSpace.SeparableSpace Bool :=
  propLogic1 _ _ fact295 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact333 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic28 _ _ fact332 («conditional_rule.countable-power-separable» (X := (Bool)))
theorem fact334 : TopologicalSpace.SeparableSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic29 _ _ _ fact333 fact194 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact335 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic38 _ _ fact283 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
theorem fact336 : SigmaCompactSpace ℕ :=
  propLogic1 _ _ fact148 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ)))
theorem fact337 : SigmaCompactSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic29 _ _ _ fact335 fact336 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact338 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic2 _ _ fact268 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact339 : TotallyDisconnectedSpace Bool :=
  propLogic67 _ _ _ _ fact283 fact294 fact338 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact340 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic28 _ _ fact339 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
theorem fact341 : TotallyDisconnectedSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic29 _ _ _ fact340 fact308 (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact342 : TopologyByExample.TotallyPathDisconnectedSpace Bool :=
  propLogic1 _ _ fact339 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Bool)))
theorem fact343 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool) :=
  propLogic28 _ _ fact342 («conditional_rule.countable-power-totally-path-disconnected» (X := (Bool)))
theorem fact344 : ExtremallyDisconnected ℕ :=
  propLogic1 _ _ fact147 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (ℕ)))
theorem fact345 : TopologyByExample.SequentiallyDiscreteSpace ℕ :=
  propLogic10 _ _ _ fact344 fact154 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (ℕ)))
theorem fact346 : TopologyByExample.TotallyPathDisconnectedSpace ℕ :=
  propLogic1 _ _ fact345 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (ℕ)))
theorem fact347 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic29 _ _ _ fact343 fact346 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact348 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic17 _ _ _ _ fact298 fact275 fact281 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (ℕ))))
theorem fact349 : ¬(WeaklyLocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.MetricFan.not_weaklyLocallyCompactSpace
theorem fact350 : ¬(CompactSpace TopologyByExample.MetricFan) :=
  propLogic4 _ _ fact349 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition351 : Nonempty TopologyByExample.MetricFan := by
  have h574 : Nonempty TopologyByExample.MetricFan := inferInstance
  exact h574
theorem fact352 : ¬(CompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h573 : Nonempty (ℕ → Bool) := condition265
  have _h575 : Nonempty TopologyByExample.MetricFan := condition351
  propLogic27 _ _ _ fact350 («conditional_rule.product-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact353 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.MetricFan := TopologyByExample.MetricFan.instAlmostDiscreteSpace
theorem fact354 : TopologyByExample.ScatteredSpace TopologyByExample.MetricFan :=
  propLogic1 _ _ fact353 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.MetricFan)))
theorem fact355 : TopologicalSpace.MetrizableSpace TopologyByExample.MetricFan := inferInstance
theorem fact356 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.MetricFan :=
  propLogic29 _ _ _ fact354 fact355 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-completely-metrizable» (X := (TopologyByExample.MetricFan)))
theorem fact357 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic29 _ _ _ fact270 fact356 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact358 : Countable TopologyByExample.MetricFan := inferInstance
theorem fact359 : SigmaCompactSpace TopologyByExample.MetricFan :=
  propLogic1 _ _ fact358 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.MetricFan)))
theorem fact360 : SigmaCompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic29 _ _ _ fact335 fact359 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact361 : FirstCountableTopology TopologyByExample.MetricFan :=
  propLogic2 _ _ fact355 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.MetricFan)))
theorem fact362 : SecondCountableTopology TopologyByExample.MetricFan :=
  propLogic24 _ _ _ fact358 fact361 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.MetricFan)))
theorem fact363 : SecondCountableTopology ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic29 _ _ _ fact296 fact362 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact364 : T2Space (ℕ → Bool) :=
  propLogic28 _ _ fact300 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact365 : T2Space TopologyByExample.MetricFan :=
  propLogic1 _ _ fact355 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.MetricFan)))
theorem fact366 : T2Space ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic29 _ _ _ fact364 fact365 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact367 : ¬(LocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_locallyCompact
theorem fact368 : ¬(LocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h601 : Nonempty (ℕ → Bool) := condition265
  have _h602 : Nonempty TopologyByExample.MetricFan := condition351
  propLogic35 _ _ _ fact367 («conditional_rule.product-locally-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact369 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  propLogic86 _ _ _ _ _ fact360 fact363 fact366 fact368 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
theorem fact370 : TopologyByExample.CountableDimensionalSpace TopologyByExample.MetricFan :=
  propLogic1 _ _ fact358 (fun _ ↦ «conditional_rule.countable-implies-countable-dimensional» (X := (TopologyByExample.MetricFan)))
theorem fact371 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic29 _ _ _ fact280 fact370 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact372 : LindelofSpace TopologyByExample.MetricFan :=
  propLogic1 _ _ fact358 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.MetricFan)))
theorem fact373 : LindelofSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic83 _ _ _ _ _ fact284 fact372 («conditional_rule.product-lindelof-compact-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact374 : ZeroDimensionalSpace TopologyByExample.MetricFan :=
  propLogic11 _ _ _ fact354 fact355 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.MetricFan)))
theorem fact375 : ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic29 _ _ _ fact288 fact374 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact376 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic12 _ _ _ fact373 fact375 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
theorem fact377 : ¬(DiscreteTopology ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h620 : Nonempty TopologyByExample.MetricFan := condition351
  propLogic34 _ _ fact292 («conditional_rule.product-discrete-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact378 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic1 _ _ fact376 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
theorem fact379 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  propLogic36 _ _ _ fact314 («conditional_rule.product-has-isolated-point» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact380 : ¬(LocallyConnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h627 : Nonempty (ℕ → Bool) := condition265
  have _h628 : Nonempty TopologyByExample.MetricFan := condition351
  propLogic36 _ _ _ fact322 («conditional_rule.product-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact381 : CompletelyRegularSpace Bool :=
  propLogic1 _ _ fact310 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (Bool)))
theorem fact382 : RegularSpace Bool :=
  propLogic1 _ _ fact381 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Bool)))
theorem fact383 : RegularSpace (ℕ → Bool) :=
  propLogic28 _ _ fact382 («conditional_rule.countable-power-regular» (X := (Bool)))
theorem fact384 : CompletelyNormalSpace TopologyByExample.MetricFan :=
  propLogic1 _ _ fact353 (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (TopologyByExample.MetricFan)))
theorem fact385 : NormalSpace TopologyByExample.MetricFan :=
  propLogic1 _ _ fact384 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.MetricFan)))
theorem fact386 : PerfectlyNormalSpace TopologyByExample.MetricFan :=
  propLogic1 _ _ fact355 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.MetricFan)))
theorem fact387 : TopologyByExample.CountablyParacompactSpace TopologyByExample.MetricFan :=
  propLogic2 _ _ fact386 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.MetricFan)))
theorem fact388 : NormalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic87 _ _ _ _ _ _ _ _ _ _ _ fact284 fact383 fact296 fact385 fact387 («conditional_rule.product-normal-compact-regular-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact389 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_nowhereLocallyCompact
theorem fact390 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  propLogic39 _ _ _ fact325 fact389 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact391 : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h649 : Nonempty (ℕ → Bool) := condition265
  have _h650 : Nonempty TopologyByExample.MetricFan := condition351
  propLogic31 _ _ _ fact328 («conditional_rule.product-rigid-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact392 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h653 : Nonempty (ℕ → Bool) := condition265
  have _h654 : Nonempty TopologyByExample.MetricFan := condition351
  propLogic36 _ _ _ fact330 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact393 : TopologicalSpace.SeparableSpace TopologyByExample.MetricFan :=
  propLogic1 _ _ fact358 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.MetricFan)))
theorem fact394 : TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic29 _ _ _ fact333 fact393 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact395 : T1Space TopologyByExample.MetricFan :=
  propLogic2 _ _ fact365 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MetricFan)))
theorem fact396 : TotallyDisconnectedSpace TopologyByExample.MetricFan :=
  propLogic24 _ _ _ fact354 fact395 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.MetricFan)))
theorem fact397 : TotallyDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic29 _ _ _ fact340 fact396 (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact398 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MetricFan :=
  propLogic24 _ _ _ fact358 fact395 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.MetricFan)))
theorem fact399 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic29 _ _ _ fact343 fact398 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact400 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic11 _ _ _ fact388 fact378 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
theorem fact401 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact402 : ¬(CompactSpace (ℝ ⊕ ℝ)) :=
  propLogic62 _ _ fact401 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact403 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact404 : TopologicalSpace.IsCompletelyMetrizableSpace (ℝ ⊕ ℝ) :=
  propLogic88 _ _ fact403 fact403 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := (ℝ)))
theorem fact405 : TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ ℝ) := TopologyByExample.PolishSpaces.puncturedOpenInterval_countableDenseHomogeneous
theorem fact406 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact407 : TopologyByExample.CountableDimensionalSpace ℝ :=
  propLogic2 _ _ fact406 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℝ)))
theorem fact408 : TopologyByExample.CountableDimensionalSpace (ℝ ⊕ ℝ) :=
  propLogic88 _ _ fact407 fact407 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := (ℝ)))
theorem fact409 : TopologyByExample.DimAtMostOneSpace ℝ :=
  propLogic2 _ _ fact406 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℝ)))
theorem fact410 : TopologyByExample.DimAtMostOneSpace (ℝ ⊕ ℝ) :=
  propLogic88 _ _ fact409 fact409 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := (ℝ)))
theorem fact411 : TopologyByExample.EmbeddableInRealLine (ℝ ⊕ ℝ) :=
  propLogic88 _ _ fact406 fact406 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := (ℝ)))
theorem fact412 : TopologyByExample.FiniteDimensionalSpace ℝ :=
  propLogic1 _ _ fact409 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℝ)))
theorem fact413 : TopologyByExample.FiniteDimensionalSpace (ℝ ⊕ ℝ) :=
  propLogic88 _ _ fact412 fact412 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := (ℝ)))
theorem fact414 : TopologyByExample.HasCountableDispersionSet ℝ :=
  propLogic1 _ _ fact406 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℝ)))
theorem fact415 : TopologyByExample.HasCountableDispersionSet (ℝ ⊕ ℝ) :=
  propLogic88 _ _ fact414 fact414 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := (ℝ)))
theorem fact416 : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem fact417 : TopologyByExample.BihomogeneousSpace ℝ :=
  propLogic1 _ _ fact416 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ)))
theorem fact418 : TopologyByExample.HomogeneousSpace ℝ :=
  propLogic1 _ _ fact417 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ)))
theorem fact419 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact420 : PreconnectedSpace ℝ :=
  propLogic2 _ _ fact419 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact421 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition422 : Nonempty ℝ := by
  have h704 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h704
theorem fact423 : ¬(Subsingleton ℝ) :=
  have _h705 : Nonempty ℝ := condition422
  propLogic3 _ _ fact421 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact424 : ¬(DiscreteTopology ℝ) :=
  propLogic89 _ _ _ fact420 fact423 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact425 : ¬(TopologyByExample.HasIsolatedPoint ℝ) :=
  propLogic25 _ _ _ fact418 fact424 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℝ)))
theorem fact426 : ¬(TopologyByExample.HasIsolatedPoint (ℝ ⊕ ℝ)) :=
  propLogic90 _ _ fact425 fact425 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := (ℝ)))
theorem fact427 : ∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder := TopologyByExample.PolishSpaces.realLine_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact428 : ∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h711 : (((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ℝ) ∨ (∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℝ
      let Y : Type _ := ℝ
      exact («conditional_rule.sum-linearly-orderable-noncompact» (X := X) (Y := Y) : ((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ℝ) ∨ (∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder)))
    have h710 : ∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder := propLogic91 (CompactSpace ℝ) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) (∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder) fact427 fact427 fact401 fact401 h711
    exact h710
theorem fact429 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact430 : LocallyConnectedSpace ℝ :=
  propLogic2 _ _ fact429 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact431 : LocallyConnectedSpace (ℝ ⊕ ℝ) :=
  propLogic88 _ _ fact430 fact430 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := (ℝ)))
theorem fact432 : ¬(TopologyByExample.NowhereLocallyCompactSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_nowhereLocallyCompact
theorem fact433 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ ⊕ ℝ)) :=
  propLogic62 _ _ fact432 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact434 : ¬(TopologyByExample.PunctiformSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_punctiform
theorem fact435 : ¬(TopologyByExample.PunctiformSpace (ℝ ⊕ ℝ)) :=
  propLogic62 _ _ fact434 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := (ℝ)))
theorem fact436 : SecondCountableTopology ℝ :=
  propLogic1 _ _ fact406 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact437 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic1 _ _ fact436 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (ℝ)))
theorem fact438 : TopologicalSpace.SeparableSpace (ℝ ⊕ ℝ) :=
  propLogic88 _ _ fact437 fact437 («conditional_rule.sum-separable» (X := (ℝ)) (Y := (ℝ)))
theorem fact439 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact440 : T2Space ℝ :=
  propLogic1 _ _ fact439 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact441 : T1Space ℝ :=
  propLogic2 _ _ fact440 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact442 : T1Space (ℝ ⊕ ℝ) :=
  propLogic88 _ _ fact441 fact441 («conditional_rule.sum-t1» (X := (ℝ)) (Y := (ℝ)))
theorem fact443 : ¬(TotallyDisconnectedSpace ℝ) :=
  propLogic3 _ _ fact434 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℝ)))
theorem fact444 : ¬(TotallyDisconnectedSpace (ℝ ⊕ ℝ)) :=
  propLogic62 _ _ fact443 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := (ℝ)))
theorem fact445 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ) :=
  propLogic16 _ _ _ fact419 fact423 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (ℝ)))
theorem fact446 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ ⊕ ℝ)) :=
  propLogic62 _ _ fact445 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := (ℝ)))
theorem fact447 : ¬(TotallySeparatedSpace ℝ) :=
  propLogic3 _ _ fact443 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℝ)))
theorem fact448 : ¬(TotallySeparatedSpace (ℝ ⊕ ℝ)) :=
  propLogic62 _ _ fact447 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact449 : CompletelyNormalSpace ℝ := by
  first
  | infer_instance
  |
    have h747 : (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (CompletelyNormalSpace ℝ) := by
      clear * -
      let X : Type _ := ℝ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℝ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℝ)
    have h746 : CompletelyNormalSpace ℝ := propLogic2 (CompletelyNormalSpace ℝ) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) fact427 h747
    exact h746
theorem fact450 : TopologyByExample.WeaklyInfiniteDimensionalSpace ℝ :=
  propLogic17 _ _ _ _ fact436 fact449 fact407 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℝ)))
theorem fact451 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ ⊕ ℝ) :=
  propLogic88 _ _ fact450 fact450 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := (ℝ)))
theorem fact452 : ¬(IndiscreteTopology ℝ) :=
  propLogic3 _ _ fact401 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact453 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic18 _ _ _ fact420 fact452 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact454 : ¬(ZeroDimensionalSpace (ℝ ⊕ ℝ)) :=
  propLogic62 _ _ fact453 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := (ℝ)))
theorem fact455 : ∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder := TopologyByExample.CompactHausdorff.unitInterval_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact456 : CompletelyNormalSpace unitInterval := by
  first
  | infer_instance
  |
    have h757 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (CompletelyNormalSpace unitInterval) := by
      clear * -
      let X : Type _ := unitInterval
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace unitInterval)
    have h756 : CompletelyNormalSpace unitInterval := propLogic2 (CompletelyNormalSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) fact455 h757
    exact h756
theorem fact457 : ContractibleSpace unitInterval := TopologyByExample.PolishSpaces.unitInterval_contractible
theorem fact458 : TopologyByExample.CountableDimensionalSpace unitInterval :=
  propLogic2 _ _ fact128 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (unitInterval)))
theorem fact459 : TopologyByExample.DimAtMostOneSpace unitInterval := TopologyByExample.PolishSpaces.unitInterval_dimAtMostOne
theorem fact460 : TopologyByExample.FiniteDimensionalSpace unitInterval :=
  propLogic1 _ _ fact459 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (unitInterval)))
theorem fact461 : TopologyByExample.HasCountableDispersionSet unitInterval :=
  propLogic1 _ _ fact128 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (unitInterval)))
theorem fact462 : ¬(TopologyByExample.HasIsolatedPoint unitInterval) :=
  propLogic15 _ _ _ _ fact93 fact142 fact106 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (unitInterval)))
theorem fact463 : ¬(TopologyByExample.HomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_homogeneous
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition464 : Nonempty unitInterval := by
  have h767 : Nonempty unitInterval := inferInstance
  exact h767
theorem fact465 : ¬(TopologyByExample.NowhereLocallyCompactSpace unitInterval) :=
  have _h768 : Nonempty unitInterval := condition464
  propLogic9 _ _ fact89 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (unitInterval)))
theorem fact466 : ¬(TopologyByExample.OpenOrbitsSpace unitInterval) :=
  propLogic16 _ _ _ fact93 fact463 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (unitInterval)))
theorem fact467 : ¬(TopologyByExample.RigidSpace unitInterval) :=
  propLogic3 _ _ fact105 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (unitInterval)))
theorem fact468 : ¬(TopologyByExample.ScatteredSpace unitInterval) :=
  propLogic43 _ _ _ fact97 fact100 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (unitInterval)))
theorem fact469 : SigmaCompactSpace unitInterval :=
  propLogic1 _ _ fact86 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (unitInterval)))
theorem fact470 : TopologyByExample.WeaklyInfiniteDimensionalSpace unitInterval :=
  propLogic17 _ _ _ _ fact129 fact456 fact458 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (unitInterval)))
end TopologyByExample.Slices.PolishSpaces.Witnesses.Shared01
