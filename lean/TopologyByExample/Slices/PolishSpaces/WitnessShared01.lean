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
public import TopologyByExample.Spaces.ArclessDecomposableContinuum
public import TopologyByExample.Spaces.ArclessDecomposableProperties
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.DisjointCubes
public import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.HilbertCube
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.PuncturedInterval
public import TopologyByExample.Spaces.RSWPol
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealProjectivePlane
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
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
public import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Theorems.DomainTheoryProperties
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
public import TopologyByExample.Theorems.ManifoldArcs
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.Morita.Balogh.Basic
import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
import TopologyByExample.Theorems.Morita.Balogh.Setup
import TopologyByExample.Theorems.Morita.BingH
import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
import TopologyByExample.Theorems.Morita.MichaelType
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OpenProblemSpaceProperties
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
public import TopologyByExample.Theorems.PolishSpacesPseudoArc
public import TopologyByExample.Theorems.PolishSpacesSphereRP2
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
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import TopologyByExample.Theorems.SlitCompletion
import TopologyByExample.Theorems.SmallClasses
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
theorem fact2 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact3 : CountablyCompactSpace Circle :=
  propLogic1 _ _ fact2 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Circle)))
theorem fact4 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem fact5 : RegularSpace Circle :=
  propLogic1 _ _ fact4 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Circle)))
theorem fact6 : BaireSpace Circle :=
  propLogic2 _ _ _ fact3 fact5 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (Circle)))
theorem fact7 : TopologyByExample.BihomogeneousSpace Circle :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Circle)))
theorem fact8 : WeaklyLocallyCompactSpace Circle :=
  propLogic1 _ _ fact2 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Circle)))
theorem fact9 : TopologicalSpace.IsCompletelyMetrizableSpace Circle :=
  propLogic2 _ _ _ fact4 fact8 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (Circle)))
theorem fact10 : TopologyByExample.PathPreconnectedSpace Circle :=
  propLogic1 _ _ fact1 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Circle)))
theorem fact11 : PreconnectedSpace Circle :=
  propLogic3 _ _ fact10 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Circle)))
theorem fact12 : ¬(ContractibleSpace Circle) := TopologyByExample.PolishSpaces.circle_not_contractible
theorem fact13 : TopologyByExample.CountableDenseHomogeneousSpace Circle := TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous
theorem fact14 : TopologyByExample.DimAtMostOneSpace Circle := TopologyByExample.CWManifolds.circle_dimAtMostOne
theorem fact15 : TopologyByExample.FiniteDimensionalSpace Circle :=
  propLogic1 _ _ fact14 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Circle)))
theorem fact16 : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
theorem fact17 : TopologicalSpace.SeparableSpace Circle :=
  propLogic20 _ _ _ fact16 fact2 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (Circle)))
theorem fact18 : SecondCountableTopology Circle :=
  propLogic5 _ _ _ fact4 fact17 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (Circle)))
theorem fact19 : TopologyByExample.CountableDimensionalSpace Circle :=
  propLogic25 _ _ _ _ fact15 fact18 fact5 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (Circle)))
theorem fact20 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
theorem fact21 : ¬(DiscreteTopology Circle) :=
  propLogic7 _ _ fact20 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (Circle)))
theorem fact22 : ¬(TopologyByExample.EmbeddableInRealLine Circle) := TopologyByExample.PolishSpaces.circle_not_embeddableInRealLine
theorem fact23 : TopologyByExample.EulerCharacteristicZeroSpace Circle := TopologyByExample.CWManifolds.circle_eulerCharacteristicZero
theorem fact24 : ¬(TopologyByExample.TorsionHomeomorphismGroup Circle) := TopologyByExample.HomeoGroups.circle_not_torsion
theorem fact25 : ¬(TopologyByExample.FiniteHomeomorphismGroup Circle) :=
  propLogic7 _ _ fact24 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition26 : Nonempty Circle := by
  have h31 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h31
theorem fact27 : ¬(Subsingleton Circle) :=
  have _h32 : Nonempty Circle := condition26
  propLogic8 _ _ fact12 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (Circle)))
theorem fact28 : ¬(TopologyByExample.FixedPointProperty Circle) :=
  propLogic17 _ _ _ fact0 fact27 (fun _ _ ↦ «conditional_rule.admits-topological-group-structure-fixed-point-property-implies-subsingleton» (X := (Circle)))
theorem fact29 : TopologyByExample.HasCountableDispersionSet Circle := TopologyByExample.PolishSpaces.circle_hasCountableDispersionSet
theorem fact30 : TopologyByExample.HomogeneousSpace Circle :=
  propLogic1 _ _ fact7 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Circle)))
theorem fact31 : ¬(TopologyByExample.HasIsolatedPoint Circle) :=
  propLogic41 _ _ _ fact30 fact21 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (Circle)))
theorem fact32 : TopologyByExample.LocallyArcConnectedSpace Circle := TopologyByExample.locallyArcConnectedSpace_circle
theorem fact33 : LocallyCompactSpace Circle :=
  propLogic20 _ _ _ fact16 fact2 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (Circle)))
theorem fact34 : LocallyConnectedSpace Circle :=
  propLogic1 _ _ fact16 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Circle)))
theorem fact35 : T2Space Circle :=
  propLogic1 _ _ fact4 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem fact36 : NormalSpace Circle :=
  propLogic5 _ _ _ fact2 fact35 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (Circle)))
theorem fact37 : ¬(TopologyByExample.NowhereLocallyCompactSpace Circle) := TopologyByExample.PolishSpaces.circle_not_nowhereLocallyCompact
theorem fact38 : PerfectlyNormalSpace Circle :=
  propLogic1 _ _ fact4 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (Circle)))
theorem fact39 : ¬(TopologyByExample.PunctiformSpace Circle) := TopologyByExample.PolishSpaces.circle_not_punctiform
theorem fact40 : ¬(TopologyByExample.RigidSpace Circle) :=
  propLogic8 _ _ fact25 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (Circle)))
theorem fact41 : ¬(TopologyByExample.ScatteredSpace Circle) :=
  propLogic54 _ _ _ fact32 fact21 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (Circle)))
theorem fact42 : SigmaCompactSpace Circle :=
  propLogic1 _ _ fact2 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Circle)))
theorem fact43 : T1Space Circle :=
  propLogic3 _ _ fact35 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
theorem fact44 : ¬(TotallyDisconnectedSpace Circle) :=
  propLogic8 _ _ fact39 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (Circle)))
theorem fact45 : ¬(TopologyByExample.TotallyPathDisconnectedSpace Circle) :=
  have _h60 : Nonempty Circle := condition26
  propLogic73 _ _ fact23 (fun _ ↦ «conditional_rule.nonempty-totally-path-disconnected-implies-not-euler-characteristic-zero» (X := (Circle)))
theorem fact46 : ¬(TotallySeparatedSpace Circle) :=
  propLogic8 _ _ fact44 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Circle)))
theorem fact47 : TopologyByExample.WeaklyInfiniteDimensionalSpace Circle :=
  propLogic20 _ _ _ fact36 fact15 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (Circle)))
theorem fact48 : ¬(ZeroDimensionalSpace Circle) :=
  propLogic75 _ _ _ _ _ fact2 fact35 fact4 fact20 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (Circle)))
