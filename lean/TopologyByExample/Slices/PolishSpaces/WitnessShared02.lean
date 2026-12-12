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
public import TopologyByExample.Spaces.ErdosStars
public import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.RSWPol
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealExtensions
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedExamples
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcPathTools
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CWSums
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffExamples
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
public import TopologyByExample.Theorems.HomeomorphismGroupExamples2
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
public import TopologyByExample.Theorems.IsolatedComposition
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
public import TopologyByExample.Theorems.OpenProblemSpaceProperties
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesCDHAndTail
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesClassic2
public import TopologyByExample.Theorems.PolishSpacesClassic3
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
namespace TopologyByExample.Slices.PolishSpaces.Witnesses.Shared02
open TopologyByExample.Slices.PolishSpaces.Witnesses.Core
theorem fact0 : TopologyByExample.AdmitsTopologicalGroupStructure Circle := TopologyByExample.PolishSpaces.circle_admitsTopologicalGroupStructure
theorem fact1 : TopologyByExample.ArcConnectedSpace Circle := TopologyByExample.arcConnectedSpace_circle
theorem fact2 : TopologyByExample.BihomogeneousSpace Circle :=
  propLogic4 _ _ fact0 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Circle)))
theorem fact3 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact4 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem fact5 : WeaklyLocallyCompactSpace Circle :=
  propLogic4 _ _ fact3 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Circle)))
theorem fact6 : TopologicalSpace.IsCompletelyMetrizableSpace Circle :=
  propLogic9 _ _ _ fact4 fact5 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (Circle)))
theorem fact7 : TopologyByExample.PathPreconnectedSpace Circle :=
  propLogic4 _ _ fact1 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Circle)))
theorem fact8 : PreconnectedSpace Circle :=
  propLogic2 _ _ fact7 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Circle)))
theorem fact9 : ¬(ContractibleSpace Circle) := TopologyByExample.PolishSpaces.circle_not_contractible
theorem fact10 : TopologyByExample.CountableDenseHomogeneousSpace Circle := TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous
theorem fact11 : TopologyByExample.DimAtMostOneSpace Circle := TopologyByExample.CWManifolds.circle_dimAtMostOne
theorem fact12 : TopologyByExample.FiniteDimensionalSpace Circle :=
  propLogic4 _ _ fact11 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Circle)))
theorem fact13 : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
theorem fact14 : TopologicalSpace.SeparableSpace Circle :=
  propLogic31 _ _ _ fact13 fact3 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (Circle)))
theorem fact15 : SecondCountableTopology Circle :=
  propLogic8 _ _ _ fact4 fact14 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (Circle)))
theorem fact16 : RegularSpace Circle :=
  propLogic4 _ _ fact4 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Circle)))
theorem fact17 : TopologyByExample.CountableDimensionalSpace Circle :=
  propLogic80 _ _ _ _ fact12 fact15 fact16 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (Circle)))
theorem fact18 : PerfectlyNormalSpace Circle :=
  propLogic4 _ _ fact4 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (Circle)))
theorem fact19 : TopologyByExample.CountablyParacompactSpace Circle :=
  propLogic2 _ _ fact18 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (Circle)))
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
  propLogic5 _ _ fact9 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (Circle)))
theorem fact28 : ¬(TopologyByExample.FixedPointProperty Circle) :=
  propLogic20 _ _ _ fact0 fact27 (fun _ _ ↦ «conditional_rule.admits-topological-group-structure-fixed-point-property-implies-subsingleton» (X := (Circle)))
theorem fact29 : TopologyByExample.HasCountableDispersionSet Circle := TopologyByExample.PolishSpaces.circle_hasCountableDispersionSet
theorem fact30 : TopologyByExample.HomogeneousSpace Circle :=
  propLogic4 _ _ fact2 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Circle)))
theorem fact31 : ¬(TopologyByExample.HasIsolatedPoint Circle) :=
  propLogic22 _ _ _ fact30 fact21 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (Circle)))
theorem fact32 : TopologyByExample.LocallyArcConnectedSpace Circle := TopologyByExample.locallyArcConnectedSpace_circle
theorem fact33 : LocallyCompactSpace Circle :=
  propLogic31 _ _ _ fact13 fact3 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (Circle)))
theorem fact34 : LocallyConnectedSpace Circle :=
  propLogic4 _ _ fact13 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Circle)))
theorem fact35 : T2Space Circle :=
  propLogic4 _ _ fact4 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem fact36 : NormalSpace Circle :=
  propLogic8 _ _ _ fact3 fact35 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (Circle)))
theorem fact37 : ¬(TopologyByExample.NowhereLocallyCompactSpace Circle) := TopologyByExample.PolishSpaces.circle_not_nowhereLocallyCompact
theorem fact38 : ¬(TopologyByExample.PunctiformSpace Circle) := TopologyByExample.PolishSpaces.circle_not_punctiform
theorem fact39 : ¬(TopologyByExample.RigidSpace Circle) :=
  propLogic5 _ _ fact25 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (Circle)))
theorem fact40 : ¬(TopologyByExample.ScatteredSpace Circle) :=
  propLogic78 _ _ _ fact32 fact21 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (Circle)))
theorem fact41 : SigmaCompactSpace Circle :=
  propLogic4 _ _ fact3 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Circle)))
theorem fact42 : T1Space Circle :=
  propLogic2 _ _ fact35 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
theorem fact43 : ¬(TotallyDisconnectedSpace Circle) :=
  propLogic5 _ _ fact38 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (Circle)))
theorem fact44 : ¬(TopologyByExample.TotallyPathDisconnectedSpace Circle) :=
  have _h58 : Nonempty Circle := condition26
  propLogic106 _ _ fact23 (fun _ ↦ «conditional_rule.nonempty-totally-path-disconnected-implies-not-euler-characteristic-zero» (X := (Circle)))
theorem fact45 : ¬(TotallySeparatedSpace Circle) :=
  propLogic5 _ _ fact43 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Circle)))
theorem fact46 : TopologyByExample.WeaklyInfiniteDimensionalSpace Circle :=
  propLogic31 _ _ _ fact36 fact12 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (Circle)))
theorem fact47 : ¬(ZeroDimensionalSpace Circle) :=
  propLogic107 _ _ _ _ _ fact3 fact35 fact4 fact20 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (Circle)))
theorem fact48 : TopologyByExample.HasDispersionPoint TopologyByExample.CountableErdosStar.Space := TopologyByExample.CountableErdosStar.hasDispersionPoint
theorem fact49 : TopologyByExample.BiconnectedSpace TopologyByExample.CountableErdosStar.Space :=
  propLogic2 _ _ fact48 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact50 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CountableErdosStar.Space := TopologyByExample.CountableErdosStar.isCompletelyMetrizableSpace
theorem fact51 : TopologicalSpace.MetrizableSpace TopologyByExample.CountableErdosStar.Space :=
  propLogic4 _ _ fact50 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact52 : RegularSpace TopologyByExample.CountableErdosStar.Space :=
  propLogic4 _ _ fact51 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact53 : T2Space TopologyByExample.CountableErdosStar.Space :=
  propLogic4 _ _ fact51 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact54 : T1Space TopologyByExample.CountableErdosStar.Space :=
  propLogic2 _ _ fact53 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact55 : TopologyByExample.HasCountableDispersionSet TopologyByExample.CountableErdosStar.Space :=
  propLogic2 _ _ fact48 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact56 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.CountableErdosStar.Space) := TopologyByExample.CountableErdosStar.not_finiteDimensional
theorem fact57 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.CountableErdosStar.Space) :=
  propLogic6 _ _ fact56 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact58 : ¬(SigmaCompactSpace TopologyByExample.CountableErdosStar.Space) :=
  propLogic108 _ _ _ _ _ fact52 fact54 fact55 fact57 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact59 : ¬(CompactSpace TopologyByExample.CountableErdosStar.Space) :=
  propLogic6 _ _ fact58 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact60 : PerfectlyNormalSpace TopologyByExample.CountableErdosStar.Space :=
  propLogic4 _ _ fact51 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact61 : CompletelyNormalSpace TopologyByExample.CountableErdosStar.Space :=
  propLogic2 _ _ fact60 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact62 : TopologyByExample.FixedPointProperty TopologyByExample.CountableErdosStar.Space := TopologyByExample.CountableErdosStar.fixedPointProperty
