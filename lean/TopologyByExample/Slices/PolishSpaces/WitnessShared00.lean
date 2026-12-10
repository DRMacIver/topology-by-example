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
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CollapsedErdosInfinity
public import TopologyByExample.Spaces.CompleteErdosInfinity
public import TopologyByExample.Spaces.CompleteErdosInfinityProperties
public import TopologyByExample.Spaces.DisjointCubes
public import TopologyByExample.Spaces.DispersionDouble
public import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.PuncturedInterval
public import TopologyByExample.Spaces.RationalTangentDisc
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.UnitInterval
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
public import TopologyByExample.Theorems.DomainTheoryProperties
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
public import TopologyByExample.Theorems.PolishSpacesAtlasV3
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
public import TopologyByExample.Theorems.TangentDiscArcs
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
namespace TopologyByExample.Slices.PolishSpaces.Witnesses.Shared00
open TopologyByExample.Slices.PolishSpaces.Witnesses.Core
theorem fact0 : TopologyByExample.HasDispersionPoint TopologyByExample.CompleteErdosInfinity := inferInstance
theorem fact1 : TopologyByExample.BiconnectedSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact2 : ¬(SigmaCompactSpace TopologyByExample.CompleteErdosInfinity) := TopologyByExample.CompleteErdosInfinity.not_sigmaCompactSpace
theorem fact3 : ¬(CompactSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic1 _ _ fact2 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact4 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CompleteErdosInfinity := inferInstance
theorem fact5 : TopologicalSpace.MetrizableSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic2 _ _ fact4 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact6 : PerfectlyNormalSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic2 _ _ fact5 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact7 : CompletelyNormalSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic0 _ _ fact6 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact8 : PreconnectedSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic2 _ _ fact1 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact9 : RegularSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic2 _ _ fact5 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact10 : ¬(IndiscreteTopology TopologyByExample.CompleteErdosInfinity) :=
  propLogic3 _ _ fact3 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact11 : ¬(PreirreducibleSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic4 _ _ _ fact9 fact10 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact12 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic5 _ _ _ fact0 fact3 (fun _ _ ↦ «conditional_rule.ultraconnected-dispersion-implies-compact» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact13 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic6 _ _ _ _ fact0 fact11 fact12 (fun _ _ h3 ↦ «conditional_rule.path-dispersion-not-hyperconnected-implies-ultraconnected» (X := (TopologyByExample.CompleteErdosInfinity)) (h3 := h3))
theorem fact14 : ¬(ContractibleSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic1 _ _ fact13 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact15 : TopologyByExample.DimAtMostOneSpace TopologyByExample.CompleteErdosInfinity := TopologyByExample.PolishSpaces.completeErdosDispersion_dimAtMostOne
theorem fact16 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic2 _ _ fact15 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact17 : SecondCountableTopology TopologyByExample.CompleteErdosInfinity := inferInstance
theorem fact18 : TopologyByExample.CountableDimensionalSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic7 _ _ _ _ fact16 fact17 fact9 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact19 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic8 _ _ _ fact17 fact2 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact20 : ¬(DiscreteTopology TopologyByExample.CompleteErdosInfinity) :=
  propLogic1 _ _ fact19 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact21 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CompleteErdosInfinity) := TopologyByExample.PolishSpaces.completeErdosDispersion_not_embeddableInRealLine
theorem fact22 : TopologyByExample.HasCountableDispersionSet TopologyByExample.CompleteErdosInfinity :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact23 : T2Space TopologyByExample.CompleteErdosInfinity :=
  propLogic2 _ _ fact5 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact24 : T1Space TopologyByExample.CompleteErdosInfinity :=
  propLogic0 _ _ fact23 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact25 : ¬(Subsingleton TopologyByExample.CompleteErdosInfinity) :=
  propLogic3 _ _ fact20 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact26 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CompleteErdosInfinity) :=
  propLogic9 _ _ _ _ fact8 fact24 fact25 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact27 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic10 _ _ _ _ fact0 fact24 fact25 (fun _ _ _ ↦ «conditional_rule.homogeneous-has-dispersion-point-t1-implies-subsingleton» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact28 : LindelofSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic0 _ _ fact17 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact29 : ¬(WeaklyLocallyCompactSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic11 _ _ _ fact28 fact2 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact30 : ¬(LocallyCompactSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic1 _ _ fact29 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact31 : ¬(LocallyConnectedSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic12 _ _ _ _ fact24 fact1 fact11 (fun _ _ _ ↦ «conditional_rule.t1-locally-connected-biconnected-implies-hyperconnected» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact32 : TopologyByExample.PunctiformSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic13 _ _ _ fact23 fact1 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-punctiform» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact33 : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic14 _ _ _ _ _ fact8 fact23 fact32 fact25 (fun _ _ _ h4 ↦ «conditional_rule.connected-t2-punctiform-not-nlc-implies-subsingleton» (X := (TopologyByExample.CompleteErdosInfinity)) (h4 := h4))
theorem fact34 : ¬(TopologyByExample.RigidSpace TopologyByExample.CompleteErdosInfinity) := TopologyByExample.PolishSpaces.completeErdosDispersion_not_rigid
theorem fact35 : TopologicalSpace.SeparableSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic2 _ _ fact17 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact36 : ¬(TotallyDisconnectedSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic11 _ _ _ fact8 fact20 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact37 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic15 _ _ _ fact1 fact23 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact38 : ¬(TotallySeparatedSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic3 _ _ fact36 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact39 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic16 _ _ _ _ fact17 fact7 fact18 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact40 : ¬(ZeroDimensionalSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic11 _ _ _ fact8 fact10 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact41 : ¬(TopologyByExample.AbelianHomeomorphismGroup (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HomeoGroups.halfOpenInterval_not_abelian
theorem fact42 : TopologyByExample.ArcConnectedSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.arcConnectedSpace_halfOpenInterval
theorem fact43 : TopologicalSpace.MetrizableSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.metrizableSpace
theorem fact44 : RegularSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact43 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact45 : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) ∧ WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.sigmaLocallyCompact
theorem fact46 : WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact45 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem fact47 : BaireSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic17 _ _ _ fact44 fact46 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact48 : ¬(CompactSpace (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HalfOpenInterval.not_compactSpace
theorem fact49 : TopologicalSpace.IsCompletelyMetrizableSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic17 _ _ _ fact43 fact46 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact50 : TopologyByExample.PathPreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact42 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact51 : PreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact50 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact52 : TopologyByExample.EmbeddableInRealLine (Set.Ico (0 : ℝ) 1) := TopologyByExample.PolishSpaces.halfOpenInterval_embeddableInRealLine
theorem fact53 : TopologyByExample.CountableDimensionalSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact52 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact54 : TopologyByExample.CWComplexSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.CWManifolds.halfOpenInterval_cwComplexSpace
theorem fact55 : ¬(TopologyByExample.FixedPointProperty (Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.halfOpenInterval_not_fixedPointProperty
theorem fact56 : T2Space (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact43 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact57 : T1Space (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact56 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Set.Ico (0 : ℝ) 1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition58 : Nonempty (Set.Ico (0 : ℝ) 1) := by
  have h89 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  exact h89
theorem fact59 : ¬(Subsingleton (Set.Ico (0 : ℝ) 1)) :=
  have _h90 : Nonempty (Set.Ico (0 : ℝ) 1) := condition58
  propLogic3 _ _ fact55 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact60 : ¬(TopologyByExample.HasIsolatedPoint (Set.Ico (0 : ℝ) 1)) :=
  propLogic9 _ _ _ _ fact51 fact57 fact59 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact61 : ¬(IndiscreteTopology (Set.Ico (0 : ℝ) 1)) :=
  propLogic3 _ _ fact48 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact62 : LocallyCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic17 _ _ _ fact44 fact46 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact63 : LocallyConnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact54 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact64 : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact45 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem fact65 : ¬(TopologyByExample.NowhereLocallyCompactSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic18 _ _ _ _ _ fact56 fact47 fact64 fact59 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact66 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic19 _ _ _ fact50 fact59 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact67 : ¬(TopologyByExample.PunctiformSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic1 _ _ fact66 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact68 : ¬(TopologyByExample.RigidSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic3 _ _ fact41 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact69 : ¬(TopologyByExample.ScatteredSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic20 _ _ _ fact42 fact59 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact70 : SecondCountableTopology (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact52 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact71 : TopologicalSpace.SeparableSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact70 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact72 : ¬(TotallyDisconnectedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic1 _ _ fact66 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact73 : ¬(TotallySeparatedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic3 _ _ fact72 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact74 : ¬(ZeroDimensionalSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic11 _ _ _ fact51 fact61 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact75 : ¬(WeaklyLocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.MetricFan.not_weaklyLocallyCompactSpace
theorem fact76 : ¬(CompactSpace TopologyByExample.MetricFan) :=
  propLogic1 _ _ fact75 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition77 : Nonempty (ℕ → Bool) := by
  have h124 : Nonempty (ℕ → Bool) := inferInstance
  exact h124
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition78 : Nonempty TopologyByExample.MetricFan := by
  have h126 : Nonempty TopologyByExample.MetricFan := inferInstance
  exact h126
theorem fact79 : ¬(CompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h125 : Nonempty (ℕ → Bool) := condition77
  have _h127 : Nonempty TopologyByExample.MetricFan := condition78
  propLogic21 _ _ _ fact76 («conditional_rule.product-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact80 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact81 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic0 _ _ fact80 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem fact82 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic22 _ _ fact81 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
theorem fact83 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.MetricFan := TopologyByExample.MetricFan.instAlmostDiscreteSpace
theorem fact84 : TopologyByExample.ScatteredSpace TopologyByExample.MetricFan :=
  propLogic2 _ _ fact83 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.MetricFan)))
theorem fact85 : TopologicalSpace.MetrizableSpace TopologyByExample.MetricFan := inferInstance
theorem fact86 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.MetricFan :=
  propLogic23 _ _ _ fact84 fact85 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-completely-metrizable» (X := (TopologyByExample.MetricFan)))
theorem fact87 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic23 _ _ _ fact82 fact86 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact88 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic2 _ _ fact80 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact89 : TopologicalSpace.MetrizableSpace (ℕ → Bool) :=
  propLogic22 _ _ fact88 («conditional_rule.countable-power-metrizable» (X := (Bool)))
theorem fact90 : TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic23 _ _ _ fact89 fact85 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact91 : PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic2 _ _ fact90 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
theorem fact92 : CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic0 _ _ fact91 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
theorem fact93 : Finite Bool :=
  have h155 : Finite Bool := inferInstance
  let : Finite Bool := h155
  (by
    let X := Bool
    let h_finite := h155
    exact (inferInstance))
theorem fact94 : CompactSpace Bool :=
  propLogic0 _ _ fact93 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact95 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic24 _ _ fact94 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
theorem fact96 : Countable TopologyByExample.MetricFan := inferInstance
theorem fact97 : SigmaCompactSpace TopologyByExample.MetricFan :=
  propLogic2 _ _ fact96 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.MetricFan)))
theorem fact98 : SigmaCompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic23 _ _ _ fact95 fact97 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact99 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact100 : SecondCountableTopology Bool :=
  propLogic2 _ _ fact99 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact101 : SecondCountableTopology (ℕ → Bool) :=
  propLogic22 _ _ fact100 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact102 : FirstCountableTopology TopologyByExample.MetricFan :=
  propLogic0 _ _ fact85 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.MetricFan)))
theorem fact103 : SecondCountableTopology TopologyByExample.MetricFan :=
  propLogic15 _ _ _ fact96 fact102 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.MetricFan)))
theorem fact104 : SecondCountableTopology ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic23 _ _ _ fact101 fact103 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact105 : T2Space Bool :=
  propLogic2 _ _ fact88 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact106 : T2Space (ℕ → Bool) :=
  propLogic22 _ _ fact105 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact107 : T2Space TopologyByExample.MetricFan :=
  propLogic2 _ _ fact85 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.MetricFan)))
theorem fact108 : T2Space ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic23 _ _ _ fact106 fact107 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact109 : ¬(LocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_locallyCompact
theorem fact110 : ¬(LocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h180 : Nonempty (ℕ → Bool) := condition77
  have _h181 : Nonempty TopologyByExample.MetricFan := condition78
  propLogic25 _ _ _ fact109 («conditional_rule.product-locally-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact111 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  propLogic26 _ _ _ _ _ fact98 fact104 fact108 fact110 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
theorem fact112 : TopologyByExample.EmbeddableInRealLine (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_embeddableInRealLine
theorem fact113 : TopologyByExample.CountableDimensionalSpace (ℕ → Bool) :=
  propLogic0 _ _ fact112 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ → Bool)))
theorem fact114 : ZeroDimensionalSpace TopologyByExample.MetricFan :=
  propLogic27 _ _ _ fact84 fact85 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.MetricFan)))
theorem fact115 : TopologyByExample.CountableDimensionalSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact114 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (TopologyByExample.MetricFan)))
theorem fact116 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic23 _ _ _ fact113 fact115 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact117 : CompactSpace (ℕ → Bool) :=
  propLogic22 _ _ fact94 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact118 : LindelofSpace TopologyByExample.MetricFan :=
  propLogic2 _ _ fact96 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.MetricFan)))
theorem fact119 : LindelofSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic28 _ _ _ _ _ fact117 fact118 («conditional_rule.product-lindelof-compact-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact120 : ZeroDimensionalSpace Bool :=
  propLogic2 _ _ fact80 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact121 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic22 _ _ fact120 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact122 : ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic23 _ _ _ fact121 fact114 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact123 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic17 _ _ _ fact119 fact122 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
theorem fact124 : ¬(Subsingleton Bool) :=
  have h209 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h209
  (by
    let X := Bool
    let h_nontrivial := h209
    exact (not_subsingleton X))
theorem fact125 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic29 _ _ fact124 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact126 : ¬(DiscreteTopology ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h211 : Nonempty TopologyByExample.MetricFan := condition78
  propLogic30 _ _ fact125 («conditional_rule.product-discrete-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact127 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic2 _ _ fact123 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
theorem fact128 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact129 : TopologyByExample.BihomogeneousSpace Bool :=
  propLogic2 _ _ fact128 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Bool)))
theorem fact130 : TopologyByExample.HomogeneousSpace Bool :=
  propLogic2 _ _ fact129 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Bool)))
theorem fact131 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic2 _ _ fact130 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
theorem fact132 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic31 _ _ _ fact131 fact125 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
theorem fact133 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  propLogic32 _ _ _ fact132 («conditional_rule.product-has-isolated-point» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact134 : ¬(PreconnectedSpace Bool) :=
  propLogic8 _ _ _ fact80 fact124 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact135 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic33 _ _ _ fact134 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
theorem fact136 : ¬(LocallyConnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h230 : Nonempty (ℕ → Bool) := condition77
  have _h231 : Nonempty TopologyByExample.MetricFan := condition78
  propLogic32 _ _ _ fact135 («conditional_rule.product-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact137 : BaireSpace (ℕ → Bool) :=
  propLogic0 _ _ fact82 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → Bool)))
theorem fact138 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
theorem fact139 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → Bool)) :=
  propLogic34 _ _ _ _ _ fact106 fact137 fact95 fact138 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-groupable» (X := (ℕ → Bool)))
