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
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.DisjointCubes
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.RSWPol
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealPower
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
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
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
import TopologyByExample.Theorems.DiscreteNaturalsPower
public import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.Door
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
public import TopologyByExample.Theorems.PolishSpacesClassic2
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesGlue
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PolishSpacesPseudoArc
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
theorem fact2 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact3 : CountablyCompactSpace Circle :=
  propLogic4 _ _ fact2 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Circle)))
theorem fact4 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem fact5 : RegularSpace Circle :=
  propLogic4 _ _ fact4 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Circle)))
theorem fact6 : BaireSpace Circle :=
  propLogic9 _ _ _ fact3 fact5 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (Circle)))
theorem fact7 : TopologyByExample.BihomogeneousSpace Circle :=
  propLogic4 _ _ fact0 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Circle)))
theorem fact8 : WeaklyLocallyCompactSpace Circle :=
  propLogic4 _ _ fact2 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Circle)))
theorem fact9 : TopologicalSpace.IsCompletelyMetrizableSpace Circle :=
  propLogic9 _ _ _ fact4 fact8 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (Circle)))
theorem fact10 : TopologyByExample.PathPreconnectedSpace Circle :=
  propLogic4 _ _ fact1 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Circle)))
theorem fact11 : PreconnectedSpace Circle :=
  propLogic2 _ _ fact10 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Circle)))
theorem fact12 : ¬(ContractibleSpace Circle) := TopologyByExample.PolishSpaces.circle_not_contractible
theorem fact13 : TopologyByExample.CountableDenseHomogeneousSpace Circle := TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous
theorem fact14 : TopologyByExample.DimAtMostOneSpace Circle := TopologyByExample.CWManifolds.circle_dimAtMostOne
theorem fact15 : TopologyByExample.FiniteDimensionalSpace Circle :=
  propLogic4 _ _ fact14 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Circle)))
theorem fact16 : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
theorem fact17 : TopologicalSpace.SeparableSpace Circle :=
  propLogic32 _ _ _ fact16 fact2 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (Circle)))
theorem fact18 : SecondCountableTopology Circle :=
  propLogic38 _ _ _ fact4 fact17 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (Circle)))
theorem fact19 : TopologyByExample.CountableDimensionalSpace Circle :=
  propLogic40 _ _ _ _ fact15 fact18 fact5 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (Circle)))
theorem fact20 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
theorem fact21 : ¬(DiscreteTopology Circle) :=
  propLogic6 _ _ fact20 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (Circle)))
theorem fact22 : ¬(TopologyByExample.EmbeddableInRealLine Circle) := TopologyByExample.PolishSpaces.circle_not_embeddableInRealLine
theorem fact23 : TopologyByExample.EulerCharacteristicZeroSpace Circle := TopologyByExample.CWManifolds.circle_eulerCharacteristicZero
theorem fact24 : ¬(TopologyByExample.TorsionHomeomorphismGroup Circle) := TopologyByExample.HomeoGroups.circle_not_torsion
theorem fact25 : ¬(TopologyByExample.FiniteHomeomorphismGroup Circle) :=
  propLogic6 _ _ fact24 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition26 : Nonempty Circle := by
  have h31 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h31
theorem fact27 : ¬(Subsingleton Circle) :=
  have _h32 : Nonempty Circle := condition26
  propLogic5 _ _ fact12 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (Circle)))
theorem fact28 : ¬(TopologyByExample.FixedPointProperty Circle) :=
  propLogic22 _ _ _ fact0 fact27 (fun _ _ ↦ «conditional_rule.admits-topological-group-structure-fixed-point-property-implies-subsingleton» (X := (Circle)))
theorem fact29 : TopologyByExample.HasCountableDispersionSet Circle := TopologyByExample.PolishSpaces.circle_hasCountableDispersionSet
theorem fact30 : TopologyByExample.HomogeneousSpace Circle :=
  propLogic4 _ _ fact7 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Circle)))
theorem fact31 : ¬(TopologyByExample.HasIsolatedPoint Circle) :=
  propLogic20 _ _ _ fact30 fact21 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (Circle)))
theorem fact32 : TopologyByExample.LocallyArcConnectedSpace Circle := TopologyByExample.locallyArcConnectedSpace_circle
theorem fact33 : LocallyCompactSpace Circle :=
  propLogic32 _ _ _ fact16 fact2 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (Circle)))
theorem fact34 : LocallyConnectedSpace Circle :=
  propLogic4 _ _ fact16 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Circle)))
theorem fact35 : T2Space Circle :=
  propLogic4 _ _ fact4 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem fact36 : NormalSpace Circle :=
  propLogic38 _ _ _ fact2 fact35 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (Circle)))
theorem fact37 : ¬(TopologyByExample.NowhereLocallyCompactSpace Circle) := TopologyByExample.PolishSpaces.circle_not_nowhereLocallyCompact
theorem fact38 : PerfectlyNormalSpace Circle :=
  propLogic4 _ _ fact4 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (Circle)))
theorem fact39 : ¬(TopologyByExample.PunctiformSpace Circle) := TopologyByExample.PolishSpaces.circle_not_punctiform
theorem fact40 : ¬(TopologyByExample.RigidSpace Circle) :=
  propLogic5 _ _ fact25 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (Circle)))
theorem fact41 : ¬(TopologyByExample.ScatteredSpace Circle) :=
  propLogic52 _ _ _ fact32 fact21 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (Circle)))
theorem fact42 : SigmaCompactSpace Circle :=
  propLogic4 _ _ fact2 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Circle)))
theorem fact43 : T1Space Circle :=
  propLogic2 _ _ fact35 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
theorem fact44 : ¬(TotallyDisconnectedSpace Circle) :=
  propLogic5 _ _ fact39 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (Circle)))
theorem fact45 : ¬(TopologyByExample.TotallyPathDisconnectedSpace Circle) :=
  have _h60 : Nonempty Circle := condition26
  propLogic74 _ _ fact23 (fun _ ↦ «conditional_rule.nonempty-totally-path-disconnected-implies-not-euler-characteristic-zero» (X := (Circle)))
theorem fact46 : ¬(TotallySeparatedSpace Circle) :=
  propLogic5 _ _ fact44 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Circle)))
theorem fact47 : TopologyByExample.WeaklyInfiniteDimensionalSpace Circle :=
  propLogic32 _ _ _ fact36 fact15 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (Circle)))
theorem fact48 : ¬(ZeroDimensionalSpace Circle) :=
  propLogic75 _ _ _ _ _ fact2 fact35 fact4 fact20 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (Circle)))
