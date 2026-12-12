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
public import TopologyByExample.Spaces.DisjointCubes
public import TopologyByExample.Spaces.HilbertCube
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.RSWPol
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealPower
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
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
theorem fact0 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.isCompletelyMetrizableSpace
theorem fact1 : BaireSpace TopologyByExample.DisjointCubes :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.DisjointCubes)))
theorem fact2 : ¬(CompactSpace TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_compactSpace
theorem fact3 : TopologicalSpace.MetrizableSpace TopologyByExample.DisjointCubes :=
  propLogic6 _ _ fact0 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.DisjointCubes)))
theorem fact4 : PerfectlyNormalSpace TopologyByExample.DisjointCubes :=
  propLogic6 _ _ fact3 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.DisjointCubes)))
theorem fact5 : CompletelyNormalSpace TopologyByExample.DisjointCubes :=
  propLogic0 _ _ fact4 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.DisjointCubes)))
theorem fact6 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DisjointCubes) := TopologyByExample.PolishSpaces.disjointCubes_not_countableDenseHomogeneous
theorem fact7 : TopologyByExample.CountableDimensionalSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.countableDimensionalSpace
theorem fact8 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.DisjointCubes) := TopologyByExample.PolishSpaces.disjointCubes_not_finiteDimensional
theorem fact9 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.DisjointCubes) :=
  propLogic5 _ _ fact8 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.DisjointCubes)))
theorem fact10 : ¬(DiscreteTopology TopologyByExample.DisjointCubes) :=
  propLogic4 _ _ fact6 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (TopologyByExample.DisjointCubes)))
theorem fact11 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_embeddableInRealLine
theorem fact12 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_hasCountableDispersionSet
theorem fact13 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_hasIsolatedPoint
theorem fact14 : SecondCountableTopology TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.secondCountableTopology
theorem fact15 : LindelofSpace TopologyByExample.DisjointCubes :=
  propLogic0 _ _ fact14 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.DisjointCubes)))
theorem fact16 : LocallyCompactSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.locallyCompactSpace
theorem fact17 : LocallyConnectedSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.locallyConnectedSpace
theorem fact18 : LocallyPathConnectedSpace TopologyByExample.DisjointCubes :=
  propLogic35 _ _ _ fact0 fact17 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.DisjointCubes)))
theorem fact19 : T2Space TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.t2Space
theorem fact20 : WeaklyLocallyCompactSpace TopologyByExample.DisjointCubes :=
  propLogic6 _ _ fact16 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.DisjointCubes)))
theorem fact21 : SigmaCompactSpace TopologyByExample.DisjointCubes :=
  propLogic23 _ _ _ fact15 fact20 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.DisjointCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition22 : Nonempty TopologyByExample.DisjointCubes := by
  have h23 : Nonempty TopologyByExample.DisjointCubes := inferInstance
  exact h23
theorem fact23 : ¬(Subsingleton TopologyByExample.DisjointCubes) :=
  have _h24 : Nonempty TopologyByExample.DisjointCubes := condition22
  propLogic4 _ _ fact13 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.DisjointCubes)))
theorem fact24 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.DisjointCubes) :=
  propLogic76 _ _ _ _ _ fact19 fact1 fact21 fact23 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (TopologyByExample.DisjointCubes)))
theorem fact25 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_punctiformSpace
theorem fact26 : ¬(TopologyByExample.RigidSpace TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_rigidSpace
theorem fact27 : T1Space TopologyByExample.DisjointCubes :=
  propLogic0 _ _ fact19 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DisjointCubes)))
theorem fact28 : ¬(TotallyDisconnectedSpace TopologyByExample.DisjointCubes) :=
  propLogic4 _ _ fact12 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.DisjointCubes)))
theorem fact29 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.DisjointCubes) :=
  propLogic40 _ _ _ fact27 fact28 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.DisjointCubes)))
theorem fact30 : TopologicalSpace.SeparableSpace TopologyByExample.DisjointCubes :=
  propLogic6 _ _ fact14 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.DisjointCubes)))
theorem fact31 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DisjointCubes) :=
  propLogic28 _ _ _ fact18 fact10 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.DisjointCubes)))
theorem fact32 : ¬(TotallySeparatedSpace TopologyByExample.DisjointCubes) :=
  propLogic4 _ _ fact28 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DisjointCubes)))
theorem fact33 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.DisjointCubes :=
  propLogic20 _ _ _ _ fact14 fact5 fact7 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.DisjointCubes)))
theorem fact34 : ¬(ZeroDimensionalSpace TopologyByExample.DisjointCubes) :=
  propLogic43 _ _ _ fact15 fact9 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.DisjointCubes)))
theorem fact35 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
theorem fact36 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
theorem fact37 : WeaklyLocallyCompactSpace unitInterval :=
  propLogic6 _ _ fact36 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (unitInterval)))
theorem fact38 : TopologicalSpace.IsCompletelyMetrizableSpace unitInterval :=
  propLogic21 _ _ _ fact35 fact37 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (unitInterval)))
theorem fact39 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → unitInterval) :=
  propLogic1 _ _ fact38 («conditional_rule.countable-power-completely-metrizable» (X := (unitInterval)))
theorem fact40 : BaireSpace (ℕ → unitInterval) :=
  propLogic0 _ _ fact39 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → unitInterval)))
theorem fact41 : TopologyByExample.BihomogeneousSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_bihomogeneous
theorem fact42 : CompactSpace (ℕ → unitInterval) :=
  propLogic1 _ _ fact36 («conditional_rule.countable-power-compact» (X := (unitInterval)))
theorem fact43 : TopologicalSpace.MetrizableSpace (ℕ → unitInterval) :=
  propLogic1 _ _ fact35 («conditional_rule.countable-power-metrizable» (X := (unitInterval)))
theorem fact44 : PerfectlyNormalSpace (ℕ → unitInterval) :=
  propLogic6 _ _ fact43 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → unitInterval)))
theorem fact45 : CompletelyNormalSpace (ℕ → unitInterval) :=
  propLogic0 _ _ fact44 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → unitInterval)))
theorem fact46 : TopologyByExample.FixedPointProperty unitInterval := TopologyByExample.PolishSpaces.unitInterval_fixedPointProperty
theorem fact47 : PreconnectedSpace unitInterval :=
  propLogic0 _ _ fact46 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (unitInterval)))
theorem fact48 : PreconnectedSpace (ℕ → unitInterval) :=
  propLogic1 _ _ fact47 («conditional_rule.countable-power-connected» (X := (unitInterval)))
theorem fact49 : ContractibleSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_contractible
theorem fact50 : TopologyByExample.EmbeddableInRealLine unitInterval := TopologyByExample.PolishSpaces.unitInterval_embeddableInRealLine
theorem fact51 : SecondCountableTopology unitInterval :=
  propLogic6 _ _ fact50 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (unitInterval)))
theorem fact52 : SecondCountableTopology (ℕ → unitInterval) :=
  propLogic1 _ _ fact51 («conditional_rule.countable-power-second-countable» (X := (unitInterval)))