theorem fact140 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_nowhereLocallyCompact
theorem fact141 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  propLogic35 _ _ _ fact139 fact140 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact142 : ¬(TopologyByExample.RigidSpace (ℕ → Bool)) :=
  propLogic36 _ _ _ _ _ fact121 fact82 fact101 fact125 (fun _ _ _ _ ↦ «conditional_rule.zero-dim-polish-rigid-implies-discrete» (X := (ℕ → Bool)))
theorem fact143 : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h242 : Nonempty (ℕ → Bool) := condition77
  have _h243 : Nonempty TopologyByExample.MetricFan := condition78
  propLogic37 _ _ _ fact142 («conditional_rule.product-rigid-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact144 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic29 _ _ fact124 («conditional_rule.countable-power-scattered» (X := (Bool)))
theorem fact145 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h248 : Nonempty (ℕ → Bool) := condition77
  have _h249 : Nonempty TopologyByExample.MetricFan := condition78
  propLogic32 _ _ _ fact144 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact146 : TopologicalSpace.SeparableSpace Bool :=
  propLogic2 _ _ fact100 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact147 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic22 _ _ fact146 («conditional_rule.countable-power-separable» (X := (Bool)))
theorem fact148 : TopologicalSpace.SeparableSpace TopologyByExample.MetricFan :=
  propLogic2 _ _ fact96 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.MetricFan)))
theorem fact149 : TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic23 _ _ _ fact147 fact148 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact150 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic0 _ _ fact80 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact151 : TotallyDisconnectedSpace Bool :=
  propLogic38 _ _ _ _ fact94 fact99 fact150 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact152 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic22 _ _ fact151 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