theorem fact49 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CompactCubes := TopologyByExample.CompactCubes.isCompletelyMetrizableSpace
theorem fact50 : BaireSpace TopologyByExample.CompactCubes :=
  propLogic2 _ _ fact49 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.CompactCubes)))
theorem fact51 : CompactSpace TopologyByExample.CompactCubes := TopologyByExample.CompactCubes.compactSpace
theorem fact52 : TopologicalSpace.MetrizableSpace TopologyByExample.CompactCubes :=
  propLogic4 _ _ fact49 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.CompactCubes)))
theorem fact53 : PerfectlyNormalSpace TopologyByExample.CompactCubes :=
  propLogic4 _ _ fact52 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CompactCubes)))
theorem fact54 : CompletelyNormalSpace TopologyByExample.CompactCubes :=
  propLogic2 _ _ fact53 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CompactCubes)))
theorem fact55 : ¬(PreconnectedSpace TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_preconnectedSpace
theorem fact56 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CompactCubes) :=
  propLogic5 _ _ fact55 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CompactCubes)))
theorem fact57 : ¬(ContractibleSpace TopologyByExample.CompactCubes) :=
  propLogic6 _ _ fact56 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.CompactCubes)))
theorem fact58 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.CompactCubes) := TopologyByExample.PolishSpaces.compactCubes_not_countableDenseHomogeneous
theorem fact59 : TopologyByExample.CountableDimensionalSpace TopologyByExample.CompactCubes := TopologyByExample.CompactCubes.countableDimensionalSpace
theorem fact60 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.CompactCubes) := TopologyByExample.PolishSpaces.compactCubes_not_finiteDimensional
theorem fact61 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.CompactCubes) :=
  propLogic6 _ _ fact60 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.CompactCubes)))
theorem fact62 : ¬(LocallyConnectedSpace TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_locallyConnectedSpace
theorem fact63 : ¬(DiscreteTopology TopologyByExample.CompactCubes) :=
  propLogic6 _ _ fact62 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.CompactCubes)))
theorem fact64 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_embeddableInRealLine
theorem fact65 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.CompactCubes) :=
  propLogic5 _ _ fact55 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.CompactCubes)))
theorem fact66 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_hasCountableDispersionSet
theorem fact67 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_hasIsolatedPoint
theorem fact68 : SecondCountableTopology TopologyByExample.CompactCubes := TopologyByExample.CompactCubes.secondCountableTopology
theorem fact69 : LindelofSpace TopologyByExample.CompactCubes :=
  propLogic2 _ _ fact68 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.CompactCubes)))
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
  have h88 : ¬(∃ o : LinearOrder TopologyByExample.CompactCubes, @OrderTopology TopologyByExample.CompactCubes _ o.toPreorder) := propLogic20 (TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes) (∃ o : LinearOrder TopologyByExample.CompactCubes, @OrderTopology TopologyByExample.CompactCubes _ o.toPreorder) (SecondCountableTopology TopologyByExample.CompactCubes) fact68 fact64 h89
  exact h88
theorem fact71 : RegularSpace TopologyByExample.CompactCubes :=
  propLogic4 _ _ fact52 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CompactCubes)))
theorem fact72 : WeaklyLocallyCompactSpace TopologyByExample.CompactCubes :=
  propLogic4 _ _ fact51 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CompactCubes)))
theorem fact73 : LocallyCompactSpace TopologyByExample.CompactCubes :=
  propLogic9 _ _ _ fact71 fact72 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.CompactCubes)))
theorem fact74 : T2Space TopologyByExample.CompactCubes := TopologyByExample.CompactCubes.t2Space
theorem fact75 : SigmaCompactSpace TopologyByExample.CompactCubes :=
  propLogic4 _ _ fact51 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CompactCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition76 : Nonempty TopologyByExample.CompactCubes := by
  have h100 : Nonempty TopologyByExample.CompactCubes := inferInstance
  exact h100
theorem fact77 : ¬(Subsingleton TopologyByExample.CompactCubes) :=
  have _h101 : Nonempty TopologyByExample.CompactCubes := condition76
  propLogic5 _ _ fact67 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.CompactCubes)))
theorem fact78 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CompactCubes) :=
  propLogic60 _ _ _ _ _ fact74 fact50 fact75 fact77 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (TopologyByExample.CompactCubes)))
theorem fact79 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_punctiformSpace
theorem fact80 : ¬(TopologyByExample.RigidSpace TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_rigidSpace
theorem fact81 : T1Space TopologyByExample.CompactCubes :=
  propLogic2 _ _ fact74 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CompactCubes)))
theorem fact82 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CompactCubes) := TopologyByExample.PolishSpaces.compactCubes_not_totallyPathDisconnected
theorem fact83 : ¬(TotallyDisconnectedSpace TopologyByExample.CompactCubes) :=
  propLogic6 _ _ fact82 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.CompactCubes)))
theorem fact84 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CompactCubes) :=
  propLogic64 _ _ _ fact81 fact83 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.CompactCubes)))
theorem fact85 : TopologicalSpace.SeparableSpace TopologyByExample.CompactCubes :=
  propLogic4 _ _ fact68 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CompactCubes)))
theorem fact86 : ¬(TotallySeparatedSpace TopologyByExample.CompactCubes) :=
  propLogic5 _ _ fact83 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CompactCubes)))
theorem fact87 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.CompactCubes :=
  propLogic19 _ _ _ _ fact68 fact54 fact59 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.CompactCubes)))
theorem fact88 : ¬(ZeroDimensionalSpace TopologyByExample.CompactCubes) :=
  propLogic52 _ _ _ fact69 fact61 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.CompactCubes)))
theorem fact89 : CompactSpace (OnePoint (ℕ)) :=
  propLogic76 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
theorem fact90 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact91 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic4 _ _ fact90 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact92 : T2Space ℕ :=
  propLogic4 _ _ fact91 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact93 : WeaklyLocallyCompactSpace ℕ :=
  propLogic4 _ _ fact90 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
theorem fact94 : RegularSpace (OnePoint (ℕ)) :=
  propLogic77 _ _ _ _ fact92 fact93 («conditional_rule.one-point-compactification-regular-iff» (X := (ℕ)))
theorem fact95 : T2Space (OnePoint (ℕ)) :=
  propLogic78 _ _ _ fact92 fact93 («conditional_rule.one-point-compactification-t2» (X := (ℕ)))