theorem fact63 : PreconnectedSpace TopologyByExample.CountableErdosStar.Space :=
  propLogic2 _ _ fact62 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact64 : ParacompactSpace TopologyByExample.CountableErdosStar.Space :=
  propLogic4 _ _ fact51 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact65 : NormalSpace TopologyByExample.CountableErdosStar.Space :=
  propLogic9 _ _ _ fact64 fact53 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact66 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.CountableErdosStar.Space) :=
  propLogic5 _ _ fact57 (fun _ ↦ «conditional_rule.ultraconnected-implies-dim-at-most-one» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact67 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.CountableErdosStar.Space) :=
  propLogic20 _ _ _ fact65 fact66 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact68 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CountableErdosStar.Space) :=
  propLogic20 _ _ _ fact49 fact67 (fun _ _ ↦ «conditional_rule.biconnected-path-connected-implies-strongly-connected» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact69 : ¬(ContractibleSpace TopologyByExample.CountableErdosStar.Space) :=
  propLogic6 _ _ fact68 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact70 : TopologyByExample.CountableDimensionalSpace TopologyByExample.CountableErdosStar.Space := TopologyByExample.CountableErdosStar.countableDimensional
theorem fact71 : TopologicalSpace.SeparableSpace TopologyByExample.CountableErdosStar.Space := TopologyByExample.CountableErdosStar.separableSpace
theorem fact72 : SecondCountableTopology TopologyByExample.CountableErdosStar.Space :=
  propLogic8 _ _ _ fact51 fact71 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact73 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CountableErdosStar.Space) :=
  propLogic5 _ _ fact57 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (TopologyByExample.CountableErdosStar.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact74 : ¬(∃ o : LinearOrder TopologyByExample.CountableErdosStar.Space, @OrderTopology TopologyByExample.CountableErdosStar.Space _ o.toPreorder) := by
  have h108 : (SecondCountableTopology TopologyByExample.CountableErdosStar.Space) → (∃ o : LinearOrder TopologyByExample.CountableErdosStar.Space, @OrderTopology TopologyByExample.CountableErdosStar.Space _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.CountableErdosStar.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.CountableErdosStar.Space
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.CountableErdosStar.Space := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.CountableErdosStar.Space)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.CountableErdosStar.Space)
  have h103 : ¬(∃ o : LinearOrder TopologyByExample.CountableErdosStar.Space, @OrderTopology TopologyByExample.CountableErdosStar.Space _ o.toPreorder) := propLogic22 (TopologyByExample.EmbeddableInRealLine TopologyByExample.CountableErdosStar.Space) (∃ o : LinearOrder TopologyByExample.CountableErdosStar.Space, @OrderTopology TopologyByExample.CountableErdosStar.Space _ o.toPreorder) (SecondCountableTopology TopologyByExample.CountableErdosStar.Space) fact72 fact73 h108
  exact h103
theorem fact75 : ¬(DiscreteTopology TopologyByExample.CountableErdosStar.Space) :=
  propLogic6 _ _ fact74 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact76 : ¬(IndiscreteTopology TopologyByExample.CountableErdosStar.Space) :=
  propLogic6 _ _ fact66 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact77 : ¬(Subsingleton TopologyByExample.CountableErdosStar.Space) :=
  propLogic5 _ _ fact76 (fun _ ↦ «conditional_rule.subsingleton-implies-indiscrete» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact78 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CountableErdosStar.Space) :=
  propLogic33 _ _ _ _ fact63 fact54 fact77 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact79 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.CountableErdosStar.Space) :=
  propLogic60 _ _ _ _ fact48 fact54 fact77 (fun _ _ _ ↦ «conditional_rule.homogeneous-has-dispersion-point-t1-implies-subsingleton» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact80 : LindelofSpace TopologyByExample.CountableErdosStar.Space :=
  propLogic2 _ _ fact72 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact81 : ¬(LocallyCompactSpace TopologyByExample.CountableErdosStar.Space) :=
  propLogic66 _ _ _ _ fact63 fact51 fact58 (fun _ _ _ ↦ «conditional_rule.connected-locally-compact-metrizable-implies-sigma-compact» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact82 : ¬(LocallyConnectedSpace TopologyByExample.CountableErdosStar.Space) :=
  propLogic20 _ _ _ fact49 fact67 (fun _ _ ↦ «conditional_rule.biconnected-locally-connected-implies-strongly-connected» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact83 : TopologyByExample.PunctiformSpace TopologyByExample.CountableErdosStar.Space :=
  propLogic14 _ _ _ fact53 fact49 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-punctiform» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact84 : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CountableErdosStar.Space :=
  propLogic67 _ _ _ _ _ fact63 fact53 fact83 fact77 (fun _ _ _ h4 ↦ «conditional_rule.connected-t2-punctiform-not-nlc-implies-subsingleton» (X := (TopologyByExample.CountableErdosStar.Space)) (h4 := h4))
theorem fact85 : ¬(TopologyByExample.RigidSpace TopologyByExample.CountableErdosStar.Space) := TopologyByExample.CountableErdosStar.not_rigid
theorem fact86 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CountableErdosStar.Space) :=
  propLogic0 _ _ _ fact72 fact58 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact87 : ¬(TotallyDisconnectedSpace TopologyByExample.CountableErdosStar.Space) :=
  propLogic37 _ _ _ fact63 fact75 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact88 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CountableErdosStar.Space :=
  propLogic28 _ _ _ fact49 fact53 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact89 : ¬(TotallySeparatedSpace TopologyByExample.CountableErdosStar.Space) :=
  propLogic5 _ _ fact87 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact90 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.CountableErdosStar.Space :=
  propLogic19 _ _ _ _ fact72 fact61 fact70 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact91 : ¬(ZeroDimensionalSpace TopologyByExample.CountableErdosStar.Space) :=
  propLogic78 _ _ _ fact80 fact57 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact92 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact93 : ¬(Finite ℕ) :=
  have h144 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h144
  (by
    let X := ℕ
    let h_infinite := h144
    exact (Infinite.not_finite))
theorem fact94 : ¬(CompactSpace ℕ) :=
  propLogic0 _ _ _ fact92 fact93 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition95 : Nonempty ℕ := by
  have h147 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h147
  have h146 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h147
    exact (inferInstance))
  exact h146
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition96 : Nonempty (OnePoint ℕ) := by
  have h149 : Nonempty (OnePoint ℕ) := inferInstance
  exact h149
theorem fact97 : ¬(CompactSpace (ℕ × OnePoint ℕ)) :=
  have _h148 : Nonempty ℕ := condition95
  have _h150 : Nonempty (OnePoint ℕ) := condition96
  propLogic109 _ _ _ fact94 («conditional_rule.product-compact» (X := (ℕ)) (Y := (OnePoint ℕ)))
theorem fact98 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ × OnePoint ℕ)) := TopologyByExample.OpenProblemSpaceProperties.nat_prod_onePointNat_not_compactOpenHomeoGroup
theorem fact99 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogic2 _ _ fact92 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
theorem fact100 : Countable ℕ :=
  have h159 : Countable ℕ := inferInstance
  let : Countable ℕ := h159
  (by
    let X := ℕ
    let h_countable := h159
    exact (inferInstance))
theorem fact101 : TopologyByExample.EmbeddableInRealLine (OnePoint ℕ) :=
  propLogic40 _ _ _ _ _ _ _ _ fact92 fact100 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem fact102 : TopologicalSpace.MetrizableSpace (OnePoint ℕ) :=
  propLogic4 _ _ fact101 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-metrizable» (X := (OnePoint ℕ)))
theorem fact103 : CompactSpace (OnePoint ℕ) :=
  propLogic39 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
theorem fact104 : WeaklyLocallyCompactSpace (OnePoint ℕ) :=
  propLogic4 _ _ fact103 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint ℕ)))
theorem fact105 : TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint ℕ) :=
  propLogic9 _ _ _ fact102 fact104 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (OnePoint ℕ)))
theorem fact106 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ × OnePoint ℕ) :=
  propLogic31 _ _ _ fact99 fact105 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
theorem fact107 : ¬(Subsingleton ℕ) :=
  propLogic5 _ _ fact93 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem fact108 : ¬(PreconnectedSpace ℕ) :=
  propLogic0 _ _ _ fact92 fact107 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
theorem fact109 : ¬(PreconnectedSpace (ℕ × OnePoint ℕ)) :=
  have _h173 : Nonempty ℕ := condition95
  have _h174 : Nonempty (OnePoint ℕ) := condition96
  propLogic109 _ _ _ fact108 («conditional_rule.product-connected» (X := (ℕ)) (Y := (OnePoint ℕ)))
theorem fact110 : Countable (OnePoint ℕ) :=
  propLogic42 _ _ fact100 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
theorem fact111 : Countable (ℕ × OnePoint ℕ) :=
  propLogic31 _ _ _ fact100 fact110 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
theorem fact112 : TopologyByExample.CountableDimensionalSpace ℕ :=
  propLogic4 _ _ fact100 (fun _ ↦ «conditional_rule.countable-implies-countable-dimensional» (X := (ℕ)))
theorem fact113 : TopologyByExample.CountableDimensionalSpace (OnePoint ℕ) :=
  propLogic43 _ _ fact112 («conditional_rule.one-point-compactification-countable-dimensional» (X := (ℕ)))
theorem fact114 : TopologyByExample.CountableDimensionalSpace (ℕ × OnePoint ℕ) :=
  propLogic31 _ _ _ fact112 fact113 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ)) (Y := (OnePoint ℕ)))