theorem fact153 : T1Space TopologyByExample.MetricFan :=
  propLogic0 _ _ fact107 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MetricFan)))
theorem fact154 : TotallyDisconnectedSpace TopologyByExample.MetricFan :=
  propLogic15 _ _ _ fact84 fact153 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.MetricFan)))
theorem fact155 : TotallyDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic23 _ _ _ fact152 fact154 (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact156 : TopologyByExample.TotallyPathDisconnectedSpace Bool :=
  propLogic2 _ _ fact151 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Bool)))
theorem fact157 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool) :=
  propLogic22 _ _ fact156 («conditional_rule.countable-power-totally-path-disconnected» (X := (Bool)))
theorem fact158 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MetricFan :=
  propLogic15 _ _ _ fact96 fact153 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.MetricFan)))
theorem fact159 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic23 _ _ _ fact157 fact158 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact160 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic16 _ _ _ _ fact104 fact92 fact116 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
theorem fact161 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
theorem fact162 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
theorem fact163 : WeaklyLocallyCompactSpace unitInterval :=
  propLogic2 _ _ fact162 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (unitInterval)))
theorem fact164 : TopologicalSpace.IsCompletelyMetrizableSpace unitInterval :=
  propLogic17 _ _ _ fact161 fact163 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (unitInterval)))
theorem fact165 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → unitInterval) :=
  propLogic22 _ _ fact164 («conditional_rule.countable-power-completely-metrizable» (X := (unitInterval)))
theorem fact166 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RationalTangentDisc := TopologyByExample.RationalTangentDisc.isCompletelyMetrizableSpace
theorem fact167 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic23 _ _ _ fact165 fact166 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact168 : BaireSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic0 _ _ fact167 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))))
theorem fact169 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.RationalTangentDisc.not_weaklyLocallyCompactSpace
theorem fact170 : ¬(CompactSpace TopologyByExample.RationalTangentDisc) :=
  propLogic1 _ _ fact169 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition171 : Nonempty (ℕ → unitInterval) := by
  have h294 : Nonempty (ℕ → unitInterval) := inferInstance
  exact h294
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition172 : Nonempty TopologyByExample.RationalTangentDisc := by
  have h296 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  exact h296
theorem fact173 : ¬(CompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h295 : Nonempty (ℕ → unitInterval) := condition171
  have _h297 : Nonempty TopologyByExample.RationalTangentDisc := condition172
  propLogic21 _ _ _ fact170 («conditional_rule.product-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact174 : TopologyByExample.FixedPointProperty unitInterval := TopologyByExample.PolishSpaces.unitInterval_fixedPointProperty
theorem fact175 : PreconnectedSpace unitInterval :=
  propLogic0 _ _ fact174 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (unitInterval)))
theorem fact176 : PreconnectedSpace (ℕ → unitInterval) :=
  propLogic22 _ _ fact175 («conditional_rule.countable-power-connected» (X := (unitInterval)))
theorem fact177 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RationalTangentDisc := inferInstance
theorem fact178 : PreconnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact177 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact179 : PreconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic23 _ _ _ fact176 fact178 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact180 : TopologyByExample.EmbeddableInRealLine unitInterval := TopologyByExample.PolishSpaces.unitInterval_embeddableInRealLine
theorem fact181 : SecondCountableTopology unitInterval :=
  propLogic2 _ _ fact180 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (unitInterval)))
theorem fact182 : SecondCountableTopology (ℕ → unitInterval) :=
  propLogic22 _ _ fact181 («conditional_rule.countable-power-second-countable» (X := (unitInterval)))
theorem fact183 : TopologicalSpace.MetrizableSpace (ℕ → unitInterval) :=
  propLogic22 _ _ fact161 («conditional_rule.countable-power-metrizable» (X := (unitInterval)))
theorem fact184 : PerfectlyNormalSpace (ℕ → unitInterval) :=
  propLogic2 _ _ fact183 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → unitInterval)))
theorem fact185 : CompletelyNormalSpace (ℕ → unitInterval) :=
  propLogic0 _ _ fact184 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → unitInterval)))
theorem fact186 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.not_weaklyInfiniteDimensionalSpace_hilbertCube
theorem fact187 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → unitInterval)) :=
  propLogic39 _ _ _ _ fact182 fact185 fact186 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → unitInterval)))
theorem fact188 : ¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h320 : Nonempty (ℕ → unitInterval) := condition171
  have _h321 : Nonempty TopologyByExample.RationalTangentDisc := condition172
  propLogic37 _ _ _ fact187 («conditional_rule.product-countable-dimensional-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact189 : RegularSpace unitInterval :=
  propLogic2 _ _ fact161 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (unitInterval)))
theorem fact190 : RegularSpace (ℕ → unitInterval) :=
  propLogic22 _ _ fact189 («conditional_rule.countable-power-regular» (X := (unitInterval)))
theorem fact191 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → unitInterval)) :=
  propLogic40 _ _ _ _ fact182 fact190 fact187 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (ℕ → unitInterval)))
theorem fact192 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → unitInterval)) :=
  propLogic1 _ _ fact191 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → unitInterval)))
theorem fact193 : ¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h332 : Nonempty (ℕ → unitInterval) := condition171
  have _h333 : Nonempty TopologyByExample.RationalTangentDisc := condition172
  propLogic37 _ _ _ fact192 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact194 : ¬(TopologyByExample.AbelianHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_abelian
theorem fact195 : ¬(Subsingleton unitInterval) :=
  propLogic3 _ _ fact194 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (unitInterval)))
theorem fact196 : ¬(DiscreteTopology (ℕ → unitInterval)) :=
  propLogic29 _ _ fact195 («conditional_rule.countable-power-discrete» (X := (unitInterval)))
theorem fact197 : ¬(DiscreteTopology ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h340 : Nonempty TopologyByExample.RationalTangentDisc := condition172
  propLogic30 _ _ fact196 («conditional_rule.product-discrete-first-factor» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact198 : ¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h343 : Nonempty (ℕ → unitInterval) := condition171
  have _h344 : Nonempty TopologyByExample.RationalTangentDisc := condition172
  propLogic37 _ _ _ fact191 («conditional_rule.product-finite-dimensional-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact199 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_fixedPointProperty
theorem fact200 : ¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  propLogic25 _ _ _ fact199 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact201 : TopologyByExample.BihomogeneousSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_bihomogeneous
theorem fact202 : TopologyByExample.HomogeneousSpace (ℕ → unitInterval) :=
  propLogic2 _ _ fact201 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ → unitInterval)))
theorem fact203 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → unitInterval)) :=
  propLogic31 _ _ _ fact202 fact196 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → unitInterval)))
theorem fact204 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  propLogic32 _ _ _ fact203 («conditional_rule.product-has-isolated-point» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact205 : ¬(LocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_locallyCompact
theorem fact206 : ¬(LocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h355 : Nonempty (ℕ → unitInterval) := condition171
  have _h356 : Nonempty TopologyByExample.RationalTangentDisc := condition172
  propLogic25 _ _ _ fact205 («conditional_rule.product-locally-compact-factors» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact207 : TopologyByExample.CWComplexSpace unitInterval := TopologyByExample.CWManifolds.unitInterval_cwComplexSpace
theorem fact208 : LocallyConnectedSpace unitInterval :=
  propLogic2 _ _ fact207 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (unitInterval)))
theorem fact209 : LocallyConnectedSpace (ℕ → unitInterval) :=
  propLogic41 _ _ _ fact208 fact175 («conditional_rule.countable-power-locally-connected» (X := (unitInterval)))
theorem fact210 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RationalTangentDisc := TopologyByExample.RationalTangentDisc.locallyArcConnectedSpace
theorem fact211 : LocallyPathConnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact210 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact212 : LocallyConnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact211 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact213 : LocallyConnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic23 _ _ _ fact209 fact212 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact214 : T2Space unitInterval :=
  propLogic2 _ _ fact161 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
theorem fact215 : T2Space (ℕ → unitInterval) :=
  propLogic22 _ _ fact214 («conditional_rule.countable-power-t2» (X := (unitInterval)))
theorem fact216 : BaireSpace (ℕ → unitInterval) :=
  propLogic0 _ _ fact165 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → unitInterval)))
theorem fact217 : SigmaCompactSpace (ℕ → unitInterval) :=
  propLogic24 _ _ fact162 («conditional_rule.countable-power-sigma-compact» (X := (unitInterval)))
theorem fact218 : ContractibleSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_contractible
theorem fact219 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → unitInterval)) :=
  propLogic42 _ _ _ _ _ fact215 fact216 fact217 fact218 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (ℕ → unitInterval)))