theorem fact96 : Countable ℕ :=
  have h136 : Countable ℕ := inferInstance
  let : Countable ℕ := h136
  (by
    let X := ℕ
    let h_countable := h136
    exact (inferInstance))
theorem fact97 : TopologyByExample.EmbeddableInRealLine (OnePoint (ℕ)) :=
  propLogic79 _ _ _ _ _ _ _ _ fact90 fact96 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem fact98 : SecondCountableTopology (OnePoint (ℕ)) :=
  propLogic4 _ _ fact97 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (OnePoint (ℕ))))
theorem fact99 : TopologicalSpace.MetrizableSpace (OnePoint (ℕ)) :=
  propLogic40 _ _ _ _ fact94 fact95 fact98 (fun _ _ _ ↦ «conditional_rule.regular-t2-second-countable-implies-metrizable» (X := (OnePoint (ℕ))))
theorem fact100 : WeaklyLocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic4 _ _ fact89 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint (ℕ))))
theorem fact101 : TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint (ℕ)) :=
  propLogic9 _ _ _ fact99 fact100 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (OnePoint (ℕ))))
theorem fact102 : TopologyByExample.KCSpace ℕ :=
  propLogic2 _ _ fact92 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ)))
theorem fact103 : LocallyConnectedSpace ℕ :=
  propLogic4 _ _ fact90 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact104 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact105 : LocallyCompactSpace ℕ :=
  propLogic14 _ _ _ fact103 fact104 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (ℕ)))
theorem fact106 : TopologyByExample.CoreCompactSpace ℕ :=
  propLogic2 _ _ fact105 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (ℕ)))
theorem fact107 : TopologyByExample.CoreCompactSpace (OnePoint (ℕ)) :=
  propLogic80 _ _ _ _ fact102 fact106 («conditional_rule.one-point-compactification-core-compact» (X := (ℕ)))
theorem fact108 : Countable (OnePoint (ℕ)) :=
  propLogic81 _ _ fact96 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
theorem fact109 : TopologyByExample.CountableDimensionalSpace ℕ :=
  propLogic4 _ _ fact96 (fun _ ↦ «conditional_rule.countable-implies-countable-dimensional» (X := (ℕ)))
theorem fact110 : TopologyByExample.CountableDimensionalSpace (OnePoint (ℕ)) :=
  propLogic82 _ _ fact109 («conditional_rule.one-point-compactification-countable-dimensional» (X := (ℕ)))
theorem fact111 : TopologyByExample.DimAtMostOneSpace ℕ :=
  propLogic2 _ _ fact104 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ)))
theorem fact112 : TopologyByExample.DimAtMostOneSpace (OnePoint (ℕ)) :=
  propLogic83 _ _ _ _ fact92 fact93 fact111 («conditional_rule.one-point-compactification-dim-at-most-one» (X := (ℕ)))
theorem fact113 : ¬(Finite ℕ) :=
  have h166 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h166
  (by
    let X := ℕ
    let h_infinite := h166
    exact (Infinite.not_finite))
theorem fact114 : ¬(CompactSpace ℕ) :=
  propLogic0 _ _ _ fact90 fact113 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact115 : ¬(DiscreteTopology (OnePoint (ℕ))) :=
  propLogic23 _ _ fact114 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
theorem fact116 : TopologyByExample.FiniteDimensionalSpace ℕ :=
  propLogic4 _ _ fact111 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ)))
theorem fact117 : TopologyByExample.FiniteDimensionalSpace (OnePoint (ℕ)) :=
  propLogic2 _ _ fact116 (fun _ ↦ «conditional_rule.one-point-compactification-finite-dimensional» (X := (ℕ)))
theorem fact118 : TopologyByExample.HasCountableDispersionSet ℕ :=
  propLogic4 _ _ fact96 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (ℕ)))
theorem fact119 : TopologyByExample.HasCountableDispersionSet (OnePoint (ℕ)) :=
  propLogic84 _ _ _ _ _ _ _ _ fact118 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem fact120 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic4 _ _ fact90 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact121 : TopologyByExample.ScatteredSpace (OnePoint (ℕ)) :=
  propLogic81 _ _ fact120 («conditional_rule.one-point-compactification-scattered» (X := (ℕ)))
theorem fact122 : ¬(TopologyByExample.NowhereLocallyCompactSpace (OnePoint (ℕ))) :=
  propLogic85 _ _ _ _ _ _ _ _ («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem fact123 : TopologyByExample.HasIsolatedPoint (OnePoint (ℕ)) :=
  propLogic86 _ _ _ fact121 fact122 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-nowhere-locally-compact» (X := (OnePoint (ℕ))) (h2 := h2))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact124 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h186 : (((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℕ
      exact («conditional_rule.one-point-compactification-countable-discrete-linearly-orderable» (X := X) : ((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder)))
    have h185 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := propLogic87 (Countable ℕ) (DiscreteTopology ℕ) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) fact96 fact90 h186
    exact h185
theorem fact125 : TopologyByExample.SoberSpace (OnePoint (ℕ)) :=
  propLogic88 _ _ _ _ _ _ _ _ _ _ fact92 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℕ)))
theorem fact126 : LocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic14 _ _ _ fact125 fact107 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (OnePoint (ℕ))))
theorem fact127 : T1Space ℕ :=
  propLogic2 _ _ fact92 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact128 : T1Space (OnePoint (ℕ)) :=
  propLogic81 _ _ fact127 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
theorem fact129 : TotallyDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic18 _ _ _ fact121 fact128 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (ℕ))))
theorem fact130 : ¬(LocallyConnectedSpace (OnePoint (ℕ))) :=
  propLogic89 _ _ _ fact129 fact115 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (OnePoint (ℕ))))
theorem fact131 : NormalSpace (OnePoint (ℕ)) :=
  propLogic77 _ _ _ _ fact92 fact93 («conditional_rule.one-point-compactification-normal» (X := (ℕ)))
theorem fact132 : TopologyByExample.PunctiformSpace (OnePoint (ℕ)) :=
  propLogic2 _ _ fact129 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (OnePoint (ℕ))))
theorem fact133 : ¬(TopologyByExample.RigidSpace (OnePoint (ℕ))) :=
  propLogic90 _ _ _ _ fact121 fact128 fact115 (fun _ _ _ ↦ «conditional_rule.scattered-t1-rigid-implies-discrete» (X := (OnePoint (ℕ))))
theorem fact134 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic4 _ _ fact96 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact135 : TopologicalSpace.SeparableSpace (OnePoint (ℕ)) :=
  propLogic81 _ _ fact134 («conditional_rule.one-point-compactification-separable» (X := (ℕ)))