theorem fact115 : ¬(DiscreteTopology (OnePoint ℕ)) :=
  propLogic7 _ _ fact94 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
theorem fact116 : ¬(DiscreteTopology (ℕ × OnePoint ℕ)) :=
  have _h189 : Nonempty ℕ := condition95
  propLogic7 _ _ fact115 («conditional_rule.product-discrete-second-factor» (X := (ℕ)) (Y := (OnePoint ℕ)))
theorem fact117 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact118 : TopologyByExample.DimAtMostOneSpace ℕ :=
  propLogic2 _ _ fact117 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ)))
theorem fact119 : TopologyByExample.FiniteDimensionalSpace ℕ :=
  propLogic4 _ _ fact118 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ)))
theorem fact120 : TopologyByExample.FiniteDimensionalSpace (OnePoint ℕ) :=
  propLogic2 _ _ fact119 (fun _ ↦ «conditional_rule.one-point-compactification-finite-dimensional» (X := (ℕ)))
theorem fact121 : TopologyByExample.FiniteDimensionalSpace (ℕ × OnePoint ℕ) :=
  propLogic110 _ _ _ _ _ _ _ _ fact92 fact120 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ)) (Y := (OnePoint ℕ)))
theorem fact122 : ¬(TopologyByExample.FixedPointProperty ℕ) :=
  propLogic12 _ _ _ fact117 fact94 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (ℕ)))
theorem fact123 : ¬(TopologyByExample.FixedPointProperty (ℕ × OnePoint ℕ)) :=
  propLogic111 _ _ _ fact122 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ)) (Y := (OnePoint ℕ)))
theorem fact124 : ZeroDimensionalSpace ℕ :=
  propLogic4 _ _ fact92 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact125 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic4 _ _ fact92 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact126 : T0Space ℕ :=
  propLogic4 _ _ fact125 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact127 : TotallySeparatedSpace ℕ :=
  propLogic14 _ _ _ fact124 fact126 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem fact128 : TotallyDisconnectedSpace ℕ :=
  propLogic2 _ _ fact127 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem fact129 : TopologyByExample.HasCountableDispersionSet ℕ :=
  propLogic4 _ _ fact100 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (ℕ)))
theorem fact130 : TopologyByExample.HasCountableDispersionSet (OnePoint ℕ) :=
  propLogic46 _ _ _ _ _ _ _ _ fact129 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem fact131 : TopologyByExample.HasCountableDispersionSet (ℕ × OnePoint ℕ) :=
  have _h218 : Nonempty ℕ := condition95
  have _h219 : Nonempty (OnePoint ℕ) := condition96
  propLogic112 _ _ _ _ _ _ _ _ _ _ _ _ _ fact100 fact128 fact130 («conditional_rule.product-cds-polish-clauses» (X := (ℕ)) (Y := (OnePoint ℕ)))
theorem fact132 : TopologyByExample.AdmitsTopologicalGroupStructure ℕ := TopologyByExample.PolishSpaces.nat_admitsTopologicalGroupStructure
theorem fact133 : TopologyByExample.HasIsolatedPoint ℕ :=
  propLogic38 _ _ _ fact125 fact132 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (ℕ)) (h2 := h2))
theorem fact134 : TopologyByExample.ScatteredSpace (OnePoint ℕ) :=
  propLogic42 _ _ fact125 («conditional_rule.one-point-compactification-scattered» (X := (ℕ)))
theorem fact135 : ¬(TopologyByExample.NowhereLocallyCompactSpace (OnePoint ℕ)) :=
  propLogic47 _ _ _ _ _ _ _ _ («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem fact136 : TopologyByExample.HasIsolatedPoint (OnePoint ℕ) :=
  propLogic48 _ _ _ fact134 fact135 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-nowhere-locally-compact» (X := (OnePoint ℕ)) (h2 := h2))
theorem fact137 : TopologyByExample.HasIsolatedPoint (ℕ × OnePoint ℕ) :=
  propLogic113 _ _ _ fact133 fact136 («conditional_rule.product-has-isolated-point» (X := (ℕ)) (Y := (OnePoint ℕ)))
theorem fact138 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic4 _ _ fact92 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact139 : T2Space ℕ :=
  propLogic4 _ _ fact138 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact140 : T1Space ℕ :=
  propLogic2 _ _ fact139 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact141 : T1Space (OnePoint ℕ) :=
  propLogic42 _ _ fact140 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
theorem fact142 : TotallyDisconnectedSpace (OnePoint ℕ) :=
  propLogic28 _ _ _ fact134 fact141 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint ℕ)))
theorem fact143 : ¬(LocallyConnectedSpace (OnePoint ℕ)) :=
  propLogic50 _ _ _ fact142 fact115 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (OnePoint ℕ)))
theorem fact144 : ¬(LocallyConnectedSpace (ℕ × OnePoint ℕ)) :=
  have _h244 : Nonempty ℕ := condition95
  have _h245 : Nonempty (OnePoint ℕ) := condition96
  propLogic30 _ _ _ fact143 («conditional_rule.product-locally-connected» (X := (ℕ)) (Y := (OnePoint ℕ)))
theorem fact145 : WeaklyLocallyCompactSpace ℕ :=
  propLogic4 _ _ fact92 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
theorem fact146 : NormalSpace (OnePoint ℕ) :=
  propLogic51 _ _ _ _ fact139 fact145 («conditional_rule.one-point-compactification-normal» (X := (ℕ)))
theorem fact147 : NormalSpace (ℕ × OnePoint ℕ) :=
  have _h252 : Nonempty ℕ := condition95
  propLogic114 _ _ _ fact92 fact146 («conditional_rule.product-with-discrete-first-factor-normal» (X := (ℕ)) (Y := (OnePoint ℕ)))
theorem fact148 : ¬(TopologyByExample.NowhereLocallyCompactSpace ℕ) :=
  have _h256 : Nonempty ℕ := condition95
  propLogic25 _ _ fact145 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (ℕ)))
theorem fact149 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ × OnePoint ℕ)) :=
  propLogic34 _ _ _ fact148 fact135 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ)) (Y := (OnePoint ℕ)))
theorem fact150 : TopologyByExample.PunctiformSpace ℕ :=
  propLogic2 _ _ fact128 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℕ)))
theorem fact151 : TopologyByExample.PunctiformSpace (OnePoint ℕ) :=
  propLogic2 _ _ fact142 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (OnePoint ℕ)))
theorem fact152 : TopologyByExample.PunctiformSpace (ℕ × OnePoint ℕ) :=
  propLogic31 _ _ _ fact150 fact151 (fun _ _ ↦ «conditional_rule.product-punctiform-preserves» (X := (ℕ)) (Y := (OnePoint ℕ)))
theorem fact153 : ¬(TopologyByExample.AbelianHomeomorphismGroup ℕ) :=
  propLogic0 _ _ _ fact92 fact93 (fun _ _ ↦ «conditional_rule.discrete-abelian-homeo-implies-finite» (X := (ℕ)))
theorem fact154 : ¬(TopologyByExample.RigidSpace ℕ) :=
  propLogic5 _ _ fact153 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (ℕ)))
theorem fact155 : ¬(TopologyByExample.RigidSpace (ℕ × OnePoint ℕ)) :=
  have _h270 : Nonempty ℕ := condition95
  have _h271 : Nonempty (OnePoint ℕ) := condition96
  propLogic111 _ _ _ fact154 («conditional_rule.product-rigid-reflects» (X := (ℕ)) (Y := (OnePoint ℕ)))
theorem fact156 : TopologyByExample.ScatteredSpace (ℕ × OnePoint ℕ) :=
  propLogic31 _ _ _ fact125 fact134 (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
theorem fact157 : SecondCountableTopology ℕ :=
  propLogic4 _ _ fact117 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact158 : SecondCountableTopology (OnePoint ℕ) :=
  propLogic4 _ _ fact101 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (OnePoint ℕ)))
theorem fact159 : SecondCountableTopology (ℕ × OnePoint ℕ) :=
  propLogic31 _ _ _ fact157 fact158 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ)) (Y := (OnePoint ℕ)))
theorem fact160 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic4 _ _ fact100 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact161 : TopologicalSpace.SeparableSpace (OnePoint ℕ) :=
  propLogic42 _ _ fact160 («conditional_rule.one-point-compactification-separable» (X := (ℕ)))
theorem fact162 : TopologicalSpace.SeparableSpace (ℕ × OnePoint ℕ) :=
  propLogic31 _ _ _ fact160 fact161 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ)) (Y := (OnePoint ℕ)))
theorem fact163 : ¬(Subsingleton (ℕ × OnePoint ℕ)) :=
  propLogic5 _ _ fact98 (fun _ ↦ «conditional_rule.subsingleton-implies-compact-open-homeo-group» (X := (ℕ × OnePoint ℕ)))