theorem fact220 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_nowhereLocallyCompact
theorem fact221 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  propLogic35 _ _ _ fact219 fact220 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact222 : TopologyByExample.ArcConnectedSpace unitInterval := TopologyByExample.arcConnectedSpace_unitInterval
theorem fact223 : TopologyByExample.PathPreconnectedSpace unitInterval :=
  propLogic2 _ _ fact222 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (unitInterval)))
theorem fact224 : TopologyByExample.PathPreconnectedSpace (ℕ → unitInterval) :=
  propLogic22 _ _ fact223 («conditional_rule.countable-power-path-connected» (X := (unitInterval)))
theorem fact225 : TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic23 _ _ _ fact224 fact177 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact226 : TopologyByExample.LocallyArcConnectedSpace unitInterval := TopologyByExample.locallyArcConnectedSpace_unitInterval
theorem fact227 : LocallyPathConnectedSpace unitInterval :=
  propLogic2 _ _ fact226 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (unitInterval)))
theorem fact228 : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous
theorem fact229 : ¬(DiscreteTopology unitInterval) :=
  propLogic3 _ _ fact228 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (unitInterval)))
theorem fact230 : ¬(TopologyByExample.TotallyPathDisconnectedSpace unitInterval) :=
  propLogic5 _ _ _ fact227 fact229 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (unitInterval)))
theorem fact231 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic43 _ _ fact230 («conditional_rule.countable-power-totally-path-disconnected» (X := (unitInterval)))
theorem fact232 : ¬(TopologyByExample.PunctiformSpace (ℕ → unitInterval)) :=
  propLogic1 _ _ fact231 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (ℕ → unitInterval)))
theorem fact233 : ¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h397 : Nonempty (ℕ → unitInterval) := condition171
  have _h398 : Nonempty TopologyByExample.RationalTangentDisc := condition172
  propLogic37 _ _ _ fact232 («conditional_rule.product-punctiform-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact234 : ¬(TopologyByExample.RigidSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_rigid
theorem fact235 : ¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h401 : Nonempty (ℕ → unitInterval) := condition171
  have _h402 : Nonempty TopologyByExample.RationalTangentDisc := condition172
  propLogic37 _ _ _ fact234 («conditional_rule.product-rigid-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact236 : ¬(TopologyByExample.ScatteredSpace (ℕ → unitInterval)) :=
  propLogic29 _ _ fact195 («conditional_rule.countable-power-scattered» (X := (unitInterval)))
theorem fact237 : ¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h407 : Nonempty (ℕ → unitInterval) := condition171
  have _h408 : Nonempty TopologyByExample.RationalTangentDisc := condition172
  propLogic32 _ _ _ fact236 («conditional_rule.product-scattered» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact238 : TopologicalSpace.MetrizableSpace TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact166 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact239 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_countableDenseHomogeneous
theorem fact240 : TopologicalSpace.SeparableSpace TopologyByExample.RationalTangentDisc :=
  propLogic44 _ _ fact239 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.RationalTangentDisc)) (h1 := h1))
theorem fact241 : SecondCountableTopology TopologyByExample.RationalTangentDisc :=
  propLogic45 _ _ _ fact238 fact240 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact242 : SecondCountableTopology ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic23 _ _ _ fact182 fact241 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact243 : TopologicalSpace.SeparableSpace unitInterval :=
  propLogic44 _ _ fact228 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (unitInterval)) (h1 := h1))
theorem fact244 : TopologicalSpace.SeparableSpace (ℕ → unitInterval) :=
  propLogic22 _ _ fact243 («conditional_rule.countable-power-separable» (X := (unitInterval)))
theorem fact245 : TopologicalSpace.SeparableSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic23 _ _ _ fact244 fact240 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact246 : SigmaCompactSpace TopologyByExample.RationalTangentDisc := inferInstance
theorem fact247 : SigmaCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic23 _ _ _ fact217 fact246 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact248 : ¬(Subsingleton ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  propLogic3 _ _ fact197 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))))
theorem fact249 : T1Space unitInterval :=
  propLogic0 _ _ fact214 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (unitInterval)))
theorem fact250 : T1Space (ℕ → unitInterval) :=
  propLogic22 _ _ fact249 («conditional_rule.countable-power-t1» (X := (unitInterval)))
theorem fact251 : T2Space TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact238 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact252 : T1Space TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact251 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact253 : T1Space ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic23 _ _ _ fact250 fact252 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact254 : T2Space ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic23 _ _ _ fact215 fact251 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact255 : ¬(TopologyByExample.PunctiformSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_punctiform
theorem fact256 : ¬(TotallyDisconnectedSpace unitInterval) :=
  propLogic3 _ _ fact255 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (unitInterval)))
theorem fact257 : ¬(TotallyDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic43 _ _ fact256 («conditional_rule.countable-power-totally-disconnected» (X := (unitInterval)))
theorem fact258 : ¬(TotallyDisconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h445 : Nonempty (ℕ → unitInterval) := condition171
  have _h446 : Nonempty TopologyByExample.RationalTangentDisc := condition172
  propLogic32 _ _ _ fact257 («conditional_rule.product-totally-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact259 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h449 : Nonempty (ℕ → unitInterval) := condition171
  have _h450 : Nonempty TopologyByExample.RationalTangentDisc := condition172
  propLogic32 _ _ _ fact231 («conditional_rule.product-totally-path-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact260 : ¬(TotallySeparatedSpace unitInterval) :=
  propLogic3 _ _ fact256 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (unitInterval)))
theorem fact261 : ¬(TotallySeparatedSpace (ℕ → unitInterval)) :=
  propLogic43 _ _ fact260 («conditional_rule.countable-power-totally-separated» (X := (unitInterval)))
theorem fact262 : ¬(TotallySeparatedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h457 : Nonempty (ℕ → unitInterval) := condition171
  have _h458 : Nonempty TopologyByExample.RationalTangentDisc := condition172
  propLogic32 _ _ _ fact261 («conditional_rule.product-totally-separated» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact263 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h461 : Nonempty (ℕ → unitInterval) := condition171
  have _h462 : Nonempty TopologyByExample.RationalTangentDisc := condition172
  propLogic37 _ _ _ fact186 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact264 : ¬(WeaklyLocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h465 : Nonempty (ℕ → unitInterval) := condition171
  have _h466 : Nonempty TopologyByExample.RationalTangentDisc := condition172
  propLogic21 _ _ _ fact169 («conditional_rule.product-weakly-locally-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact265 : T0Space unitInterval :=
  propLogic0 _ _ fact249 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (unitInterval)))
theorem fact266 : ¬(ZeroDimensionalSpace unitInterval) :=
  propLogic19 _ _ _ fact265 fact260 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (unitInterval)))
theorem fact267 : ¬(ZeroDimensionalSpace (ℕ → unitInterval)) :=
  propLogic43 _ _ fact266 («conditional_rule.countable-power-zero-dimensional» (X := (unitInterval)))
theorem fact268 : ¬(ZeroDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h475 : Nonempty (ℕ → unitInterval) := condition171
  have _h476 : Nonempty TopologyByExample.RationalTangentDisc := condition172
  propLogic32 _ _ _ fact267 («conditional_rule.product-zero-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact269 : CompactSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact270 : CountablyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2 _ _ fact269 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact271 : TopologicalSpace.MetrizableSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact272 : RegularSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2 _ _ fact271 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact273 : BaireSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic17 _ _ _ fact270 fact272 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact274 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PseudoArcConstruction.not_biconnected
theorem fact275 : WeaklyLocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2 _ _ fact269 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact276 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic17 _ _ _ fact271 fact275 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact277 : PerfectlyNormalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2 _ _ fact271 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact278 : CompletelyNormalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact277 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact279 : PreconnectedSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact280 : SecondCountableTopology TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact281 : TopologicalSpace.SeparableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2 _ _ fact280 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact282 : LocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic17 _ _ _ fact272 fact275 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact283 : ¬(LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PseudoArcConstruction.not_locallyConnectedSpace
theorem fact284 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic46 _ _ _ _ _ _ fact276 fact281 fact279 fact282 fact283 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact285 : TopologyByExample.DimAtMostOneSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PolishSpaces.pseudoArc_dimAtMostOne
theorem fact286 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2 _ _ fact285 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact287 : TopologyByExample.CountableDimensionalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic7 _ _ _ _ fact286 fact280 fact272 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact288 : ¬(DiscreteTopology TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic1 _ _ fact283 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact289 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PolishSpaces.pseudoArc_not_embeddableInRealLine
theorem fact290 : TopologyByExample.FixedPointProperty TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PolishSpaces.pseudoArc_fixedPointProperty
theorem fact291 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PolishSpaces.pseudoArc_not_hasCountableDispersionSet
theorem fact292 : TopologyByExample.HomogeneousSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PolishSpaces.pseudoArc_homogeneous
theorem fact293 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic31 _ _ _ fact292 fact288 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact294 : ¬(∃ o : LinearOrder TopologyByExample.PseudoArcConstruction.Space, @OrderTopology TopologyByExample.PseudoArcConstruction.Space _ o.toPreorder) := by
  have h507 : (∃ o : LinearOrder TopologyByExample.PseudoArcConstruction.Space, @OrderTopology TopologyByExample.PseudoArcConstruction.Space _ o.toPreorder) → (PreconnectedSpace TopologyByExample.PseudoArcConstruction.Space) → (LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.PseudoArcConstruction.Space
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.PseudoArcConstruction.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space)
  have h506 : ¬(∃ o : LinearOrder TopologyByExample.PseudoArcConstruction.Space, @OrderTopology TopologyByExample.PseudoArcConstruction.Space _ o.toPreorder) := propLogic47 (PreconnectedSpace TopologyByExample.PseudoArcConstruction.Space) (∃ o : LinearOrder TopologyByExample.PseudoArcConstruction.Space, @OrderTopology TopologyByExample.PseudoArcConstruction.Space _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) fact279 fact283 h507
  exact h506
theorem fact295 : T2Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2 _ _ fact271 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact296 : SigmaCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2 _ _ fact269 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact297 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic42 _ _ _ _ _ fact295 fact273 fact296 fact290 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-fixed-point-property» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact298 : ¬(TotallyDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic3 _ _ fact291 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact299 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic20 _ _ _ fact269 fact298 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact300 : ¬(Subsingleton TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic3 _ _ fact274 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact301 : ¬(TopologyByExample.RigidSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic20 _ _ _ fact292 fact300 (fun _ _ ↦ «conditional_rule.homogeneous-rigid-implies-subsingleton» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact302 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PseudoArcConstruction.totallyPathDisconnectedSpace
theorem fact303 : T1Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact302 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact304 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic48 _ _ _ fact303 fact298 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact305 : ¬(TotallySeparatedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic3 _ _ fact298 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact306 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic16 _ _ _ _ fact280 fact278 fact287 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact307 : ¬(ZeroDimensionalSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic49 _ _ _ _ fact280 fact303 fact289 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact308 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact309 : TopologicalSpace.IsCompletelyMetrizableSpace (ℝ ⊕ ℝ) :=
  propLogic50 _ _ fact308 fact308 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := (ℝ)))
theorem fact310 : TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ ℝ) := TopologyByExample.PolishSpaces.puncturedOpenInterval_countableDenseHomogeneous
theorem fact311 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact312 : TopologyByExample.CountableDimensionalSpace ℝ :=
  propLogic0 _ _ fact311 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℝ)))
theorem fact313 : TopologyByExample.CountableDimensionalSpace (ℝ ⊕ ℝ) :=
  propLogic50 _ _ fact312 fact312 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := (ℝ)))
theorem fact314 : TopologyByExample.DimAtMostOneSpace ℝ :=
  propLogic0 _ _ fact311 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℝ)))
theorem fact315 : TopologyByExample.DimAtMostOneSpace (ℝ ⊕ ℝ) :=
  propLogic50 _ _ fact314 fact314 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := (ℝ)))