theorem fact49 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CompactCubes := TopologyByExample.CompactCubes.isCompletelyMetrizableSpace
theorem fact50 : BaireSpace TopologyByExample.CompactCubes :=
  propLogic3 _ _ fact49 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.CompactCubes)))
theorem fact51 : CompactSpace TopologyByExample.CompactCubes := TopologyByExample.CompactCubes.compactSpace
theorem fact52 : TopologicalSpace.MetrizableSpace TopologyByExample.CompactCubes :=
  propLogic1 _ _ fact49 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.CompactCubes)))
theorem fact53 : PerfectlyNormalSpace TopologyByExample.CompactCubes :=
  propLogic1 _ _ fact52 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CompactCubes)))
theorem fact54 : CompletelyNormalSpace TopologyByExample.CompactCubes :=
  propLogic3 _ _ fact53 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CompactCubes)))
theorem fact55 : ¬(PreconnectedSpace TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_preconnectedSpace
theorem fact56 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CompactCubes) :=
  propLogic8 _ _ fact55 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CompactCubes)))
theorem fact57 : ¬(ContractibleSpace TopologyByExample.CompactCubes) :=
  propLogic7 _ _ fact56 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.CompactCubes)))
theorem fact58 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.CompactCubes) := TopologyByExample.PolishSpaces.compactCubes_not_countableDenseHomogeneous
theorem fact59 : TopologyByExample.CountableDimensionalSpace TopologyByExample.CompactCubes := TopologyByExample.CompactCubes.countableDimensionalSpace
theorem fact60 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.CompactCubes) := TopologyByExample.PolishSpaces.compactCubes_not_finiteDimensional
theorem fact61 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.CompactCubes) :=
  propLogic7 _ _ fact60 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.CompactCubes)))
theorem fact62 : ¬(LocallyConnectedSpace TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_locallyConnectedSpace
theorem fact63 : ¬(DiscreteTopology TopologyByExample.CompactCubes) :=
  propLogic7 _ _ fact62 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.CompactCubes)))
theorem fact64 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_embeddableInRealLine
theorem fact65 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.CompactCubes) :=
  propLogic8 _ _ fact55 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.CompactCubes)))
theorem fact66 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_hasCountableDispersionSet
theorem fact67 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_hasIsolatedPoint
theorem fact68 : SecondCountableTopology TopologyByExample.CompactCubes := TopologyByExample.CompactCubes.secondCountableTopology
theorem fact69 : LindelofSpace TopologyByExample.CompactCubes :=
  propLogic3 _ _ fact68 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.CompactCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact70 : ¬(∃ o : LinearOrder TopologyByExample.CompactCubes, @OrderTopology TopologyByExample.CompactCubes _ o.toPreorder) := by
  have h89 : (SecondCountableTopology TopologyByExample.CompactCubes) → (∃ o : LinearOrder TopologyByExample.CompactCubes, @OrderTopology TopologyByExample.CompactCubes _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes) := by
    clear * -
    let X : Type _ := TopologyByExample.CompactCubes
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.CompactCubes := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes)
  have h88 : ¬(∃ o : LinearOrder TopologyByExample.CompactCubes, @OrderTopology TopologyByExample.CompactCubes _ o.toPreorder) := propLogic41 (TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes) (∃ o : LinearOrder TopologyByExample.CompactCubes, @OrderTopology TopologyByExample.CompactCubes _ o.toPreorder) (SecondCountableTopology TopologyByExample.CompactCubes) fact68 fact64 h89
  exact h88
theorem fact71 : RegularSpace TopologyByExample.CompactCubes :=
  propLogic1 _ _ fact52 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CompactCubes)))
theorem fact72 : WeaklyLocallyCompactSpace TopologyByExample.CompactCubes :=
  propLogic1 _ _ fact51 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CompactCubes)))
theorem fact73 : LocallyCompactSpace TopologyByExample.CompactCubes :=
  propLogic2 _ _ _ fact71 fact72 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.CompactCubes)))
theorem fact74 : T2Space TopologyByExample.CompactCubes := TopologyByExample.CompactCubes.t2Space
theorem fact75 : SigmaCompactSpace TopologyByExample.CompactCubes :=
  propLogic1 _ _ fact51 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CompactCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition76 : Nonempty TopologyByExample.CompactCubes := by
  have h100 : Nonempty TopologyByExample.CompactCubes := inferInstance
  exact h100
theorem fact77 : ¬(Subsingleton TopologyByExample.CompactCubes) :=
  have _h101 : Nonempty TopologyByExample.CompactCubes := condition76
  propLogic8 _ _ fact67 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.CompactCubes)))
theorem fact78 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CompactCubes) :=
  propLogic80 _ _ _ _ _ fact74 fact50 fact75 fact77 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (TopologyByExample.CompactCubes)))
theorem fact79 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_punctiformSpace
theorem fact80 : ¬(TopologyByExample.RigidSpace TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_rigidSpace
theorem fact81 : T1Space TopologyByExample.CompactCubes :=
  propLogic3 _ _ fact74 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CompactCubes)))
theorem fact82 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CompactCubes) := TopologyByExample.PolishSpaces.compactCubes_not_totallyPathDisconnected
theorem fact83 : ¬(TotallyDisconnectedSpace TopologyByExample.CompactCubes) :=
  propLogic7 _ _ fact82 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.CompactCubes)))
theorem fact84 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CompactCubes) :=
  propLogic81 _ _ _ fact81 fact83 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.CompactCubes)))
theorem fact85 : TopologicalSpace.SeparableSpace TopologyByExample.CompactCubes :=
  propLogic1 _ _ fact68 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CompactCubes)))
theorem fact86 : ¬(TotallySeparatedSpace TopologyByExample.CompactCubes) :=
  propLogic8 _ _ fact83 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CompactCubes)))
theorem fact87 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.CompactCubes :=
  propLogic74 _ _ _ _ fact68 fact54 fact59 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.CompactCubes)))
theorem fact88 : ¬(ZeroDimensionalSpace TopologyByExample.CompactCubes) :=
  propLogic54 _ _ _ fact69 fact61 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.CompactCubes)))