theorem fact164 : TotallyDisconnectedSpace (ℕ × OnePoint ℕ) :=
  propLogic31 _ _ _ fact128 fact142 (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
theorem fact165 : ExtremallyDisconnected ℕ :=
  propLogic4 _ _ fact92 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (ℕ)))
theorem fact166 : TopologyByExample.SequentiallyDiscreteSpace ℕ :=
  propLogic8 _ _ _ fact165 fact139 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (ℕ)))
theorem fact167 : TopologyByExample.TotallyPathDisconnectedSpace ℕ :=
  propLogic4 _ _ fact166 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (ℕ)))
theorem fact168 : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint ℕ) :=
  propLogic28 _ _ _ fact110 fact141 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (OnePoint ℕ)))
theorem fact169 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ × OnePoint ℕ) :=
  propLogic31 _ _ _ fact167 fact168 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
theorem fact170 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ × OnePoint ℕ) :=
  propLogic31 _ _ _ fact147 fact121 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (ℕ × OnePoint ℕ)))
theorem fact171 : ¬(LocallyCompactSpace TopologyByExample.DiscreteRationalExtension) := TopologyByExample.PolishSpaces.discreteRationalExtension_not_locallyCompact
theorem fact172 : ¬(AlexandrovDiscrete TopologyByExample.DiscreteRationalExtension) :=
  propLogic6 _ _ fact171 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact173 : ¬(SigmaCompactSpace TopologyByExample.DiscreteRationalExtension) := TopologyByExample.DiscreteRationalExtension.not_sigmaCompactSpace
theorem fact174 : ¬(CompactSpace TopologyByExample.DiscreteRationalExtension) :=
  propLogic6 _ _ fact173 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact175 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.DiscreteRationalExtension) := TopologyByExample.HomeoGroups.discreteRationalExtension_not_compactOpenHomeoGroup
theorem fact176 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.DiscreteRationalExtension := TopologyByExample.DiscreteRationalExtension.isCompletelyMetrizableSpace
theorem fact177 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DiscreteRationalExtension) := TopologyByExample.PolishSpaces.discreteRationalExtension_not_countableDenseHomogeneous
theorem fact178 : ZeroDimensionalSpace TopologyByExample.DiscreteRationalExtension := TopologyByExample.DiscreteRationalExtension.zeroDimensionalSpace
theorem fact179 : TopologyByExample.CountableDimensionalSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic2 _ _ fact178 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact180 : SecondCountableTopology TopologyByExample.DiscreteRationalExtension := TopologyByExample.DiscreteRationalExtension.secondCountableTopology
theorem fact181 : LindelofSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic2 _ _ fact180 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact182 : TopologyByExample.DimAtMostOneSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic9 _ _ _ fact181 fact178 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact183 : ¬(DiscreteTopology TopologyByExample.DiscreteRationalExtension) :=
  propLogic5 _ _ fact175 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact184 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic4 _ _ fact182 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact185 : TopologyByExample.HasIsolatedPoint TopologyByExample.DiscreteRationalExtension := TopologyByExample.PolishSpaces.discreteRationalExtension_hasIsolatedPoint
theorem fact186 : ¬(LocallyConnectedSpace TopologyByExample.DiscreteRationalExtension) :=
  propLogic50 _ _ _ fact178 fact172 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact187 : TopologicalSpace.MetrizableSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic4 _ _ fact176 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact188 : ParacompactSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic4 _ _ fact187 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact189 : T2Space TopologyByExample.DiscreteRationalExtension :=
  propLogic4 _ _ fact187 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact190 : NormalSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic9 _ _ _ fact188 fact189 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact191 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.DiscreteRationalExtension) := TopologyByExample.PolishSpaces.discreteRationalExtension_not_nowhereLocallyCompact
theorem fact192 : ¬(TopologyByExample.RigidSpace TopologyByExample.DiscreteRationalExtension) := TopologyByExample.PolishSpaces.discreteRationalExtension_not_rigid
theorem fact193 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.DiscreteRationalExtension) :=
  propLogic0 _ _ _ fact180 fact173 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact194 : TopologicalSpace.SeparableSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic4 _ _ fact180 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact195 : T1Space TopologyByExample.DiscreteRationalExtension :=
  propLogic2 _ _ fact189 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact196 : T0Space TopologyByExample.DiscreteRationalExtension :=
  propLogic2 _ _ fact195 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact197 : TotallySeparatedSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic14 _ _ _ fact178 fact196 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact198 : TotallyDisconnectedSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic2 _ _ fact197 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact199 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic31 _ _ _ fact190 fact184 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact200 : ¬(TopologyByExample.AbelianHomeomorphismGroup (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HomeoGroups.halfOpenInterval_not_abelian
theorem fact201 : TopologyByExample.ArcConnectedSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.arcConnectedSpace_halfOpenInterval
theorem fact202 : ¬(CompactSpace (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HalfOpenInterval.not_compactSpace
theorem fact203 : TopologicalSpace.MetrizableSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.metrizableSpace
theorem fact204 : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) ∧ WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.sigmaLocallyCompact
theorem fact205 : WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact204 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem fact206 : TopologicalSpace.IsCompletelyMetrizableSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic9 _ _ _ fact203 fact205 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact207 : TopologyByExample.PathPreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact201 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact208 : PreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact207 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact209 : TopologyByExample.EmbeddableInRealLine (Set.Ico (0 : ℝ) 1) := TopologyByExample.PolishSpaces.halfOpenInterval_embeddableInRealLine
theorem fact210 : TopologyByExample.CountableDimensionalSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact209 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact211 : TopologyByExample.CWComplexSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.CWManifolds.halfOpenInterval_cwComplexSpace
theorem fact212 : ¬(TopologyByExample.FixedPointProperty (Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.halfOpenInterval_not_fixedPointProperty
theorem fact213 : T2Space (Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact203 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact214 : T1Space (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact213 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Set.Ico (0 : ℝ) 1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition215 : Nonempty (Set.Ico (0 : ℝ) 1) := by
  have h357 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  exact h357
theorem fact216 : ¬(Subsingleton (Set.Ico (0 : ℝ) 1)) :=
  have _h358 : Nonempty (Set.Ico (0 : ℝ) 1) := condition215
  propLogic5 _ _ fact212 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact217 : ¬(TopologyByExample.HasIsolatedPoint (Set.Ico (0 : ℝ) 1)) :=
  propLogic33 _ _ _ _ fact208 fact214 fact216 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact218 : ¬(IndiscreteTopology (Set.Ico (0 : ℝ) 1)) :=
  propLogic5 _ _ fact202 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact219 : RegularSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact203 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact220 : LocallyCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic9 _ _ _ fact219 fact205 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact221 : LocallyConnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact211 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact222 : ¬(TopologyByExample.NowhereLocallyCompactSpace (Set.Ico (0 : ℝ) 1)) :=
  have _h370 : Nonempty (Set.Ico (0 : ℝ) 1) := condition215
  propLogic25 _ _ fact205 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact223 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic35 _ _ _ fact207 fact216 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact224 : ¬(TopologyByExample.PunctiformSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic6 _ _ fact223 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact225 : ¬(TopologyByExample.RigidSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic5 _ _ fact200 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact226 : ¬(TopologyByExample.ScatteredSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic20 _ _ _ fact201 fact216 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact227 : SecondCountableTopology (Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact209 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact228 : TopologicalSpace.SeparableSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact227 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact229 : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact204 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem fact230 : ¬(TotallyDisconnectedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic6 _ _ fact223 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact231 : ¬(TotallySeparatedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic5 _ _ fact230 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact232 : ¬(ZeroDimensionalSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic37 _ _ _ fact208 fact218 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact233 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℕ) :=
  propLogic3 _ _ fact99 («conditional_rule.countable-power-completely-metrizable» (X := (ℕ)))
theorem fact234 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RSWSpace := TopologyByExample.rswSpace_completelyMetrizable
theorem fact235 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) :=
  propLogic56 _ _ _ fact233 fact234 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
theorem fact236 : BaireSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) :=
  propLogic2 _ _ fact235 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
theorem fact237 : TopologicalSpace.MetrizableSpace TopologyByExample.RSWSpace :=
  propLogic4 _ _ fact234 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RSWSpace)))
theorem fact238 : TopologicalSpace.SeparableSpace TopologyByExample.RSWSpace := TopologyByExample.rswSpace_separable
theorem fact239 : SecondCountableTopology TopologyByExample.RSWSpace :=
  propLogic8 _ _ _ fact237 fact238 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RSWSpace)))
theorem fact240 : PerfectlyNormalSpace TopologyByExample.RSWSpace :=
  propLogic4 _ _ fact237 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RSWSpace)))
theorem fact241 : CompletelyNormalSpace TopologyByExample.RSWSpace :=
  propLogic2 _ _ fact240 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RSWSpace)))