theorem fact136 : SigmaCompactSpace (OnePoint (ℕ)) :=
  propLogic4 _ _ fact89 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (OnePoint (ℕ))))
theorem fact137 : T0Space ℕ :=
  propLogic4 _ _ fact120 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact138 : T0Space (OnePoint (ℕ)) :=
  propLogic81 _ _ fact137 («conditional_rule.one-point-compactification-t0» (X := (ℕ)))
theorem fact139 : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic18 _ _ _ fact108 fact128 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (OnePoint (ℕ))))
theorem fact140 : ZeroDimensionalSpace ℕ :=
  propLogic4 _ _ fact90 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact141 : ZeroDimensionalSpace (OnePoint (ℕ)) :=
  propLogic91 _ _ _ fact140 fact93 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (ℕ)))
theorem fact142 : TotallySeparatedSpace (OnePoint (ℕ)) :=
  propLogic14 _ _ _ fact141 fact138 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (OnePoint (ℕ))))
theorem fact143 : TopologyByExample.FullyT4Space ℕ :=
  propLogic4 _ _ fact90 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (ℕ)))
theorem fact144 : NormalSpace ℕ :=
  propLogic4 _ _ fact143 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (ℕ)))
theorem fact145 : TopologyByExample.WeaklyInfiniteDimensionalSpace ℕ :=
  propLogic32 _ _ _ fact144 fact116 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (ℕ)))
theorem fact146 : TopologyByExample.WeaklyInfiniteDimensionalSpace (OnePoint (ℕ)) :=
  propLogic92 _ _ _ _ fact92 fact93 fact145 («conditional_rule.one-point-compactification-weakly-infinite-dimensional» (X := (ℕ)))
theorem fact147 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition148 : Nonempty ℝ := by
  have h232 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h232
theorem fact149 : ¬(CompactSpace (ℝ × ℝ)) :=
  have _h233 : Nonempty ℝ := condition148
  have _h234 : Nonempty ℝ := condition148
  propLogic44 _ _ fact147 («conditional_rule.product-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact150 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact151 : TopologicalSpace.IsCompletelyMetrizableSpace (ℝ × ℝ) :=
  propLogic72 _ _ fact150 fact150 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact152 : TopologyByExample.CountableDenseHomogeneousSpace (ℝ × ℝ) := TopologyByExample.PolishSpaces.plane_countableDenseHomogeneous
theorem fact153 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact154 : TopologyByExample.CountableDimensionalSpace ℝ :=
  propLogic2 _ _ fact153 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℝ)))
theorem fact155 : TopologyByExample.CountableDimensionalSpace (ℝ × ℝ) :=
  propLogic72 _ _ fact154 fact154 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℝ)) (Y := (ℝ)))
theorem fact156 : ¬(TopologyByExample.DimAtMostOneSpace (ℝ × ℝ)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_plane
theorem fact157 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact158 : PreconnectedSpace ℝ :=
  propLogic2 _ _ fact157 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact159 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
theorem fact160 : ¬(Subsingleton ℝ) :=
  have _h247 : Nonempty ℝ := condition148
  propLogic5 _ _ fact159 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact161 : ¬(DiscreteTopology ℝ) :=
  propLogic46 _ _ _ fact158 fact160 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact162 : ¬(DiscreteTopology (ℝ × ℝ)) :=
  have _h250 : Nonempty ℝ := condition148
  propLogic23 _ _ fact161 («conditional_rule.product-discrete-first-factor» (X := (ℝ)) (Y := (ℝ)))
theorem fact163 : ¬(TopologyByExample.EmbeddableInRealLine (ℝ × ℝ)) := TopologyByExample.PolishSpaces.plane_not_embeddableInRealLine
theorem fact164 : TopologyByExample.FiniteDimensionalSpace (ℝ × ℝ) := TopologyByExample.PolishSpaces.plane_finiteDimensional
theorem fact165 : ¬(TopologyByExample.HasCountableDispersionSet (ℝ × ℝ)) := TopologyByExample.PolishSpaces.plane_not_hasCountableDispersionSet
theorem fact166 : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem fact167 : TopologyByExample.BihomogeneousSpace ℝ :=
  propLogic4 _ _ fact166 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ)))
theorem fact168 : TopologyByExample.HomogeneousSpace ℝ :=
  propLogic4 _ _ fact167 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ)))
theorem fact169 : ¬(TopologyByExample.HasIsolatedPoint ℝ) :=
  propLogic20 _ _ _ fact168 fact161 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℝ)))
theorem fact170 : ¬(TopologyByExample.HasIsolatedPoint (ℝ × ℝ)) :=
  propLogic44 _ _ fact169 («conditional_rule.product-has-isolated-point» (X := (ℝ)) (Y := (ℝ)))
theorem fact171 : LocallyCompactSpace ℝ :=
  propLogic18 _ _ _ fact158 fact153 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (ℝ)))
theorem fact172 : LocallyCompactSpace (ℝ × ℝ) :=
  propLogic72 _ _ fact171 fact171 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact173 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact174 : LocallyConnectedSpace ℝ :=
  propLogic2 _ _ fact173 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact175 : LocallyConnectedSpace (ℝ × ℝ) :=
  propLogic72 _ _ fact174 fact174 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact176 : CompletelyRegularSpace ℝ :=
  propLogic4 _ _ fact166 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℝ)))
theorem fact177 : RegularSpace ℝ :=
  propLogic4 _ _ fact176 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℝ)))
theorem fact178 : RegularSpace (ℝ × ℝ) :=
  propLogic72 _ _ fact177 fact177 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact179 : SecondCountableTopology ℝ :=
  propLogic4 _ _ fact153 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact180 : TopologyByExample.SigmaLocallyFiniteBase ℝ :=
  propLogic4 _ _ fact179 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (ℝ)))
theorem fact181 : TopologyByExample.SigmaLocallyFiniteBase (ℝ × ℝ) :=
  propLogic72 _ _ fact180 fact180 (fun _ _ ↦ «conditional_rule.product-sigma-locally-finite-base.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact182 : NormalSpace (ℝ × ℝ) :=
  propLogic9 _ _ _ fact178 fact181 (fun _ _ ↦ «conditional_rule.regular-sigma-locally-finite-base-implies-normal» (X := (ℝ × ℝ)))
theorem fact183 : ¬(TopologyByExample.NowhereLocallyCompactSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_nowhereLocallyCompact
theorem fact184 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ × ℝ)) :=
  propLogic47 _ _ fact183 fact183 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℝ)) (Y := (ℝ)))