theorem fact316 : TopologyByExample.EmbeddableInRealLine (ℝ ⊕ ℝ) :=
  propLogic50 _ _ fact311 fact311 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := (ℝ)))
theorem fact317 : TopologyByExample.FiniteDimensionalSpace ℝ :=
  propLogic2 _ _ fact314 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℝ)))
theorem fact318 : TopologyByExample.FiniteDimensionalSpace (ℝ ⊕ ℝ) :=
  propLogic50 _ _ fact317 fact317 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := (ℝ)))
theorem fact319 : TopologyByExample.HasCountableDispersionSet ℝ :=
  propLogic2 _ _ fact311 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℝ)))
theorem fact320 : TopologyByExample.HasCountableDispersionSet (ℝ ⊕ ℝ) :=
  propLogic50 _ _ fact319 fact319 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := (ℝ)))
theorem fact321 : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem fact322 : TopologyByExample.BihomogeneousSpace ℝ :=
  propLogic2 _ _ fact321 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ)))
theorem fact323 : TopologyByExample.HomogeneousSpace ℝ :=
  propLogic2 _ _ fact322 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ)))
theorem fact324 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact325 : PreconnectedSpace ℝ :=
  propLogic0 _ _ fact324 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact326 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition327 : Nonempty ℝ := by
  have h562 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h562
theorem fact328 : ¬(Subsingleton ℝ) :=
  have _h563 : Nonempty ℝ := condition327
  propLogic3 _ _ fact326 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact329 : ¬(DiscreteTopology ℝ) :=
  propLogic47 _ _ _ fact325 fact328 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact330 : ¬(TopologyByExample.HasIsolatedPoint ℝ) :=
  propLogic31 _ _ _ fact323 fact329 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℝ)))
theorem fact331 : ¬(TopologyByExample.HasIsolatedPoint (ℝ ⊕ ℝ)) :=
  propLogic51 _ _ fact330 fact330 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := (ℝ)))
theorem fact332 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact333 : LocallyConnectedSpace ℝ :=
  propLogic0 _ _ fact332 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact334 : LocallyConnectedSpace (ℝ ⊕ ℝ) :=
  propLogic50 _ _ fact333 fact333 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := (ℝ)))
theorem fact335 : ¬(TopologyByExample.NowhereLocallyCompactSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_nowhereLocallyCompact
theorem fact336 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ ⊕ ℝ)) :=
  propLogic52 _ _ fact335 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact337 : ¬(TopologyByExample.PunctiformSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_punctiform
theorem fact338 : ¬(TopologyByExample.PunctiformSpace (ℝ ⊕ ℝ)) :=
  propLogic52 _ _ fact337 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := (ℝ)))
theorem fact339 : SecondCountableTopology ℝ :=
  propLogic2 _ _ fact311 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact340 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic2 _ _ fact339 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (ℝ)))
theorem fact341 : TopologicalSpace.SeparableSpace (ℝ ⊕ ℝ) :=
  propLogic50 _ _ fact340 fact340 («conditional_rule.sum-separable» (X := (ℝ)) (Y := (ℝ)))
theorem fact342 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact343 : T2Space ℝ :=
  propLogic2 _ _ fact342 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact344 : T1Space ℝ :=
  propLogic0 _ _ fact343 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact345 : T1Space (ℝ ⊕ ℝ) :=
  propLogic50 _ _ fact344 fact344 («conditional_rule.sum-t1» (X := (ℝ)) (Y := (ℝ)))
theorem fact346 : ¬(TotallyDisconnectedSpace ℝ) :=
  propLogic3 _ _ fact337 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℝ)))
theorem fact347 : ¬(TotallyDisconnectedSpace (ℝ ⊕ ℝ)) :=
  propLogic52 _ _ fact346 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := (ℝ)))
theorem fact348 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ) :=
  propLogic19 _ _ _ fact324 fact328 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (ℝ)))
theorem fact349 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ ⊕ ℝ)) :=
  propLogic52 _ _ fact348 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := (ℝ)))
theorem fact350 : ¬(TotallySeparatedSpace ℝ) :=
  propLogic3 _ _ fact346 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℝ)))
theorem fact351 : ¬(TotallySeparatedSpace (ℝ ⊕ ℝ)) :=
  propLogic52 _ _ fact350 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (ℝ)))
theorem fact352 : ∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder := TopologyByExample.PolishSpaces.realLine_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact353 : CompletelyNormalSpace ℝ := by
  first
  | infer_instance
  |
    have h603 : (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (CompletelyNormalSpace ℝ) := by
      clear * -
      let X : Type _ := ℝ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℝ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℝ)
    have h602 : CompletelyNormalSpace ℝ := propLogic0 (CompletelyNormalSpace ℝ) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) fact352 h603
    exact h602
theorem fact354 : TopologyByExample.WeaklyInfiniteDimensionalSpace ℝ :=
  propLogic16 _ _ _ _ fact339 fact353 fact312 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℝ)))
theorem fact355 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ ⊕ ℝ) :=
  propLogic50 _ _ fact354 fact354 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := (ℝ)))