theorem fact242 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RSWSpace) := TopologyByExample.rswSpace_not_weaklyInfiniteDimensional
theorem fact243 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RSWSpace) :=
  propLogic62 _ _ _ _ fact239 fact241 fact242 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RSWSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition244 : Nonempty (ℕ → ℕ) := by
  have h409 : Nonempty (ℕ → ℕ) := inferInstance
  exact h409
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition245 : Nonempty TopologyByExample.RSWSpace := by
  have h411 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  exact h411
theorem fact246 : ¬(TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  have _h410 : Nonempty (ℕ → ℕ) := condition244
  have _h412 : Nonempty TopologyByExample.RSWSpace := condition245
  propLogic63 _ _ _ fact243 («conditional_rule.product-countable-dimensional-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
theorem fact247 : ParacompactSpace TopologyByExample.RSWSpace :=
  propLogic4 _ _ fact237 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.RSWSpace)))
theorem fact248 : TotallySeparatedSpace TopologyByExample.RSWSpace := TopologyByExample.rswSpace_totallySeparated
theorem fact249 : T2Space TopologyByExample.RSWSpace :=
  propLogic2 _ _ fact248 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.RSWSpace)))
theorem fact250 : NormalSpace TopologyByExample.RSWSpace :=
  propLogic9 _ _ _ fact247 fact249 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.RSWSpace)))
theorem fact251 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RSWSpace) :=
  propLogic0 _ _ _ fact250 fact242 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RSWSpace)))
theorem fact252 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RSWSpace) :=
  propLogic6 _ _ fact251 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.RSWSpace)))
theorem fact253 : ¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  have _h425 : Nonempty (ℕ → ℕ) := condition244
  have _h426 : Nonempty TopologyByExample.RSWSpace := condition245
  propLogic63 _ _ _ fact252 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
theorem fact254 : ¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  have _h429 : Nonempty (ℕ → ℕ) := condition244
  have _h430 : Nonempty TopologyByExample.RSWSpace := condition245
  propLogic63 _ _ _ fact251 («conditional_rule.product-finite-dimensional-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
theorem fact255 : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℕ) :=
  propLogic15 _ _ _ _ fact94 («conditional_rule.countable-power-polish-clauses» (X := (ℕ)))
theorem fact256 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → ℕ)) :=
  propLogic16 _ _ fact255 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ → ℕ)))
theorem fact257 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  propLogic59 _ _ _ fact256 («conditional_rule.product-has-isolated-point» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
theorem fact258 : TopologyByExample.PunctiformSpace (ℕ → ℕ) :=
  propLogic4 _ _ fact150 (fun _ ↦ «conditional_rule.countable-power-punctiform» (X := (ℕ)))
theorem fact259 : TotallyDisconnectedSpace TopologyByExample.RSWSpace :=
  propLogic2 _ _ fact248 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RSWSpace)))
theorem fact260 : TopologyByExample.PunctiformSpace TopologyByExample.RSWSpace :=
  propLogic2 _ _ fact259 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (TopologyByExample.RSWSpace)))
theorem fact261 : TopologyByExample.PunctiformSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) :=
  propLogic56 _ _ _ fact258 fact260 (fun _ _ ↦ «conditional_rule.product-punctiform-preserves» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
theorem fact262 : SecondCountableTopology (ℕ → ℕ) :=
  propLogic3 _ _ fact157 («conditional_rule.countable-power-second-countable» (X := (ℕ)))
theorem fact263 : SecondCountableTopology ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) :=
  propLogic56 _ _ _ fact262 fact239 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
theorem fact264 : TopologicalSpace.SeparableSpace (ℕ → ℕ) :=
  propLogic3 _ _ fact160 («conditional_rule.countable-power-separable» (X := (ℕ)))
theorem fact265 : TopologicalSpace.SeparableSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) :=
  propLogic56 _ _ _ fact264 fact238 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
theorem fact266 : T1Space (ℕ → ℕ) :=
  propLogic3 _ _ fact140 («conditional_rule.countable-power-t1» (X := (ℕ)))
theorem fact267 : T1Space TopologyByExample.RSWSpace :=
  propLogic2 _ _ fact249 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RSWSpace)))
theorem fact268 : T1Space ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) :=
  propLogic56 _ _ _ fact266 fact267 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
theorem fact269 : TotallyDisconnectedSpace (ℕ → ℕ) :=
  propLogic3 _ _ fact128 («conditional_rule.countable-power-totally-disconnected» (X := (ℕ)))
theorem fact270 : TotallyDisconnectedSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) :=
  propLogic56 _ _ _ fact269 fact259 (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
theorem fact271 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → ℕ) :=
  propLogic3 _ _ fact167 («conditional_rule.countable-power-totally-path-disconnected» (X := (ℕ)))
theorem fact272 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RSWSpace :=
  propLogic4 _ _ fact259 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.RSWSpace)))
theorem fact273 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) :=
  propLogic56 _ _ _ fact271 fact272 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
theorem fact274 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  have _h471 : Nonempty (ℕ → ℕ) := condition244
  have _h472 : Nonempty TopologyByExample.RSWSpace := condition245
  propLogic63 _ _ _ fact242 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
theorem fact275 : ¬(WeaklyLocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.MetricFan.not_weaklyLocallyCompactSpace
theorem fact276 : ¬(CompactSpace TopologyByExample.MetricFan) :=
  propLogic6 _ _ fact275 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition277 : Nonempty (ℕ → Bool) := by
  have h477 : Nonempty (ℕ → Bool) := inferInstance
  exact h477
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition278 : Nonempty TopologyByExample.MetricFan := by
  have h479 : Nonempty TopologyByExample.MetricFan := inferInstance
  exact h479
theorem fact279 : ¬(CompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h478 : Nonempty (ℕ → Bool) := condition277
  have _h480 : Nonempty TopologyByExample.MetricFan := condition278
  propLogic69 _ _ _ fact276 («conditional_rule.product-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact280 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact281 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic2 _ _ fact280 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem fact282 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic3 _ _ fact281 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
theorem fact283 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.MetricFan := TopologyByExample.MetricFan.instAlmostDiscreteSpace
theorem fact284 : TopologyByExample.ScatteredSpace TopologyByExample.MetricFan :=
  propLogic4 _ _ fact283 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.MetricFan)))
theorem fact285 : TopologicalSpace.MetrizableSpace TopologyByExample.MetricFan := inferInstance
theorem fact286 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.MetricFan :=
  propLogic56 _ _ _ fact284 fact285 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-completely-metrizable» (X := (TopologyByExample.MetricFan)))
theorem fact287 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic56 _ _ _ fact282 fact286 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact288 : Finite Bool :=
  have h498 : Finite Bool := inferInstance
  let : Finite Bool := h498
  (by
    let X := Bool
    let h_finite := h498
    exact (inferInstance))
theorem fact289 : CompactSpace Bool :=
  propLogic2 _ _ fact288 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact290 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic24 _ _ fact289 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
theorem fact291 : Countable TopologyByExample.MetricFan := inferInstance
theorem fact292 : SigmaCompactSpace TopologyByExample.MetricFan :=
  propLogic4 _ _ fact291 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.MetricFan)))
theorem fact293 : SigmaCompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic56 _ _ _ fact290 fact292 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact294 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact295 : SecondCountableTopology Bool :=
  propLogic4 _ _ fact294 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact296 : SecondCountableTopology (ℕ → Bool) :=
  propLogic3 _ _ fact295 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact297 : FirstCountableTopology TopologyByExample.MetricFan :=
  propLogic2 _ _ fact285 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.MetricFan)))
theorem fact298 : SecondCountableTopology TopologyByExample.MetricFan :=
  propLogic28 _ _ _ fact291 fact297 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.MetricFan)))
theorem fact299 : SecondCountableTopology ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic56 _ _ _ fact296 fact298 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact300 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic4 _ _ fact280 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact301 : T2Space Bool :=
  propLogic4 _ _ fact300 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact302 : T2Space (ℕ → Bool) :=
  propLogic3 _ _ fact301 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact303 : T2Space TopologyByExample.MetricFan :=
  propLogic4 _ _ fact285 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.MetricFan)))
theorem fact304 : T2Space ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic56 _ _ _ fact302 fact303 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact305 : ¬(LocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_locallyCompact
theorem fact306 : ¬(LocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h525 : Nonempty (ℕ → Bool) := condition277
  have _h526 : Nonempty TopologyByExample.MetricFan := condition278
  propLogic63 _ _ _ fact305 («conditional_rule.product-locally-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact307 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  propLogic115 _ _ _ _ _ fact293 fact299 fact304 fact306 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
theorem fact308 : TopologyByExample.EmbeddableInRealLine (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_embeddableInRealLine
theorem fact309 : TopologyByExample.CountableDimensionalSpace (ℕ → Bool) :=
  propLogic2 _ _ fact308 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ → Bool)))
theorem fact310 : TopologyByExample.CountableDimensionalSpace TopologyByExample.MetricFan :=
  propLogic4 _ _ fact291 (fun _ ↦ «conditional_rule.countable-implies-countable-dimensional» (X := (TopologyByExample.MetricFan)))
theorem fact311 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic56 _ _ _ fact309 fact310 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact312 : CompactSpace (ℕ → Bool) :=
  propLogic3 _ _ fact289 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact313 : LindelofSpace TopologyByExample.MetricFan :=
  propLogic4 _ _ fact291 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.MetricFan)))