theorem fact185 : ¬(TopologyByExample.PunctiformSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_punctiform
theorem fact186 : ¬(TopologyByExample.PunctiformSpace (ℝ × ℝ)) :=
  have _h285 : Nonempty ℝ := condition148
  have _h286 : Nonempty ℝ := condition148
  propLogic73 _ _ fact185 («conditional_rule.product-punctiform-reflects» (X := (ℝ)) (Y := (ℝ)))
theorem fact187 : ¬(TopologyByExample.RigidSpace ℝ) :=
  propLogic93 _ _ _ fact153 fact185 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (ℝ)) (h2 := h2))
theorem fact188 : ¬(TopologyByExample.RigidSpace (ℝ × ℝ)) :=
  have _h291 : Nonempty ℝ := condition148
  have _h292 : Nonempty ℝ := condition148
  propLogic73 _ _ fact187 («conditional_rule.product-rigid-reflects» (X := (ℝ)) (Y := (ℝ)))
theorem fact189 : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem fact190 : ¬(TopologyByExample.ScatteredSpace ℝ) :=
  propLogic22 _ _ _ fact189 fact160 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (ℝ)))
theorem fact191 : ¬(TopologyByExample.ScatteredSpace (ℝ × ℝ)) :=
  have _h297 : Nonempty ℝ := condition148
  have _h298 : Nonempty ℝ := condition148
  propLogic44 _ _ fact190 («conditional_rule.product-scattered» (X := (ℝ)) (Y := (ℝ)))
theorem fact192 : SecondCountableTopology (ℝ × ℝ) :=
  propLogic72 _ _ fact179 fact179 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact193 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic4 _ _ fact179 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (ℝ)))
theorem fact194 : TopologicalSpace.SeparableSpace (ℝ × ℝ) :=
  propLogic72 _ _ fact193 fact193 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℝ)) (Y := (ℝ)))
theorem fact195 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact196 : SigmaCompactSpace ℝ :=
  propLogic2 _ _ fact195 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact197 : SigmaCompactSpace (ℝ × ℝ) :=
  propLogic72 _ _ fact196 fact196 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact198 : ¬(TotallyDisconnectedSpace ℝ) :=
  propLogic5 _ _ fact185 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℝ)))
theorem fact199 : ¬(TotallyDisconnectedSpace (ℝ × ℝ)) :=
  have _h313 : Nonempty ℝ := condition148
  have _h314 : Nonempty ℝ := condition148
  propLogic44 _ _ fact198 («conditional_rule.product-totally-disconnected» (X := (ℝ)) (Y := (ℝ)))
theorem fact200 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ) :=
  propLogic37 _ _ _ fact157 fact160 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (ℝ)))
theorem fact201 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × ℝ)) :=
  have _h319 : Nonempty ℝ := condition148
  have _h320 : Nonempty ℝ := condition148
  propLogic44 _ _ fact200 («conditional_rule.product-totally-path-disconnected» (X := (ℝ)) (Y := (ℝ)))
theorem fact202 : ¬(TotallySeparatedSpace ℝ) :=
  propLogic5 _ _ fact198 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℝ)))
theorem fact203 : ¬(TotallySeparatedSpace (ℝ × ℝ)) :=
  have _h325 : Nonempty ℝ := condition148
  have _h326 : Nonempty ℝ := condition148
  propLogic44 _ _ fact202 («conditional_rule.product-totally-separated» (X := (ℝ)) (Y := (ℝ)))
theorem fact204 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ × ℝ) :=
  propLogic32 _ _ _ fact182 fact164 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (ℝ × ℝ)))
theorem fact205 : ¬(IndiscreteTopology ℝ) :=
  propLogic5 _ _ fact147 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact206 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic49 _ _ _ fact158 fact205 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact207 : ¬(ZeroDimensionalSpace (ℝ × ℝ)) :=
  have _h335 : Nonempty ℝ := condition148
  have _h336 : Nonempty ℝ := condition148
  propLogic44 _ _ fact206 («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (ℝ)))
theorem fact208 : CompactSpace TopologyByExample.PolCompactum := TopologyByExample.polCompactum_compact
theorem fact209 : TopologicalSpace.MetrizableSpace TopologyByExample.PolCompactum := TopologyByExample.polCompactum_metrizable
theorem fact210 : WeaklyLocallyCompactSpace TopologyByExample.PolCompactum :=
  propLogic4 _ _ fact208 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PolCompactum)))
theorem fact211 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PolCompactum :=
  propLogic9 _ _ _ fact209 fact210 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.PolCompactum)))
theorem fact212 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.PolCompactum) := TopologyByExample.polCompactum_not_countableDenseHomogeneous
theorem fact213 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.PolCompactum) := TopologyByExample.polCompactum_not_countableDimensional
theorem fact214 : TopologicalSpace.SeparableSpace TopologyByExample.PolCompactum :=
  propLogic36 _ _ fact212 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.PolCompactum)) (h1 := h1))
theorem fact215 : SecondCountableTopology TopologyByExample.PolCompactum :=
  propLogic38 _ _ _ fact209 fact214 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.PolCompactum)))
theorem fact216 : RegularSpace TopologyByExample.PolCompactum :=
  propLogic4 _ _ fact209 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PolCompactum)))
theorem fact217 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.PolCompactum) :=
  propLogic94 _ _ _ _ fact215 fact216 fact213 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.PolCompactum)))
theorem fact218 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.PolCompactum) :=
  propLogic6 _ _ fact217 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.PolCompactum)))
theorem fact219 : SigmaCompactSpace TopologyByExample.PolCompactum :=
  propLogic4 _ _ fact208 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.PolCompactum)))
theorem fact220 : T2Space TopologyByExample.PolCompactum :=
  propLogic4 _ _ fact209 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.PolCompactum)))
theorem fact221 : T1Space TopologyByExample.PolCompactum :=
  propLogic2 _ _ fact220 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.PolCompactum)))
theorem fact222 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.PolCompactum) :=
  propLogic95 _ _ _ _ _ fact219 fact216 fact221 fact218 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.PolCompactum)))