theorem fact356 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact357 : ¬(IndiscreteTopology ℝ) :=
  propLogic3 _ _ fact356 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact358 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic11 _ _ _ fact325 fact357 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact359 : ¬(ZeroDimensionalSpace (ℝ ⊕ ℝ)) :=
  propLogic52 _ _ fact358 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := (ℝ)))
theorem fact360 : CompactSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.compactSpace
theorem fact361 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.isCompletelyMetrizableSpace
theorem fact362 : TopologicalSpace.MetrizableSpace TopologyByExample.RigidDendrite :=
  propLogic2 _ _ fact361 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RigidDendrite)))
theorem fact363 : PerfectlyNormalSpace TopologyByExample.RigidDendrite :=
  propLogic2 _ _ fact362 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RigidDendrite)))
theorem fact364 : CompletelyNormalSpace TopologyByExample.RigidDendrite :=
  propLogic0 _ _ fact363 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RigidDendrite)))
theorem fact365 : TopologyByExample.FixedPointProperty TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.fixedPointProperty
theorem fact366 : PreconnectedSpace TopologyByExample.RigidDendrite :=
  propLogic0 _ _ fact365 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.RigidDendrite)))
theorem fact367 : T2Space TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.t2Space
theorem fact368 : SecondCountableTopology TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.secondCountableTopology
theorem fact369 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite) := TopologyByExample.RigidDendrite.not_embeddableInRealLine
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact370 : ¬(∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) := by
  have h622 : (SecondCountableTopology TopologyByExample.RigidDendrite) → (∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidDendrite
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.RigidDendrite := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite)
  have h621 : ¬(∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) := propLogic31 (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite) (∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) (SecondCountableTopology TopologyByExample.RigidDendrite) fact368 fact369 h622
  exact h621
theorem fact371 : ¬(Countable TopologyByExample.RigidDendrite) :=
  propLogic9 _ _ _ _ fact360 fact367 fact370 (fun _ _ _ ↦ «conditional_rule.mazurkiewicz-sierpinski-countable-compact-t2-linearly-orderable» (X := (TopologyByExample.RigidDendrite)))
theorem fact372 : TopologicalSpace.SeparableSpace TopologyByExample.RigidDendrite :=
  propLogic2 _ _ fact368 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.RigidDendrite)))
theorem fact373 : T1Space TopologyByExample.RigidDendrite :=
  propLogic0 _ _ fact367 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RigidDendrite)))
theorem fact374 : TopologyByExample.RigidSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.rigidSpace
theorem fact375 : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidDendrite :=
  propLogic0 _ _ fact374 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (TopologyByExample.RigidDendrite)))
theorem fact376 : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RigidDendrite :=
  propLogic2 _ _ fact375 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.RigidDendrite)))
theorem fact377 : ¬(DiscreteTopology TopologyByExample.RigidDendrite) :=
  propLogic1 _ _ fact370 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.RigidDendrite)))
theorem fact378 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic53 _ _ _ _ _ fact372 fact373 fact376 fact377 (fun _ _ _ _ ↦ «conditional_rule.separable-t1-cdh-torsion-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
theorem fact379 : SigmaCompactSpace TopologyByExample.RigidDendrite :=
  propLogic2 _ _ fact360 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RigidDendrite)))
theorem fact380 : RegularSpace TopologyByExample.RigidDendrite :=
  propLogic2 _ _ fact362 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RigidDendrite)))
theorem fact381 : TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.hasCountableDispersionSet
theorem fact382 : TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidDendrite :=
  propLogic54 _ _ _ _ _ fact379 fact380 fact373 fact381 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.RigidDendrite)))
theorem fact383 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidDendrite :=
  propLogic2 _ _ fact382 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.RigidDendrite)))
theorem fact384 : TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidDendrite :=
  propLogic7 _ _ _ _ fact383 fact368 fact380 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.RigidDendrite)))
theorem fact385 : WeaklyLocallyCompactSpace TopologyByExample.RigidDendrite :=
  propLogic2 _ _ fact360 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RigidDendrite)))
theorem fact386 : LocallyCompactSpace TopologyByExample.RigidDendrite :=
  propLogic17 _ _ _ fact380 fact385 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.RigidDendrite)))
theorem fact387 : LocallyConnectedSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.locallyConnectedSpace
theorem fact388 : LocallyPathConnectedSpace TopologyByExample.RigidDendrite :=
  propLogic15 _ _ _ fact361 fact387 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.RigidDendrite)))
theorem fact389 : ¬(ZeroDimensionalSpace TopologyByExample.RigidDendrite) :=
  propLogic49 _ _ _ _ fact368 fact373 fact369 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.RigidDendrite)))
theorem fact390 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidDendrite) :=
  propLogic55 _ _ _ _ _ fact379 fact380 fact373 fact389 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-punctiform-implies-zero-dimensional» (X := (TopologyByExample.RigidDendrite)))
theorem fact391 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidDendrite) :=
  propLogic31 _ _ _ fact368 fact371 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.RigidDendrite)))
theorem fact392 : ¬(TotallyDisconnectedSpace TopologyByExample.RigidDendrite) :=
  propLogic11 _ _ _ fact366 fact377 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
theorem fact393 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidDendrite) :=
  propLogic5 _ _ _ fact388 fact377 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
theorem fact394 : ¬(TotallySeparatedSpace TopologyByExample.RigidDendrite) :=
  propLogic3 _ _ fact392 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RigidDendrite)))
theorem fact395 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidDendrite :=
  propLogic16 _ _ _ _ fact368 fact364 fact384 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RigidDendrite)))
theorem fact396 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.isCompletelyMetrizableSpace
theorem fact397 : TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic56 _ _ _ fact396 fact81 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact398 : SecondCountableTopology TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.secondCountableTopology
theorem fact399 : TopologicalSpace.SeparableSpace TopologyByExample.DisjointCubes :=
  propLogic2 _ _ fact398 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.DisjointCubes)))
theorem fact400 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_hasIsolatedPoint
theorem fact401 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DisjointCubes) := TopologyByExample.PolishSpaces.disjointCubes_not_countableDenseHomogeneous
theorem fact402 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) :=
  propLogic57 _ _ _ _ _ _ _ _ _ _ fact399 fact146 fact400 fact80 fact401 («conditional_rule.sum-crowded-discrete-symmetry» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact403 : TopologyByExample.CountableDimensionalSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.countableDimensionalSpace
theorem fact404 : TopologyByExample.CountableDimensionalSpace Bool :=
  propLogic0 _ _ fact99 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (Bool)))
theorem fact405 : TopologyByExample.CountableDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic56 _ _ _ fact403 fact404 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact406 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.DisjointCubes) := TopologyByExample.PolishSpaces.disjointCubes_not_finiteDimensional
theorem fact407 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.DisjointCubes) :=
  propLogic1 _ _ fact406 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.DisjointCubes)))
theorem fact408 : ¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) :=
  propLogic32 _ _ _ fact407 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact409 : ¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) :=
  propLogic32 _ _ _ fact406 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact410 : TopologyByExample.ScatteredSpace Bool :=
  propLogic2 _ _ fact80 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact411 : TopologyByExample.HasIsolatedPoint Bool :=
  propLogic58 _ _ _ fact410 fact128 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (Bool)) (h2 := h2))
theorem fact412 : TopologyByExample.HasIsolatedPoint ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic59 _ _ _ fact411 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact413 : LocallyCompactSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.locallyCompactSpace
theorem fact414 : AlexandrovDiscrete Bool :=
  propLogic0 _ _ fact93 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Bool)))
theorem fact415 : LocallyCompactSpace Bool :=
  propLogic2 _ _ fact414 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Bool)))
theorem fact416 : LocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic56 _ _ _ fact413 fact415 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact417 : LocallyConnectedSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.locallyConnectedSpace
theorem fact418 : LocallyConnectedSpace Bool :=
  propLogic2 _ _ fact80 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (Bool)))
theorem fact419 : LocallyConnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic56 _ _ _ fact417 fact418 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact420 : T2Space TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.t2Space
theorem fact421 : BaireSpace TopologyByExample.DisjointCubes :=
  propLogic0 _ _ fact396 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.DisjointCubes)))
theorem fact422 : LindelofSpace TopologyByExample.DisjointCubes :=
  propLogic0 _ _ fact398 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.DisjointCubes)))
theorem fact423 : WeaklyLocallyCompactSpace TopologyByExample.DisjointCubes :=
  propLogic2 _ _ fact413 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.DisjointCubes)))
theorem fact424 : SigmaCompactSpace TopologyByExample.DisjointCubes :=
  propLogic45 _ _ _ fact422 fact423 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.DisjointCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition425 : Nonempty TopologyByExample.DisjointCubes := by
  have h709 : Nonempty TopologyByExample.DisjointCubes := inferInstance
  exact h709