theorem fact53 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.not_weaklyInfiniteDimensionalSpace_hilbertCube
theorem fact54 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → unitInterval)) :=
  propLogic22 _ _ _ _ fact52 fact45 fact53 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → unitInterval)))
theorem fact55 : T2Space unitInterval :=
  propLogic6 _ _ fact35 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
theorem fact56 : T2Space (ℕ → unitInterval) :=
  propLogic1 _ _ fact55 («conditional_rule.countable-power-t2» (X := (unitInterval)))
theorem fact57 : NormalSpace (ℕ → unitInterval) :=
  propLogic23 _ _ _ fact42 fact56 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (ℕ → unitInterval)))
theorem fact58 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → unitInterval)) :=
  propLogic2 _ _ _ fact57 fact53 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (ℕ → unitInterval)))
theorem fact59 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → unitInterval)) :=
  propLogic5 _ _ fact58 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → unitInterval)))
theorem fact60 : ¬(TopologyByExample.AbelianHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_abelian
theorem fact61 : ¬(Subsingleton unitInterval) :=
  propLogic4 _ _ fact60 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (unitInterval)))
theorem fact62 : ¬(DiscreteTopology (ℕ → unitInterval)) :=
  propLogic7 _ _ fact61 («conditional_rule.countable-power-discrete» (X := (unitInterval)))
theorem fact63 : ¬(TopologyByExample.EmbeddableInRealLine (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_embeddableInRealLine
theorem fact64 : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_hasCountableDispersionSet
theorem fact65 : TopologyByExample.HomogeneousSpace (ℕ → unitInterval) :=
  propLogic6 _ _ fact41 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ → unitInterval)))
theorem fact66 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → unitInterval)) :=
  propLogic8 _ _ _ fact65 fact62 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → unitInterval)))
theorem fact67 : ¬(∃ o : LinearOrder (ℕ → unitInterval), @OrderTopology (ℕ → unitInterval) _ o.toPreorder) := TopologyByExample.CompactHausdorff.hilbertCube_not_linearlyOrderable
theorem fact68 : TopologyByExample.CWComplexSpace unitInterval := TopologyByExample.CWManifolds.unitInterval_cwComplexSpace
theorem fact69 : LocallyCompactSpace unitInterval :=
  propLogic31 _ _ _ fact68 fact36 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (unitInterval)))
theorem fact70 : LocallyCompactSpace (ℕ → unitInterval) :=
  propLogic13 _ _ _ fact69 fact36 («conditional_rule.countable-power-locally-compact» (X := (unitInterval)))
theorem fact71 : LocallyConnectedSpace unitInterval :=
  propLogic6 _ _ fact68 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (unitInterval)))
theorem fact72 : LocallyConnectedSpace (ℕ → unitInterval) :=
  propLogic13 _ _ _ fact71 fact47 («conditional_rule.countable-power-locally-connected» (X := (unitInterval)))
theorem fact73 : SigmaCompactSpace (ℕ → unitInterval) :=
  propLogic15 _ _ fact36 («conditional_rule.countable-power-sigma-compact» (X := (unitInterval)))
theorem fact74 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → unitInterval)) :=
  propLogic38 _ _ _ _ _ fact56 fact40 fact73 fact49 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (ℕ → unitInterval)))
theorem fact75 : TopologyByExample.ArcConnectedSpace unitInterval := TopologyByExample.arcConnectedSpace_unitInterval
theorem fact76 : TopologyByExample.PathPreconnectedSpace unitInterval :=
  propLogic6 _ _ fact75 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (unitInterval)))
theorem fact77 : TopologyByExample.PathPreconnectedSpace (ℕ → unitInterval) :=
  propLogic1 _ _ fact76 («conditional_rule.countable-power-path-connected» (X := (unitInterval)))
theorem fact78 : TopologyByExample.LocallyArcConnectedSpace unitInterval := TopologyByExample.locallyArcConnectedSpace_unitInterval
theorem fact79 : LocallyPathConnectedSpace unitInterval :=
  propLogic6 _ _ fact78 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (unitInterval)))
theorem fact80 : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous
theorem fact81 : ¬(DiscreteTopology unitInterval) :=
  propLogic4 _ _ fact80 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (unitInterval)))
theorem fact82 : ¬(TopologyByExample.TotallyPathDisconnectedSpace unitInterval) :=
  propLogic28 _ _ _ fact79 fact81 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (unitInterval)))
theorem fact83 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic3 _ _ fact82 («conditional_rule.countable-power-totally-path-disconnected» (X := (unitInterval)))
theorem fact84 : ¬(TopologyByExample.PunctiformSpace (ℕ → unitInterval)) :=
  propLogic5 _ _ fact83 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (ℕ → unitInterval)))
theorem fact85 : ¬(TopologyByExample.RigidSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_rigid
theorem fact86 : ¬(TopologyByExample.ScatteredSpace (ℕ → unitInterval)) :=
  propLogic7 _ _ fact61 («conditional_rule.countable-power-scattered» (X := (unitInterval)))
theorem fact87 : TopologicalSpace.SeparableSpace unitInterval :=
  propLogic44 _ _ fact80 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (unitInterval)) (h1 := h1))
theorem fact88 : TopologicalSpace.SeparableSpace (ℕ → unitInterval) :=
  propLogic1 _ _ fact87 («conditional_rule.countable-power-separable» (X := (unitInterval)))
theorem fact89 : ¬(Subsingleton (ℕ → unitInterval)) :=
  propLogic4 _ _ fact62 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (ℕ → unitInterval)))
theorem fact90 : T1Space unitInterval :=
  propLogic0 _ _ fact55 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (unitInterval)))
theorem fact91 : T1Space (ℕ → unitInterval) :=
  propLogic1 _ _ fact90 («conditional_rule.countable-power-t1» (X := (unitInterval)))
theorem fact92 : ¬(TopologyByExample.PunctiformSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_punctiform
theorem fact93 : ¬(TotallyDisconnectedSpace unitInterval) :=
  propLogic4 _ _ fact92 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (unitInterval)))
theorem fact94 : ¬(TotallyDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic3 _ _ fact93 («conditional_rule.countable-power-totally-disconnected» (X := (unitInterval)))
theorem fact95 : ¬(TotallySeparatedSpace unitInterval) :=
  propLogic4 _ _ fact93 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (unitInterval)))
theorem fact96 : ¬(TotallySeparatedSpace (ℕ → unitInterval)) :=
  propLogic3 _ _ fact95 («conditional_rule.countable-power-totally-separated» (X := (unitInterval)))
theorem fact97 : T0Space unitInterval :=
  propLogic0 _ _ fact90 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (unitInterval)))
theorem fact98 : ¬(ZeroDimensionalSpace unitInterval) :=
  propLogic47 _ _ _ fact97 fact95 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (unitInterval)))