theorem fact89 : ¬(TopologyByExample.AbelianHomeomorphismGroup (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HomeoGroups.halfOpenInterval_not_abelian
theorem fact90 : TopologyByExample.ArcConnectedSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.arcConnectedSpace_halfOpenInterval
theorem fact91 : TopologicalSpace.MetrizableSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.metrizableSpace
theorem fact92 : RegularSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact91 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact93 : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) ∧ WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.sigmaLocallyCompact
theorem fact94 : WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact93 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem fact95 : BaireSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ _ fact92 fact94 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact96 : ¬(CompactSpace (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HalfOpenInterval.not_compactSpace
theorem fact97 : TopologicalSpace.IsCompletelyMetrizableSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ _ fact91 fact94 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact98 : TopologyByExample.PathPreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact90 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact99 : PreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact98 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact100 : TopologyByExample.EmbeddableInRealLine (Set.Ico (0 : ℝ) 1) := TopologyByExample.PolishSpaces.halfOpenInterval_embeddableInRealLine
theorem fact101 : TopologyByExample.CountableDimensionalSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact100 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact102 : TopologyByExample.CWComplexSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.CWManifolds.halfOpenInterval_cwComplexSpace
theorem fact103 : ¬(TopologyByExample.FixedPointProperty (Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.halfOpenInterval_not_fixedPointProperty
theorem fact104 : T2Space (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact91 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact105 : T1Space (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact104 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Set.Ico (0 : ℝ) 1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition106 : Nonempty (Set.Ico (0 : ℝ) 1) := by
  have h138 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  exact h138
theorem fact107 : ¬(Subsingleton (Set.Ico (0 : ℝ) 1)) :=
  have _h139 : Nonempty (Set.Ico (0 : ℝ) 1) := condition106
  propLogic8 _ _ fact103 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact108 : ¬(TopologyByExample.HasIsolatedPoint (Set.Ico (0 : ℝ) 1)) :=
  propLogic42 _ _ _ _ fact99 fact105 fact107 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact109 : ¬(IndiscreteTopology (Set.Ico (0 : ℝ) 1)) :=
  propLogic8 _ _ fact96 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact110 : LocallyCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ _ fact92 fact94 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact111 : LocallyConnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact102 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact112 : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact93 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem fact113 : ¬(TopologyByExample.NowhereLocallyCompactSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic80 _ _ _ _ _ fact104 fact95 fact112 fact107 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact114 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic44 _ _ _ fact98 fact107 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact115 : ¬(TopologyByExample.PunctiformSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic7 _ _ fact114 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact116 : ¬(TopologyByExample.RigidSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic8 _ _ fact89 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact117 : ¬(TopologyByExample.ScatteredSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic17 _ _ _ fact90 fact107 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact118 : SecondCountableTopology (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact100 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact119 : TopologicalSpace.SeparableSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact118 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact120 : ¬(TotallyDisconnectedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic7 _ _ fact114 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact121 : ¬(TotallySeparatedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic8 _ _ fact120 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact122 : ¬(ZeroDimensionalSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic53 _ _ _ fact99 fact109 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact123 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
theorem fact124 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
theorem fact125 : WeaklyLocallyCompactSpace unitInterval :=
  propLogic1 _ _ fact124 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (unitInterval)))
theorem fact126 : TopologicalSpace.IsCompletelyMetrizableSpace unitInterval :=
  propLogic2 _ _ _ fact123 fact125 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (unitInterval)))
theorem fact127 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → unitInterval) :=
  propLogic0 _ _ fact126 («conditional_rule.countable-power-completely-metrizable» (X := (unitInterval)))
theorem fact128 : BaireSpace (ℕ → unitInterval) :=
  propLogic3 _ _ fact127 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → unitInterval)))
theorem fact129 : TopologyByExample.BihomogeneousSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_bihomogeneous
theorem fact130 : CompactSpace (ℕ → unitInterval) :=
  propLogic0 _ _ fact124 («conditional_rule.countable-power-compact» (X := (unitInterval)))
theorem fact131 : TopologyByExample.FixedPointProperty unitInterval := TopologyByExample.PolishSpaces.unitInterval_fixedPointProperty
theorem fact132 : PreconnectedSpace unitInterval :=
  propLogic3 _ _ fact131 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (unitInterval)))
theorem fact133 : PreconnectedSpace (ℕ → unitInterval) :=
  propLogic0 _ _ fact132 («conditional_rule.countable-power-connected» (X := (unitInterval)))
theorem fact134 : ContractibleSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_contractible
theorem fact135 : T2Space unitInterval :=
  propLogic1 _ _ fact123 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
theorem fact136 : TopologyByExample.LocallyArcConnectedSpace unitInterval := TopologyByExample.locallyArcConnectedSpace_unitInterval
theorem fact137 : LocallyPathConnectedSpace unitInterval :=
  propLogic1 _ _ fact136 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (unitInterval)))
theorem fact138 : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous
theorem fact139 : ¬(DiscreteTopology unitInterval) :=
  propLogic8 _ _ fact138 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (unitInterval)))
theorem fact140 : ¬(TopologyByExample.TotallyPathDisconnectedSpace unitInterval) :=
  propLogic15 _ _ _ fact137 fact139 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (unitInterval)))
theorem fact141 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → unitInterval)) :=
  propLogic57 _ _ _ _ _ fact135 fact140 («conditional_rule.countable-power-closed-arc-dimension» (X := (unitInterval)))
theorem fact142 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → unitInterval)) :=
  propLogic58 _ _ _ _ _ fact135 fact140 («conditional_rule.countable-power-closed-arc-dimension» (X := (unitInterval)))
theorem fact143 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → unitInterval)) :=
  propLogic7 _ _ fact142 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → unitInterval)))
theorem fact144 : ¬(TopologyByExample.AbelianHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_abelian
theorem fact145 : ¬(Subsingleton unitInterval) :=
  propLogic8 _ _ fact144 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (unitInterval)))
theorem fact146 : ¬(DiscreteTopology (ℕ → unitInterval)) :=
  propLogic59 _ _ fact145 («conditional_rule.countable-power-discrete» (X := (unitInterval)))
theorem fact147 : ¬(TopologyByExample.EmbeddableInRealLine (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_embeddableInRealLine
theorem fact148 : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_hasCountableDispersionSet
theorem fact149 : TopologyByExample.HomogeneousSpace (ℕ → unitInterval) :=
  propLogic1 _ _ fact129 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ → unitInterval)))
theorem fact150 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → unitInterval)) :=
  propLogic41 _ _ _ fact149 fact146 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → unitInterval)))
theorem fact151 : ¬(∃ o : LinearOrder (ℕ → unitInterval), @OrderTopology (ℕ → unitInterval) _ o.toPreorder) := TopologyByExample.CompactHausdorff.hilbertCube_not_linearlyOrderable
theorem fact152 : TopologyByExample.CWComplexSpace unitInterval := TopologyByExample.CWManifolds.unitInterval_cwComplexSpace
theorem fact153 : LocallyCompactSpace unitInterval :=
  propLogic20 _ _ _ fact152 fact124 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (unitInterval)))
theorem fact154 : LocallyCompactSpace (ℕ → unitInterval) :=
  propLogic11 _ _ _ fact153 fact124 («conditional_rule.countable-power-locally-compact» (X := (unitInterval)))
theorem fact155 : LocallyConnectedSpace unitInterval :=
  propLogic1 _ _ fact152 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (unitInterval)))
theorem fact156 : LocallyConnectedSpace (ℕ → unitInterval) :=
  propLogic11 _ _ _ fact155 fact132 («conditional_rule.countable-power-locally-connected» (X := (unitInterval)))
theorem fact157 : T2Space (ℕ → unitInterval) :=
  propLogic0 _ _ fact135 («conditional_rule.countable-power-t2» (X := (unitInterval)))
theorem fact158 : SigmaCompactSpace (ℕ → unitInterval) :=
  propLogic13 _ _ fact124 («conditional_rule.countable-power-sigma-compact» (X := (unitInterval)))
theorem fact159 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → unitInterval)) :=
  propLogic43 _ _ _ _ _ fact157 fact128 fact158 fact134 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (ℕ → unitInterval)))
theorem fact160 : TopologyByExample.ArcConnectedSpace unitInterval := TopologyByExample.arcConnectedSpace_unitInterval
theorem fact161 : TopologyByExample.PathPreconnectedSpace unitInterval :=
  propLogic1 _ _ fact160 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (unitInterval)))
theorem fact162 : TopologyByExample.PathPreconnectedSpace (ℕ → unitInterval) :=
  propLogic0 _ _ fact161 («conditional_rule.countable-power-path-connected» (X := (unitInterval)))