theorem fact223 : TopologyByExample.HasIsolatedPoint TopologyByExample.PolCompactum := TopologyByExample.polCompactum_hasIsolatedPoint
theorem fact224 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.PolCompactum := TopologyByExample.polCompactum_weaklyInfiniteDimensional
theorem fact225 : CompactSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact226 : CountablyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ fact225 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact227 : TopologicalSpace.MetrizableSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact228 : RegularSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ fact227 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact229 : BaireSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic9 _ _ _ fact226 fact228 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact230 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PseudoArcConstruction.not_biconnected
theorem fact231 : WeaklyLocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ fact225 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact232 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic9 _ _ _ fact227 fact231 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact233 : PreconnectedSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact234 : SecondCountableTopology TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact235 : TopologicalSpace.SeparableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ fact234 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact236 : LocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic9 _ _ _ fact228 fact231 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact237 : ¬(LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PseudoArcConstruction.not_locallyConnectedSpace
theorem fact238 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic96 _ _ _ _ _ _ fact232 fact235 fact233 fact236 fact237 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact239 : TopologyByExample.DimAtMostOneSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PolishSpaces.pseudoArc_dimAtMostOne
theorem fact240 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ fact239 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact241 : TopologyByExample.CountableDimensionalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic40 _ _ _ _ fact240 fact234 fact228 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact242 : ¬(DiscreteTopology TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic6 _ _ fact237 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact243 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PolishSpaces.pseudoArc_not_embeddableInRealLine
theorem fact244 : TopologyByExample.FixedPointProperty TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PolishSpaces.pseudoArc_fixedPointProperty
theorem fact245 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PolishSpaces.pseudoArc_not_hasCountableDispersionSet
theorem fact246 : TopologyByExample.HomogeneousSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PolishSpaces.pseudoArc_homogeneous
theorem fact247 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic20 _ _ _ fact246 fact242 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact248 : T2Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ fact227 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact249 : NormalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic38 _ _ _ fact225 fact248 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact250 : SigmaCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ fact225 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact251 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic35 _ _ _ _ _ fact248 fact229 fact250 fact244 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-fixed-point-property» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact252 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PseudoArcConstruction.totallyPathDisconnectedSpace
theorem fact253 : ¬(Subsingleton TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic5 _ _ fact230 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact254 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic97 _ _ _ fact252 fact253 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact255 : ¬(TotallyDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic5 _ _ fact245 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact256 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic22 _ _ _ fact225 fact255 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact257 : ¬(TopologyByExample.RigidSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic22 _ _ _ fact246 fact253 (fun _ _ ↦ «conditional_rule.homogeneous-rigid-implies-subsingleton» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact258 : T1Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2 _ _ fact252 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact259 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic64 _ _ _ fact258 fact255 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact260 : ¬(TotallySeparatedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic5 _ _ fact255 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact261 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic32 _ _ _ fact249 fact240 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact262 : ¬(ZeroDimensionalSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic43 _ _ _ _ fact234 fact258 fact243 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact263 : ∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder := TopologyByExample.PolishSpaces.realLine_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact264 : CompletelyNormalSpace ℝ := by
  first
  | infer_instance
  |
    have h413 : (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (CompletelyNormalSpace ℝ) := by
      clear * -
      let X : Type _ := ℝ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℝ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℝ)
    have h412 : CompletelyNormalSpace ℝ := propLogic2 (CompletelyNormalSpace ℝ) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) fact263 h413
    exact h412
theorem fact265 : TopologyByExample.CountableDenseHomogeneousSpace ℝ := TopologyByExample.PolishSpaces.realLine_countableDenseHomogeneous
theorem fact266 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact267 : TopologyByExample.DimAtMostOneSpace ℝ :=
  propLogic2 _ _ fact153 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℝ)))
theorem fact268 : TopologyByExample.FiniteDimensionalSpace ℝ :=
  propLogic4 _ _ fact267 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℝ)))
theorem fact269 : TopologyByExample.HasCountableDispersionSet ℝ :=
  propLogic4 _ _ fact153 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℝ)))
theorem fact270 : T2Space ℝ :=
  propLogic4 _ _ fact266 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact271 : T1Space ℝ :=
  propLogic2 _ _ fact270 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact272 : TopologyByExample.WeaklyInfiniteDimensionalSpace ℝ :=
  propLogic19 _ _ _ _ fact179 fact264 fact154 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℝ)))
theorem fact273 : ¬(CompactSpace (ℕ → ℝ)) :=
  propLogic98 _ _ fact147 («conditional_rule.countable-power-compact» (X := (ℝ)))
theorem fact274 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → ℝ)) := TopologyByExample.HomeoGroups.realPower_not_compactOpenHomeoGroup
theorem fact275 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℝ) :=
  propLogic81 _ _ fact150 («conditional_rule.countable-power-completely-metrizable» (X := (ℝ)))
theorem fact276 : PreconnectedSpace (ℕ → ℝ) :=
  propLogic81 _ _ fact158 («conditional_rule.countable-power-connected» (X := (ℝ)))
theorem fact277 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℝ) := TopologyByExample.PolishSpaces.realPower_countableDenseHomogeneous
theorem fact278 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → ℝ)) :=
  propLogic33 _ _ _ _ _ fact270 fact200 («conditional_rule.countable-power-closed-arc-dimension» (X := (ℝ)))
theorem fact279 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → ℝ)) :=
  propLogic34 _ _ _ _ _ fact270 fact200 («conditional_rule.countable-power-closed-arc-dimension» (X := (ℝ)))
theorem fact280 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → ℝ)) :=
  propLogic6 _ _ fact279 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → ℝ)))
theorem fact281 : ¬(DiscreteTopology (ℕ → ℝ)) :=
  propLogic10 _ _ fact160 («conditional_rule.countable-power-discrete» (X := (ℝ)))
theorem fact282 : ¬(TopologyByExample.EmbeddableInRealLine (ℕ → ℝ)) := TopologyByExample.PolishSpaces.realPower_not_embeddableInRealLine
theorem fact283 : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → ℝ)) := TopologyByExample.PolishSpaces.realPower_not_hasCountableDispersionSet
theorem fact284 : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℝ) := TopologyByExample.PolishSpaces.realPower_nowhereLocallyCompact
theorem fact285 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → ℝ)) :=
  propLogic15 _ _ fact284 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ → ℝ)))
theorem fact286 : TopologyByExample.HomogeneousSpace (ℕ → ℝ) :=
  propLogic2 _ _ fact168 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (ℝ)))
theorem fact287 : ¬(LocallyCompactSpace (ℕ → ℝ)) :=
  propLogic99 _ _ _ fact147 («conditional_rule.countable-power-locally-compact» (X := (ℝ)))