theorem fact99 : ¬(ZeroDimensionalSpace (ℕ → unitInterval)) :=
  propLogic3 _ _ fact98 («conditional_rule.countable-power-zero-dimensional» (X := (unitInterval)))
theorem fact100 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.isCompletelyMetrizableSpace
theorem fact101 : BaireSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic0 _ _ fact100 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact102 : CompactSpace TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.compactSpace
theorem fact103 : TopologicalSpace.MetrizableSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic6 _ _ fact100 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact104 : PerfectlyNormalSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic6 _ _ fact103 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact105 : CompletelyNormalSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic0 _ _ fact104 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact106 : TopologyByExample.FixedPointProperty TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.fixedPointProperty
theorem fact107 : PreconnectedSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic0 _ _ fact106 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact108 : ContractibleSpace TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.contractibleSpace
theorem fact109 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.HilbertCubeWithTail) := TopologyByExample.HilbertCubeWithTail.not_countableDenseHomogeneousSpace
theorem fact110 : SecondCountableTopology TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.secondCountableTopology
theorem fact111 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.HilbertCubeWithTail) := TopologyByExample.HilbertCubeWithTail.not_weaklyInfiniteDimensionalSpace
theorem fact112 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic22 _ _ _ _ fact110 fact105 fact111 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact113 : T2Space TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.t2Space
theorem fact114 : NormalSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic23 _ _ _ fact102 fact113 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact115 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic2 _ _ _ fact114 fact111 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact116 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic5 _ _ fact115 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact117 : ¬(DiscreteTopology TopologyByExample.HilbertCubeWithTail) :=
  propLogic4 _ _ fact109 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact118 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.HilbertCubeWithTail) := TopologyByExample.HilbertCubeWithTail.not_embeddableInRealLine
theorem fact119 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HilbertCubeWithTail) := TopologyByExample.HilbertCubeWithTail.not_hasCountableDispersionSet
theorem fact120 : T1Space TopologyByExample.HilbertCubeWithTail :=
  propLogic0 _ _ fact113 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact121 : ¬(Subsingleton TopologyByExample.HilbertCubeWithTail) :=
  propLogic4 _ _ fact117 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact122 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.HilbertCubeWithTail) :=
  propLogic42 _ _ _ _ fact107 fact120 fact121 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact123 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.HilbertCubeWithTail) := TopologyByExample.HilbertCubeWithTail.not_homogeneousSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact124 : ¬(∃ o : LinearOrder TopologyByExample.HilbertCubeWithTail, @OrderTopology TopologyByExample.HilbertCubeWithTail _ o.toPreorder) := by
  have h166 : (SecondCountableTopology TopologyByExample.HilbertCubeWithTail) → (∃ o : LinearOrder TopologyByExample.HilbertCubeWithTail, @OrderTopology TopologyByExample.HilbertCubeWithTail _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.HilbertCubeWithTail) := by
    clear * -
    let X : Type _ := TopologyByExample.HilbertCubeWithTail
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.HilbertCubeWithTail := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.HilbertCubeWithTail)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.HilbertCubeWithTail)
  have h165 : ¬(∃ o : LinearOrder TopologyByExample.HilbertCubeWithTail, @OrderTopology TopologyByExample.HilbertCubeWithTail _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine TopologyByExample.HilbertCubeWithTail) (∃ o : LinearOrder TopologyByExample.HilbertCubeWithTail, @OrderTopology TopologyByExample.HilbertCubeWithTail _ o.toPreorder) (SecondCountableTopology TopologyByExample.HilbertCubeWithTail) fact110 fact118 h166
  exact h165
theorem fact125 : RegularSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic6 _ _ fact103 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact126 : WeaklyLocallyCompactSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic6 _ _ fact102 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact127 : LocallyCompactSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic21 _ _ _ fact125 fact126 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact128 : LocallyConnectedSpace TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.locallyConnectedSpace
theorem fact129 : LocallyPathConnectedSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic35 _ _ _ fact100 fact128 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact130 : SigmaCompactSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic6 _ _ fact102 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact131 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic38 _ _ _ _ _ fact113 fact101 fact130 fact108 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact132 : ¬(TotallyDisconnectedSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic4 _ _ fact119 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact133 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic10 _ _ _ fact102 fact132 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact134 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic40 _ _ _ fact120 fact132 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact135 : TopologicalSpace.SeparableSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic6 _ _ fact110 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact136 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic28 _ _ _ fact129 fact117 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact137 : ¬(TotallySeparatedSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic4 _ _ fact132 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact138 : ¬(ZeroDimensionalSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic41 _ _ _ _ fact110 fact120 fact118 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact139 : CompactSpace TopologyByExample.PolCompactum := TopologyByExample.polCompactum_compact
theorem fact140 : TopologicalSpace.MetrizableSpace TopologyByExample.PolCompactum := TopologyByExample.polCompactum_metrizable
theorem fact141 : WeaklyLocallyCompactSpace TopologyByExample.PolCompactum :=
  propLogic6 _ _ fact139 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PolCompactum)))
theorem fact142 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PolCompactum :=
  propLogic21 _ _ _ fact140 fact141 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.PolCompactum)))
theorem fact143 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.PolCompactum) := TopologyByExample.polCompactum_not_countableDenseHomogeneous
theorem fact144 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.PolCompactum) := TopologyByExample.polCompactum_not_countableDimensional
theorem fact145 : TopologicalSpace.SeparableSpace TopologyByExample.PolCompactum :=
  propLogic44 _ _ fact143 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.PolCompactum)) (h1 := h1))
theorem fact146 : SecondCountableTopology TopologyByExample.PolCompactum :=
  propLogic23 _ _ _ fact140 fact145 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.PolCompactum)))
theorem fact147 : RegularSpace TopologyByExample.PolCompactum :=
  propLogic6 _ _ fact140 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PolCompactum)))
theorem fact148 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.PolCompactum) :=
  propLogic97 _ _ _ _ fact146 fact147 fact144 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.PolCompactum)))
theorem fact149 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.PolCompactum) :=
  propLogic5 _ _ fact148 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.PolCompactum)))
theorem fact150 : SigmaCompactSpace TopologyByExample.PolCompactum :=
  propLogic6 _ _ fact139 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.PolCompactum)))
theorem fact151 : T2Space TopologyByExample.PolCompactum :=
  propLogic6 _ _ fact140 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.PolCompactum)))
theorem fact152 : T1Space TopologyByExample.PolCompactum :=
  propLogic0 _ _ fact151 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.PolCompactum)))
theorem fact153 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.PolCompactum) :=
  propLogic98 _ _ _ _ _ fact150 fact147 fact152 fact149 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.PolCompactum)))
theorem fact154 : TopologyByExample.HasIsolatedPoint TopologyByExample.PolCompactum := TopologyByExample.polCompactum_hasIsolatedPoint
theorem fact155 : LocallyCompactSpace TopologyByExample.PolCompactum :=
  propLogic21 _ _ _ fact147 fact141 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.PolCompactum)))