theorem fact163 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic82 _ _ fact140 («conditional_rule.countable-power-totally-path-disconnected» (X := (unitInterval)))
theorem fact164 : ¬(TopologyByExample.PunctiformSpace (ℕ → unitInterval)) :=
  propLogic7 _ _ fact163 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (ℕ → unitInterval)))
theorem fact165 : ¬(TopologyByExample.RigidSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_rigid
theorem fact166 : ¬(TopologyByExample.ScatteredSpace (ℕ → unitInterval)) :=
  propLogic59 _ _ fact145 («conditional_rule.countable-power-scattered» (X := (unitInterval)))
theorem fact167 : TopologyByExample.EmbeddableInRealLine unitInterval := TopologyByExample.PolishSpaces.unitInterval_embeddableInRealLine
theorem fact168 : SecondCountableTopology unitInterval :=
  propLogic1 _ _ fact167 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (unitInterval)))
theorem fact169 : SecondCountableTopology (ℕ → unitInterval) :=
  propLogic0 _ _ fact168 («conditional_rule.countable-power-second-countable» (X := (unitInterval)))
theorem fact170 : TopologicalSpace.SeparableSpace unitInterval :=
  propLogic55 _ _ fact138 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (unitInterval)) (h1 := h1))
theorem fact171 : TopologicalSpace.SeparableSpace (ℕ → unitInterval) :=
  propLogic0 _ _ fact170 («conditional_rule.countable-power-separable» (X := (unitInterval)))
theorem fact172 : ¬(Subsingleton (ℕ → unitInterval)) :=
  propLogic8 _ _ fact146 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (ℕ → unitInterval)))
theorem fact173 : T1Space unitInterval :=
  propLogic3 _ _ fact135 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (unitInterval)))
theorem fact174 : T1Space (ℕ → unitInterval) :=
  propLogic0 _ _ fact173 («conditional_rule.countable-power-t1» (X := (unitInterval)))
theorem fact175 : ¬(TopologyByExample.PunctiformSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_punctiform
theorem fact176 : ¬(TotallyDisconnectedSpace unitInterval) :=
  propLogic8 _ _ fact175 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (unitInterval)))
theorem fact177 : ¬(TotallyDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic82 _ _ fact176 («conditional_rule.countable-power-totally-disconnected» (X := (unitInterval)))
theorem fact178 : ¬(TotallySeparatedSpace unitInterval) :=
  propLogic8 _ _ fact176 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (unitInterval)))
theorem fact179 : ¬(TotallySeparatedSpace (ℕ → unitInterval)) :=
  propLogic82 _ _ fact178 («conditional_rule.countable-power-totally-separated» (X := (unitInterval)))
theorem fact180 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.not_weaklyInfiniteDimensionalSpace_hilbertCube
theorem fact181 : T0Space unitInterval :=
  propLogic3 _ _ fact173 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (unitInterval)))
theorem fact182 : ¬(ZeroDimensionalSpace unitInterval) :=
  propLogic44 _ _ _ fact181 fact178 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (unitInterval)))
theorem fact183 : ¬(ZeroDimensionalSpace (ℕ → unitInterval)) :=
  propLogic82 _ _ fact182 («conditional_rule.countable-power-zero-dimensional» (X := (unitInterval)))
theorem fact184 : CompactSpace TopologyByExample.PolCompactum := TopologyByExample.polCompactum_compact
theorem fact185 : TopologicalSpace.MetrizableSpace TopologyByExample.PolCompactum := TopologyByExample.polCompactum_metrizable
theorem fact186 : WeaklyLocallyCompactSpace TopologyByExample.PolCompactum :=
  propLogic1 _ _ fact184 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PolCompactum)))
theorem fact187 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PolCompactum :=
  propLogic2 _ _ _ fact185 fact186 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.PolCompactum)))
theorem fact188 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.PolCompactum) := TopologyByExample.polCompactum_not_countableDenseHomogeneous
theorem fact189 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.PolCompactum) := TopologyByExample.polCompactum_not_countableDimensional
theorem fact190 : TopologicalSpace.SeparableSpace TopologyByExample.PolCompactum :=
  propLogic55 _ _ fact188 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.PolCompactum)) (h1 := h1))
theorem fact191 : SecondCountableTopology TopologyByExample.PolCompactum :=
  propLogic5 _ _ _ fact185 fact190 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.PolCompactum)))
theorem fact192 : RegularSpace TopologyByExample.PolCompactum :=
  propLogic1 _ _ fact185 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PolCompactum)))
theorem fact193 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.PolCompactum) :=
  propLogic83 _ _ _ _ fact191 fact192 fact189 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.PolCompactum)))
theorem fact194 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.PolCompactum) :=
  propLogic7 _ _ fact193 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.PolCompactum)))
theorem fact195 : SigmaCompactSpace TopologyByExample.PolCompactum :=
  propLogic1 _ _ fact184 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.PolCompactum)))
theorem fact196 : T2Space TopologyByExample.PolCompactum :=
  propLogic1 _ _ fact185 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.PolCompactum)))
theorem fact197 : T1Space TopologyByExample.PolCompactum :=
  propLogic3 _ _ fact196 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.PolCompactum)))
theorem fact198 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.PolCompactum) :=
  propLogic84 _ _ _ _ _ fact195 fact192 fact197 fact194 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.PolCompactum)))
theorem fact199 : TopologyByExample.HasIsolatedPoint TopologyByExample.PolCompactum := TopologyByExample.polCompactum_hasIsolatedPoint
theorem fact200 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.PolCompactum := TopologyByExample.polCompactum_weaklyInfiniteDimensional
theorem fact201 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact202 : ¬(CompactSpace (ℝ ⊕ ℝ)) :=
  propLogic47 _ _ fact201 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact203 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact204 : TopologicalSpace.IsCompletelyMetrizableSpace (ℝ ⊕ ℝ) :=
  propLogic85 _ _ fact203 fact203 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := (ℝ)))
theorem fact205 : TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ ℝ) := TopologyByExample.PolishSpaces.puncturedOpenInterval_countableDenseHomogeneous
theorem fact206 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact207 : TopologyByExample.CountableDimensionalSpace ℝ :=
  propLogic3 _ _ fact206 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℝ)))
theorem fact208 : TopologyByExample.CountableDimensionalSpace (ℝ ⊕ ℝ) :=
  propLogic85 _ _ fact207 fact207 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := (ℝ)))
theorem fact209 : TopologyByExample.DimAtMostOneSpace ℝ :=
  propLogic3 _ _ fact206 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℝ)))
theorem fact210 : TopologyByExample.DimAtMostOneSpace (ℝ ⊕ ℝ) :=
  propLogic85 _ _ fact209 fact209 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := (ℝ)))
theorem fact211 : TopologyByExample.EmbeddableInRealLine (ℝ ⊕ ℝ) :=
  propLogic85 _ _ fact206 fact206 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := (ℝ)))
theorem fact212 : TopologyByExample.FiniteDimensionalSpace ℝ :=
  propLogic1 _ _ fact209 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℝ)))
theorem fact213 : TopologyByExample.FiniteDimensionalSpace (ℝ ⊕ ℝ) :=
  propLogic85 _ _ fact212 fact212 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := (ℝ)))
