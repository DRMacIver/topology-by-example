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
public import TopologyByExample.Spaces.CombSpace
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.FiniteRealIntervalSums
public import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.RationalTangentDisc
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
public import TopologyByExample.Theorems.CombBroomArcs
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
import TopologyByExample.Theorems.DomainTheoryProperties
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
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesClassic2
public import TopologyByExample.Theorems.PolishSpacesClassic3
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesGlue
public import TopologyByExample.Theorems.PolishSpacesKeller
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PolishSpacesPseudoArc
public import TopologyByExample.Theorems.PolishSpacesSmallStrata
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
public import TopologyByExample.Theorems.TangentDiscArcs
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
  propLogic4 _ _ fact2 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Circle)))
theorem fact4 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem fact5 : RegularSpace Circle :=
  propLogic4 _ _ fact4 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Circle)))
theorem fact6 : BaireSpace Circle :=
  propLogic8 _ _ _ fact3 fact5 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (Circle)))
theorem fact7 : TopologyByExample.BihomogeneousSpace Circle :=
  propLogic4 _ _ fact0 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Circle)))
theorem fact8 : WeaklyLocallyCompactSpace Circle :=
  propLogic4 _ _ fact2 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Circle)))
theorem fact9 : TopologicalSpace.IsCompletelyMetrizableSpace Circle :=
  propLogic8 _ _ _ fact4 fact8 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (Circle)))
theorem fact10 : PerfectlyNormalSpace Circle :=
  propLogic4 _ _ fact4 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (Circle)))
theorem fact11 : CompletelyNormalSpace Circle :=
  propLogic2 _ _ fact10 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Circle)))
theorem fact12 : TopologyByExample.PathPreconnectedSpace Circle :=
  propLogic4 _ _ fact1 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Circle)))
theorem fact13 : PreconnectedSpace Circle :=
  propLogic2 _ _ fact12 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Circle)))
theorem fact14 : ¬(ContractibleSpace Circle) := TopologyByExample.PolishSpaces.circle_not_contractible
theorem fact15 : TopologyByExample.CountableDenseHomogeneousSpace Circle := TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous
theorem fact16 : TopologyByExample.DimAtMostOneSpace Circle := TopologyByExample.CWManifolds.circle_dimAtMostOne
theorem fact17 : TopologyByExample.FiniteDimensionalSpace Circle :=
  propLogic4 _ _ fact16 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Circle)))
theorem fact18 : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
theorem fact19 : TopologicalSpace.SeparableSpace Circle :=
  propLogic32 _ _ _ fact18 fact2 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (Circle)))
theorem fact20 : SecondCountableTopology Circle :=
  propLogic7 _ _ _ fact4 fact19 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (Circle)))
theorem fact21 : TopologyByExample.CountableDimensionalSpace Circle :=
  propLogic22 _ _ _ _ fact17 fact20 fact5 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (Circle)))
theorem fact22 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
theorem fact23 : ¬(DiscreteTopology Circle) :=
  propLogic6 _ _ fact22 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (Circle)))
theorem fact24 : ¬(TopologyByExample.EmbeddableInRealLine Circle) := TopologyByExample.PolishSpaces.circle_not_embeddableInRealLine
theorem fact25 : ¬(TopologyByExample.TorsionHomeomorphismGroup Circle) := TopologyByExample.HomeoGroups.circle_not_torsion
theorem fact26 : ¬(TopologyByExample.FiniteHomeomorphismGroup Circle) :=
  propLogic6 _ _ fact25 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition27 : Nonempty Circle := by
  have h35 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h35
theorem fact28 : ¬(Subsingleton Circle) :=
  have _h36 : Nonempty Circle := condition27
  propLogic5 _ _ fact14 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (Circle)))
theorem fact29 : ¬(TopologyByExample.FixedPointProperty Circle) :=
  propLogic39 _ _ _ fact0 fact28 (fun _ _ ↦ «conditional_rule.admits-topological-group-structure-fixed-point-property-implies-subsingleton» (X := (Circle)))
theorem fact30 : TopologyByExample.HasCountableDispersionSet Circle := TopologyByExample.PolishSpaces.circle_hasCountableDispersionSet
theorem fact31 : TopologyByExample.HomogeneousSpace Circle :=
  propLogic4 _ _ fact7 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Circle)))
theorem fact32 : ¬(TopologyByExample.HasIsolatedPoint Circle) :=
  propLogic36 _ _ _ fact31 fact23 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (Circle)))
theorem fact33 : TopologyByExample.LocallyArcConnectedSpace Circle := TopologyByExample.locallyArcConnectedSpace_circle
theorem fact34 : LocallyCompactSpace Circle :=
  propLogic32 _ _ _ fact18 fact2 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (Circle)))
theorem fact35 : LocallyConnectedSpace Circle :=
  propLogic4 _ _ fact18 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Circle)))
theorem fact36 : LocallyPathConnectedSpace Circle :=
  propLogic4 _ _ fact33 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Circle)))
theorem fact37 : ¬(TopologyByExample.NowhereLocallyCompactSpace Circle) := TopologyByExample.PolishSpaces.circle_not_nowhereLocallyCompact
theorem fact38 : ¬(TopologyByExample.PunctiformSpace Circle) := TopologyByExample.PolishSpaces.circle_not_punctiform
theorem fact39 : ¬(TopologyByExample.RigidSpace Circle) :=
  propLogic5 _ _ fact26 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (Circle)))
theorem fact40 : ¬(TopologyByExample.ScatteredSpace Circle) :=
  propLogic30 _ _ _ fact33 fact23 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (Circle)))
theorem fact41 : SigmaCompactSpace Circle :=
  propLogic4 _ _ fact2 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Circle)))
theorem fact42 : T2Space Circle :=
  propLogic4 _ _ fact4 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem fact43 : T1Space Circle :=
  propLogic2 _ _ fact42 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
theorem fact44 : ¬(TotallyDisconnectedSpace Circle) :=
  propLogic5 _ _ fact38 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (Circle)))
theorem fact45 : ¬(TopologyByExample.TotallyPathDisconnectedSpace Circle) :=
  propLogic11 _ _ _ fact36 fact23 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (Circle)))
theorem fact46 : ¬(TotallySeparatedSpace Circle) :=
  propLogic5 _ _ fact44 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Circle)))
theorem fact47 : TopologyByExample.WeaklyInfiniteDimensionalSpace Circle :=
  propLogic19 _ _ _ _ fact20 fact11 fact21 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (Circle)))
theorem fact48 : ¬(ZeroDimensionalSpace Circle) :=
  propLogic41 _ _ _ _ _ fact2 fact42 fact4 fact22 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (Circle)))