theorem fact314 : LindelofSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic99 _ _ _ _ _ fact312 fact313 («conditional_rule.product-lindelof-compact-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact315 : ZeroDimensionalSpace Bool :=
  propLogic4 _ _ fact280 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact316 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic3 _ _ fact315 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact317 : ZeroDimensionalSpace TopologyByExample.MetricFan :=
  propLogic31 _ _ _ fact284 fact285 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.MetricFan)))
theorem fact318 : ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic56 _ _ _ fact316 fact317 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact319 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic9 _ _ _ fact314 fact318 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
theorem fact320 : ¬(Subsingleton Bool) :=
  have h554 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h554
  (by
    let X := Bool
    let h_nontrivial := h554
    exact (not_subsingleton X))
theorem fact321 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic10 _ _ fact320 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact322 : ¬(DiscreteTopology ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h556 : Nonempty TopologyByExample.MetricFan := condition278
  propLogic52 _ _ fact321 («conditional_rule.product-discrete-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact323 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic4 _ _ fact319 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
theorem fact324 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact325 : TopologyByExample.BihomogeneousSpace Bool :=
  propLogic4 _ _ fact324 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Bool)))
theorem fact326 : TopologyByExample.HomogeneousSpace Bool :=
  propLogic4 _ _ fact325 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Bool)))
theorem fact327 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic4 _ _ fact326 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
theorem fact328 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic22 _ _ _ fact327 fact321 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
theorem fact329 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  propLogic59 _ _ _ fact328 («conditional_rule.product-has-isolated-point» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact330 : ¬(PreconnectedSpace Bool) :=
  propLogic0 _ _ _ fact280 fact320 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact331 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic17 _ _ _ fact330 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
theorem fact332 : ¬(LocallyConnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h575 : Nonempty (ℕ → Bool) := condition277
  have _h576 : Nonempty TopologyByExample.MetricFan := condition278
  propLogic59 _ _ _ fact331 («conditional_rule.product-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact333 : CompletelyRegularSpace Bool :=
  propLogic4 _ _ fact324 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (Bool)))
theorem fact334 : RegularSpace Bool :=
  propLogic4 _ _ fact333 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Bool)))
theorem fact335 : RegularSpace (ℕ → Bool) :=
  propLogic3 _ _ fact334 («conditional_rule.countable-power-regular» (X := (Bool)))
theorem fact336 : CompletelyNormalSpace TopologyByExample.MetricFan :=
  propLogic4 _ _ fact283 (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (TopologyByExample.MetricFan)))
theorem fact337 : NormalSpace TopologyByExample.MetricFan :=
  propLogic4 _ _ fact336 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.MetricFan)))
theorem fact338 : PerfectlyNormalSpace TopologyByExample.MetricFan :=
  propLogic4 _ _ fact285 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.MetricFan)))
theorem fact339 : TopologyByExample.CountablyParacompactSpace TopologyByExample.MetricFan :=
  propLogic2 _ _ fact338 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.MetricFan)))
theorem fact340 : NormalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic116 _ _ _ _ _ _ _ _ _ _ _ fact312 fact335 fact296 fact337 fact339 («conditional_rule.product-normal-compact-regular-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact341 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic24 _ _ fact289 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
theorem fact342 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → Bool)) :=
  have _h598 : Nonempty (ℕ → Bool) := condition277
  propLogic25 _ _ fact341 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (ℕ → Bool)))
theorem fact343 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_nowhereLocallyCompact
theorem fact344 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  propLogic72 _ _ _ fact342 fact343 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact345 : ¬(TopologyByExample.RigidSpace (ℕ → Bool)) :=
  propLogic27 _ _ _ _ _ fact316 fact282 fact296 fact321 (fun _ _ _ _ ↦ «conditional_rule.zero-dim-polish-rigid-implies-discrete» (X := (ℕ → Bool)))
theorem fact346 : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h604 : Nonempty (ℕ → Bool) := condition277
  have _h605 : Nonempty TopologyByExample.MetricFan := condition278
  propLogic64 _ _ _ fact345 («conditional_rule.product-rigid-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact347 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic10 _ _ fact320 («conditional_rule.countable-power-scattered» (X := (Bool)))
theorem fact348 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h610 : Nonempty (ℕ → Bool) := condition277
  have _h611 : Nonempty TopologyByExample.MetricFan := condition278
  propLogic59 _ _ _ fact347 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact349 : TopologicalSpace.SeparableSpace Bool :=
  propLogic4 _ _ fact295 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact350 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic3 _ _ fact349 («conditional_rule.countable-power-separable» (X := (Bool)))
theorem fact351 : TopologicalSpace.SeparableSpace TopologyByExample.MetricFan :=
  propLogic4 _ _ fact291 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.MetricFan)))
theorem fact352 : TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic56 _ _ _ fact350 fact351 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact353 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic2 _ _ fact280 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact354 : TotallyDisconnectedSpace Bool :=
  propLogic26 _ _ _ _ fact289 fact294 fact353 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact355 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic3 _ _ fact354 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
theorem fact356 : T1Space TopologyByExample.MetricFan :=
  propLogic2 _ _ fact303 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MetricFan)))
theorem fact357 : TotallyDisconnectedSpace TopologyByExample.MetricFan :=
  propLogic28 _ _ _ fact284 fact356 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.MetricFan)))
theorem fact358 : TotallyDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic56 _ _ _ fact355 fact357 (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact359 : TopologyByExample.TotallyPathDisconnectedSpace Bool :=
  propLogic4 _ _ fact354 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Bool)))
theorem fact360 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool) :=
  propLogic3 _ _ fact359 («conditional_rule.countable-power-totally-path-disconnected» (X := (Bool)))
theorem fact361 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MetricFan :=
  propLogic28 _ _ _ fact291 fact356 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.MetricFan)))
theorem fact362 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic56 _ _ _ fact360 fact361 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact363 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic31 _ _ _ fact340 fact323 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
theorem fact364 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PseudoArcConstruction.not_biconnected
theorem fact365 : CompactSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact366 : TopologicalSpace.MetrizableSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact367 : WeaklyLocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ fact365 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact368 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic9 _ _ _ fact366 fact367 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact369 : PreconnectedSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact370 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PseudoArcConstruction.totallyPathDisconnectedSpace
theorem fact371 : ¬(Subsingleton TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic5 _ _ fact364 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact372 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic117 _ _ _ fact370 fact371 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact373 : ¬(ContractibleSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic6 _ _ fact372 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact374 : SecondCountableTopology TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact375 : TopologicalSpace.SeparableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ fact374 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact376 : RegularSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ fact366 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact377 : LocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic9 _ _ _ fact376 fact367 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact378 : ¬(LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PseudoArcConstruction.not_locallyConnectedSpace
theorem fact379 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic84 _ _ _ _ _ _ fact368 fact375 fact369 fact377 fact378 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact380 : TopologyByExample.DimAtMostOneSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PolishSpaces.pseudoArc_dimAtMostOne
theorem fact381 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ fact380 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact382 : TopologyByExample.CountableDimensionalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic80 _ _ _ _ fact381 fact374 fact376 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact383 : ¬(DiscreteTopology TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic6 _ _ fact378 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact384 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PolishSpaces.pseudoArc_not_embeddableInRealLine
theorem fact385 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PolishSpaces.pseudoArc_not_hasCountableDispersionSet
theorem fact386 : TopologyByExample.HomogeneousSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PolishSpaces.pseudoArc_homogeneous
theorem fact387 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic22 _ _ _ fact386 fact383 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact388 : T2Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ fact366 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact389 : NormalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic8 _ _ _ fact365 fact388 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition390 : Nonempty TopologyByExample.PseudoArcConstruction.Space := by
  have h674 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h674
theorem fact391 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space) :=
  have _h675 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition390
  propLogic25 _ _ fact367 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact392 : ¬(TotallyDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic5 _ _ fact385 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact393 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic20 _ _ _ fact365 fact392 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact394 : ¬(TopologyByExample.RigidSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic20 _ _ _ fact386 fact371 (fun _ _ ↦ «conditional_rule.homogeneous-rigid-implies-subsingleton» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact395 : T1Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2 _ _ fact370 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact396 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic87 _ _ _ fact395 fact392 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact397 : SigmaCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ fact365 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact398 : ¬(TotallySeparatedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic5 _ _ fact392 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact399 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic31 _ _ _ fact389 fact381 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact400 : ¬(ZeroDimensionalSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic88 _ _ _ _ fact374 fact395 fact384 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact401 : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem fact402 : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem fact403 : TopologyByExample.BihomogeneousSpace ℝ :=
  propLogic4 _ _ fact401 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ)))
theorem fact404 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact405 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact406 : ∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder := TopologyByExample.PolishSpaces.realLine_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact407 : CompletelyNormalSpace ℝ := by
  first
  | infer_instance
  |
    have h698 : (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (CompletelyNormalSpace ℝ) := by
      clear * -
      let X : Type _ := ℝ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℝ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℝ)
    have h697 : CompletelyNormalSpace ℝ := propLogic2 (CompletelyNormalSpace ℝ) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) fact406 h698
    exact h697
theorem fact408 : CompletelyRegularSpace ℝ :=
  propLogic4 _ _ fact401 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℝ)))
theorem fact409 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact410 : PreconnectedSpace ℝ :=
  propLogic2 _ _ fact409 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact411 : TopologyByExample.CountableDenseHomogeneousSpace ℝ := TopologyByExample.PolishSpaces.realLine_countableDenseHomogeneous
theorem fact412 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact413 : TopologyByExample.CountableDimensionalSpace ℝ :=
  propLogic2 _ _ fact412 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℝ)))