theorem fact426 : ¬(Subsingleton TopologyByExample.DisjointCubes) :=
  have _h710 : Nonempty TopologyByExample.DisjointCubes := condition425
  propLogic3 _ _ fact400 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.DisjointCubes)))
theorem fact427 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.DisjointCubes) :=
  propLogic18 _ _ _ _ _ fact420 fact421 fact424 fact426 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (TopologyByExample.DisjointCubes)))
theorem fact428 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) :=
  propLogic32 _ _ _ fact427 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact429 : SecondCountableTopology ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic56 _ _ _ fact398 fact100 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact430 : TopologicalSpace.SeparableSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic56 _ _ _ fact399 fact146 («conditional_rule.sum-separable» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact431 : TopologicalSpace.MetrizableSpace TopologyByExample.DisjointCubes :=
  propLogic2 _ _ fact396 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.DisjointCubes)))
theorem fact432 : PerfectlyNormalSpace TopologyByExample.DisjointCubes :=
  propLogic2 _ _ fact431 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.DisjointCubes)))
theorem fact433 : CompletelyNormalSpace TopologyByExample.DisjointCubes :=
  propLogic0 _ _ fact432 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.DisjointCubes)))
theorem fact434 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.DisjointCubes :=
  propLogic16 _ _ _ _ fact398 fact433 fact403 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.DisjointCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact435 : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h730 : (DiscreteTopology Bool) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) := by
      clear * -
      let X : Type _ := Bool
      intro h1
      let : DiscreteTopology Bool := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder)
    have h729 : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder := propLogic2 (DiscreteTopology Bool) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) fact80 h730
    exact h729
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact436 : CompletelyNormalSpace Bool := by
  first
  | infer_instance
  |
    have h731 : (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) → (CompletelyNormalSpace Bool) := by
      clear * -
      let X : Type _ := Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace Bool)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace Bool)
    have h728 : CompletelyNormalSpace Bool := propLogic0 (CompletelyNormalSpace Bool) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) fact435 h731
    exact h728
theorem fact437 : TopologyByExample.WeaklyInfiniteDimensionalSpace Bool :=
  propLogic16 _ _ _ _ fact100 fact436 fact404 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (Bool)))
theorem fact438 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic56 _ _ _ fact434 fact437 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact439 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact440 : ¬(Finite ℕ) :=
  have h738 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h738
  (by
    let X := ℕ
    let h_infinite := h738
    exact (Infinite.not_finite))
theorem fact441 : ¬(CompactSpace ℕ) :=
  propLogic8 _ _ _ fact439 fact440 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact442 : ¬(CompactSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic60 _ _ _ fact441 («conditional_rule.sum-compact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact443 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic2 _ _ fact439 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact444 : T2Space ℕ :=
  propLogic2 _ _ fact443 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact445 : WeaklyLocallyCompactSpace ℕ :=
  propLogic2 _ _ fact439 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
theorem fact446 : RegularSpace (OnePoint (ℕ)) :=
  propLogic61 _ _ _ _ fact444 fact445 («conditional_rule.one-point-compactification-regular-iff» (X := (ℕ)))
theorem fact447 : T2Space (OnePoint (ℕ)) :=
  propLogic62 _ _ _ fact444 fact445 («conditional_rule.one-point-compactification-t2» (X := (ℕ)))
theorem fact448 : Countable ℕ :=
  have h757 : Countable ℕ := inferInstance
  let : Countable ℕ := h757
  (by
    let X := ℕ
    let h_countable := h757
    exact (inferInstance))
theorem fact449 : TopologyByExample.EmbeddableInRealLine (OnePoint (ℕ)) :=
  propLogic63 _ _ _ _ _ _ _ _ fact439 fact448 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem fact450 : SecondCountableTopology (OnePoint (ℕ)) :=
  propLogic2 _ _ fact449 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (OnePoint (ℕ))))
theorem fact451 : TopologicalSpace.MetrizableSpace (OnePoint (ℕ)) :=
  propLogic7 _ _ _ _ fact446 fact447 fact450 (fun _ _ _ ↦ «conditional_rule.regular-t2-second-countable-implies-metrizable» (X := (OnePoint (ℕ))))
theorem fact452 : CompactSpace (OnePoint (ℕ)) :=
  propLogic64 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
theorem fact453 : WeaklyLocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic2 _ _ fact452 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint (ℕ))))
theorem fact454 : TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint (ℕ)) :=
  propLogic17 _ _ _ fact451 fact453 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (OnePoint (ℕ))))
theorem fact455 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogic0 _ _ fact439 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
theorem fact456 : TopologicalSpace.IsCompletelyMetrizableSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic65 _ _ _ fact454 fact455 («conditional_rule.sum-completely-metrizable» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact457 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact458 : TopologyByExample.CountableDimensionalSpace ℕ :=
  propLogic0 _ _ fact457 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ)))
theorem fact459 : TopologyByExample.CountableDimensionalSpace (OnePoint (ℕ)) :=
  propLogic66 _ _ fact458 («conditional_rule.one-point-compactification-countable-dimensional» (X := (ℕ)))
theorem fact460 : TopologyByExample.CountableDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic65 _ _ _ fact459 fact458 («conditional_rule.sum-countable-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact461 : TopologyByExample.DimAtMostOneSpace ℕ :=
  propLogic0 _ _ fact457 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ)))
theorem fact462 : TopologyByExample.DimAtMostOneSpace (OnePoint (ℕ)) :=
  propLogic67 _ _ _ _ fact444 fact445 fact461 («conditional_rule.one-point-compactification-dim-at-most-one» (X := (ℕ)))
theorem fact463 : TopologyByExample.DimAtMostOneSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic65 _ _ _ fact462 fact461 («conditional_rule.sum-dim-at-most-one» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact464 : ¬(DiscreteTopology (OnePoint (ℕ))) :=
  propLogic68 _ _ fact441 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
theorem fact465 : ¬(DiscreteTopology ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic69 _ _ _ fact464 («conditional_rule.sum-discrete» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact466 : TopologyByExample.EmbeddableInRealLine ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic65 _ _ _ fact449 fact457 («conditional_rule.sum-embeddable-in-real-line» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact467 : TopologyByExample.FiniteDimensionalSpace ℕ :=
  propLogic2 _ _ fact461 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ)))
theorem fact468 : TopologyByExample.FiniteDimensionalSpace (OnePoint (ℕ)) :=
  propLogic67 _ _ _ _ fact444 fact445 fact467 («conditional_rule.one-point-compactification-finite-dimensional» (X := (ℕ)))
theorem fact469 : TopologyByExample.FiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic65 _ _ _ fact468 fact467 («conditional_rule.sum-finite-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact470 : TopologyByExample.HasCountableDispersionSet ℕ :=
  propLogic2 _ _ fact448 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (ℕ)))
theorem fact471 : TopologyByExample.HasCountableDispersionSet (OnePoint (ℕ)) :=
  propLogic70 _ _ _ _ _ _ _ _ fact470 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem fact472 : TopologyByExample.HasCountableDispersionSet ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic65 _ _ _ fact471 fact470 («conditional_rule.sum-has-countable-dispersion-set» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact473 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic2 _ _ fact439 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact474 : TopologyByExample.AdmitsTopologicalGroupStructure ℕ := TopologyByExample.PolishSpaces.nat_admitsTopologicalGroupStructure
theorem fact475 : TopologyByExample.HasIsolatedPoint ℕ :=
  propLogic58 _ _ _ fact473 fact474 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (ℕ)) (h2 := h2))
theorem fact476 : TopologyByExample.HasIsolatedPoint ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic71 _ _ _ fact475 («conditional_rule.sum-has-isolated-point-clauses» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact477 : LocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic17 _ _ _ fact446 fact453 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (OnePoint (ℕ))))
theorem fact478 : LocallyConnectedSpace ℕ :=
  propLogic2 _ _ fact439 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact479 : LocallyCompactSpace ℕ :=
  propLogic13 _ _ _ fact478 fact457 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (ℕ)))
theorem fact480 : LocallyCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic65 _ _ _ fact477 fact479 («conditional_rule.sum-locally-compact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact481 : TopologyByExample.ScatteredSpace (OnePoint (ℕ)) :=
  propLogic72 _ _ fact473 («conditional_rule.one-point-compactification-scattered» (X := (ℕ)))
theorem fact482 : T1Space ℕ :=
  propLogic0 _ _ fact444 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact483 : T1Space (OnePoint (ℕ)) :=
  propLogic72 _ _ fact482 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
theorem fact484 : TotallyDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic15 _ _ _ fact481 fact483 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (ℕ))))
theorem fact485 : ¬(LocallyConnectedSpace (OnePoint (ℕ))) :=
  propLogic73 _ _ _ fact484 fact464 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (OnePoint (ℕ))))