theorem fact156 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.PolCompactum := TopologyByExample.polCompactum_weaklyInfiniteDimensional
theorem fact157 : ¬(WeaklyLocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.MetricFan.not_weaklyLocallyCompactSpace
theorem fact158 : ¬(CompactSpace TopologyByExample.MetricFan) :=
  propLogic5 _ _ fact157 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition159 : Nonempty (ℕ → Bool) := by
  have h220 : Nonempty (ℕ → Bool) := inferInstance
  exact h220
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition160 : Nonempty TopologyByExample.MetricFan := by
  have h222 : Nonempty TopologyByExample.MetricFan := inferInstance
  exact h222
theorem fact161 : ¬(CompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h221 : Nonempty (ℕ → Bool) := condition159
  have _h223 : Nonempty TopologyByExample.MetricFan := condition160
  propLogic65 _ _ _ fact158 («conditional_rule.product-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact162 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact163 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic0 _ _ fact162 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem fact164 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic1 _ _ fact163 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
theorem fact165 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.MetricFan := TopologyByExample.MetricFan.instAlmostDiscreteSpace
theorem fact166 : TopologyByExample.ScatteredSpace TopologyByExample.MetricFan :=
  propLogic6 _ _ fact165 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.MetricFan)))
theorem fact167 : TopologicalSpace.MetrizableSpace TopologyByExample.MetricFan := inferInstance
theorem fact168 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.MetricFan :=
  propLogic33 _ _ _ fact166 fact167 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-completely-metrizable» (X := (TopologyByExample.MetricFan)))
theorem fact169 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic33 _ _ _ fact164 fact168 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact170 : Finite Bool :=
  have h241 : Finite Bool := inferInstance
  let : Finite Bool := h241
  (by
    let X := Bool
    let h_finite := h241
    exact (inferInstance))
theorem fact171 : CompactSpace Bool :=
  propLogic0 _ _ fact170 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact172 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic15 _ _ fact171 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
theorem fact173 : Countable TopologyByExample.MetricFan := inferInstance
theorem fact174 : SigmaCompactSpace TopologyByExample.MetricFan :=
  propLogic6 _ _ fact173 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.MetricFan)))
theorem fact175 : SigmaCompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic33 _ _ _ fact172 fact174 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact176 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact177 : SecondCountableTopology Bool :=
  propLogic6 _ _ fact176 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact178 : SecondCountableTopology (ℕ → Bool) :=
  propLogic1 _ _ fact177 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact179 : FirstCountableTopology TopologyByExample.MetricFan :=
  propLogic0 _ _ fact167 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.MetricFan)))
theorem fact180 : SecondCountableTopology TopologyByExample.MetricFan :=
  propLogic35 _ _ _ fact173 fact179 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.MetricFan)))
theorem fact181 : SecondCountableTopology ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic33 _ _ _ fact178 fact180 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact182 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic6 _ _ fact162 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact183 : T2Space Bool :=
  propLogic6 _ _ fact182 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact184 : T2Space (ℕ → Bool) :=
  propLogic1 _ _ fact183 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact185 : T2Space TopologyByExample.MetricFan :=
  propLogic6 _ _ fact167 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.MetricFan)))
theorem fact186 : T2Space ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic33 _ _ _ fact184 fact185 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact187 : ¬(LocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_locallyCompact
theorem fact188 : ¬(LocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h268 : Nonempty (ℕ → Bool) := condition159
  have _h269 : Nonempty TopologyByExample.MetricFan := condition160
  propLogic99 _ _ _ fact187 («conditional_rule.product-locally-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact189 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  propLogic100 _ _ _ _ _ fact175 fact181 fact186 fact188 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
theorem fact190 : TopologyByExample.EmbeddableInRealLine (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_embeddableInRealLine
theorem fact191 : TopologyByExample.CountableDimensionalSpace (ℕ → Bool) :=
  propLogic0 _ _ fact190 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ → Bool)))
theorem fact192 : TopologyByExample.CountableDimensionalSpace TopologyByExample.MetricFan :=
  propLogic6 _ _ fact173 (fun _ ↦ «conditional_rule.countable-implies-countable-dimensional» (X := (TopologyByExample.MetricFan)))
theorem fact193 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic33 _ _ _ fact191 fact192 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact194 : CompactSpace (ℕ → Bool) :=
  propLogic1 _ _ fact171 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact195 : LindelofSpace TopologyByExample.MetricFan :=
  propLogic6 _ _ fact173 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.MetricFan)))
theorem fact196 : LindelofSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic87 _ _ _ _ _ fact194 fact195 («conditional_rule.product-lindelof-compact-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact197 : ZeroDimensionalSpace Bool :=
  propLogic6 _ _ fact162 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact198 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic1 _ _ fact197 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact199 : ZeroDimensionalSpace TopologyByExample.MetricFan :=
  propLogic31 _ _ _ fact166 fact167 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.MetricFan)))
theorem fact200 : ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic33 _ _ _ fact198 fact199 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact201 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic21 _ _ _ fact196 fact200 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
theorem fact202 : ¬(Subsingleton Bool) :=
  have h297 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h297
  (by
    let X := Bool
    let h_nontrivial := h297
    exact (not_subsingleton X))
theorem fact203 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic7 _ _ fact202 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact204 : ¬(DiscreteTopology ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h299 : Nonempty TopologyByExample.MetricFan := condition160
  propLogic88 _ _ fact203 («conditional_rule.product-discrete-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact205 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic6 _ _ fact201 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
theorem fact206 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact207 : TopologyByExample.BihomogeneousSpace Bool :=
  propLogic6 _ _ fact206 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Bool)))
theorem fact208 : TopologyByExample.HomogeneousSpace Bool :=
  propLogic6 _ _ fact207 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Bool)))
theorem fact209 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic6 _ _ fact208 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
theorem fact210 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic8 _ _ _ fact209 fact203 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
theorem fact211 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  propLogic66 _ _ _ fact210 («conditional_rule.product-has-isolated-point» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact212 : ¬(PreconnectedSpace Bool) :=
  propLogic2 _ _ _ fact162 fact202 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact213 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic14 _ _ _ fact212 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
theorem fact214 : ¬(LocallyConnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h318 : Nonempty (ℕ → Bool) := condition159
  have _h319 : Nonempty TopologyByExample.MetricFan := condition160
  propLogic66 _ _ _ fact213 («conditional_rule.product-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact215 : RegularSpace Bool :=
  propLogic6 _ _ fact182 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Bool)))
theorem fact216 : RegularSpace (ℕ → Bool) :=
  propLogic1 _ _ fact215 («conditional_rule.countable-power-regular» (X := (Bool)))
theorem fact217 : CompletelyNormalSpace TopologyByExample.MetricFan :=
  propLogic6 _ _ fact165 (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (TopologyByExample.MetricFan)))
theorem fact218 : NormalSpace TopologyByExample.MetricFan :=
  propLogic6 _ _ fact217 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.MetricFan)))