theorem fact49 : ¬(TopologyByExample.AbelianHomeomorphismGroup (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HomeoGroups.halfOpenInterval_not_abelian
theorem fact50 : TopologyByExample.ArcConnectedSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.arcConnectedSpace_halfOpenInterval
theorem fact51 : TopologicalSpace.MetrizableSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.metrizableSpace
theorem fact52 : RegularSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact51 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact53 : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) ∧ WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.sigmaLocallyCompact
theorem fact54 : WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact53 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem fact55 : BaireSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic8 _ _ _ fact52 fact54 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact56 : ¬(CompactSpace (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HalfOpenInterval.not_compactSpace
theorem fact57 : TopologicalSpace.IsCompletelyMetrizableSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic8 _ _ _ fact51 fact54 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact58 : TopologyByExample.PathPreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact50 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact59 : PreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact58 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact60 : TopologyByExample.EmbeddableInRealLine (Set.Ico (0 : ℝ) 1) := TopologyByExample.PolishSpaces.halfOpenInterval_embeddableInRealLine
theorem fact61 : TopologyByExample.CountableDimensionalSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact60 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact62 : TopologyByExample.CWComplexSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.CWManifolds.halfOpenInterval_cwComplexSpace
theorem fact63 : ¬(TopologyByExample.FixedPointProperty (Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.halfOpenInterval_not_fixedPointProperty
theorem fact64 : T2Space (Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact51 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact65 : T1Space (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact64 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Set.Ico (0 : ℝ) 1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition66 : Nonempty (Set.Ico (0 : ℝ) 1) := by
  have h89 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  exact h89
theorem fact67 : ¬(Subsingleton (Set.Ico (0 : ℝ) 1)) :=
  have _h90 : Nonempty (Set.Ico (0 : ℝ) 1) := condition66
  propLogic5 _ _ fact63 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact68 : ¬(TopologyByExample.HasIsolatedPoint (Set.Ico (0 : ℝ) 1)) :=
  propLogic23 _ _ _ _ fact59 fact65 fact67 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact69 : ¬(IndiscreteTopology (Set.Ico (0 : ℝ) 1)) :=
  propLogic5 _ _ fact56 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact70 : LocallyCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic8 _ _ _ fact52 fact54 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact71 : LocallyConnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact62 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact72 : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact53 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem fact73 : ¬(TopologyByExample.NowhereLocallyCompactSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic28 _ _ _ _ _ fact64 fact55 fact72 fact67 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact74 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic53 _ _ _ fact58 fact67 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact75 : ¬(TopologyByExample.PunctiformSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic6 _ _ fact74 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact76 : ¬(TopologyByExample.RigidSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic5 _ _ fact49 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact77 : ¬(TopologyByExample.ScatteredSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic39 _ _ _ fact50 fact67 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact78 : SecondCountableTopology (Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact60 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact79 : TopologicalSpace.SeparableSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact78 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact80 : ¬(TotallyDisconnectedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic6 _ _ fact74 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact81 : ¬(TotallySeparatedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic5 _ _ fact80 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact82 : ¬(ZeroDimensionalSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic25 _ _ _ fact59 fact69 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact83 : Finite Bool :=
  have h125 : Finite Bool := inferInstance
  let : Finite Bool := h125
  (by
    let X := Bool
    let h_finite := h125
    exact (inferInstance))
theorem fact84 : CompactSpace Bool :=
  propLogic2 _ _ fact83 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact85 : CompactSpace (ℕ → Bool) :=
  propLogic3 _ _ fact84 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact86 : CompactSpace TopologyByExample.CombSpace := TopologyByExample.CombSpace.instCompactSpace
theorem fact87 : CompactSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic31 _ _ _ fact85 fact86 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact88 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact89 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic2 _ _ fact88 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem fact90 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic3 _ _ fact89 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
theorem fact91 : TopologicalSpace.MetrizableSpace TopologyByExample.CombSpace := TopologyByExample.CombSpace.metrizableSpace
theorem fact92 : WeaklyLocallyCompactSpace TopologyByExample.CombSpace :=
  propLogic4 _ _ fact86 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CombSpace)))
theorem fact93 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CombSpace :=
  propLogic8 _ _ _ fact91 fact92 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.CombSpace)))
theorem fact94 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic31 _ _ _ fact90 fact93 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact95 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic4 _ _ fact88 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact96 : T2Space Bool :=
  propLogic4 _ _ fact95 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact97 : T2Space (ℕ → Bool) :=
  propLogic3 _ _ fact96 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact98 : TopologicalSpace.MetrizableSpace (ℕ → Bool) :=
  propLogic3 _ _ fact95 («conditional_rule.countable-power-metrizable» (X := (Bool)))
theorem fact99 : PerfectlyNormalSpace (ℕ → Bool) :=
  propLogic4 _ _ fact98 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → Bool)))
theorem fact100 : T2Space TopologyByExample.CombSpace :=
  propLogic4 _ _ fact91 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CombSpace)))
theorem fact101 : PerfectlyNormalSpace TopologyByExample.CombSpace :=
  propLogic4 _ _ fact91 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CombSpace)))
theorem fact102 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact103 : SecondCountableTopology Bool :=
  propLogic4 _ _ fact102 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact104 : SecondCountableTopology (ℕ → Bool) :=
  propLogic3 _ _ fact103 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact105 : PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic55 _ _ _ _ _ _ _ _ fact85 fact97 fact99 fact86 fact100 fact101 fact104 («conditional_rule.product-compact-perfectly-normal-second-countable-first» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact106 : CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic2 _ _ fact105 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))))
theorem fact107 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic2 _ _ fact88 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact108 : TotallyDisconnectedSpace Bool :=
  propLogic56 _ _ _ _ fact84 fact102 fact107 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact109 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic3 _ _ fact108 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
theorem fact110 : TopologicalSpace.SeparableSpace Bool :=
  propLogic4 _ _ fact103 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact111 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic3 _ _ fact110 («conditional_rule.countable-power-separable» (X := (Bool)))
theorem fact112 : TopologyByExample.FixedPointProperty TopologyByExample.CombSpace := TopologyByExample.PolishSpaces.combSpace_fixedPointProperty
theorem fact113 : PreconnectedSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact112 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.CombSpace)))
theorem fact114 : CountablyCompactSpace TopologyByExample.CombSpace :=
  propLogic4 _ _ fact86 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CombSpace)))
theorem fact115 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.CombSpace :=
  propLogic4 _ _ fact91 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.CombSpace)))
theorem fact116 : SecondCountableTopology TopologyByExample.CombSpace :=
  propLogic7 _ _ _ fact114 fact115 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.CombSpace)))
theorem fact117 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.CombSpace) := TopologyByExample.PolishSpaces.combSpace_not_homogeneous
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition118 : Nonempty (ℕ → Bool) := by
  have h181 : Nonempty (ℕ → Bool) := inferInstance
  exact h181
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition119 : Nonempty TopologyByExample.CombSpace := by
  have h183 : Nonempty TopologyByExample.CombSpace := inferInstance
  exact h183
theorem fact120 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h182 : Nonempty (ℕ → Bool) := condition118
  have _h184 : Nonempty TopologyByExample.CombSpace := condition119
  propLogic57 _ _ _ _ _ _ _ _ _ _ _ _ fact109 fact111 fact113 fact116 fact117 («conditional_rule.product-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact121 : TopologyByExample.EmbeddableInRealLine (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_embeddableInRealLine
theorem fact122 : TopologyByExample.CountableDimensionalSpace (ℕ → Bool) :=
  propLogic2 _ _ fact121 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ → Bool)))
theorem fact123 : SigmaCompactSpace TopologyByExample.CombSpace :=
  propLogic4 _ _ fact86 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CombSpace)))
theorem fact124 : RegularSpace TopologyByExample.CombSpace :=
  propLogic4 _ _ fact91 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CombSpace)))
theorem fact125 : T1Space TopologyByExample.CombSpace :=
  propLogic2 _ _ fact100 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CombSpace)))
theorem fact126 : TopologyByExample.HasCountableDispersionSet TopologyByExample.CombSpace := TopologyByExample.PolishSpaces.combSpace_hasCountableDispersionSet
theorem fact127 : TopologyByExample.DimAtMostOneSpace TopologyByExample.CombSpace :=
  propLogic58 _ _ _ _ _ fact123 fact124 fact125 fact126 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.CombSpace)))
theorem fact128 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.CombSpace :=
  propLogic4 _ _ fact127 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.CombSpace)))
theorem fact129 : TopologyByExample.CountableDimensionalSpace TopologyByExample.CombSpace :=
  propLogic22 _ _ _ _ fact128 fact116 fact124 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.CombSpace)))
theorem fact130 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic31 _ _ _ fact122 fact129 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact131 : ZeroDimensionalSpace Bool :=
  propLogic4 _ _ fact88 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact132 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic3 _ _ fact131 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact133 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic59 _ _ _ _ _ _ _ _ fact85 fact132 fact86 fact127 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact134 : ¬(Subsingleton Bool) :=
  have h211 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h211
  (by
    let X := Bool
    let h_nontrivial := h211
    exact (not_subsingleton X))