theorem fact486 : ¬(LocallyConnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic69 _ _ _ fact485 («conditional_rule.sum-locally-connected» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact487 : TopologyByExample.PunctiformSpace (OnePoint (ℕ)) :=
  propLogic0 _ _ fact484 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (OnePoint (ℕ))))
theorem fact488 : ZeroDimensionalSpace ℕ :=
  propLogic2 _ _ fact439 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact489 : T0Space ℕ :=
  propLogic2 _ _ fact473 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact490 : TotallySeparatedSpace ℕ :=
  propLogic13 _ _ _ fact488 fact489 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem fact491 : TotallyDisconnectedSpace ℕ :=
  propLogic0 _ _ fact490 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem fact492 : TopologyByExample.PunctiformSpace ℕ :=
  propLogic0 _ _ fact491 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℕ)))
theorem fact493 : TopologyByExample.PunctiformSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic65 _ _ _ fact487 fact492 («conditional_rule.sum-punctiform» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact494 : TopologyByExample.ScatteredSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic65 _ _ _ fact481 fact473 («conditional_rule.sum-scattered» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact495 : SecondCountableTopology ℕ :=
  propLogic2 _ _ fact457 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact496 : SecondCountableTopology ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic65 _ _ _ fact450 fact495 («conditional_rule.sum-second-countable» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact497 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic2 _ _ fact448 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact498 : TopologicalSpace.SeparableSpace (OnePoint (ℕ)) :=
  propLogic72 _ _ fact497 («conditional_rule.one-point-compactification-separable» (X := (ℕ)))
theorem fact499 : TopologicalSpace.SeparableSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic65 _ _ _ fact498 fact497 («conditional_rule.sum-separable» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact500 : SigmaCompactSpace (OnePoint (ℕ)) :=
  propLogic2 _ _ fact452 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (OnePoint (ℕ))))
theorem fact501 : SigmaCompactSpace ℕ :=
  propLogic2 _ _ fact448 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ)))
theorem fact502 : SigmaCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic65 _ _ _ fact500 fact501 («conditional_rule.sum-sigma-compact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact503 : T1Space ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic65 _ _ _ fact483 fact482 («conditional_rule.sum-t1» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact504 : TotallyDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic65 _ _ _ fact484 fact491 («conditional_rule.sum-totally-disconnected» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact505 : Countable (OnePoint (ℕ)) :=
  propLogic72 _ _ fact448 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
theorem fact506 : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic15 _ _ _ fact505 fact483 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (OnePoint (ℕ))))
theorem fact507 : TopologyByExample.TotallyPathDisconnectedSpace ℕ :=
  propLogic15 _ _ _ fact448 fact482 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (ℕ)))
theorem fact508 : TopologyByExample.TotallyPathDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic65 _ _ _ fact506 fact507 («conditional_rule.sum-totally-path-disconnected» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact509 : ZeroDimensionalSpace (OnePoint (ℕ)) :=
  propLogic74 _ _ _ fact488 fact445 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (ℕ)))
theorem fact510 : T0Space (OnePoint (ℕ)) :=
  propLogic72 _ _ fact489 («conditional_rule.one-point-compactification-t0» (X := (ℕ)))
theorem fact511 : TotallySeparatedSpace (OnePoint (ℕ)) :=
  propLogic13 _ _ _ fact509 fact510 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (OnePoint (ℕ))))
theorem fact512 : TotallySeparatedSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic65 _ _ _ fact511 fact490 («conditional_rule.sum-totally-separated» (X := (OnePoint (ℕ))) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact513 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h882 : (DiscreteTopology ℕ) → (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) := by
      clear * -
      let X : Type _ := ℕ
      intro h1
      let : DiscreteTopology ℕ := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder)
    have h881 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := propLogic2 (DiscreteTopology ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) fact439 h882
    exact h881
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact514 : CompletelyNormalSpace ℕ := by
  first
  | infer_instance
  |
    have h883 : (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) → (CompletelyNormalSpace ℕ) := by
      clear * -
      let X : Type _ := ℕ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℕ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℕ)
    have h880 : CompletelyNormalSpace ℕ := propLogic0 (CompletelyNormalSpace ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) fact513 h883
    exact h880
theorem fact515 : TopologyByExample.WeaklyInfiniteDimensionalSpace ℕ :=
  propLogic16 _ _ _ _ fact495 fact514 fact458 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ)))
theorem fact516 : TopologyByExample.WeaklyInfiniteDimensionalSpace (OnePoint (ℕ)) :=
  propLogic75 _ _ _ _ fact444 fact445 fact515 («conditional_rule.one-point-compactification-weakly-infinite-dimensional» (X := (ℕ)))
theorem fact517 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic65 _ _ _ fact516 fact515 («conditional_rule.sum-weakly-infinite-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact518 : ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic65 _ _ _ fact509 fact488 («conditional_rule.sum-zero-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact519 : CountablyCompactSpace unitInterval :=
  propLogic2 _ _ fact162 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (unitInterval)))
theorem fact520 : BaireSpace unitInterval :=
  propLogic17 _ _ _ fact519 fact189 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (unitInterval)))
theorem fact521 : ∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder := TopologyByExample.CompactHausdorff.unitInterval_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact522 : CompletelyNormalSpace unitInterval := by
  first
  | infer_instance
  |
    have h894 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (CompletelyNormalSpace unitInterval) := by
      clear * -
      let X : Type _ := unitInterval
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace unitInterval)
    have h893 : CompletelyNormalSpace unitInterval := propLogic0 (CompletelyNormalSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) fact521 h894
    exact h893
theorem fact523 : ContractibleSpace unitInterval := TopologyByExample.PolishSpaces.unitInterval_contractible
theorem fact524 : TopologyByExample.CountableDimensionalSpace unitInterval :=
  propLogic0 _ _ fact180 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (unitInterval)))
theorem fact525 : TopologyByExample.DimAtMostOneSpace unitInterval := TopologyByExample.PolishSpaces.unitInterval_dimAtMostOne
theorem fact526 : TopologyByExample.FiniteDimensionalSpace unitInterval :=
  propLogic2 _ _ fact525 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (unitInterval)))
theorem fact527 : TopologyByExample.HasCountableDispersionSet unitInterval :=
  propLogic2 _ _ fact180 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (unitInterval)))
theorem fact528 : ¬(TopologyByExample.HasIsolatedPoint unitInterval) :=
  propLogic9 _ _ _ _ fact175 fact249 fact195 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (unitInterval)))
theorem fact529 : ¬(TopologyByExample.HomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_homogeneous
theorem fact530 : TopologyByExample.KCSpace unitInterval :=
  propLogic0 _ _ fact214 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (unitInterval)))
theorem fact531 : LocallyCompactSpace unitInterval :=
  propLogic27 _ _ _ fact207 fact162 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (unitInterval)))
theorem fact532 : SigmaCompactSpace unitInterval :=
  propLogic2 _ _ fact162 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (unitInterval)))
theorem fact533 : ¬(TopologyByExample.NowhereLocallyCompactSpace unitInterval) :=
  propLogic42 _ _ _ _ _ fact214 fact520 fact532 fact523 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (unitInterval)))
theorem fact534 : ¬(TopologyByExample.OpenOrbitsSpace unitInterval) :=
  propLogic19 _ _ _ fact175 fact529 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (unitInterval)))
theorem fact535 : PerfectlyNormalSpace unitInterval :=
  propLogic2 _ _ fact161 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (unitInterval)))
theorem fact536 : ¬(TopologyByExample.RigidSpace unitInterval) :=
  propLogic3 _ _ fact194 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (unitInterval)))
theorem fact537 : ¬(TopologyByExample.ScatteredSpace unitInterval) :=
  propLogic76 _ _ _ fact226 fact229 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (unitInterval)))
theorem fact538 : TopologyByExample.WeaklyInfiniteDimensionalSpace unitInterval :=
  propLogic16 _ _ _ _ fact181 fact522 fact524 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (unitInterval)))
theorem fact539 : TopologyByExample.WellFilteredSpace unitInterval :=
  propLogic2 _ _ fact530 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (unitInterval)))
end TopologyByExample.Slices.PolishSpaces.Witnesses.Shared00