theorem fact219 : PerfectlyNormalSpace TopologyByExample.MetricFan :=
  propLogic6 _ _ fact167 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.MetricFan)))
theorem fact220 : TopologyByExample.CountablyParacompactSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact219 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.MetricFan)))
theorem fact221 : NormalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic101 _ _ _ _ _ _ _ _ _ _ _ fact194 fact216 fact178 fact218 fact220 («conditional_rule.product-normal-compact-regular-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact222 : BaireSpace (ℕ → Bool) :=
  propLogic0 _ _ fact164 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → Bool)))
theorem fact223 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
theorem fact224 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → Bool)) :=
  propLogic16 _ _ _ _ _ fact184 fact222 fact172 fact223 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-groupable» (X := (ℕ → Bool)))
theorem fact225 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_nowhereLocallyCompact
theorem fact226 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  propLogic90 _ _ _ fact224 fact225 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact227 : ¬(TopologyByExample.RigidSpace (ℕ → Bool)) :=
  propLogic18 _ _ _ _ _ fact198 fact164 fact178 fact203 (fun _ _ _ _ ↦ «conditional_rule.zero-dim-polish-rigid-implies-discrete» (X := (ℕ → Bool)))
theorem fact228 : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h344 : Nonempty (ℕ → Bool) := condition159
  have _h345 : Nonempty TopologyByExample.MetricFan := condition160
  propLogic91 _ _ _ fact227 («conditional_rule.product-rigid-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact229 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic7 _ _ fact202 («conditional_rule.countable-power-scattered» (X := (Bool)))
theorem fact230 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h350 : Nonempty (ℕ → Bool) := condition159
  have _h351 : Nonempty TopologyByExample.MetricFan := condition160
  propLogic66 _ _ _ fact229 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact231 : TopologicalSpace.SeparableSpace Bool :=
  propLogic6 _ _ fact177 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact232 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic1 _ _ fact231 («conditional_rule.countable-power-separable» (X := (Bool)))
theorem fact233 : TopologicalSpace.SeparableSpace TopologyByExample.MetricFan :=
  propLogic6 _ _ fact173 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.MetricFan)))
theorem fact234 : TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic33 _ _ _ fact232 fact233 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact235 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic0 _ _ fact162 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact236 : TotallyDisconnectedSpace Bool :=
  propLogic17 _ _ _ _ fact171 fact176 fact235 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact237 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic1 _ _ fact236 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
theorem fact238 : T1Space TopologyByExample.MetricFan :=
  propLogic0 _ _ fact185 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MetricFan)))
theorem fact239 : TotallyDisconnectedSpace TopologyByExample.MetricFan :=
  propLogic35 _ _ _ fact166 fact238 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.MetricFan)))
theorem fact240 : TotallyDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic33 _ _ _ fact237 fact239 (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact241 : TopologyByExample.TotallyPathDisconnectedSpace Bool :=
  propLogic6 _ _ fact236 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Bool)))
theorem fact242 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool) :=
  propLogic1 _ _ fact241 («conditional_rule.countable-power-totally-path-disconnected» (X := (Bool)))
theorem fact243 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MetricFan :=
  propLogic35 _ _ _ fact173 fact238 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.MetricFan)))
theorem fact244 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic33 _ _ _ fact242 fact243 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact245 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic31 _ _ _ fact221 fact205 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
theorem fact246 : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem fact247 : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem fact248 : TopologyByExample.BihomogeneousSpace ℝ :=
  propLogic6 _ _ fact246 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ)))
theorem fact249 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact250 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact251 : ∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder := TopologyByExample.PolishSpaces.realLine_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact252 : CompletelyNormalSpace ℝ := by
  first
  | infer_instance
  |
    have h386 : (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (CompletelyNormalSpace ℝ) := by
      clear * -
      let X : Type _ := ℝ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℝ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℝ)
    have h385 : CompletelyNormalSpace ℝ := propLogic0 (CompletelyNormalSpace ℝ) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) fact251 h386
    exact h385
theorem fact253 : TopologyByExample.RealcompactSpace ℝ := inferInstance
theorem fact254 : CompletelyRegularSpace ℝ :=
  propLogic0 _ _ fact253 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (ℝ)))
theorem fact255 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact256 : PreconnectedSpace ℝ :=
  propLogic0 _ _ fact255 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact257 : TopologyByExample.CountableDenseHomogeneousSpace ℝ := TopologyByExample.PolishSpaces.realLine_countableDenseHomogeneous
theorem fact258 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact259 : TopologyByExample.CountableDimensionalSpace ℝ :=
  propLogic0 _ _ fact258 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℝ)))
theorem fact260 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact261 : TopologyByExample.DimAtMostOneSpace ℝ :=
  propLogic0 _ _ fact258 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℝ)))
theorem fact262 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition263 : Nonempty ℝ := by
  have h397 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h397
theorem fact264 : ¬(Subsingleton ℝ) :=
  have _h398 : Nonempty ℝ := condition263
  propLogic4 _ _ fact262 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact265 : ¬(DiscreteTopology ℝ) :=
  propLogic75 _ _ _ fact256 fact264 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact266 : TopologyByExample.FiniteDimensionalSpace ℝ :=
  propLogic6 _ _ fact261 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℝ)))
theorem fact267 : TopologyByExample.HasCountableDispersionSet ℝ :=
  propLogic6 _ _ fact258 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℝ)))
theorem fact268 : TopologyByExample.HomogeneousSpace ℝ :=
  propLogic6 _ _ fact248 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ)))
theorem fact269 : ¬(TopologyByExample.HasIsolatedPoint ℝ) :=
  propLogic8 _ _ _ fact268 fact265 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℝ)))
theorem fact270 : ¬(IndiscreteTopology ℝ) :=
  propLogic4 _ _ fact249 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact271 : LocallyCompactSpace ℝ :=
  propLogic35 _ _ _ fact256 fact258 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (ℝ)))
theorem fact272 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact273 : LocallyConnectedSpace ℝ :=
  propLogic0 _ _ fact272 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact274 : TopologicalSpace.MetrizableSpace ℝ :=
  propLogic6 _ _ fact250 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (ℝ)))
theorem fact275 : ¬(TopologyByExample.NowhereLocallyCompactSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_nowhereLocallyCompact
theorem fact276 : ¬(TopologyByExample.PunctiformSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_punctiform
theorem fact277 : RegularSpace ℝ :=
  propLogic6 _ _ fact254 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℝ)))
theorem fact278 : ¬(TopologyByExample.RigidSpace ℝ) :=
  propLogic102 _ _ _ fact258 fact276 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (ℝ)) (h2 := h2))
theorem fact279 : ¬(TopologyByExample.ScatteredSpace ℝ) :=
  propLogic10 _ _ _ fact247 fact264 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (ℝ)))
theorem fact280 : SecondCountableTopology ℝ :=
  propLogic6 _ _ fact258 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact281 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic6 _ _ fact280 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (ℝ)))