theorem fact135 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic9 _ _ fact134 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact136 : ¬(DiscreteTopology ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h213 : Nonempty TopologyByExample.CombSpace := condition119
  propLogic60 _ _ fact135 («conditional_rule.product-discrete-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact137 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CombSpace) := TopologyByExample.PolishSpaces.combSpace_not_embeddableInRealLine
theorem fact138 : ¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h216 : Nonempty (ℕ → Bool) := condition118
  have _h217 : Nonempty TopologyByExample.CombSpace := condition119
  propLogic61 _ _ _ fact137 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact139 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic62 _ _ _ _ _ _ _ _ fact85 fact132 fact86 fact128 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact140 : BaireSpace (ℕ → Bool) :=
  propLogic2 _ _ fact90 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → Bool)))
theorem fact141 : T1Space Bool :=
  propLogic2 _ _ fact96 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact142 : T1Space (ℕ → Bool) :=
  propLogic3 _ _ fact141 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact143 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact144 : TopologyByExample.BihomogeneousSpace Bool :=
  propLogic4 _ _ fact143 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Bool)))
theorem fact145 : TopologyByExample.HomogeneousSpace Bool :=
  propLogic4 _ _ fact144 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Bool)))
theorem fact146 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic4 _ _ fact145 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
theorem fact147 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic36 _ _ _ fact146 fact135 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
theorem fact148 : ¬(LocallyConnectedSpace TopologyByExample.CombSpace) := TopologyByExample.CombSpace.not_locallyConnectedSpace
theorem fact149 : ¬(DiscreteTopology TopologyByExample.CombSpace) :=
  propLogic6 _ _ fact148 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.CombSpace)))
theorem fact150 : ¬(TotallyDisconnectedSpace TopologyByExample.CombSpace) :=
  propLogic25 _ _ _ fact113 fact149 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CombSpace)))
theorem fact151 : ¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h240 : Nonempty (ℕ → Bool) := condition118
  have _h241 : Nonempty TopologyByExample.CombSpace := condition119
  propLogic63 _ _ _ _ _ _ _ _ _ _ _ _ _ fact140 fact142 fact147 fact150 («conditional_rule.product-cds-polish-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact152 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  propLogic48 _ _ _ fact147 («conditional_rule.product-has-isolated-point» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact153 : ¬(∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) := by
  have h247 : (∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) → (PreconnectedSpace TopologyByExample.CombSpace) → (LocallyConnectedSpace TopologyByExample.CombSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.CombSpace
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.CombSpace := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.CombSpace)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.CombSpace)
  have h246 : ¬(∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) := propLogic37 (PreconnectedSpace TopologyByExample.CombSpace) (∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.CombSpace) fact113 fact148 h247
  exact h246
theorem fact154 : ¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.CombSpace)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.CombSpace)) _ o.toPreorder) :=
  have _h248 : Nonempty (ℕ → Bool) := condition118
  have _h249 : Nonempty TopologyByExample.CombSpace := condition119
  propLogic64 _ _ _ _ _ fact86 fact153 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact155 : RegularSpace Bool :=
  propLogic4 _ _ fact95 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Bool)))
theorem fact156 : RegularSpace (ℕ → Bool) :=
  propLogic3 _ _ fact155 («conditional_rule.countable-power-regular» (X := (Bool)))
theorem fact157 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic47 _ _ fact84 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
theorem fact158 : LocallyCompactSpace (ℕ → Bool) :=
  propLogic8 _ _ _ fact156 fact157 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (ℕ → Bool)))
theorem fact159 : LocallyCompactSpace TopologyByExample.CombSpace :=
  propLogic8 _ _ _ fact124 fact92 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.CombSpace)))
theorem fact160 : LocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic31 _ _ _ fact158 fact159 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact161 : ¬(PreconnectedSpace Bool) :=
  propLogic0 _ _ _ fact88 fact134 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact162 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic17 _ _ _ fact161 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
theorem fact163 : ¬(LocallyConnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h268 : Nonempty (ℕ → Bool) := condition118
  have _h269 : Nonempty TopologyByExample.CombSpace := condition119
  propLogic48 _ _ _ fact162 («conditional_rule.product-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact164 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.CombSpace) :=
  propLogic39 _ _ _ fact86 fact150 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (TopologyByExample.CombSpace)))
theorem fact165 : ¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h274 : Nonempty (ℕ → Bool) := condition118
  have _h275 : Nonempty TopologyByExample.CombSpace := condition119
  propLogic61 _ _ _ fact164 («conditional_rule.product-punctiform-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact166 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic9 _ _ fact134 («conditional_rule.countable-power-scattered» (X := (Bool)))
theorem fact167 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h280 : Nonempty (ℕ → Bool) := condition118
  have _h281 : Nonempty TopologyByExample.CombSpace := condition119
  propLogic48 _ _ _ fact166 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact168 : SecondCountableTopology ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic31 _ _ _ fact104 fact116 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact169 : TopologicalSpace.SeparableSpace TopologyByExample.CombSpace :=
  propLogic4 _ _ fact116 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CombSpace)))
theorem fact170 : TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic31 _ _ _ fact111 fact169 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact171 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic47 _ _ fact84 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
theorem fact172 : SigmaCompactSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic31 _ _ _ fact171 fact123 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact173 : ¬(TotallyDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h294 : Nonempty (ℕ → Bool) := condition118
  have _h295 : Nonempty TopologyByExample.CombSpace := condition119
  propLogic49 _ _ _ fact150 («conditional_rule.product-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact174 : TopologyByExample.ArcConnectedSpace TopologyByExample.CombSpace := TopologyByExample.CombSpace.arcConnectedSpace
theorem fact175 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CombSpace :=
  propLogic4 _ _ fact174 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.CombSpace)))
theorem fact176 : ¬(Subsingleton TopologyByExample.CombSpace) :=
  propLogic5 _ _ fact149 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.CombSpace)))
theorem fact177 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CombSpace) :=
  propLogic53 _ _ _ fact175 fact176 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.CombSpace)))
theorem fact178 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h304 : Nonempty (ℕ → Bool) := condition118
  have _h305 : Nonempty TopologyByExample.CombSpace := condition119
  propLogic49 _ _ _ fact177 («conditional_rule.product-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact179 : ¬(TotallySeparatedSpace TopologyByExample.CombSpace) :=
  propLogic5 _ _ fact150 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CombSpace)))
theorem fact180 : ¬(TotallySeparatedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h310 : Nonempty (ℕ → Bool) := condition118
  have _h311 : Nonempty TopologyByExample.CombSpace := condition119
  propLogic49 _ _ _ fact179 («conditional_rule.product-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact181 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic19 _ _ _ _ fact168 fact106 fact130 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))))
theorem fact182 : ¬(LocallyPathConnectedSpace TopologyByExample.CombSpace) :=
  propLogic5 _ _ fact148 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CombSpace)))
theorem fact183 : ¬(IndiscreteTopology TopologyByExample.CombSpace) :=
  propLogic6 _ _ fact182 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.CombSpace)))
theorem fact184 : ¬(ZeroDimensionalSpace TopologyByExample.CombSpace) :=
  propLogic25 _ _ _ fact113 fact183 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CombSpace)))
theorem fact185 : ¬(ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h322 : Nonempty (ℕ → Bool) := condition118
  have _h323 : Nonempty TopologyByExample.CombSpace := condition119
  propLogic49 _ _ _ fact184 («conditional_rule.product-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact186 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact187 : ¬(Finite ℕ) :=
  have h329 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h329
  (by
    let X := ℕ
    let h_infinite := h329
    exact (Infinite.not_finite))
theorem fact188 : ¬(CompactSpace ℕ) :=
  propLogic0 _ _ _ fact186 fact187 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition189 : Nonempty ℕ := by
  have h333 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h333
  have h332 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h333
    exact (inferInstance))
  exact h332
theorem fact190 : ¬(CompactSpace ((ℕ → Bool) × (ℕ))) :=
  have _h331 : Nonempty (ℕ → Bool) := condition118
  have _h334 : Nonempty ℕ := condition189
  propLogic49 _ _ _ fact188 («conditional_rule.product-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact191 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogic2 _ _ fact186 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
theorem fact192 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic31 _ _ _ fact90 fact191 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact193 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact194 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h342 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * -
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h341 : CompletelyNormalSpace (ℕ → Bool) := propLogic2 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact193 h342
    exact h341
theorem fact195 : CompletelyNormalSpace ((ℕ → Bool) × (ℕ)) :=
  have _h343 : Nonempty ℕ := condition189
  propLogic65 _ _ _ fact186 fact194 («conditional_rule.product-with-discrete-second-factor-completely-normal» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact196 : TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → Bool) := TopologyByExample.HomeoGroups.cantor_slh
theorem fact197 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) :=
  propLogic7 _ _ _ fact90 fact196 (fun _ _ ↦ «conditional_rule.completely-metrizable-strongly-locally-homogeneous-implies-cdh» (X := (ℕ → Bool)))
theorem fact198 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic66 _ _ _ _ _ fact197 fact186 («conditional_rule.product-discrete-cdh» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact199 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact200 : TopologyByExample.CountableDimensionalSpace ℕ :=
  propLogic2 _ _ fact199 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ)))