theorem fact414 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact415 : TopologyByExample.DimAtMostOneSpace ℝ :=
  propLogic2 _ _ fact412 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℝ)))
theorem fact416 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition417 : Nonempty ℝ := by
  have h709 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h709
theorem fact418 : ¬(Subsingleton ℝ) :=
  have _h710 : Nonempty ℝ := condition417
  propLogic5 _ _ fact416 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact419 : ¬(DiscreteTopology ℝ) :=
  propLogic32 _ _ _ fact410 fact418 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact420 : TopologyByExample.FiniteDimensionalSpace ℝ :=
  propLogic4 _ _ fact415 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℝ)))
theorem fact421 : TopologyByExample.HasCountableDispersionSet ℝ :=
  propLogic4 _ _ fact412 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℝ)))
theorem fact422 : TopologyByExample.HomogeneousSpace ℝ :=
  propLogic4 _ _ fact403 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ)))
theorem fact423 : ¬(TopologyByExample.HasIsolatedPoint ℝ) :=
  propLogic22 _ _ _ fact422 fact419 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℝ)))
theorem fact424 : ¬(IndiscreteTopology ℝ) :=
  propLogic5 _ _ fact404 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact425 : LocallyCompactSpace ℝ :=
  propLogic28 _ _ _ fact410 fact412 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (ℝ)))
theorem fact426 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact427 : LocallyConnectedSpace ℝ :=
  propLogic2 _ _ fact426 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact428 : ¬(TopologyByExample.NowhereLocallyCompactSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_nowhereLocallyCompact
theorem fact429 : ¬(TopologyByExample.PunctiformSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_punctiform
theorem fact430 : RegularSpace ℝ :=
  propLogic4 _ _ fact408 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℝ)))
theorem fact431 : ¬(TopologyByExample.RigidSpace ℝ) :=
  propLogic118 _ _ _ fact412 fact429 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (ℝ)) (h2 := h2))
theorem fact432 : ¬(TopologyByExample.ScatteredSpace ℝ) :=
  propLogic20 _ _ _ fact402 fact418 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (ℝ)))
theorem fact433 : SecondCountableTopology ℝ :=
  propLogic4 _ _ fact412 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact434 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic4 _ _ fact433 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (ℝ)))
theorem fact435 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact436 : SigmaCompactSpace ℝ :=
  propLogic2 _ _ fact435 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact437 : TopologyByExample.SigmaLocallyFiniteBase ℝ :=
  propLogic4 _ _ fact433 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (ℝ)))
theorem fact438 : T2Space ℝ :=
  propLogic4 _ _ fact414 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact439 : T1Space ℝ :=
  propLogic2 _ _ fact438 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact440 : ¬(TotallyDisconnectedSpace ℝ) :=
  propLogic5 _ _ fact429 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℝ)))
theorem fact441 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ) :=
  propLogic35 _ _ _ fact409 fact418 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (ℝ)))
theorem fact442 : ¬(TotallySeparatedSpace ℝ) :=
  propLogic5 _ _ fact440 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℝ)))
theorem fact443 : TopologyByExample.WeaklyInfiniteDimensionalSpace ℝ :=
  propLogic19 _ _ _ _ fact433 fact407 fact413 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℝ)))
theorem fact444 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic37 _ _ _ fact410 fact424 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact445 : ¬(SigmaCompactSpace TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_sigmaCompactSpace
theorem fact446 : ¬(CompactSpace TopologyByExample.RigidRealPower) :=
  propLogic6 _ _ fact445 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact447 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.isCompletelyMetrizableSpace
theorem fact448 : TopologicalSpace.MetrizableSpace TopologyByExample.RigidRealPower :=
  propLogic4 _ _ fact447 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RigidRealPower)))
theorem fact449 : PerfectlyNormalSpace TopologyByExample.RigidRealPower :=
  propLogic4 _ _ fact448 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RigidRealPower)))
theorem fact450 : CompletelyNormalSpace TopologyByExample.RigidRealPower :=
  propLogic2 _ _ fact449 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RigidRealPower)))
theorem fact451 : ContractibleSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.contractibleSpace
theorem fact452 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidRealPower :=
  propLogic4 _ _ fact451 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.RigidRealPower)))
theorem fact453 : PreconnectedSpace TopologyByExample.RigidRealPower :=
  propLogic2 _ _ fact452 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RigidRealPower)))
theorem fact454 : TopologicalSpace.SeparableSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.separableSpace
theorem fact455 : SecondCountableTopology TopologyByExample.RigidRealPower :=
  propLogic8 _ _ _ fact448 fact454 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RigidRealPower)))
theorem fact456 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_weaklyInfiniteDimensionalSpace
theorem fact457 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidRealPower) :=
  propLogic62 _ _ _ _ fact455 fact450 fact456 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RigidRealPower)))
theorem fact458 : ParacompactSpace TopologyByExample.RigidRealPower :=
  propLogic4 _ _ fact448 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.RigidRealPower)))
theorem fact459 : T2Space TopologyByExample.RigidRealPower :=
  propLogic4 _ _ fact448 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RigidRealPower)))
theorem fact460 : NormalSpace TopologyByExample.RigidRealPower :=
  propLogic9 _ _ _ fact458 fact459 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.RigidRealPower)))
theorem fact461 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidRealPower) :=
  propLogic0 _ _ _ fact460 fact456 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RigidRealPower)))
theorem fact462 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidRealPower) :=
  propLogic6 _ _ fact461 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.RigidRealPower)))
theorem fact463 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_fixedPointProperty
theorem fact464 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_hasCountableDispersionSet
theorem fact465 : ¬(LocallyCompactSpace TopologyByExample.RigidRealPower) :=
  propLogic66 _ _ _ _ fact453 fact448 fact445 (fun _ _ _ ↦ «conditional_rule.connected-locally-compact-metrizable-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact466 : LocallyConnectedSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.locallyConnectedSpace
theorem fact467 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_nowhereLocallyCompactSpace
theorem fact468 : RegularSpace TopologyByExample.RigidRealPower :=
  propLogic4 _ _ fact448 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RigidRealPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition469 : Nonempty TopologyByExample.RigidRealPower := by
  have h786 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  exact h786
theorem fact470 : ¬(Subsingleton TopologyByExample.RigidRealPower) :=
  have _h787 : Nonempty TopologyByExample.RigidRealPower := condition469
  propLogic5 _ _ fact463 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.RigidRealPower)))
theorem fact471 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidRealPower) :=
  propLogic35 _ _ _ fact452 fact470 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.RigidRealPower)))
theorem fact472 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RigidRealPower) :=
  propLogic78 _ _ _ fact468 fact465 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact473 : ¬(CompactSpace (ℕ → ℝ)) :=
  propLogic45 _ _ fact404 («conditional_rule.countable-power-compact» (X := (ℝ)))
theorem fact474 : ¬(CompactSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic83 _ _ _ fact473 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
theorem fact475 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℝ) :=
  propLogic42 _ _ fact405 («conditional_rule.countable-power-completely-metrizable» (X := (ℝ)))
theorem fact476 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)) :=
  propLogic79 _ _ _ fact282 fact475 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
theorem fact477 : TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → Bool) := TopologyByExample.HomeoGroups.cantor_slh
theorem fact478 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) :=
  propLogic8 _ _ _ fact282 fact477 (fun _ _ ↦ «conditional_rule.completely-metrizable-strongly-locally-homogeneous-implies-cdh» (X := (ℕ → Bool)))
theorem fact479 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℝ) := TopologyByExample.PolishSpaces.realPower_countableDenseHomogeneous
theorem fact480 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)) :=
  propLogic9 _ _ _ fact478 fact479 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