theorem fact214 : TopologyByExample.HasCountableDispersionSet ℝ :=
  propLogic1 _ _ fact206 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℝ)))
theorem fact215 : TopologyByExample.HasCountableDispersionSet (ℝ ⊕ ℝ) :=
  propLogic85 _ _ fact214 fact214 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := (ℝ)))
theorem fact216 : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem fact217 : TopologyByExample.BihomogeneousSpace ℝ :=
  propLogic1 _ _ fact216 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ)))
theorem fact218 : TopologyByExample.HomogeneousSpace ℝ :=
  propLogic1 _ _ fact217 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ)))
theorem fact219 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact220 : PreconnectedSpace ℝ :=
  propLogic3 _ _ fact219 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact221 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition222 : Nonempty ℝ := by
  have h312 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h312
theorem fact223 : ¬(Subsingleton ℝ) :=
  have _h313 : Nonempty ℝ := condition222
  propLogic8 _ _ fact221 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact224 : ¬(DiscreteTopology ℝ) :=
  propLogic49 _ _ _ fact220 fact223 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact225 : ¬(TopologyByExample.HasIsolatedPoint ℝ) :=
  propLogic41 _ _ _ fact218 fact224 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℝ)))
theorem fact226 : ¬(TopologyByExample.HasIsolatedPoint (ℝ ⊕ ℝ)) :=
  propLogic50 _ _ fact225 fact225 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := (ℝ)))
theorem fact227 : ∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder := TopologyByExample.PolishSpaces.realLine_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact228 : ∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h319 : (((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ℝ) ∨ (∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℝ
      let Y : Type _ := ℝ
      exact («conditional_rule.sum-linearly-orderable-noncompact» (X := X) (Y := Y) : ((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ℝ) ∨ (∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder)))
    have h318 : ∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder := propLogic86 (CompactSpace ℝ) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) (∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder) fact227 fact227 fact201 fact201 h319
    exact h318
theorem fact229 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact230 : LocallyConnectedSpace ℝ :=
  propLogic3 _ _ fact229 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact231 : LocallyConnectedSpace (ℝ ⊕ ℝ) :=
  propLogic85 _ _ fact230 fact230 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := (ℝ)))
theorem fact232 : ¬(TopologyByExample.NowhereLocallyCompactSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_nowhereLocallyCompact
theorem fact233 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ ⊕ ℝ)) :=
  propLogic47 _ _ fact232 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact234 : ¬(TopologyByExample.PunctiformSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_punctiform
theorem fact235 : ¬(TopologyByExample.PunctiformSpace (ℝ ⊕ ℝ)) :=
  propLogic47 _ _ fact234 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := (ℝ)))
theorem fact236 : SecondCountableTopology ℝ :=
  propLogic1 _ _ fact206 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact237 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic1 _ _ fact236 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (ℝ)))
theorem fact238 : TopologicalSpace.SeparableSpace (ℝ ⊕ ℝ) :=
  propLogic85 _ _ fact237 fact237 («conditional_rule.sum-separable» (X := (ℝ)) (Y := (ℝ)))
theorem fact239 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact240 : T2Space ℝ :=
  propLogic1 _ _ fact239 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact241 : T1Space ℝ :=
  propLogic3 _ _ fact240 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact242 : T1Space (ℝ ⊕ ℝ) :=
  propLogic85 _ _ fact241 fact241 («conditional_rule.sum-t1» (X := (ℝ)) (Y := (ℝ)))
theorem fact243 : ¬(TotallyDisconnectedSpace ℝ) :=
  propLogic8 _ _ fact234 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℝ)))
theorem fact244 : ¬(TotallyDisconnectedSpace (ℝ ⊕ ℝ)) :=
  propLogic47 _ _ fact243 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := (ℝ)))
theorem fact245 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ) :=
  propLogic44 _ _ _ fact219 fact223 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (ℝ)))
theorem fact246 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ ⊕ ℝ)) :=
  propLogic47 _ _ fact245 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := (ℝ)))
theorem fact247 : ¬(TotallySeparatedSpace ℝ) :=
  propLogic8 _ _ fact243 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℝ)))
theorem fact248 : ¬(TotallySeparatedSpace (ℝ ⊕ ℝ)) :=
  propLogic47 _ _ fact247 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact249 : CompletelyNormalSpace ℝ := by
  first
  | infer_instance
  |
    have h355 : (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (CompletelyNormalSpace ℝ) := by
      clear * -
      let X : Type _ := ℝ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℝ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℝ)
    have h354 : CompletelyNormalSpace ℝ := propLogic3 (CompletelyNormalSpace ℝ) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) fact227 h355
    exact h354
theorem fact250 : TopologyByExample.WeaklyInfiniteDimensionalSpace ℝ :=
  propLogic74 _ _ _ _ fact236 fact249 fact207 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℝ)))
theorem fact251 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ ⊕ ℝ) :=
  propLogic85 _ _ fact250 fact250 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := (ℝ)))
theorem fact252 : ¬(IndiscreteTopology ℝ) :=
  propLogic8 _ _ fact201 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact253 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic53 _ _ _ fact220 fact252 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact254 : ¬(ZeroDimensionalSpace (ℝ ⊕ ℝ)) :=
  propLogic47 _ _ fact253 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := (ℝ)))
theorem fact255 : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem fact256 : CompletelyRegularSpace ℝ :=
  propLogic1 _ _ fact216 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℝ)))
theorem fact257 : TopologyByExample.CountableDenseHomogeneousSpace ℝ := TopologyByExample.PolishSpaces.realLine_countableDenseHomogeneous
theorem fact258 : LocallyCompactSpace ℝ :=
  propLogic19 _ _ _ fact220 fact206 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (ℝ)))
theorem fact259 : RegularSpace ℝ :=
  propLogic1 _ _ fact256 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℝ)))
theorem fact260 : ¬(TopologyByExample.RigidSpace ℝ) :=
  propLogic52 _ _ _ fact206 fact234 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (ℝ)) (h2 := h2))
theorem fact261 : ¬(TopologyByExample.ScatteredSpace ℝ) :=
  propLogic17 _ _ _ fact255 fact223 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (ℝ)))
theorem fact262 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact263 : SigmaCompactSpace ℝ :=
  propLogic3 _ _ fact262 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact264 : TopologyByExample.SigmaLocallyFiniteBase ℝ :=
  propLogic1 _ _ fact236 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (ℝ)))