theorem fact201 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic31 _ _ _ fact122 fact200 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact202 : Countable ℕ :=
  have h357 : Countable ℕ := inferInstance
  let : Countable ℕ := h357
  (by
    let X := ℕ
    let h_countable := h357
    exact (inferInstance))
theorem fact203 : LindelofSpace ℕ :=
  propLogic4 _ _ fact202 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (ℕ)))
theorem fact204 : LindelofSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic67 _ _ _ _ _ fact85 fact203 («conditional_rule.product-lindelof-compact-factor» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact205 : ZeroDimensionalSpace ℕ :=
  propLogic4 _ _ fact186 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact206 : ZeroDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic31 _ _ _ fact132 fact205 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact207 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic8 _ _ _ fact204 fact206 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := ((ℕ → Bool) × (ℕ))))
theorem fact208 : ¬(DiscreteTopology ((ℕ → Bool) × (ℕ))) :=
  have _h366 : Nonempty ℕ := condition189
  propLogic60 _ _ fact135 («conditional_rule.product-discrete-first-factor» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact209 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic4 _ _ fact207 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := ((ℕ → Bool) × (ℕ))))
theorem fact210 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (ℕ))) :=
  propLogic48 _ _ _ fact147 («conditional_rule.product-has-isolated-point» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact211 : LocallyConnectedSpace ℕ :=
  propLogic4 _ _ fact186 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact212 : LocallyCompactSpace ℕ :=
  propLogic13 _ _ _ fact211 fact199 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (ℕ)))
theorem fact213 : LocallyCompactSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic31 _ _ _ fact158 fact212 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact214 : ¬(LocallyConnectedSpace ((ℕ → Bool) × (ℕ))) :=
  have _h379 : Nonempty (ℕ → Bool) := condition118
  have _h380 : Nonempty ℕ := condition189
  propLogic48 _ _ _ fact162 («conditional_rule.product-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact215 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
theorem fact216 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → Bool)) :=
  propLogic68 _ _ _ _ _ fact97 fact140 fact171 fact215 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-groupable» (X := (ℕ → Bool)))
theorem fact217 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic4 _ _ fact186 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact218 : TopologyByExample.AdmitsTopologicalGroupStructure ℕ := TopologyByExample.PolishSpaces.nat_admitsTopologicalGroupStructure
theorem fact219 : TopologyByExample.HasIsolatedPoint ℕ :=
  propLogic45 _ _ _ fact217 fact218 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (ℕ)) (h2 := h2))
theorem fact220 : ¬(TopologyByExample.NowhereLocallyCompactSpace ℕ) :=
  propLogic33 _ _ fact219 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ)))
theorem fact221 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (ℕ))) :=
  propLogic69 _ _ _ fact216 fact220 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact222 : ¬(TopologyByExample.RigidSpace (ℕ → Bool)) :=
  propLogic70 _ _ _ _ _ fact132 fact90 fact104 fact135 (fun _ _ _ _ ↦ «conditional_rule.zero-dim-polish-rigid-implies-discrete» (X := (ℕ → Bool)))
theorem fact223 : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (ℕ))) :=
  have _h395 : Nonempty (ℕ → Bool) := condition118
  have _h396 : Nonempty ℕ := condition189
  propLogic71 _ _ _ fact222 («conditional_rule.product-rigid-reflects» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact224 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (ℕ))) :=
  have _h399 : Nonempty (ℕ → Bool) := condition118
  have _h400 : Nonempty ℕ := condition189
  propLogic48 _ _ _ fact166 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact225 : SecondCountableTopology ℕ :=
  propLogic4 _ _ fact199 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact226 : SecondCountableTopology ((ℕ → Bool) × (ℕ)) :=
  propLogic31 _ _ _ fact104 fact225 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact227 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic4 _ _ fact202 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact228 : TopologicalSpace.SeparableSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic31 _ _ _ fact111 fact227 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact229 : SigmaCompactSpace ℕ :=
  propLogic4 _ _ fact202 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ)))
theorem fact230 : SigmaCompactSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic31 _ _ _ fact171 fact229 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact231 : T0Space ℕ :=
  propLogic4 _ _ fact217 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact232 : TotallySeparatedSpace ℕ :=
  propLogic13 _ _ _ fact205 fact231 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem fact233 : TotallyDisconnectedSpace ℕ :=
  propLogic2 _ _ fact232 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem fact234 : TotallyDisconnectedSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic31 _ _ _ fact109 fact233 (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact235 : TopologyByExample.TotallyPathDisconnectedSpace Bool :=
  propLogic4 _ _ fact108 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Bool)))
theorem fact236 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool) :=
  propLogic3 _ _ fact235 («conditional_rule.countable-power-totally-path-disconnected» (X := (Bool)))
theorem fact237 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic4 _ _ fact186 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact238 : T2Space ℕ :=
  propLogic4 _ _ fact237 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact239 : T1Space ℕ :=
  propLogic2 _ _ fact238 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact240 : TopologyByExample.TotallyPathDisconnectedSpace ℕ :=
  propLogic18 _ _ _ fact202 fact239 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (ℕ)))
theorem fact241 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic31 _ _ _ fact236 fact240 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact242 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic19 _ _ _ _ fact226 fact195 fact201 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (ℕ))))
theorem fact243 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
theorem fact244 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
theorem fact245 : WeaklyLocallyCompactSpace unitInterval :=
  propLogic4 _ _ fact244 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (unitInterval)))
theorem fact246 : TopologicalSpace.IsCompletelyMetrizableSpace unitInterval :=
  propLogic8 _ _ _ fact243 fact245 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (unitInterval)))
theorem fact247 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → unitInterval) :=
  propLogic3 _ _ fact246 («conditional_rule.countable-power-completely-metrizable» (X := (unitInterval)))
theorem fact248 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RationalTangentDisc := TopologyByExample.RationalTangentDisc.isCompletelyMetrizableSpace
theorem fact249 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic31 _ _ _ fact247 fact248 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact250 : BaireSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic2 _ _ fact249 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))))
theorem fact251 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.RationalTangentDisc.not_weaklyLocallyCompactSpace
theorem fact252 : ¬(CompactSpace TopologyByExample.RationalTangentDisc) :=
  propLogic6 _ _ fact251 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition253 : Nonempty (ℕ → unitInterval) := by
  have h451 : Nonempty (ℕ → unitInterval) := inferInstance
  exact h451
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition254 : Nonempty TopologyByExample.RationalTangentDisc := by
  have h453 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  exact h453
theorem fact255 : ¬(CompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h452 : Nonempty (ℕ → unitInterval) := condition253
  have _h454 : Nonempty TopologyByExample.RationalTangentDisc := condition254
  propLogic49 _ _ _ fact252 («conditional_rule.product-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact256 : TopologyByExample.FixedPointProperty unitInterval := TopologyByExample.PolishSpaces.unitInterval_fixedPointProperty
theorem fact257 : PreconnectedSpace unitInterval :=
  propLogic2 _ _ fact256 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (unitInterval)))
theorem fact258 : PreconnectedSpace (ℕ → unitInterval) :=
  propLogic3 _ _ fact257 («conditional_rule.countable-power-connected» (X := (unitInterval)))