theorem fact282 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact283 : SigmaCompactSpace ℝ :=
  propLogic0 _ _ fact282 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact284 : TopologyByExample.SigmaLocallyFiniteBase ℝ :=
  propLogic6 _ _ fact280 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (ℝ)))
theorem fact285 : T2Space ℝ :=
  propLogic6 _ _ fact260 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact286 : T1Space ℝ :=
  propLogic0 _ _ fact285 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact287 : ¬(TotallyDisconnectedSpace ℝ) :=
  propLogic4 _ _ fact276 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℝ)))
theorem fact288 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ) :=
  propLogic47 _ _ _ fact255 fact264 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (ℝ)))
theorem fact289 : ¬(TotallySeparatedSpace ℝ) :=
  propLogic4 _ _ fact287 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℝ)))
theorem fact290 : TopologyByExample.WeaklyInfiniteDimensionalSpace ℝ :=
  propLogic20 _ _ _ _ fact280 fact252 fact259 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℝ)))
theorem fact291 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic73 _ _ _ fact256 fact270 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact292 : ¬(CompactSpace (ℕ → ℝ)) :=
  propLogic103 _ _ fact249 («conditional_rule.countable-power-compact» (X := (ℝ)))
theorem fact293 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → ℝ)) := TopologyByExample.HomeoGroups.realPower_not_compactOpenHomeoGroup
theorem fact294 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℝ) :=
  propLogic60 _ _ fact250 («conditional_rule.countable-power-completely-metrizable» (X := (ℝ)))
theorem fact295 : TopologicalSpace.MetrizableSpace (ℕ → ℝ) :=
  propLogic60 _ _ fact274 («conditional_rule.countable-power-metrizable» (X := (ℝ)))
theorem fact296 : PerfectlyNormalSpace (ℕ → ℝ) :=
  propLogic6 _ _ fact295 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → ℝ)))
theorem fact297 : CompletelyNormalSpace (ℕ → ℝ) :=
  propLogic0 _ _ fact296 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → ℝ)))
theorem fact298 : PreconnectedSpace (ℕ → ℝ) :=
  propLogic60 _ _ fact256 («conditional_rule.countable-power-connected» (X := (ℝ)))
theorem fact299 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℝ) := TopologyByExample.PolishSpaces.realPower_countableDenseHomogeneous
theorem fact300 : SecondCountableTopology (ℕ → ℝ) :=
  propLogic60 _ _ fact280 («conditional_rule.countable-power-second-countable» (X := (ℝ)))
theorem fact301 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℝ)) := TopologyByExample.PolishSpaces.not_weaklyInfiniteDimensionalSpace_realPower
theorem fact302 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → ℝ)) :=
  propLogic22 _ _ _ _ fact300 fact297 fact301 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → ℝ)))
theorem fact303 : ParacompactSpace (ℕ → ℝ) :=
  propLogic6 _ _ fact295 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℕ → ℝ)))
theorem fact304 : T2Space (ℕ → ℝ) :=
  propLogic60 _ _ fact285 («conditional_rule.countable-power-t2» (X := (ℝ)))
theorem fact305 : NormalSpace (ℕ → ℝ) :=
  propLogic21 _ _ _ fact303 fact304 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (ℕ → ℝ)))
theorem fact306 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → ℝ)) :=
  propLogic2 _ _ _ fact305 fact301 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (ℕ → ℝ)))
theorem fact307 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → ℝ)) :=
  propLogic5 _ _ fact306 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → ℝ)))
theorem fact308 : ¬(DiscreteTopology (ℕ → ℝ)) :=
  propLogic7 _ _ fact264 («conditional_rule.countable-power-discrete» (X := (ℝ)))
theorem fact309 : ¬(TopologyByExample.EmbeddableInRealLine (ℕ → ℝ)) := TopologyByExample.PolishSpaces.realPower_not_embeddableInRealLine
theorem fact310 : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → ℝ)) := TopologyByExample.PolishSpaces.realPower_not_hasCountableDispersionSet
theorem fact311 : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℝ) := TopologyByExample.PolishSpaces.realPower_nowhereLocallyCompact
theorem fact312 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → ℝ)) :=
  propLogic79 _ _ fact311 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ → ℝ)))
theorem fact313 : TopologyByExample.HomogeneousSpace (ℕ → ℝ) :=
  propLogic0 _ _ fact268 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (ℝ)))
theorem fact314 : ¬(LocallyCompactSpace (ℕ → ℝ)) :=
  propLogic104 _ _ _ fact249 («conditional_rule.countable-power-locally-compact» (X := (ℝ)))
theorem fact315 : LocallyConnectedSpace (ℕ → ℝ) :=
  propLogic105 _ _ _ fact273 fact256 («conditional_rule.countable-power-locally-connected» (X := (ℝ)))
theorem fact316 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → ℝ)) :=
  propLogic103 _ _ fact288 («conditional_rule.countable-power-totally-path-disconnected» (X := (ℝ)))
theorem fact317 : ¬(TopologyByExample.PunctiformSpace (ℕ → ℝ)) :=
  propLogic5 _ _ fact316 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (ℕ → ℝ)))
theorem fact318 : ¬(TopologyByExample.RigidSpace (ℕ → ℝ)) :=
  propLogic4 _ _ fact293 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (ℕ → ℝ)))
theorem fact319 : ¬(TopologyByExample.ScatteredSpace (ℕ → ℝ)) :=
  propLogic7 _ _ fact264 («conditional_rule.countable-power-scattered» (X := (ℝ)))
theorem fact320 : TopologicalSpace.SeparableSpace (ℕ → ℝ) :=
  propLogic60 _ _ fact281 («conditional_rule.countable-power-separable» (X := (ℝ)))
theorem fact321 : ¬(SigmaCompactSpace (ℕ → ℝ)) :=
  propLogic80 _ _ fact249 («conditional_rule.countable-power-sigma-compact» (X := (ℝ)))
theorem fact322 : ¬(TotallyDisconnectedSpace (ℕ → ℝ)) :=
  propLogic103 _ _ fact287 («conditional_rule.countable-power-totally-disconnected» (X := (ℝ)))
theorem fact323 : ¬(TotallySeparatedSpace (ℕ → ℝ)) :=
  propLogic103 _ _ fact289 («conditional_rule.countable-power-totally-separated» (X := (ℝ)))
theorem fact324 : ¬(ZeroDimensionalSpace (ℕ → ℝ)) :=
  propLogic103 _ _ fact291 («conditional_rule.countable-power-zero-dimensional» (X := (ℝ)))
theorem fact325 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RSWSpace := TopologyByExample.rswSpace_completelyMetrizable
theorem fact326 : TopologicalSpace.MetrizableSpace TopologyByExample.RSWSpace :=
  propLogic6 _ _ fact325 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RSWSpace)))
theorem fact327 : PerfectlyNormalSpace TopologyByExample.RSWSpace :=
  propLogic6 _ _ fact326 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RSWSpace)))