theorem fact265 : TopologyByExample.BihomogeneousSpace TopologyByExample.RealProjectivePlane := TopologyByExample.PolishSpaces.realProjectivePlane_bihomogeneous
theorem fact266 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RealProjectivePlane) := TopologyByExample.HomeoGroups.realProjectivePlane_not_torsion
theorem fact267 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RealProjectivePlane) :=
  propLogic6 _ _ _ fact265 fact266 (fun _ _ ↦ «conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact268 : ¬(TopologyByExample.AsphericalSpace TopologyByExample.RealProjectivePlane) := TopologyByExample.CWManifolds.realProjectivePlane_not_aspherical
theorem fact269 : CompactSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.compactSpace
theorem fact270 : CountablyCompactSpace TopologyByExample.RealProjectivePlane :=
  propLogic1 _ _ fact269 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact271 : TopologicalSpace.MetrizableSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.metrizableSpace
theorem fact272 : RegularSpace TopologyByExample.RealProjectivePlane :=
  propLogic1 _ _ fact271 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact273 : BaireSpace TopologyByExample.RealProjectivePlane :=
  propLogic2 _ _ _ fact270 fact272 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact274 : WeaklyLocallyCompactSpace TopologyByExample.RealProjectivePlane :=
  propLogic1 _ _ fact269 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact275 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RealProjectivePlane :=
  propLogic2 _ _ _ fact271 fact274 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact276 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.pathPreconnectedSpace
theorem fact277 : PreconnectedSpace TopologyByExample.RealProjectivePlane :=
  propLogic3 _ _ fact276 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact278 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.RealProjectivePlane := TopologyByExample.PolishSpaces.realProjectivePlane_finiteDimensional
theorem fact279 : TopologyByExample.CWComplexSpace TopologyByExample.RealProjectivePlane := TopologyByExample.CWManifolds.realProjectivePlane_cwComplexSpace
theorem fact280 : TopologicalSpace.SeparableSpace TopologyByExample.RealProjectivePlane :=
  propLogic20 _ _ _ fact279 fact269 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact281 : SecondCountableTopology TopologyByExample.RealProjectivePlane :=
  propLogic5 _ _ _ fact271 fact280 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact282 : TopologyByExample.CountableDimensionalSpace TopologyByExample.RealProjectivePlane :=
  propLogic25 _ _ _ _ fact278 fact281 fact272 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact283 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RealProjectivePlane) := TopologyByExample.PolishSpaces.realProjectivePlane_not_dimAtMostOne
theorem fact284 : ¬(∃ o : LinearOrder TopologyByExample.RealProjectivePlane, @OrderTopology TopologyByExample.RealProjectivePlane _ o.toPreorder) := TopologyByExample.CompactHausdorff.realProjectivePlane_not_linearlyOrderable
theorem fact285 : ¬(DiscreteTopology TopologyByExample.RealProjectivePlane) :=
  propLogic7 _ _ fact284 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact286 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RealProjectivePlane) := TopologyByExample.PolishSpaces.realProjectivePlane_not_hasCountableDispersionSet
theorem fact287 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RealProjectivePlane) :=
  propLogic7 _ _ fact286 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact288 : TopologyByExample.FixedPointProperty TopologyByExample.RealProjectivePlane := TopologyByExample.PolishSpaces.realProjectivePlane_fixedPointProperty