theorem fact259 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RationalTangentDisc := inferInstance
theorem fact260 : PreconnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact259 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact261 : PreconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic31 _ _ _ fact258 fact260 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact262 : TopologyByExample.EmbeddableInRealLine unitInterval := TopologyByExample.PolishSpaces.unitInterval_embeddableInRealLine
theorem fact263 : SecondCountableTopology unitInterval :=
  propLogic4 _ _ fact262 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (unitInterval)))
theorem fact264 : SecondCountableTopology (ℕ → unitInterval) :=
  propLogic3 _ _ fact263 («conditional_rule.countable-power-second-countable» (X := (unitInterval)))
theorem fact265 : TopologicalSpace.MetrizableSpace (ℕ → unitInterval) :=
  propLogic3 _ _ fact243 («conditional_rule.countable-power-metrizable» (X := (unitInterval)))
theorem fact266 : PerfectlyNormalSpace (ℕ → unitInterval) :=
  propLogic4 _ _ fact265 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → unitInterval)))
theorem fact267 : CompletelyNormalSpace (ℕ → unitInterval) :=
  propLogic2 _ _ fact266 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → unitInterval)))
theorem fact268 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.not_weaklyInfiniteDimensionalSpace_hilbertCube
theorem fact269 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → unitInterval)) :=
  propLogic42 _ _ _ _ fact264 fact267 fact268 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → unitInterval)))
theorem fact270 : ¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h477 : Nonempty (ℕ → unitInterval) := condition253
  have _h478 : Nonempty TopologyByExample.RationalTangentDisc := condition254
  propLogic71 _ _ _ fact269 («conditional_rule.product-countable-dimensional-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact271 : RegularSpace unitInterval :=
  propLogic4 _ _ fact243 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (unitInterval)))
theorem fact272 : RegularSpace (ℕ → unitInterval) :=
  propLogic3 _ _ fact271 («conditional_rule.countable-power-regular» (X := (unitInterval)))
theorem fact273 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → unitInterval)) :=
  propLogic43 _ _ _ _ fact264 fact272 fact269 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (ℕ → unitInterval)))
theorem fact274 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → unitInterval)) :=
  propLogic6 _ _ fact273 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → unitInterval)))
theorem fact275 : ¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h489 : Nonempty (ℕ → unitInterval) := condition253
  have _h490 : Nonempty TopologyByExample.RationalTangentDisc := condition254
  propLogic71 _ _ _ fact274 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact276 : ¬(TopologyByExample.AbelianHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_abelian
theorem fact277 : ¬(Subsingleton unitInterval) :=
  propLogic5 _ _ fact276 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (unitInterval)))
theorem fact278 : ¬(DiscreteTopology (ℕ → unitInterval)) :=
  propLogic9 _ _ fact277 («conditional_rule.countable-power-discrete» (X := (unitInterval)))
theorem fact279 : ¬(DiscreteTopology ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h497 : Nonempty TopologyByExample.RationalTangentDisc := condition254
  propLogic60 _ _ fact278 («conditional_rule.product-discrete-first-factor» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact280 : ¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h500 : Nonempty (ℕ → unitInterval) := condition253
  have _h501 : Nonempty TopologyByExample.RationalTangentDisc := condition254
  propLogic71 _ _ _ fact273 («conditional_rule.product-finite-dimensional-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact281 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_fixedPointProperty
theorem fact282 : ¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  propLogic61 _ _ _ fact281 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact283 : TopologyByExample.BihomogeneousSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_bihomogeneous
theorem fact284 : TopologyByExample.HomogeneousSpace (ℕ → unitInterval) :=
  propLogic4 _ _ fact283 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ → unitInterval)))
theorem fact285 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → unitInterval)) :=
  propLogic36 _ _ _ fact284 fact278 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → unitInterval)))
theorem fact286 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  propLogic48 _ _ _ fact285 («conditional_rule.product-has-isolated-point» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact287 : ¬(LocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_locallyCompact
theorem fact288 : ¬(LocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h512 : Nonempty (ℕ → unitInterval) := condition253
  have _h513 : Nonempty TopologyByExample.RationalTangentDisc := condition254
  propLogic61 _ _ _ fact287 («conditional_rule.product-locally-compact-factors» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact289 : TopologyByExample.CWComplexSpace unitInterval := TopologyByExample.CWManifolds.unitInterval_cwComplexSpace
theorem fact290 : LocallyConnectedSpace unitInterval :=
  propLogic4 _ _ fact289 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (unitInterval)))
theorem fact291 : LocallyConnectedSpace (ℕ → unitInterval) :=
  propLogic72 _ _ _ fact290 fact257 («conditional_rule.countable-power-locally-connected» (X := (unitInterval)))
theorem fact292 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RationalTangentDisc := TopologyByExample.RationalTangentDisc.locallyArcConnectedSpace
theorem fact293 : LocallyPathConnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic4 _ _ fact292 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact294 : LocallyConnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact293 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact295 : LocallyConnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic31 _ _ _ fact291 fact294 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact296 : T2Space unitInterval :=
  propLogic4 _ _ fact243 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
theorem fact297 : T2Space (ℕ → unitInterval) :=
  propLogic3 _ _ fact296 («conditional_rule.countable-power-t2» (X := (unitInterval)))
theorem fact298 : BaireSpace (ℕ → unitInterval) :=
  propLogic2 _ _ fact247 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → unitInterval)))
theorem fact299 : SigmaCompactSpace (ℕ → unitInterval) :=
  propLogic47 _ _ fact244 («conditional_rule.countable-power-sigma-compact» (X := (unitInterval)))
theorem fact300 : ContractibleSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_contractible
theorem fact301 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → unitInterval)) :=
  propLogic38 _ _ _ _ _ fact297 fact298 fact299 fact300 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (ℕ → unitInterval)))
theorem fact302 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_nowhereLocallyCompact
theorem fact303 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  propLogic69 _ _ _ fact301 fact302 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact304 : TopologyByExample.ArcConnectedSpace unitInterval := TopologyByExample.arcConnectedSpace_unitInterval
theorem fact305 : TopologyByExample.PathPreconnectedSpace unitInterval :=
  propLogic4 _ _ fact304 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (unitInterval)))
theorem fact306 : TopologyByExample.PathPreconnectedSpace (ℕ → unitInterval) :=
  propLogic3 _ _ fact305 («conditional_rule.countable-power-path-connected» (X := (unitInterval)))
theorem fact307 : TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic31 _ _ _ fact306 fact259 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact308 : TopologyByExample.LocallyArcConnectedSpace unitInterval := TopologyByExample.locallyArcConnectedSpace_unitInterval
theorem fact309 : LocallyPathConnectedSpace unitInterval :=
  propLogic4 _ _ fact308 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (unitInterval)))
theorem fact310 : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous
theorem fact311 : ¬(DiscreteTopology unitInterval) :=
  propLogic5 _ _ fact310 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (unitInterval)))
theorem fact312 : ¬(TopologyByExample.TotallyPathDisconnectedSpace unitInterval) :=
  propLogic11 _ _ _ fact309 fact311 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (unitInterval)))
theorem fact313 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic1 _ _ fact312 («conditional_rule.countable-power-totally-path-disconnected» (X := (unitInterval)))
theorem fact314 : ¬(TopologyByExample.PunctiformSpace (ℕ → unitInterval)) :=
  propLogic6 _ _ fact313 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (ℕ → unitInterval)))