theorem fact481 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → ℝ)) :=
  propLogic70 _ _ _ _ _ fact438 fact441 («conditional_rule.countable-power-closed-arc-dimension» (X := (ℝ)))
theorem fact482 : ¬(TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic83 _ _ _ fact481 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
theorem fact483 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → ℝ)) :=
  propLogic71 _ _ _ _ _ fact438 fact441 («conditional_rule.countable-power-closed-arc-dimension» (X := (ℝ)))
theorem fact484 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → ℝ)) :=
  propLogic6 _ _ fact483 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → ℝ)))
theorem fact485 : ¬(TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic83 _ _ _ fact484 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
theorem fact486 : ¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic81 _ _ _ fact321 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
theorem fact487 : ¬(TopologyByExample.EmbeddableInRealLine (ℕ → ℝ)) := TopologyByExample.PolishSpaces.realPower_not_embeddableInRealLine
theorem fact488 : ¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic83 _ _ _ fact487 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
theorem fact489 : ¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic83 _ _ _ fact483 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
theorem fact490 : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → ℝ)) := TopologyByExample.PolishSpaces.realPower_not_hasCountableDispersionSet
theorem fact491 : ¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic83 _ _ _ fact490 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
theorem fact492 : ¬(LocallyCompactSpace (ℕ → ℝ)) :=
  propLogic101 _ _ _ fact404 («conditional_rule.countable-power-locally-compact» (X := (ℝ)))
theorem fact493 : ¬(LocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic83 _ _ _ fact492 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
theorem fact494 : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic81 _ _ _ fact331 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
theorem fact495 : ¬(TopologyByExample.PunctiformSpace (ℕ → ℝ)) :=
  propLogic52 _ _ fact429 («conditional_rule.countable-power-punctiform-reflection» (X := (ℝ)))
theorem fact496 : ¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic83 _ _ _ fact495 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
theorem fact497 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic81 _ _ _ fact347 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
theorem fact498 : SecondCountableTopology (ℕ → ℝ) :=
  propLogic42 _ _ fact433 («conditional_rule.countable-power-second-countable» (X := (ℝ)))
theorem fact499 : SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ → ℝ)) :=
  propLogic79 _ _ _ fact296 fact498 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
theorem fact500 : TopologicalSpace.SeparableSpace (ℕ → ℝ) :=
  propLogic42 _ _ fact434 («conditional_rule.countable-power-separable» (X := (ℝ)))
theorem fact501 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)) :=
  propLogic79 _ _ _ fact350 fact500 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
theorem fact502 : ¬(SigmaCompactSpace (ℕ → ℝ)) :=
  propLogic18 _ _ fact404 («conditional_rule.countable-power-sigma-compact» (X := (ℝ)))
theorem fact503 : ¬(SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic83 _ _ _ fact502 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
theorem fact504 : ¬(TotallyDisconnectedSpace (ℕ → ℝ)) :=
  propLogic45 _ _ fact440 («conditional_rule.countable-power-totally-disconnected» (X := (ℝ)))
theorem fact505 : ¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic83 _ _ _ fact504 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
theorem fact506 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → ℝ)) :=
  propLogic45 _ _ fact441 («conditional_rule.countable-power-totally-path-disconnected» (X := (ℝ)))
theorem fact507 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic83 _ _ _ fact506 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
theorem fact508 : ¬(TotallySeparatedSpace (ℕ → ℝ)) :=
  propLogic45 _ _ fact442 («conditional_rule.countable-power-totally-separated» (X := (ℝ)))
theorem fact509 : ¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic83 _ _ _ fact508 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
theorem fact510 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℝ)) := TopologyByExample.PolishSpaces.not_weaklyInfiniteDimensionalSpace_realPower
theorem fact511 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic83 _ _ _ fact510 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
theorem fact512 : ¬(ZeroDimensionalSpace (ℕ → ℝ)) :=
  propLogic45 _ _ fact444 («conditional_rule.countable-power-zero-dimensional» (X := (ℝ)))
theorem fact513 : ¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic83 _ _ _ fact512 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
theorem fact514 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.isCompletelyMetrizableSpace
theorem fact515 : TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic103 _ _ _ fact514 fact281 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact516 : SecondCountableTopology TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.secondCountableTopology
theorem fact517 : TopologicalSpace.SeparableSpace TopologyByExample.DisjointCubes :=
  propLogic4 _ _ fact516 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.DisjointCubes)))
theorem fact518 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_hasIsolatedPoint
theorem fact519 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DisjointCubes) := TopologyByExample.PolishSpaces.disjointCubes_not_countableDenseHomogeneous
theorem fact520 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) :=
  propLogic119 _ _ _ _ _ _ _ _ _ _ fact517 fact349 fact518 fact280 fact519 («conditional_rule.sum-crowded-discrete-symmetry» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact521 : TopologyByExample.CountableDimensionalSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.countableDimensionalSpace
theorem fact522 : TopologyByExample.CountableDimensionalSpace Bool :=
  propLogic2 _ _ fact294 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (Bool)))
theorem fact523 : TopologyByExample.CountableDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic103 _ _ _ fact521 fact522 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact524 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.DisjointCubes) := TopologyByExample.PolishSpaces.disjointCubes_not_finiteDimensional
theorem fact525 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.DisjointCubes) :=
  propLogic6 _ _ fact524 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.DisjointCubes)))
theorem fact526 : ¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) :=
  propLogic59 _ _ _ fact525 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact527 : ¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) :=
  propLogic59 _ _ _ fact524 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact528 : TopologyByExample.ScatteredSpace Bool :=
  propLogic4 _ _ fact280 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact529 : TopologyByExample.HasIsolatedPoint Bool :=
  propLogic38 _ _ _ fact528 fact324 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (Bool)) (h2 := h2))
theorem fact530 : TopologyByExample.HasIsolatedPoint ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic104 _ _ _ fact529 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact531 : LocallyCompactSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.locallyCompactSpace
theorem fact532 : AlexandrovDiscrete Bool :=
  propLogic2 _ _ fact288 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Bool)))
theorem fact533 : LocallyCompactSpace Bool :=
  propLogic4 _ _ fact532 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Bool)))
theorem fact534 : LocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic103 _ _ _ fact531 fact533 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact535 : LocallyConnectedSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.locallyConnectedSpace
theorem fact536 : LocallyConnectedSpace Bool :=
  propLogic4 _ _ fact280 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (Bool)))
theorem fact537 : LocallyConnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic103 _ _ _ fact535 fact536 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact538 : WeaklyLocallyCompactSpace TopologyByExample.DisjointCubes :=
  propLogic4 _ _ fact531 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.DisjointCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition539 : Nonempty TopologyByExample.DisjointCubes := by
  have h901 : Nonempty TopologyByExample.DisjointCubes := inferInstance
  exact h901
theorem fact540 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.DisjointCubes) :=
  have _h902 : Nonempty TopologyByExample.DisjointCubes := condition539
  propLogic25 _ _ fact538 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.DisjointCubes)))
theorem fact541 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) :=
  propLogic59 _ _ _ fact540 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact542 : SecondCountableTopology ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic103 _ _ _ fact516 fact295 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact543 : TopologicalSpace.SeparableSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic103 _ _ _ fact517 fact349 («conditional_rule.sum-separable» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact544 : TopologyByExample.CWComplexSpace TopologyByExample.DisjointCubes := TopologyByExample.CWComplexes.disjointCubes_cw
theorem fact545 : PerfectlyNormalSpace TopologyByExample.DisjointCubes :=
  propLogic4 _ _ fact544 (fun _ ↦ «conditional_rule.cw-complex-implies-perfectly-normal» (X := (TopologyByExample.DisjointCubes)))
theorem fact546 : CompletelyNormalSpace TopologyByExample.DisjointCubes :=
  propLogic2 _ _ fact545 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.DisjointCubes)))
theorem fact547 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.DisjointCubes :=
  propLogic19 _ _ _ _ fact516 fact546 fact521 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.DisjointCubes)))
theorem fact548 : TopologyByExample.FullyT4Space Bool :=
  propLogic4 _ _ fact280 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (Bool)))
theorem fact549 : NormalSpace Bool :=
  propLogic4 _ _ fact548 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (Bool)))
theorem fact550 : TopologyByExample.DimAtMostOneSpace Bool :=
  propLogic2 _ _ fact294 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (Bool)))
theorem fact551 : TopologyByExample.FiniteDimensionalSpace Bool :=
  propLogic4 _ _ fact550 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Bool)))
theorem fact552 : TopologyByExample.WeaklyInfiniteDimensionalSpace Bool :=
  propLogic31 _ _ _ fact549 fact551 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (Bool)))
theorem fact553 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic103 _ _ _ fact547 fact552 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
end TopologyByExample.Slices.PolishSpaces.Witnesses.Shared02