theorem fact289 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.locallyArcConnectedSpace
theorem fact290 : LocallyCompactSpace TopologyByExample.RealProjectivePlane :=
  propLogic20 _ _ _ fact279 fact269 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact291 : T2Space TopologyByExample.RealProjectivePlane :=
  propLogic1 _ _ fact271 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact292 : NormalSpace TopologyByExample.RealProjectivePlane :=
  propLogic5 _ _ _ fact269 fact291 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact293 : SigmaCompactSpace TopologyByExample.RealProjectivePlane :=
  propLogic1 _ _ fact269 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact294 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RealProjectivePlane) :=
  propLogic43 _ _ _ _ _ fact291 fact273 fact293 fact288 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-fixed-point-property» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact295 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RealProjectivePlane) :=
  propLogic8 _ _ fact268 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-aspherical» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact296 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RealProjectivePlane) :=
  propLogic7 _ _ fact295 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact297 : ¬(TopologyByExample.RigidSpace TopologyByExample.RealProjectivePlane) :=
  propLogic8 _ _ fact267 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact298 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RealProjectivePlane) :=
  propLogic54 _ _ _ fact289 fact285 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact299 : ¬(TotallyDisconnectedSpace TopologyByExample.RealProjectivePlane) :=
  propLogic8 _ _ fact286 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact300 : ¬(TotallySeparatedSpace TopologyByExample.RealProjectivePlane) :=
  propLogic8 _ _ fact299 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact301 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RealProjectivePlane :=
  propLogic20 _ _ _ fact292 fact278 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact302 : ¬(ZeroDimensionalSpace TopologyByExample.RealProjectivePlane) :=
  propLogic75 _ _ _ _ _ fact269 fact291 fact271 fact284 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact303 : TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact304 : CompactSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact305 : WeaklyLocallyCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic1 _ _ fact304 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact306 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic2 _ _ _ fact303 fact305 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact307 : TopologicalSpace.MetrizableSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact308 : CompactSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact309 : WeaklyLocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic1 _ _ fact308 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact310 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2 _ _ _ fact307 fact309 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact311 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic0 _ _ fact310 («conditional_rule.countable-power-completely-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact312 : TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic66 _ _ _ fact306 fact311 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact313 : SecondCountableTopology TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact314 : SecondCountableTopology (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic0 _ _ fact313 («conditional_rule.countable-power-second-countable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact315 : TopologicalSpace.MetrizableSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic0 _ _ fact307 («conditional_rule.countable-power-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact316 : PerfectlyNormalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic1 _ _ fact315 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact317 : CompletelyNormalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic3 _ _ fact316 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact318 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) := TopologyByExample.OpenProblemSpaceProperties.countablePower_pseudoArc_not_weaklyInfiniteDimensional
theorem fact319 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic4 _ _ _ _ fact314 fact317 fact318 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact320 : ¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic68 _ _ _ fact319 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact321 : CompactSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic0 _ _ fact308 («conditional_rule.countable-power-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact322 : T2Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic1 _ _ fact307 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact323 : T2Space (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic0 _ _ fact322 («conditional_rule.countable-power-t2» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact324 : NormalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic5 _ _ _ fact321 fact323 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact325 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic6 _ _ _ fact324 fact318 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact326 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic7 _ _ fact325 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact327 : ¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic68 _ _ _ fact326 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact328 : ¬(LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.SineInsertionConstruction.not_locallyConnectedSpace
theorem fact329 : ¬(DiscreteTopology TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic7 _ _ fact328 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact330 : ¬(DiscreteTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic69 _ _ _ fact329 («conditional_rule.sum-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact331 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.PolishSpaces.sineInsertion_not_embeddableInRealLine
theorem fact332 : ¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic69 _ _ _ fact331 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact333 : ¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic68 _ _ _ fact325 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact334 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PolishSpaces.pseudoArc_not_hasCountableDispersionSet
theorem fact335 : ¬(TotallyDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic8 _ _ fact334 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact336 : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic9 _ _ _ fact335 («conditional_rule.countable-power-not-cds-of-not-td» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact337 : ¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic68 _ _ _ fact336 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact338 : PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact339 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact340 : T1Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic3 _ _ fact339 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact341 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.SineInsertionConstruction.not_biconnected
theorem fact342 : ¬(Subsingleton TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic8 _ _ fact341 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact343 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic42 _ _ _ _ fact338 fact340 fact342 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.SineInsertionConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition344 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := by
  have h488 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h488
theorem fact345 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  have _h489 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition344
  propLogic10 _ _ («conditional_rule.countable-power-nontrivial-clauses» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact346 : ¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic70 _ _ _ fact343 fact345 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact347 : RegularSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic1 _ _ fact303 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact348 : LocallyCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic2 _ _ _ fact347 fact305 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact349 : RegularSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic1 _ _ fact307 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact350 : LocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2 _ _ _ fact349 fact309 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact351 : LocallyCompactSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic11 _ _ _ fact350 fact308 («conditional_rule.countable-power-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact352 : LocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic66 _ _ _ fact348 fact351 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact353 : ¬(LocallyConnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic69 _ _ _ fact328 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact354 : T2Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic1 _ _ fact303 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact355 : CountablyCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic1 _ _ fact304 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact356 : BaireSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic2 _ _ _ fact355 fact347 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact357 : SigmaCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic1 _ _ fact304 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact358 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic80 _ _ _ _ _ fact354 fact356 fact357 fact342 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact359 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic69 _ _ _ fact358 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact360 : SecondCountableTopology TopologyByExample.SineInsertionConstruction.Space := TopologyByExample.SineInsertionConstruction.secondCountableTopology
theorem fact361 : TopologyByExample.HasCountableDispersionSet TopologyByExample.SineInsertionConstruction.Space := TopologyByExample.OpenProblemSpaceProperties.arclessDecomposableContinuum_hasCountableDispersionSet
theorem fact362 : ¬(TotallyDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic53 _ _ _ fact338 fact329 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact363 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic17 _ _ _ fact304 fact362 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact364 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic87 _ _ _ _ _ _ _ _ fact354 fact347 fact360 fact356 fact361 fact363 fact328 (fun _ _ _ _ _ _ h7 ↦ «conditional_rule.homogeneous-baire-cds-not-punctiform-implies-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (h7 := h7))
theorem fact365 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic44 _ _ _ fact338 fact364 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact366 : ¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic69 _ _ _ fact365 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact367 : ¬(TopologyByExample.PunctiformSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic69 _ _ _ fact363 («conditional_rule.sum-punctiform» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact368 : ¬(TopologyByExample.RigidSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  have _h532 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition344
  propLogic12 _ _ («conditional_rule.countable-power-nontrivial-clauses» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact369 : ¬(TopologyByExample.RigidSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic88 _ _ _ fact368 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact370 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic81 _ _ _ fact340 fact362 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact371 : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic69 _ _ _ fact370 («conditional_rule.sum-scattered» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact372 : SecondCountableTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic66 _ _ _ fact360 fact314 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact373 : TopologicalSpace.SeparableSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic1 _ _ fact360 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact374 : TopologicalSpace.SeparableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic1 _ _ fact313 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact375 : TopologicalSpace.SeparableSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic0 _ _ fact374 («conditional_rule.countable-power-separable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact376 : TopologicalSpace.SeparableSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic66 _ _ _ fact373 fact375 («conditional_rule.sum-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact377 : SigmaCompactSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic13 _ _ fact308 («conditional_rule.countable-power-sigma-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact378 : SigmaCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic66 _ _ _ fact357 fact377 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact379 : ¬(TotallyDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic69 _ _ _ fact362 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact380 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PseudoArcConstruction.totallyPathDisconnectedSpace
theorem fact381 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic0 _ _ fact380 («conditional_rule.countable-power-totally-path-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact382 : TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic66 _ _ _ fact339 fact381 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact383 : ¬(TotallySeparatedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic8 _ _ fact362 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact384 : ¬(TotallySeparatedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic69 _ _ _ fact383 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact385 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic68 _ _ _ fact318 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact386 : ¬(ZeroDimensionalSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic46 _ _ _ _ fact360 fact340 fact331 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact387 : ¬(ZeroDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic69 _ _ _ fact386 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact388 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact389 : ¬(Finite ℕ) :=
  have h573 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h573
  (by
    let X := ℕ
    let h_infinite := h573
    exact (Infinite.not_finite))
theorem fact390 : ¬(CompactSpace ℕ) :=
  propLogic6 _ _ _ fact388 fact389 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact391 : ¬(CompactSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic76 _ _ _ fact390 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact392 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact393 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic3 _ _ fact392 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem fact394 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic0 _ _ fact393 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
theorem fact395 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogic3 _ _ fact388 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
theorem fact396 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic89 _ _ _ fact394 fact395 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition397 : Nonempty (ℕ → Bool) := by
  have h586 : Nonempty (ℕ → Bool) := inferInstance
  exact h586
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition398 : Nonempty ℕ := by
  have h589 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h589
  have h588 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h589
    exact (inferInstance))
  exact h588
theorem fact399 : ¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  have _h587 : Nonempty (ℕ → Bool) := condition397
  have _h590 : Nonempty ℕ := condition398
  propLogic90 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact400 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  have _h594 : Nonempty (ℕ → Bool) := condition397
  have _h595 : Nonempty ℕ := condition398
  propLogic90 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact401 : ¬(ContractibleSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic7 _ _ fact400 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → Bool) ⊕ (ℕ))))
theorem fact402 : Finite Bool :=
  have h603 : Finite Bool := inferInstance
  let : Finite Bool := h603
  (by
    let X := Bool
    let h_finite := h603
    exact (inferInstance))
theorem fact403 : CompactSpace Bool :=
  propLogic3 _ _ fact402 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact404 : CompactSpace (ℕ → Bool) :=
  propLogic0 _ _ fact403 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact405 : ZeroDimensionalSpace Bool :=
  propLogic1 _ _ fact392 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact406 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic0 _ _ fact405 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact407 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact408 : SecondCountableTopology Bool :=
  propLogic1 _ _ fact407 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact409 : SecondCountableTopology (ℕ → Bool) :=
  propLogic0 _ _ fact408 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact410 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic1 _ _ fact392 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact411 : T2Space Bool :=
  propLogic1 _ _ fact410 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact412 : T1Space Bool :=
  propLogic3 _ _ fact411 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact413 : T1Space (ℕ → Bool) :=
  propLogic0 _ _ fact412 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact414 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact415 : TopologyByExample.BihomogeneousSpace Bool :=
  propLogic1 _ _ fact414 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Bool)))
theorem fact416 : TopologyByExample.HomogeneousSpace Bool :=
  propLogic1 _ _ fact415 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Bool)))
theorem fact417 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic1 _ _ fact416 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
theorem fact418 : ¬(Subsingleton Bool) :=
  have h631 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h631
  (by
    let X := Bool
    let h_nontrivial := h631
    exact (not_subsingleton X))
theorem fact419 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic59 _ _ fact418 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact420 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic41 _ _ _ fact417 fact419 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
theorem fact421 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) :=
  have _h634 : Nonempty (ℕ → Bool) := condition397
  propLogic67 _ _ _ _ _ _ fact404 fact406 fact409 fact413 fact420 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (ℕ → Bool)) (h5 := h5))
theorem fact422 : TopologyByExample.CountableDenseHomogeneousSpace ℕ :=
  propLogic3 _ _ fact388 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (ℕ)))
theorem fact423 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic77 _ _ _ fact421 fact422 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact424 : TopologyByExample.EmbeddableInRealLine (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_embeddableInRealLine
theorem fact425 : TopologyByExample.CountableDimensionalSpace (ℕ → Bool) :=
  propLogic3 _ _ fact424 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ → Bool)))
theorem fact426 : Countable ℕ :=
  have h644 : Countable ℕ := inferInstance
  let : Countable ℕ := h644
  (by
    let X := ℕ
    let h_countable := h644
    exact (inferInstance))
theorem fact427 : TopologyByExample.CountableDimensionalSpace ℕ :=
  propLogic1 _ _ fact426 (fun _ ↦ «conditional_rule.countable-implies-countable-dimensional» (X := (ℕ)))
theorem fact428 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic89 _ _ _ fact425 fact427 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact429 : TopologyByExample.DimAtMostOneSpace (ℕ → Bool) :=
  propLogic3 _ _ fact424 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ → Bool)))
theorem fact430 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact431 : TopologyByExample.DimAtMostOneSpace ℕ :=
  propLogic3 _ _ fact430 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ)))
theorem fact432 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic89 _ _ _ fact429 fact431 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact433 : ¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic78 _ _ _ fact419 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact434 : TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic89 _ _ _ fact424 fact430 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact435 : TopologyByExample.FiniteDimensionalSpace (ℕ → Bool) :=
  propLogic1 _ _ fact429 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → Bool)))
theorem fact436 : TopologyByExample.FiniteDimensionalSpace ℕ :=
  propLogic1 _ _ fact431 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ)))
theorem fact437 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic89 _ _ _ fact435 fact436 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact438 : ¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic8 _ _ fact399 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → Bool) ⊕ (ℕ))))
theorem fact439 : TopologyByExample.HasCountableDispersionSet (ℕ → Bool) :=
  propLogic1 _ _ fact424 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℕ → Bool)))