theorem fact315 : ¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h554 : Nonempty (ℕ → unitInterval) := condition253
  have _h555 : Nonempty TopologyByExample.RationalTangentDisc := condition254
  propLogic71 _ _ _ fact314 («conditional_rule.product-punctiform-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact316 : ¬(TopologyByExample.RigidSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_rigid
theorem fact317 : ¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h558 : Nonempty (ℕ → unitInterval) := condition253
  have _h559 : Nonempty TopologyByExample.RationalTangentDisc := condition254
  propLogic71 _ _ _ fact316 («conditional_rule.product-rigid-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact318 : ¬(TopologyByExample.ScatteredSpace (ℕ → unitInterval)) :=
  propLogic9 _ _ fact277 («conditional_rule.countable-power-scattered» (X := (unitInterval)))
theorem fact319 : ¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h564 : Nonempty (ℕ → unitInterval) := condition253
  have _h565 : Nonempty TopologyByExample.RationalTangentDisc := condition254
  propLogic48 _ _ _ fact318 («conditional_rule.product-scattered» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact320 : TopologicalSpace.MetrizableSpace TopologyByExample.RationalTangentDisc :=
  propLogic4 _ _ fact248 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact321 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_countableDenseHomogeneous
theorem fact322 : TopologicalSpace.SeparableSpace TopologyByExample.RationalTangentDisc :=
  propLogic54 _ _ fact321 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.RationalTangentDisc)) (h1 := h1))
theorem fact323 : SecondCountableTopology TopologyByExample.RationalTangentDisc :=
  propLogic7 _ _ _ fact320 fact322 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact324 : SecondCountableTopology ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic31 _ _ _ fact264 fact323 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact325 : TopologicalSpace.SeparableSpace unitInterval :=
  propLogic54 _ _ fact310 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (unitInterval)) (h1 := h1))
theorem fact326 : TopologicalSpace.SeparableSpace (ℕ → unitInterval) :=
  propLogic3 _ _ fact325 («conditional_rule.countable-power-separable» (X := (unitInterval)))
theorem fact327 : TopologicalSpace.SeparableSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic31 _ _ _ fact326 fact322 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact328 : SigmaCompactSpace TopologyByExample.RationalTangentDisc := inferInstance
theorem fact329 : SigmaCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic31 _ _ _ fact299 fact328 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact330 : ¬(Subsingleton ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  propLogic5 _ _ fact279 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))))
theorem fact331 : T1Space unitInterval :=
  propLogic2 _ _ fact296 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (unitInterval)))
theorem fact332 : T1Space (ℕ → unitInterval) :=
  propLogic3 _ _ fact331 («conditional_rule.countable-power-t1» (X := (unitInterval)))
theorem fact333 : T2Space TopologyByExample.RationalTangentDisc :=
  propLogic4 _ _ fact320 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact334 : T1Space TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact333 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact335 : T1Space ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic31 _ _ _ fact332 fact334 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact336 : T2Space ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic31 _ _ _ fact297 fact333 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact337 : ¬(TopologyByExample.PunctiformSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_punctiform
theorem fact338 : ¬(TotallyDisconnectedSpace unitInterval) :=
  propLogic5 _ _ fact337 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (unitInterval)))
theorem fact339 : ¬(TotallyDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic1 _ _ fact338 («conditional_rule.countable-power-totally-disconnected» (X := (unitInterval)))
theorem fact340 : ¬(TotallyDisconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h602 : Nonempty (ℕ → unitInterval) := condition253
  have _h603 : Nonempty TopologyByExample.RationalTangentDisc := condition254
  propLogic48 _ _ _ fact339 («conditional_rule.product-totally-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact341 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h606 : Nonempty (ℕ → unitInterval) := condition253
  have _h607 : Nonempty TopologyByExample.RationalTangentDisc := condition254
  propLogic48 _ _ _ fact313 («conditional_rule.product-totally-path-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact342 : ¬(TotallySeparatedSpace unitInterval) :=
  propLogic5 _ _ fact338 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (unitInterval)))
theorem fact343 : ¬(TotallySeparatedSpace (ℕ → unitInterval)) :=
  propLogic1 _ _ fact342 («conditional_rule.countable-power-totally-separated» (X := (unitInterval)))
theorem fact344 : ¬(TotallySeparatedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h614 : Nonempty (ℕ → unitInterval) := condition253
  have _h615 : Nonempty TopologyByExample.RationalTangentDisc := condition254
  propLogic48 _ _ _ fact343 («conditional_rule.product-totally-separated» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact345 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h618 : Nonempty (ℕ → unitInterval) := condition253
  have _h619 : Nonempty TopologyByExample.RationalTangentDisc := condition254
  propLogic71 _ _ _ fact268 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact346 : ¬(WeaklyLocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h622 : Nonempty (ℕ → unitInterval) := condition253
  have _h623 : Nonempty TopologyByExample.RationalTangentDisc := condition254
  propLogic49 _ _ _ fact251 («conditional_rule.product-weakly-locally-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact347 : T0Space unitInterval :=
  propLogic2 _ _ fact331 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (unitInterval)))
theorem fact348 : ¬(ZeroDimensionalSpace unitInterval) :=
  propLogic53 _ _ _ fact347 fact342 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (unitInterval)))
theorem fact349 : ¬(ZeroDimensionalSpace (ℕ → unitInterval)) :=
  propLogic1 _ _ fact348 («conditional_rule.countable-power-zero-dimensional» (X := (unitInterval)))
theorem fact350 : ¬(ZeroDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h632 : Nonempty (ℕ → unitInterval) := condition253
  have _h633 : Nonempty TopologyByExample.RationalTangentDisc := condition254
  propLogic48 _ _ _ fact349 («conditional_rule.product-zero-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact351 : PerfectlyNormalSpace TopologyByExample.RationalTangentDisc :=
  propLogic4 _ _ fact320 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact352 : CompletelyNormalSpace TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact351 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact353 : TopologyByExample.CountableDimensionalSpace TopologyByExample.RationalTangentDisc := TopologyByExample.PolishSpaces.rationalTangentDisc_countableDimensional
theorem fact354 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_dimAtMostOne
theorem fact355 : ¬(DiscreteTopology TopologyByExample.RationalTangentDisc) :=
  propLogic6 _ _ fact251 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact356 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_embeddableInRealLine
theorem fact357 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.RationalTangentDisc := TopologyByExample.PolishSpaces.rationalTangentDisc_finiteDimensional
theorem fact358 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_hasCountableDispersionSet
theorem fact359 : ¬(Subsingleton TopologyByExample.RationalTangentDisc) :=
  have _h643 : Nonempty TopologyByExample.RationalTangentDisc := condition254
  propLogic5 _ _ fact281 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact360 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RationalTangentDisc) :=
  propLogic23 _ _ _ _ fact260 fact334 fact359 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact361 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_homogeneous
theorem fact362 : LindelofSpace TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact328 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact363 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.RationalTangentDisc) :=
  propLogic53 _ _ _ fact260 fact361 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact364 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RationalTangentDisc) :=
  propLogic11 _ _ _ fact293 fact355 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact365 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RationalTangentDisc) :=
  propLogic6 _ _ fact364 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact366 : ¬(TopologyByExample.RigidSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_rigid
theorem fact367 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RationalTangentDisc) :=
  propLogic30 _ _ _ fact292 fact355 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact368 : ¬(TotallyDisconnectedSpace TopologyByExample.RationalTangentDisc) :=
  propLogic5 _ _ fact358 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact369 : ¬(TotallySeparatedSpace TopologyByExample.RationalTangentDisc) :=
  propLogic5 _ _ fact368 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact370 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RationalTangentDisc :=
  propLogic19 _ _ _ _ fact323 fact352 fact353 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact371 : ¬(ZeroDimensionalSpace TopologyByExample.RationalTangentDisc) :=
  propLogic30 _ _ _ fact362 fact354 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact372 : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem fact373 : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem fact374 : TopologyByExample.BihomogeneousSpace ℝ :=
  propLogic4 _ _ fact372 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ)))
theorem fact375 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact376 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact377 : ∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder := TopologyByExample.PolishSpaces.realLine_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact378 : CompletelyNormalSpace ℝ := by
  first
  | infer_instance
  |
    have h667 : (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (CompletelyNormalSpace ℝ) := by
      clear * -
      let X : Type _ := ℝ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℝ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℝ)
    have h666 : CompletelyNormalSpace ℝ := propLogic2 (CompletelyNormalSpace ℝ) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) fact377 h667
    exact h666
theorem fact379 : TopologyByExample.RealcompactSpace ℝ := inferInstance
theorem fact380 : CompletelyRegularSpace ℝ :=
  propLogic2 _ _ fact379 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (ℝ)))