theorem fact288 : LocallyConnectedSpace (ℕ → ℝ) :=
  propLogic100 _ _ _ fact174 fact158 («conditional_rule.countable-power-locally-connected» (X := (ℝ)))
theorem fact289 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → ℝ)) :=
  propLogic98 _ _ fact200 («conditional_rule.countable-power-totally-path-disconnected» (X := (ℝ)))
theorem fact290 : ¬(TopologyByExample.PunctiformSpace (ℕ → ℝ)) :=
  propLogic6 _ _ fact289 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (ℕ → ℝ)))
theorem fact291 : ¬(TopologyByExample.RigidSpace (ℕ → ℝ)) :=
  propLogic5 _ _ fact274 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (ℕ → ℝ)))
theorem fact292 : ¬(TopologyByExample.ScatteredSpace (ℕ → ℝ)) :=
  propLogic10 _ _ fact160 («conditional_rule.countable-power-scattered» (X := (ℝ)))
theorem fact293 : SecondCountableTopology (ℕ → ℝ) :=
  propLogic81 _ _ fact179 («conditional_rule.countable-power-second-countable» (X := (ℝ)))
theorem fact294 : TopologicalSpace.SeparableSpace (ℕ → ℝ) :=
  propLogic81 _ _ fact193 («conditional_rule.countable-power-separable» (X := (ℝ)))
theorem fact295 : ¬(SigmaCompactSpace (ℕ → ℝ)) :=
  propLogic17 _ _ fact147 («conditional_rule.countable-power-sigma-compact» (X := (ℝ)))
theorem fact296 : ¬(TotallyDisconnectedSpace (ℕ → ℝ)) :=
  propLogic98 _ _ fact198 («conditional_rule.countable-power-totally-disconnected» (X := (ℝ)))
theorem fact297 : ¬(TotallySeparatedSpace (ℕ → ℝ)) :=
  propLogic98 _ _ fact202 («conditional_rule.countable-power-totally-separated» (X := (ℝ)))
theorem fact298 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℝ)) := TopologyByExample.PolishSpaces.not_weaklyInfiniteDimensionalSpace_realPower
theorem fact299 : ¬(ZeroDimensionalSpace (ℕ → ℝ)) :=
  propLogic98 _ _ fact206 («conditional_rule.countable-power-zero-dimensional» (X := (ℝ)))
theorem fact300 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RSWSpace := TopologyByExample.rswSpace_completelyMetrizable
theorem fact301 : TopologicalSpace.MetrizableSpace TopologyByExample.RSWSpace :=
  propLogic4 _ _ fact300 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RSWSpace)))
theorem fact302 : PerfectlyNormalSpace TopologyByExample.RSWSpace :=
  propLogic4 _ _ fact301 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RSWSpace)))
theorem fact303 : CompletelyNormalSpace TopologyByExample.RSWSpace :=
  propLogic2 _ _ fact302 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RSWSpace)))
theorem fact304 : TopologicalSpace.SeparableSpace TopologyByExample.RSWSpace := TopologyByExample.rswSpace_separable
theorem fact305 : SecondCountableTopology TopologyByExample.RSWSpace :=
  propLogic38 _ _ _ fact301 fact304 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RSWSpace)))
theorem fact306 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RSWSpace) := TopologyByExample.rswSpace_not_weaklyInfiniteDimensional
theorem fact307 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RSWSpace) :=
  propLogic51 _ _ _ _ fact305 fact303 fact306 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RSWSpace)))
theorem fact308 : ParacompactSpace TopologyByExample.RSWSpace :=
  propLogic4 _ _ fact301 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.RSWSpace)))
theorem fact309 : TotallySeparatedSpace TopologyByExample.RSWSpace := TopologyByExample.rswSpace_totallySeparated
theorem fact310 : T2Space TopologyByExample.RSWSpace :=
  propLogic2 _ _ fact309 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.RSWSpace)))
theorem fact311 : NormalSpace TopologyByExample.RSWSpace :=
  propLogic9 _ _ _ fact308 fact310 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.RSWSpace)))
theorem fact312 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RSWSpace) :=
  propLogic0 _ _ _ fact311 fact306 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RSWSpace)))
theorem fact313 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RSWSpace) :=
  propLogic6 _ _ fact312 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.RSWSpace)))
theorem fact314 : TotallyDisconnectedSpace TopologyByExample.RSWSpace :=
  propLogic2 _ _ fact309 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RSWSpace)))
theorem fact315 : TopologyByExample.HasCountableDispersionSet TopologyByExample.RSWSpace :=
  propLogic2 _ _ fact314 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RSWSpace)))
theorem fact316 : TopologyByExample.HasIsolatedPoint TopologyByExample.RSWSpace := TopologyByExample.rswSpace_hasIsolatedPoint
theorem fact317 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RSWSpace) :=
  propLogic31 _ _ fact316 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (TopologyByExample.RSWSpace)))
theorem fact318 : TopologyByExample.PunctiformSpace TopologyByExample.RSWSpace :=
  propLogic2 _ _ fact314 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (TopologyByExample.RSWSpace)))
theorem fact319 : ¬(TopologyByExample.RigidSpace TopologyByExample.RSWSpace) := TopologyByExample.rswSpace_not_rigid
theorem fact320 : T1Space TopologyByExample.RSWSpace :=
  propLogic2 _ _ fact310 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RSWSpace)))
theorem fact321 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RSWSpace :=
  propLogic4 _ _ fact314 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.RSWSpace)))
theorem fact322 : Finite Bool :=
  have h504 : Finite Bool := inferInstance
  let : Finite Bool := h504
  (by
    let X := Bool
    let h_finite := h504
    exact (inferInstance))
theorem fact323 : CompactSpace Bool :=
  propLogic2 _ _ fact322 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact324 : CompactSpace (ℕ → Bool) :=
  propLogic3 _ _ fact323 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact325 : CompactSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic66 _ _ _ fact324 fact323 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact326 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact327 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic2 _ _ fact326 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem fact328 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic3 _ _ fact327 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
theorem fact329 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic66 _ _ _ fact328 fact327 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact330 : ZeroDimensionalSpace Bool :=
  propLogic4 _ _ fact326 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact331 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic3 _ _ fact330 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact332 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact333 : SecondCountableTopology Bool :=
  propLogic4 _ _ fact332 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact334 : SecondCountableTopology (ℕ → Bool) :=
  propLogic3 _ _ fact333 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact335 : TopologyByExample.HasCofiniteTopology Bool :=
  propLogic18 _ _ _ fact326 fact322 (fun _ _ ↦ «conditional_rule.discrete-finite-implies-has-cofinite-topology» (X := (Bool)))