theorem fact328 : CompletelyNormalSpace TopologyByExample.RSWSpace :=
  propLogic0 _ _ fact327 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RSWSpace)))
theorem fact329 : TopologicalSpace.SeparableSpace TopologyByExample.RSWSpace := TopologyByExample.rswSpace_separable
theorem fact330 : SecondCountableTopology TopologyByExample.RSWSpace :=
  propLogic23 _ _ _ fact326 fact329 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RSWSpace)))
theorem fact331 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RSWSpace) := TopologyByExample.rswSpace_not_weaklyInfiniteDimensional
theorem fact332 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RSWSpace) :=
  propLogic22 _ _ _ _ fact330 fact328 fact331 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RSWSpace)))
theorem fact333 : ParacompactSpace TopologyByExample.RSWSpace :=
  propLogic6 _ _ fact326 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.RSWSpace)))
theorem fact334 : TotallySeparatedSpace TopologyByExample.RSWSpace := TopologyByExample.rswSpace_totallySeparated
theorem fact335 : T2Space TopologyByExample.RSWSpace :=
  propLogic0 _ _ fact334 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.RSWSpace)))
theorem fact336 : NormalSpace TopologyByExample.RSWSpace :=
  propLogic21 _ _ _ fact333 fact335 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.RSWSpace)))
theorem fact337 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RSWSpace) :=
  propLogic2 _ _ _ fact336 fact331 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RSWSpace)))
theorem fact338 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RSWSpace) :=
  propLogic5 _ _ fact337 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.RSWSpace)))
theorem fact339 : TotallyDisconnectedSpace TopologyByExample.RSWSpace :=
  propLogic0 _ _ fact334 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RSWSpace)))
theorem fact340 : TopologyByExample.HasCountableDispersionSet TopologyByExample.RSWSpace :=
  propLogic0 _ _ fact339 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RSWSpace)))
theorem fact341 : TopologyByExample.HasIsolatedPoint TopologyByExample.RSWSpace := TopologyByExample.rswSpace_hasIsolatedPoint
theorem fact342 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RSWSpace) :=
  propLogic30 _ _ fact341 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (TopologyByExample.RSWSpace)))
theorem fact343 : TopologyByExample.PunctiformSpace TopologyByExample.RSWSpace :=
  propLogic0 _ _ fact339 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (TopologyByExample.RSWSpace)))
theorem fact344 : ¬(TopologyByExample.RigidSpace TopologyByExample.RSWSpace) := TopologyByExample.rswSpace_not_rigid
theorem fact345 : T1Space TopologyByExample.RSWSpace :=
  propLogic0 _ _ fact335 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RSWSpace)))
theorem fact346 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RSWSpace :=
  propLogic6 _ _ fact339 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.RSWSpace)))
theorem fact347 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact348 : ¬(Finite ℕ) :=
  have h535 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h535
  (by
    let X := ℕ
    let h_infinite := h535
    exact (Infinite.not_finite))
theorem fact349 : ¬(CompactSpace ℕ) :=
  propLogic2 _ _ _ fact347 fact348 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact350 : ¬(CompactSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic65 _ _ _ fact349 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact351 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogic0 _ _ fact347 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
theorem fact352 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic94 _ _ _ fact164 fact351 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition353 : Nonempty ℕ := by
  have h545 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h545
  have h544 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h545
    exact (inferInstance))
  exact h544
theorem fact354 : ¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  have _h543 : Nonempty (ℕ → Bool) := condition159
  have _h546 : Nonempty ℕ := condition353
  propLogic106 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact355 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  have _h550 : Nonempty (ℕ → Bool) := condition159
  have _h551 : Nonempty ℕ := condition353
  propLogic106 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact356 : ¬(ContractibleSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic5 _ _ fact355 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → Bool) ⊕ (ℕ))))
theorem fact357 : T1Space Bool :=
  propLogic0 _ _ fact183 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact358 : T1Space (ℕ → Bool) :=
  propLogic1 _ _ fact357 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact359 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) :=
  have _h560 : Nonempty (ℕ → Bool) := condition159
  propLogic9 _ _ _ _ _ _ fact194 fact198 fact178 fact358 fact210 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (ℕ → Bool)) (h5 := h5))
theorem fact360 : TopologyByExample.CountableDenseHomogeneousSpace ℕ :=
  propLogic0 _ _ fact347 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (ℕ)))
theorem fact361 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic33 _ _ _ fact359 fact360 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact362 : Countable ℕ :=
  have h568 : Countable ℕ := inferInstance
  let : Countable ℕ := h568
  (by
    let X := ℕ
    let h_countable := h568
    exact (inferInstance))
theorem fact363 : TopologyByExample.CountableDimensionalSpace ℕ :=
  propLogic6 _ _ fact362 (fun _ ↦ «conditional_rule.countable-implies-countable-dimensional» (X := (ℕ)))
theorem fact364 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic94 _ _ _ fact191 fact363 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact365 : TopologyByExample.DimAtMostOneSpace (ℕ → Bool) :=
  propLogic0 _ _ fact190 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ → Bool)))
theorem fact366 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact367 : TopologyByExample.DimAtMostOneSpace ℕ :=
  propLogic0 _ _ fact366 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ)))
theorem fact368 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic94 _ _ _ fact365 fact367 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact369 : ¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic66 _ _ _ fact203 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact370 : TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic94 _ _ _ fact190 fact366 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact371 : TopologyByExample.FiniteDimensionalSpace (ℕ → Bool) :=
  propLogic6 _ _ fact365 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → Bool)))
theorem fact372 : TopologyByExample.FiniteDimensionalSpace ℕ :=
  propLogic6 _ _ fact367 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ)))
theorem fact373 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic94 _ _ _ fact371 fact372 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact374 : ¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic4 _ _ fact354 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → Bool) ⊕ (ℕ))))
theorem fact375 : TopologyByExample.HasCountableDispersionSet (ℕ → Bool) :=
  propLogic6 _ _ fact190 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℕ → Bool)))
theorem fact376 : TopologyByExample.HasCountableDispersionSet ℕ :=
  propLogic6 _ _ fact362 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (ℕ)))
theorem fact377 : TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic94 _ _ _ fact375 fact376 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact378 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic6 _ _ fact347 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact379 : TopologyByExample.AdmitsTopologicalGroupStructure ℕ := TopologyByExample.PolishSpaces.nat_admitsTopologicalGroupStructure
theorem fact380 : TopologyByExample.HasIsolatedPoint ℕ :=
  propLogic29 _ _ _ fact378 fact379 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (ℕ)) (h2 := h2))