theorem fact381 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact382 : PreconnectedSpace ℝ :=
  propLogic2 _ _ fact381 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact383 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact384 : TopologyByExample.CountableDimensionalSpace ℝ :=
  propLogic2 _ _ fact383 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℝ)))
theorem fact385 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact386 : TopologyByExample.DimAtMostOneSpace ℝ :=
  propLogic2 _ _ fact383 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℝ)))
theorem fact387 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition388 : Nonempty ℝ := by
  have h678 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h678
theorem fact389 : ¬(Subsingleton ℝ) :=
  have _h679 : Nonempty ℝ := condition388
  propLogic5 _ _ fact387 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact390 : ¬(DiscreteTopology ℝ) :=
  propLogic37 _ _ _ fact382 fact389 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact391 : TopologyByExample.FiniteDimensionalSpace ℝ :=
  propLogic4 _ _ fact386 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℝ)))
theorem fact392 : TopologyByExample.HasCountableDispersionSet ℝ :=
  propLogic4 _ _ fact383 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℝ)))
theorem fact393 : TopologyByExample.HomogeneousSpace ℝ :=
  propLogic4 _ _ fact374 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ)))
theorem fact394 : ¬(TopologyByExample.HasIsolatedPoint ℝ) :=
  propLogic36 _ _ _ fact393 fact390 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℝ)))
theorem fact395 : ¬(IndiscreteTopology ℝ) :=
  propLogic5 _ _ fact375 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact396 : LocallyCompactSpace ℝ :=
  propLogic18 _ _ _ fact382 fact383 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (ℝ)))
theorem fact397 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact398 : LocallyConnectedSpace ℝ :=
  propLogic2 _ _ fact397 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact399 : TopologicalSpace.MetrizableSpace ℝ :=
  propLogic4 _ _ fact376 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (ℝ)))
theorem fact400 : ¬(TopologyByExample.NowhereLocallyCompactSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_nowhereLocallyCompact
theorem fact401 : ¬(TopologyByExample.PunctiformSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_punctiform
theorem fact402 : RegularSpace ℝ :=
  propLogic4 _ _ fact380 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℝ)))
theorem fact403 : ¬(TopologyByExample.RigidSpace ℝ) :=
  propLogic73 _ _ _ fact383 fact401 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (ℝ)) (h2 := h2))
theorem fact404 : ¬(TopologyByExample.ScatteredSpace ℝ) :=
  propLogic39 _ _ _ fact373 fact389 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (ℝ)))
theorem fact405 : SecondCountableTopology ℝ :=
  propLogic4 _ _ fact383 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact406 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic4 _ _ fact405 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (ℝ)))
theorem fact407 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact408 : SigmaCompactSpace ℝ :=
  propLogic2 _ _ fact407 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact409 : T2Space ℝ :=
  propLogic4 _ _ fact385 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact410 : T1Space ℝ :=
  propLogic2 _ _ fact409 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact411 : ¬(TotallyDisconnectedSpace ℝ) :=
  propLogic5 _ _ fact401 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℝ)))
theorem fact412 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ) :=
  propLogic53 _ _ _ fact381 fact389 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (ℝ)))
theorem fact413 : ¬(TotallySeparatedSpace ℝ) :=
  propLogic5 _ _ fact411 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℝ)))
theorem fact414 : TopologyByExample.WeaklyInfiniteDimensionalSpace ℝ :=
  propLogic19 _ _ _ _ fact405 fact378 fact384 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℝ)))
theorem fact415 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic25 _ _ _ fact382 fact395 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact416 : TopologyByExample.RigidSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.rigidSpace
theorem fact417 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RigidDendrite :=
  propLogic2 _ _ fact416 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.RigidDendrite)))
theorem fact418 : CompactSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.compactSpace
theorem fact419 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.isCompletelyMetrizableSpace
theorem fact420 : TopologicalSpace.MetrizableSpace TopologyByExample.RigidDendrite :=
  propLogic4 _ _ fact419 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RigidDendrite)))
theorem fact421 : PerfectlyNormalSpace TopologyByExample.RigidDendrite :=
  propLogic4 _ _ fact420 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RigidDendrite)))
theorem fact422 : CompletelyNormalSpace TopologyByExample.RigidDendrite :=
  propLogic2 _ _ fact421 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RigidDendrite)))
theorem fact423 : TopologyByExample.FixedPointProperty TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.fixedPointProperty
theorem fact424 : PreconnectedSpace TopologyByExample.RigidDendrite :=
  propLogic2 _ _ fact423 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.RigidDendrite)))
theorem fact425 : T2Space TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.t2Space
theorem fact426 : SecondCountableTopology TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.secondCountableTopology
theorem fact427 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite) := TopologyByExample.RigidDendrite.not_embeddableInRealLine
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact428 : ¬(∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) := by
  have h736 : (SecondCountableTopology TopologyByExample.RigidDendrite) → (∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidDendrite
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.RigidDendrite := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite)
  have h735 : ¬(∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) := propLogic36 (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite) (∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) (SecondCountableTopology TopologyByExample.RigidDendrite) fact426 fact427 h736
  exact h735
theorem fact429 : ¬(Countable TopologyByExample.RigidDendrite) :=
  propLogic23 _ _ _ _ fact418 fact425 fact428 (fun _ _ _ ↦ «conditional_rule.mazurkiewicz-sierpinski-countable-compact-t2-linearly-orderable» (X := (TopologyByExample.RigidDendrite)))
theorem fact430 : TopologicalSpace.SeparableSpace TopologyByExample.RigidDendrite :=
  propLogic4 _ _ fact426 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.RigidDendrite)))
theorem fact431 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic26 _ _ _ _ fact430 fact417 fact429 (fun _ _ _ ↦ «conditional_rule.separable-cdh-abelian-implies-countable» (X := (TopologyByExample.RigidDendrite)))
theorem fact432 : SigmaCompactSpace TopologyByExample.RigidDendrite :=
  propLogic4 _ _ fact418 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RigidDendrite)))
theorem fact433 : RegularSpace TopologyByExample.RigidDendrite :=
  propLogic4 _ _ fact420 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RigidDendrite)))
theorem fact434 : T1Space TopologyByExample.RigidDendrite :=
  propLogic2 _ _ fact425 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RigidDendrite)))
theorem fact435 : TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.hasCountableDispersionSet
theorem fact436 : TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidDendrite :=
  propLogic58 _ _ _ _ _ fact432 fact433 fact434 fact435 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.RigidDendrite)))
theorem fact437 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidDendrite :=
  propLogic4 _ _ fact436 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.RigidDendrite)))
theorem fact438 : TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidDendrite :=
  propLogic22 _ _ _ _ fact437 fact426 fact433 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.RigidDendrite)))
theorem fact439 : ¬(DiscreteTopology TopologyByExample.RigidDendrite) :=
  propLogic6 _ _ fact428 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.RigidDendrite)))
theorem fact440 : WeaklyLocallyCompactSpace TopologyByExample.RigidDendrite :=
  propLogic4 _ _ fact418 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RigidDendrite)))
theorem fact441 : LocallyCompactSpace TopologyByExample.RigidDendrite :=
  propLogic8 _ _ _ fact433 fact440 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.RigidDendrite)))
theorem fact442 : LocallyConnectedSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.locallyConnectedSpace
theorem fact443 : LocallyPathConnectedSpace TopologyByExample.RigidDendrite :=
  propLogic18 _ _ _ fact419 fact442 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.RigidDendrite)))
theorem fact444 : ¬(ZeroDimensionalSpace TopologyByExample.RigidDendrite) :=
  propLogic40 _ _ _ _ fact426 fact434 fact427 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.RigidDendrite)))
theorem fact445 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidDendrite) :=
  propLogic74 _ _ _ _ _ fact432 fact433 fact434 fact444 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-punctiform-implies-zero-dimensional» (X := (TopologyByExample.RigidDendrite)))
theorem fact446 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidDendrite) :=
  propLogic36 _ _ _ fact426 fact429 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.RigidDendrite)))
theorem fact447 : ¬(TotallyDisconnectedSpace TopologyByExample.RigidDendrite) :=
  propLogic25 _ _ _ fact424 fact439 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