theorem fact336 : T1Space Bool :=
  propLogic4 _ _ fact335 (fun _ ↦ «conditional_rule.has-cofinite-topology-implies-t1» (X := (Bool)))
theorem fact337 : T1Space (ℕ → Bool) :=
  propLogic3 _ _ fact336 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact338 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact339 : TopologyByExample.BihomogeneousSpace Bool :=
  propLogic4 _ _ fact338 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Bool)))
theorem fact340 : TopologyByExample.HomogeneousSpace Bool :=
  propLogic4 _ _ fact339 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Bool)))
theorem fact341 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic4 _ _ fact340 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
theorem fact342 : ¬(Subsingleton Bool) :=
  have h540 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h540
  (by
    let X := Bool
    let h_nontrivial := h540
    exact (not_subsingleton X))
theorem fact343 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic10 _ _ fact342 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact344 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic20 _ _ _ fact341 fact343 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition345 : Nonempty (ℕ → Bool) := by
  have h543 : Nonempty (ℕ → Bool) := inferInstance
  exact h543
theorem fact346 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) :=
  have _h544 : Nonempty (ℕ → Bool) := condition345
  propLogic21 _ _ _ _ _ _ fact324 fact331 fact334 fact337 fact344 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (ℕ → Bool)) (h5 := h5))
theorem fact347 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic2 _ _ fact326 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact348 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic68 _ _ _ fact346 fact347 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact349 : TopologyByExample.ScatteredSpace Bool :=
  propLogic4 _ _ fact326 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact350 : TopologyByExample.HasIsolatedPoint Bool :=
  propLogic30 _ _ _ fact349 fact338 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (Bool)) (h2 := h2))
theorem fact351 : TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic70 _ _ _ fact350 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact352 : AlexandrovDiscrete Bool :=
  propLogic2 _ _ fact322 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Bool)))
theorem fact353 : LocallyCompactSpace Bool :=
  propLogic4 _ _ fact352 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Bool)))
theorem fact354 : LocallyCompactSpace (ℕ → Bool) :=
  propLogic24 _ _ _ fact353 fact323 («conditional_rule.countable-power-locally-compact» (X := (Bool)))
theorem fact355 : LocallyCompactSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic66 _ _ _ fact354 fact353 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact356 : ¬(PreconnectedSpace Bool) :=
  propLogic0 _ _ _ fact326 fact342 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact357 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic16 _ _ _ fact356 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
theorem fact358 : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic69 _ _ _ fact357 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact359 : TopologicalSpace.SeparableSpace Bool :=
  propLogic4 _ _ fact333 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact360 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic3 _ _ fact359 («conditional_rule.countable-power-separable» (X := (Bool)))
theorem fact361 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic66 _ _ _ fact360 fact359 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact362 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic25 _ _ fact323 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
theorem fact363 : SigmaCompactSpace Bool :=
  propLogic4 _ _ fact323 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Bool)))
theorem fact364 : SigmaCompactSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic66 _ _ _ fact362 fact363 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact365 : CompactSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic54 _ _ _ fact2 fact324 («conditional_rule.sum-compact» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact366 : TopologicalSpace.IsCompletelyMetrizableSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic54 _ _ _ fact9 fact328 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact367 : TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic9 _ _ _ fact13 fact346 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact368 : TopologyByExample.EmbeddableInRealLine (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_embeddableInRealLine
theorem fact369 : TopologyByExample.CountableDimensionalSpace (ℕ → Bool) :=
  propLogic2 _ _ fact368 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ → Bool)))
theorem fact370 : TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic54 _ _ _ fact19 fact369 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact371 : TopologyByExample.DimAtMostOneSpace (ℕ → Bool) :=
  propLogic2 _ _ fact368 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ → Bool)))
theorem fact372 : TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic54 _ _ _ fact14 fact371 («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact373 : ¬(DiscreteTopology ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic55 _ _ _ fact343 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact374 : ¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic56 _ _ _ fact22 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact375 : TopologyByExample.FiniteDimensionalSpace (ℕ → Bool) :=
  propLogic4 _ _ fact371 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → Bool)))
theorem fact376 : TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic54 _ _ _ fact15 fact375 («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact377 : TopologyByExample.HasCountableDispersionSet (ℕ → Bool) :=
  propLogic4 _ _ fact368 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℕ → Bool)))
theorem fact378 : TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic54 _ _ _ fact29 fact377 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact379 : ¬(TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic59 _ _ _ fact31 fact344 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact380 : ¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ → Bool)), @OrderTopology ((Circle) ⊕ (ℕ → Bool)) _ o.toPreorder) :=
  propLogic101 _ _ _ _ _ fact2 fact324 fact20 («conditional_rule.sum-linearly-orderable-compact» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact381 : LocallyCompactSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic54 _ _ _ fact33 fact354 («conditional_rule.sum-locally-compact» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact382 : ¬(LocallyConnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic55 _ _ _ fact357 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact383 : ¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic56 _ _ _ fact39 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact384 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic10 _ _ fact342 («conditional_rule.countable-power-scattered» (X := (Bool)))
theorem fact385 : ¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic55 _ _ _ fact384 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact386 : SecondCountableTopology ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic54 _ _ _ fact18 fact334 («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact387 : TopologicalSpace.SeparableSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic54 _ _ _ fact17 fact360 («conditional_rule.sum-separable» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact388 : SigmaCompactSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic54 _ _ _ fact42 fact362 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact389 : T1Space ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic54 _ _ _ fact43 fact337 («conditional_rule.sum-t1» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact390 : ¬(TotallyDisconnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic56 _ _ _ fact44 («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact391 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic56 _ _ _ fact45 («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact392 : ¬(TotallySeparatedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic56 _ _ _ fact46 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact393 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact394 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h638 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * -
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h637 : CompletelyNormalSpace (ℕ → Bool) := propLogic2 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact393 h638
    exact h637
theorem fact395 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → Bool) :=
  propLogic19 _ _ _ _ fact334 fact394 fact369 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → Bool)))
theorem fact396 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic54 _ _ _ fact47 fact395 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact397 : ¬(ZeroDimensionalSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic56 _ _ _ fact48 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
end TopologyByExample.Slices.PolishSpaces.Witnesses.Shared01