theorem fact381 : TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic107 _ _ _ fact380 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact382 : ZeroDimensionalSpace ℕ :=
  propLogic6 _ _ fact347 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact383 : ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic94 _ _ _ fact198 fact382 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact384 : SecondCountableTopology ℕ :=
  propLogic6 _ _ fact366 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact385 : SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic94 _ _ _ fact178 fact384 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact386 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic6 _ _ fact347 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact387 : T2Space ℕ :=
  propLogic6 _ _ fact386 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact388 : T1Space ℕ :=
  propLogic0 _ _ fact387 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact389 : T1Space ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic94 _ _ _ fact358 fact388 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact390 : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h618 : (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ))) → (SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ))) → (T1Space ((ℕ → Bool) ⊕ (ℕ))) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder) := by
      clear * -
      let X : Type _ := (ℕ → Bool) ⊕ (ℕ)
      intro h1 h2 h3
      let : ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ)) := h1
      let : SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ)) := h2
      let : T1Space ((ℕ → Bool) ⊕ (ℕ)) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder)
    have h601 : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder := propLogic61 (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder) (SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ))) (T1Space ((ℕ → Bool) ⊕ (ℕ))) (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ))) fact383 fact385 fact389 h618
    exact h601
theorem fact391 : AlexandrovDiscrete Bool :=
  propLogic0 _ _ fact170 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Bool)))
theorem fact392 : LocallyCompactSpace Bool :=
  propLogic6 _ _ fact391 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Bool)))
theorem fact393 : LocallyCompactSpace (ℕ → Bool) :=
  propLogic13 _ _ _ fact392 fact171 («conditional_rule.countable-power-locally-compact» (X := (Bool)))
theorem fact394 : LocallyConnectedSpace ℕ :=
  propLogic6 _ _ fact347 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact395 : LocallyCompactSpace ℕ :=
  propLogic27 _ _ _ fact394 fact366 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (ℕ)))
theorem fact396 : LocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic94 _ _ _ fact393 fact395 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact397 : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic66 _ _ _ fact213 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact398 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic66 _ _ _ fact224 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact399 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic6 _ _ fact362 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact400 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic94 _ _ _ fact232 fact399 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact401 : SigmaCompactSpace ℕ :=
  propLogic6 _ _ fact362 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ)))
theorem fact402 : SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic94 _ _ _ fact172 fact401 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact403 : T0Space ℕ :=
  propLogic6 _ _ fact378 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact404 : TotallySeparatedSpace ℕ :=
  propLogic27 _ _ _ fact382 fact403 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem fact405 : TotallyDisconnectedSpace ℕ :=
  propLogic0 _ _ fact404 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem fact406 : TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic94 _ _ _ fact237 fact405 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact407 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact408 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h654 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * -
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h653 : CompletelyNormalSpace (ℕ → Bool) := propLogic0 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact407 h654
    exact h653
theorem fact409 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → Bool) :=
  propLogic20 _ _ _ _ fact178 fact408 fact191 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → Bool)))
theorem fact410 : TopologyByExample.FullyT4Space ℕ :=
  propLogic6 _ _ fact347 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (ℕ)))
theorem fact411 : NormalSpace ℕ :=
  propLogic6 _ _ fact410 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (ℕ)))
theorem fact412 : TopologyByExample.WeaklyInfiniteDimensionalSpace ℕ :=
  propLogic31 _ _ _ fact411 fact372 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (ℕ)))
theorem fact413 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic94 _ _ _ fact409 fact412 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact414 : CompactSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic94 _ _ _ fact194 fact171 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact415 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic94 _ _ _ fact164 fact163 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact416 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic33 _ _ _ fact359 fact235 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact417 : TopologyByExample.ScatteredSpace Bool :=
  propLogic6 _ _ fact162 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact418 : TopologyByExample.HasIsolatedPoint Bool :=
  propLogic29 _ _ _ fact417 fact206 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (Bool)) (h2 := h2))
theorem fact419 : TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic107 _ _ _ fact418 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact420 : LocallyCompactSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic94 _ _ _ fact393 fact392 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact421 : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic66 _ _ _ fact213 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact422 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic94 _ _ _ fact232 fact231 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact423 : SigmaCompactSpace Bool :=
  propLogic6 _ _ fact171 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Bool)))
theorem fact424 : SigmaCompactSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic94 _ _ _ fact172 fact423 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact425 : CountablyCompactSpace unitInterval :=
  propLogic6 _ _ fact36 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (unitInterval)))
theorem fact426 : RegularSpace unitInterval :=
  propLogic6 _ _ fact35 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (unitInterval)))
theorem fact427 : BaireSpace unitInterval :=
  propLogic21 _ _ _ fact425 fact426 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (unitInterval)))
theorem fact428 : ∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder := TopologyByExample.CompactHausdorff.unitInterval_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact429 : CompletelyNormalSpace unitInterval := by
  first
  | infer_instance
  |
    have h692 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (CompletelyNormalSpace unitInterval) := by
      clear * -
      let X : Type _ := unitInterval
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace unitInterval)
    have h691 : CompletelyNormalSpace unitInterval := propLogic0 (CompletelyNormalSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) fact428 h692
    exact h691
theorem fact430 : ContractibleSpace unitInterval := TopologyByExample.PolishSpaces.unitInterval_contractible
theorem fact431 : TopologyByExample.CountableDimensionalSpace unitInterval :=
  propLogic0 _ _ fact50 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (unitInterval)))
theorem fact432 : TopologyByExample.DimAtMostOneSpace unitInterval := TopologyByExample.PolishSpaces.unitInterval_dimAtMostOne
theorem fact433 : TopologyByExample.FiniteDimensionalSpace unitInterval :=
  propLogic6 _ _ fact432 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (unitInterval)))
theorem fact434 : TopologyByExample.HasCountableDispersionSet unitInterval :=
  propLogic6 _ _ fact50 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (unitInterval)))
theorem fact435 : ¬(TopologyByExample.HasIsolatedPoint unitInterval) :=
  propLogic42 _ _ _ _ fact47 fact90 fact61 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (unitInterval)))
theorem fact436 : ¬(TopologyByExample.HomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_homogeneous
theorem fact437 : SigmaCompactSpace unitInterval :=
  propLogic6 _ _ fact36 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (unitInterval)))
theorem fact438 : ¬(TopologyByExample.NowhereLocallyCompactSpace unitInterval) :=
  propLogic38 _ _ _ _ _ fact55 fact427 fact437 fact430 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (unitInterval)))
theorem fact439 : ¬(TopologyByExample.OpenOrbitsSpace unitInterval) :=
  propLogic47 _ _ _ fact47 fact436 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (unitInterval)))
theorem fact440 : ¬(TopologyByExample.RigidSpace unitInterval) :=
  propLogic4 _ _ fact60 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (unitInterval)))
theorem fact441 : ¬(TopologyByExample.ScatteredSpace unitInterval) :=
  propLogic43 _ _ _ fact78 fact81 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (unitInterval)))
theorem fact442 : TopologyByExample.WeaklyInfiniteDimensionalSpace unitInterval :=
  propLogic20 _ _ _ _ fact51 fact429 fact431 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (unitInterval)))
end TopologyByExample.Slices.PolishSpaces.Witnesses.Shared02