theorem fact448 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidDendrite) :=
  propLogic11 _ _ _ fact443 fact439 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
theorem fact449 : ¬(TotallySeparatedSpace TopologyByExample.RigidDendrite) :=
  propLogic5 _ _ fact447 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RigidDendrite)))
theorem fact450 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidDendrite :=
  propLogic19 _ _ _ _ fact426 fact422 fact438 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RigidDendrite)))
theorem fact451 : TopologicalSpace.MetrizableSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact452 : CompactSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact453 : WeaklyLocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ fact452 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact454 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic8 _ _ _ fact451 fact453 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact455 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic44 _ _ _ fact90 fact454 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact456 : TopologyByExample.HomogeneousSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PolishSpaces.pseudoArc_homogeneous
theorem fact457 : ¬(LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PseudoArcConstruction.not_locallyConnectedSpace
theorem fact458 : ¬(DiscreteTopology TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic6 _ _ fact457 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact459 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic36 _ _ _ fact456 fact458 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact460 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic69 _ _ _ fact147 fact459 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact461 : RegularSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ fact451 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact462 : LocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic8 _ _ _ fact461 fact453 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact463 : LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic44 _ _ _ fact158 fact462 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact464 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic48 _ _ _ fact216 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact465 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PolishSpaces.pseudoArc_not_hasCountableDispersionSet
theorem fact466 : ¬(TotallyDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic5 _ _ fact465 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact467 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic39 _ _ _ fact452 fact466 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact468 : ¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic49 _ _ _ fact467 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact469 : SecondCountableTopology TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact470 : TopologicalSpace.SeparableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ fact469 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact471 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic44 _ _ _ fact111 fact470 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact472 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PseudoArcConstruction.totallyPathDisconnectedSpace
theorem fact473 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic44 _ _ _ fact236 fact472 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact474 : CompactSpace (unitInterval ⊕ unitInterval) :=
  propLogic75 _ _ fact244 fact244 («conditional_rule.sum-compact» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact475 : TopologicalSpace.IsCompletelyMetrizableSpace (unitInterval ⊕ unitInterval) :=
  propLogic75 _ _ fact246 fact246 («conditional_rule.sum-completely-metrizable» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact476 : TopologyByExample.CountableDimensionalSpace unitInterval :=
  propLogic2 _ _ fact262 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (unitInterval)))
theorem fact477 : TopologyByExample.CountableDimensionalSpace (unitInterval ⊕ unitInterval) :=
  propLogic75 _ _ fact476 fact476 («conditional_rule.sum-countable-dimensional» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact478 : TopologyByExample.DimAtMostOneSpace unitInterval := TopologyByExample.PolishSpaces.unitInterval_dimAtMostOne
theorem fact479 : TopologyByExample.DimAtMostOneSpace (unitInterval ⊕ unitInterval) :=
  propLogic75 _ _ fact478 fact478 («conditional_rule.sum-dim-at-most-one» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact480 : TopologyByExample.EmbeddableInRealLine (unitInterval ⊕ unitInterval) :=
  propLogic75 _ _ fact262 fact262 («conditional_rule.sum-embeddable-in-real-line» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact481 : TopologyByExample.FiniteDimensionalSpace unitInterval :=
  propLogic4 _ _ fact478 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (unitInterval)))
theorem fact482 : TopologyByExample.FiniteDimensionalSpace (unitInterval ⊕ unitInterval) :=
  propLogic75 _ _ fact481 fact481 («conditional_rule.sum-finite-dimensional» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact483 : TopologyByExample.HasCountableDispersionSet unitInterval :=
  propLogic4 _ _ fact262 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (unitInterval)))
theorem fact484 : TopologyByExample.HasCountableDispersionSet (unitInterval ⊕ unitInterval) :=
  propLogic75 _ _ fact483 fact483 («conditional_rule.sum-has-countable-dispersion-set» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact485 : ¬(TopologyByExample.HasIsolatedPoint unitInterval) :=
  propLogic23 _ _ _ _ fact257 fact331 fact277 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (unitInterval)))
theorem fact486 : ¬(TopologyByExample.HasIsolatedPoint (unitInterval ⊕ unitInterval)) :=
  propLogic76 _ _ fact485 fact485 («conditional_rule.sum-has-isolated-point-clauses» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact487 : ∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder := TopologyByExample.CompactHausdorff.unitInterval_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact488 : ∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h833 : (((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder))) := by
      clear * -
      let X : Type _ := unitInterval
      let Y : Type _ := unitInterval
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)))
    have h832 : ∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder := propLogic77 (CompactSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) fact244 fact244 fact487 fact487 h833
    exact h832
theorem fact489 : LocallyCompactSpace unitInterval :=
  propLogic32 _ _ _ fact289 fact244 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (unitInterval)))
theorem fact490 : LocallyCompactSpace (unitInterval ⊕ unitInterval) :=
  propLogic75 _ _ fact489 fact489 («conditional_rule.sum-locally-compact» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact491 : LocallyConnectedSpace (unitInterval ⊕ unitInterval) :=
  propLogic75 _ _ fact290 fact290 («conditional_rule.sum-locally-connected» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact492 : ¬(TopologyByExample.HomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_homogeneous
theorem fact493 : ¬(TopologyByExample.OpenOrbitsSpace unitInterval) :=
  propLogic53 _ _ _ fact257 fact492 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (unitInterval)))
theorem fact494 : ¬(TopologyByExample.OpenOrbitsSpace (unitInterval ⊕ unitInterval)) :=
  propLogic52 _ _ fact493 («conditional_rule.sum-open-orbits» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact495 : ¬(TopologyByExample.PunctiformSpace (unitInterval ⊕ unitInterval)) :=
  propLogic52 _ _ fact337 («conditional_rule.sum-punctiform» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact496 : TopologicalSpace.SeparableSpace (unitInterval ⊕ unitInterval) :=
  propLogic75 _ _ fact325 fact325 («conditional_rule.sum-separable» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact497 : SigmaCompactSpace unitInterval :=
  propLogic4 _ _ fact244 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (unitInterval)))
theorem fact498 : SigmaCompactSpace (unitInterval ⊕ unitInterval) :=
  propLogic75 _ _ fact497 fact497 («conditional_rule.sum-sigma-compact» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact499 : T1Space (unitInterval ⊕ unitInterval) :=
  propLogic75 _ _ fact331 fact331 («conditional_rule.sum-t1» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact500 : ¬(TotallyDisconnectedSpace (unitInterval ⊕ unitInterval)) :=
  propLogic52 _ _ fact338 («conditional_rule.sum-totally-disconnected» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact501 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (unitInterval ⊕ unitInterval)) :=
  propLogic52 _ _ fact312 («conditional_rule.sum-totally-path-disconnected» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact502 : ¬(TotallySeparatedSpace (unitInterval ⊕ unitInterval)) :=
  propLogic52 _ _ fact342 («conditional_rule.sum-totally-separated» (X := (unitInterval)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact503 : CompletelyNormalSpace unitInterval := by
  first
  | infer_instance
  |
    have h863 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (CompletelyNormalSpace unitInterval) := by
      clear * -
      let X : Type _ := unitInterval
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace unitInterval)
    have h862 : CompletelyNormalSpace unitInterval := propLogic2 (CompletelyNormalSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) fact487 h863
    exact h862
theorem fact504 : TopologyByExample.WeaklyInfiniteDimensionalSpace unitInterval :=
  propLogic19 _ _ _ _ fact263 fact503 fact476 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (unitInterval)))
theorem fact505 : TopologyByExample.WeaklyInfiniteDimensionalSpace (unitInterval ⊕ unitInterval) :=
  propLogic75 _ _ fact504 fact504 («conditional_rule.sum-weakly-infinite-dimensional» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact506 : ¬(ZeroDimensionalSpace (unitInterval ⊕ unitInterval)) :=
  propLogic52 _ _ fact348 («conditional_rule.sum-zero-dimensional» (X := (unitInterval)) (Y := (unitInterval)))
end TopologyByExample.Slices.PolishSpaces.Witnesses.Shared01