theorem fact440 : TopologyByExample.HasCountableDispersionSet ℕ :=
  propLogic1 _ _ fact426 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (ℕ)))
theorem fact441 : TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic89 _ _ _ fact439 fact440 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact442 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic1 _ _ fact388 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact443 : TopologyByExample.AdmitsTopologicalGroupStructure ℕ := TopologyByExample.PolishSpaces.nat_admitsTopologicalGroupStructure
theorem fact444 : TopologyByExample.HasIsolatedPoint ℕ :=
  propLogic16 _ _ _ fact442 fact443 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (ℕ)) (h2 := h2))
theorem fact445 : TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic91 _ _ _ fact444 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact446 : ZeroDimensionalSpace ℕ :=
  propLogic1 _ _ fact388 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact447 : ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic89 _ _ _ fact406 fact446 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact448 : SecondCountableTopology ℕ :=
  propLogic1 _ _ fact430 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact449 : SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic89 _ _ _ fact409 fact448 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact450 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic1 _ _ fact388 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact451 : T2Space ℕ :=
  propLogic1 _ _ fact450 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact452 : T1Space ℕ :=
  propLogic3 _ _ fact451 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact453 : T1Space ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic89 _ _ _ fact413 fact452 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact454 : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h694 : (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ))) → (SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ))) → (T1Space ((ℕ → Bool) ⊕ (ℕ))) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder) := by
      clear * -
      let X : Type _ := (ℕ → Bool) ⊕ (ℕ)
      intro h1 h2 h3
      let : ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ)) := h1
      let : SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ)) := h2
      let : T1Space ((ℕ → Bool) ⊕ (ℕ)) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder)
    have h677 : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder := propLogic92 (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder) (SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ))) (T1Space ((ℕ → Bool) ⊕ (ℕ))) (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ))) fact447 fact449 fact453 h694
    exact h677
theorem fact455 : AlexandrovDiscrete Bool :=
  propLogic3 _ _ fact402 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Bool)))
theorem fact456 : LocallyCompactSpace Bool :=
  propLogic1 _ _ fact455 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Bool)))
theorem fact457 : LocallyCompactSpace (ℕ → Bool) :=
  propLogic11 _ _ _ fact456 fact403 («conditional_rule.countable-power-locally-compact» (X := (Bool)))
theorem fact458 : LocallyConnectedSpace ℕ :=
  propLogic1 _ _ fact388 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact459 : LocallyCompactSpace ℕ :=
  propLogic14 _ _ _ fact458 fact430 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (ℕ)))
theorem fact460 : LocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic89 _ _ _ fact457 fact459 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact461 : ¬(PreconnectedSpace Bool) :=
  propLogic6 _ _ _ fact392 fact418 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact462 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic72 _ _ _ fact461 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
theorem fact463 : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic78 _ _ _ fact462 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact464 : T2Space (ℕ → Bool) :=
  propLogic0 _ _ fact411 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact465 : BaireSpace (ℕ → Bool) :=
  propLogic3 _ _ fact394 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → Bool)))
theorem fact466 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic13 _ _ fact403 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
theorem fact467 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
theorem fact468 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → Bool)) :=
  propLogic93 _ _ _ _ _ fact464 fact465 fact466 fact467 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-groupable» (X := (ℕ → Bool)))
theorem fact469 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic78 _ _ _ fact468 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact470 : TopologicalSpace.SeparableSpace Bool :=
  propLogic1 _ _ fact408 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact471 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic0 _ _ fact470 («conditional_rule.countable-power-separable» (X := (Bool)))
theorem fact472 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic1 _ _ fact426 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact473 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic89 _ _ _ fact471 fact472 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact474 : SigmaCompactSpace ℕ :=
  propLogic1 _ _ fact426 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ)))
theorem fact475 : SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic89 _ _ _ fact466 fact474 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact476 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic3 _ _ fact392 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact477 : TotallyDisconnectedSpace Bool :=
  propLogic79 _ _ _ _ fact403 fact407 fact476 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact478 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic0 _ _ fact477 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
theorem fact479 : T0Space ℕ :=
  propLogic1 _ _ fact442 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact480 : TotallySeparatedSpace ℕ :=
  propLogic14 _ _ _ fact446 fact479 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem fact481 : TotallyDisconnectedSpace ℕ :=
  propLogic3 _ _ fact480 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem fact482 : TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic89 _ _ _ fact478 fact481 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact483 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact484 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h752 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * -
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h751 : CompletelyNormalSpace (ℕ → Bool) := propLogic3 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact483 h752
    exact h751
theorem fact485 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → Bool) :=
  propLogic74 _ _ _ _ fact409 fact484 fact425 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → Bool)))
theorem fact486 : TopologyByExample.FullyT4Space ℕ :=
  propLogic1 _ _ fact388 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (ℕ)))
theorem fact487 : NormalSpace ℕ :=
  propLogic1 _ _ fact486 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (ℕ)))
theorem fact488 : TopologyByExample.WeaklyInfiniteDimensionalSpace ℕ :=
  propLogic20 _ _ _ fact487 fact436 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (ℕ)))
theorem fact489 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic89 _ _ _ fact485 fact488 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact490 : CompactSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic89 _ _ _ fact404 fact403 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact491 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic89 _ _ _ fact394 fact393 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact492 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic77 _ _ _ fact421 fact476 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact493 : TopologyByExample.ScatteredSpace Bool :=
  propLogic1 _ _ fact392 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact494 : TopologyByExample.HasIsolatedPoint Bool :=
  propLogic16 _ _ _ fact493 fact414 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (Bool)) (h2 := h2))
theorem fact495 : TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic91 _ _ _ fact494 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact496 : LocallyCompactSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic89 _ _ _ fact457 fact456 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact497 : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic78 _ _ _ fact462 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact498 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic89 _ _ _ fact471 fact470 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact499 : SigmaCompactSpace Bool :=
  propLogic1 _ _ fact403 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Bool)))
theorem fact500 : SigmaCompactSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic89 _ _ _ fact466 fact499 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (Bool)))
end TopologyByExample.Slices.PolishSpaces.Witnesses.Shared01
