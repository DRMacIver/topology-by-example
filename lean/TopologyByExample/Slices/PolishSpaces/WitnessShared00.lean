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
public import TopologyByExample.Spaces.BaireSpace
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
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.RSWPol
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealProjectivePlane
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
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishSpacesAtlasV3
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesCDHAndTail
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesClassic2
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesGlue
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
import TopologyByExample.Theorems.SigmaLocallyFiniteBase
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
theorem fact0 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact1 : ¬(Finite ℕ) :=
  have h5 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h5
  (by
    let X := ℕ
    let h_infinite := h5
    exact (Infinite.not_finite))
theorem fact2 : ¬(CompactSpace ℕ) :=
  propLogic0 _ _ _ fact0 fact1 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact3 : ¬(CompactSpace (ℕ → ℕ)) :=
  propLogic1 _ _ fact2 («conditional_rule.countable-power-compact» (X := (ℕ)))
theorem fact4 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → ℕ)) := TopologyByExample.HomeoGroups.baire_not_compactOpenHomeoGroup
theorem fact5 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
theorem fact6 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℕ) :=
  propLogic3 _ _ fact5 («conditional_rule.countable-power-completely-metrizable» (X := (ℕ)))
theorem fact7 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic4 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact8 : TopologicalSpace.MetrizableSpace (ℕ → ℕ) :=
  propLogic3 _ _ fact7 («conditional_rule.countable-power-metrizable» (X := (ℕ)))
theorem fact9 : PerfectlyNormalSpace (ℕ → ℕ) :=
  propLogic4 _ _ fact8 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → ℕ)))
theorem fact10 : CompletelyNormalSpace (ℕ → ℕ) :=
  propLogic2 _ _ fact9 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → ℕ)))
theorem fact11 : ¬(Subsingleton ℕ) :=
  propLogic5 _ _ fact1 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem fact12 : ¬(PreconnectedSpace ℕ) :=
  propLogic0 _ _ _ fact0 fact11 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
theorem fact13 : ¬(PreconnectedSpace (ℕ → ℕ)) :=
  propLogic1 _ _ fact12 («conditional_rule.countable-power-connected» (X := (ℕ)))
theorem fact14 : ¬(TopologyByExample.PathPreconnectedSpace ℕ) :=
  propLogic5 _ _ fact12 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℕ)))
theorem fact15 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → ℕ)) :=
  propLogic1 _ _ fact14 («conditional_rule.countable-power-path-connected» (X := (ℕ)))
theorem fact16 : ¬(ContractibleSpace (ℕ → ℕ)) :=
  propLogic6 _ _ fact15 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℕ → ℕ)))
theorem fact17 : Countable ℕ :=
  have h36 : Countable ℕ := inferInstance
  let : Countable ℕ := h36
  (by
    let X := ℕ
    let h_countable := h36
    exact (inferInstance))
theorem fact18 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic4 _ _ fact17 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact19 : TopologicalSpace.SeparableSpace (ℕ → ℕ) :=
  propLogic3 _ _ fact18 («conditional_rule.countable-power-separable» (X := (ℕ)))
theorem fact20 : ZeroDimensionalSpace ℕ :=
  propLogic4 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact21 : ZeroDimensionalSpace (ℕ → ℕ) :=
  propLogic3 _ _ fact20 («conditional_rule.countable-power-zero-dimensional» (X := (ℕ)))
theorem fact22 : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℕ) :=
  propLogic7 _ _ _ _ fact2 («conditional_rule.countable-power-polish-clauses» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition23 : Nonempty (ℕ → ℕ) := by
  have h45 : Nonempty (ℕ → ℕ) := inferInstance
  exact h45
theorem fact24 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℕ) :=
  have _h46 : Nonempty (ℕ → ℕ) := condition23
  propLogic8 _ _ _ _ _ fact6 fact19 fact21 fact22 (fun _ _ _ _ ↦ «conditional_rule.nlc-zero-dim-polish-nonempty-implies-cdh» (X := (ℕ → ℕ)))
theorem fact25 : TopologyByExample.CountableDimensionalSpace (ℕ → ℕ) :=
  propLogic2 _ _ fact21 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (ℕ → ℕ)))
theorem fact26 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact27 : SecondCountableTopology ℕ :=
  propLogic4 _ _ fact26 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact28 : SecondCountableTopology (ℕ → ℕ) :=
  propLogic3 _ _ fact27 («conditional_rule.countable-power-second-countable» (X := (ℕ)))
theorem fact29 : LindelofSpace (ℕ → ℕ) :=
  propLogic2 _ _ fact28 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℕ → ℕ)))
theorem fact30 : TopologyByExample.DimAtMostOneSpace (ℕ → ℕ) :=
  propLogic9 _ _ _ fact29 fact21 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (ℕ → ℕ)))
theorem fact31 : ¬(DiscreteTopology (ℕ → ℕ)) :=
  propLogic10 _ _ fact11 («conditional_rule.countable-power-discrete» (X := (ℕ)))
theorem fact32 : T2Space ℕ :=
  propLogic4 _ _ fact7 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact33 : T1Space ℕ :=
  propLogic2 _ _ fact32 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact34 : T1Space (ℕ → ℕ) :=
  propLogic3 _ _ fact33 («conditional_rule.countable-power-t1» (X := (ℕ)))
theorem fact35 : TopologyByExample.EmbeddableInRealLine (ℕ → ℕ) :=
  propLogic11 _ _ _ _ fact21 fact28 fact34 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (ℕ → ℕ)))
theorem fact36 : TopologyByExample.FiniteDimensionalSpace (ℕ → ℕ) :=
  propLogic4 _ _ fact30 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → ℕ)))
theorem fact37 : ¬(TopologyByExample.FixedPointProperty ℕ) :=
  propLogic12 _ _ _ fact26 fact2 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (ℕ)))
theorem fact38 : ¬(TopologyByExample.FixedPointProperty (ℕ → ℕ)) :=
  propLogic13 _ _ _ _ fact37 («conditional_rule.countable-power-polish-clauses» (X := (ℕ)))
theorem fact39 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic4 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact40 : T0Space ℕ :=
  propLogic4 _ _ fact39 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact41 : TotallySeparatedSpace ℕ :=
  propLogic14 _ _ _ fact20 fact40 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem fact42 : TotallyDisconnectedSpace ℕ :=
  propLogic2 _ _ fact41 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem fact43 : TotallyDisconnectedSpace (ℕ → ℕ) :=
  propLogic3 _ _ fact42 («conditional_rule.countable-power-totally-disconnected» (X := (ℕ)))
theorem fact44 : TopologyByExample.HasCountableDispersionSet (ℕ → ℕ) :=
  propLogic2 _ _ fact43 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (ℕ → ℕ)))
theorem fact45 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → ℕ)) :=
  propLogic15 _ _ fact22 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ → ℕ)))
theorem fact46 : ¬(WeaklyLocallyCompactSpace (ℕ → ℕ)) :=
  propLogic16 _ _ fact2 («conditional_rule.countable-power-weakly-locally-compact» (X := (ℕ)))
theorem fact47 : ¬(LocallyCompactSpace (ℕ → ℕ)) :=
  propLogic6 _ _ fact46 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℕ → ℕ)))
theorem fact48 : ¬(LocallyConnectedSpace (ℕ → ℕ)) :=
  propLogic17 _ _ _ fact12 («conditional_rule.countable-power-locally-connected» (X := (ℕ)))
theorem fact49 : TopologyByExample.PunctiformSpace ℕ :=
  propLogic2 _ _ fact42 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℕ)))
theorem fact50 : TopologyByExample.PunctiformSpace (ℕ → ℕ) :=
  propLogic4 _ _ fact49 (fun _ ↦ «conditional_rule.countable-power-punctiform» (X := (ℕ)))
theorem fact51 : ¬(TopologyByExample.RigidSpace (ℕ → ℕ)) :=
  propLogic5 _ _ fact4 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (ℕ → ℕ)))
theorem fact52 : ¬(TopologyByExample.ScatteredSpace (ℕ → ℕ)) :=
  propLogic10 _ _ fact11 («conditional_rule.countable-power-scattered» (X := (ℕ)))
theorem fact53 : ¬(SigmaCompactSpace (ℕ → ℕ)) :=
  propLogic16 _ _ fact2 («conditional_rule.countable-power-sigma-compact» (X := (ℕ)))
theorem fact54 : ¬(Subsingleton (ℕ → ℕ)) :=
  propLogic5 _ _ fact4 (fun _ ↦ «conditional_rule.subsingleton-implies-compact-open-homeo-group» (X := (ℕ → ℕ)))
theorem fact55 : TopologyByExample.TotallyPathDisconnectedSpace ℕ :=
  propLogic18 _ _ _ fact17 fact33 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (ℕ)))
theorem fact56 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → ℕ) :=
  propLogic3 _ _ fact55 («conditional_rule.countable-power-totally-path-disconnected» (X := (ℕ)))
theorem fact57 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℕ) :=
  propLogic19 _ _ _ _ fact28 fact10 fact25 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → ℕ)))
theorem fact58 : TopologyByExample.HasDispersionPoint TopologyByExample.CompleteErdosInfinity := inferInstance
theorem fact59 : TopologyByExample.BiconnectedSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic2 _ _ fact58 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact60 : ¬(SigmaCompactSpace TopologyByExample.CompleteErdosInfinity) := TopologyByExample.CompleteErdosInfinity.not_sigmaCompactSpace
theorem fact61 : ¬(CompactSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic6 _ _ fact60 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact62 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CompleteErdosInfinity := inferInstance
theorem fact63 : TopologicalSpace.MetrizableSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic4 _ _ fact62 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact64 : PerfectlyNormalSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic4 _ _ fact63 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact65 : CompletelyNormalSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic2 _ _ fact64 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact66 : PreconnectedSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic4 _ _ fact59 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact67 : RegularSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic4 _ _ fact63 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact68 : ¬(IndiscreteTopology TopologyByExample.CompleteErdosInfinity) :=
  propLogic5 _ _ fact61 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact69 : ¬(PreirreducibleSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic20 _ _ _ fact67 fact68 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact70 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic12 _ _ _ fact58 fact61 (fun _ _ ↦ «conditional_rule.ultraconnected-dispersion-implies-compact» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact71 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic21 _ _ _ _ fact58 fact69 fact70 (fun _ _ h3 ↦ «conditional_rule.path-dispersion-not-hyperconnected-implies-ultraconnected» (X := (TopologyByExample.CompleteErdosInfinity)) (h3 := h3))
theorem fact72 : ¬(ContractibleSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic6 _ _ fact71 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact73 : TopologyByExample.DimAtMostOneSpace TopologyByExample.CompleteErdosInfinity := TopologyByExample.PolishSpaces.completeErdosDispersion_dimAtMostOne
theorem fact74 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic4 _ _ fact73 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact75 : SecondCountableTopology TopologyByExample.CompleteErdosInfinity := inferInstance
theorem fact76 : TopologyByExample.CountableDimensionalSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic22 _ _ _ _ fact74 fact75 fact67 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact77 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic0 _ _ _ fact75 fact60 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact78 : ¬(DiscreteTopology TopologyByExample.CompleteErdosInfinity) :=
  propLogic6 _ _ fact77 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact79 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CompleteErdosInfinity) := TopologyByExample.PolishSpaces.completeErdosDispersion_not_embeddableInRealLine
theorem fact80 : TopologyByExample.HasCountableDispersionSet TopologyByExample.CompleteErdosInfinity :=
  propLogic2 _ _ fact58 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact81 : T2Space TopologyByExample.CompleteErdosInfinity :=
  propLogic4 _ _ fact63 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact82 : T1Space TopologyByExample.CompleteErdosInfinity :=
  propLogic2 _ _ fact81 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact83 : ¬(Subsingleton TopologyByExample.CompleteErdosInfinity) :=
  propLogic5 _ _ fact78 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact84 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CompleteErdosInfinity) :=
  propLogic23 _ _ _ _ fact66 fact82 fact83 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact85 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic24 _ _ _ _ fact58 fact82 fact83 (fun _ _ _ ↦ «conditional_rule.homogeneous-has-dispersion-point-t1-implies-subsingleton» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact86 : LindelofSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic2 _ _ fact75 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact87 : ¬(WeaklyLocallyCompactSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic25 _ _ _ fact86 fact60 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact88 : ¬(LocallyCompactSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic6 _ _ fact87 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact89 : ¬(LocallyConnectedSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic26 _ _ _ _ fact82 fact59 fact69 (fun _ _ _ ↦ «conditional_rule.t1-locally-connected-biconnected-implies-hyperconnected» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact90 : TopologyByExample.PunctiformSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic14 _ _ _ fact81 fact59 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-punctiform» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact91 : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic27 _ _ _ _ _ fact66 fact81 fact90 fact83 (fun _ _ _ h4 ↦ «conditional_rule.connected-t2-punctiform-not-nlc-implies-subsingleton» (X := (TopologyByExample.CompleteErdosInfinity)) (h4 := h4))
theorem fact92 : ¬(TopologyByExample.RigidSpace TopologyByExample.CompleteErdosInfinity) := TopologyByExample.PolishSpaces.completeErdosDispersion_not_rigid
theorem fact93 : TopologicalSpace.SeparableSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic4 _ _ fact75 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact94 : ¬(TotallyDisconnectedSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic25 _ _ _ fact66 fact78 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact95 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic18 _ _ _ fact59 fact81 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact96 : ¬(TotallySeparatedSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic5 _ _ fact94 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact97 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic19 _ _ _ _ fact75 fact65 fact76 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact98 : ¬(ZeroDimensionalSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic25 _ _ _ fact66 fact68 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact99 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.isCompletelyMetrizableSpace
theorem fact100 : BaireSpace TopologyByExample.DisjointCubes :=
  propLogic2 _ _ fact99 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.DisjointCubes)))
theorem fact101 : ¬(CompactSpace TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_compactSpace
theorem fact102 : TopologicalSpace.MetrizableSpace TopologyByExample.DisjointCubes :=
  propLogic4 _ _ fact99 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.DisjointCubes)))
theorem fact103 : PerfectlyNormalSpace TopologyByExample.DisjointCubes :=
  propLogic4 _ _ fact102 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.DisjointCubes)))
theorem fact104 : CompletelyNormalSpace TopologyByExample.DisjointCubes :=
  propLogic2 _ _ fact103 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.DisjointCubes)))
theorem fact105 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DisjointCubes) := TopologyByExample.PolishSpaces.disjointCubes_not_countableDenseHomogeneous
theorem fact106 : TopologyByExample.CountableDimensionalSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.countableDimensionalSpace
theorem fact107 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.DisjointCubes) := TopologyByExample.PolishSpaces.disjointCubes_not_finiteDimensional
theorem fact108 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.DisjointCubes) :=
  propLogic6 _ _ fact107 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.DisjointCubes)))
theorem fact109 : ¬(DiscreteTopology TopologyByExample.DisjointCubes) :=
  propLogic5 _ _ fact105 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (TopologyByExample.DisjointCubes)))
theorem fact110 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_embeddableInRealLine
theorem fact111 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_hasCountableDispersionSet
theorem fact112 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_hasIsolatedPoint
theorem fact113 : SecondCountableTopology TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.secondCountableTopology
theorem fact114 : LindelofSpace TopologyByExample.DisjointCubes :=
  propLogic2 _ _ fact113 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.DisjointCubes)))
theorem fact115 : LocallyCompactSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.locallyCompactSpace
theorem fact116 : LocallyConnectedSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.locallyConnectedSpace
theorem fact117 : LocallyPathConnectedSpace TopologyByExample.DisjointCubes :=
  propLogic18 _ _ _ fact99 fact116 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.DisjointCubes)))
theorem fact118 : T2Space TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.t2Space
theorem fact119 : WeaklyLocallyCompactSpace TopologyByExample.DisjointCubes :=
  propLogic4 _ _ fact115 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.DisjointCubes)))
theorem fact120 : SigmaCompactSpace TopologyByExample.DisjointCubes :=
  propLogic28 _ _ _ fact114 fact119 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.DisjointCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition121 : Nonempty TopologyByExample.DisjointCubes := by
  have h202 : Nonempty TopologyByExample.DisjointCubes := inferInstance
  exact h202
theorem fact122 : ¬(Subsingleton TopologyByExample.DisjointCubes) :=
  have _h203 : Nonempty TopologyByExample.DisjointCubes := condition121
  propLogic5 _ _ fact112 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.DisjointCubes)))
theorem fact123 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.DisjointCubes) :=
  propLogic29 _ _ _ _ _ fact118 fact100 fact120 fact122 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (TopologyByExample.DisjointCubes)))
theorem fact124 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_punctiformSpace
theorem fact125 : ¬(TopologyByExample.RigidSpace TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_rigidSpace
theorem fact126 : T1Space TopologyByExample.DisjointCubes :=
  propLogic2 _ _ fact118 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DisjointCubes)))
theorem fact127 : ¬(TotallyDisconnectedSpace TopologyByExample.DisjointCubes) :=
  propLogic5 _ _ fact111 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.DisjointCubes)))
theorem fact128 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.DisjointCubes) :=
  propLogic30 _ _ _ fact126 fact127 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.DisjointCubes)))
theorem fact129 : TopologicalSpace.SeparableSpace TopologyByExample.DisjointCubes :=
  propLogic4 _ _ fact113 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.DisjointCubes)))
theorem fact130 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DisjointCubes) :=
  propLogic12 _ _ _ fact117 fact109 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.DisjointCubes)))
theorem fact131 : ¬(TotallySeparatedSpace TopologyByExample.DisjointCubes) :=
  propLogic5 _ _ fact127 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DisjointCubes)))
theorem fact132 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.DisjointCubes :=
  propLogic19 _ _ _ _ fact113 fact104 fact106 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.DisjointCubes)))
theorem fact133 : ¬(ZeroDimensionalSpace TopologyByExample.DisjointCubes) :=
  propLogic31 _ _ _ fact114 fact108 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.DisjointCubes)))
theorem fact134 : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
theorem fact135 : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
theorem fact136 : CompactSpace Unit :=
  propLogic32 _ _ _ fact134 fact135 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (Unit)))
theorem fact137 : Subsingleton Unit := inferInstance
theorem fact138 : DiscreteTopology Unit :=
  propLogic2 _ _ fact137 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Unit)))
theorem fact139 : TopologicalSpace.IsCompletelyMetrizableSpace Unit :=
  propLogic2 _ _ fact138 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Unit)))
theorem fact140 : IndiscreteTopology Unit :=
  propLogic2 _ _ fact137 (fun _ ↦ «conditional_rule.subsingleton-implies-indiscrete» (X := (Unit)))
theorem fact141 : PerfectlyNormalSpace Unit :=
  propLogic4 _ _ fact140 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (Unit)))
theorem fact142 : CompletelyNormalSpace Unit :=
  propLogic2 _ _ fact141 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Unit)))
theorem fact143 : TopologyByExample.CountableDenseHomogeneousSpace Unit :=
  propLogic2 _ _ fact138 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Unit)))
theorem fact144 : TopologyByExample.CountableDimensionalSpace Unit :=
  propLogic2 _ _ fact135 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (Unit)))
theorem fact145 : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
theorem fact146 : TopologyByExample.DimAtMostOneSpace Unit :=
  propLogic2 _ _ fact135 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (Unit)))
theorem fact147 : TopologyByExample.FiniteDimensionalSpace Unit :=
  propLogic4 _ _ fact146 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Unit)))
theorem fact148 : TopologyByExample.HasCountableDispersionSet Unit :=
  propLogic4 _ _ fact135 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition149 : Nonempty Unit := by
  have h245 : Nonempty Unit := inferInstance
  exact h245
theorem fact150 : TopologyByExample.HasIsolatedPoint Unit :=
  have _h246 : Nonempty Unit := condition149
  propLogic2 _ _ fact137 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (Unit)))
theorem fact151 : LocallyCompactSpace Unit :=
  propLogic33 _ _ _ fact145 fact136 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (Unit)))
theorem fact152 : LocallyConnectedSpace Unit :=
  propLogic4 _ _ fact145 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Unit)))
theorem fact153 : ¬(TopologyByExample.NowhereLocallyCompactSpace Unit) :=
  propLogic34 _ _ fact150 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (Unit)))
theorem fact154 : TopologyByExample.RigidSpace Unit := TopologyByExample.PolishSpaces.rigid_of_subsingleton
theorem fact155 : TopologyByExample.PunctiformSpace Unit :=
  propLogic35 _ _ _ fact135 fact154 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (Unit)) (h2 := h2))
theorem fact156 : SecondCountableTopology Unit :=
  propLogic4 _ _ fact135 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Unit)))
theorem fact157 : TopologicalSpace.SeparableSpace Unit :=
  propLogic4 _ _ fact156 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Unit)))
theorem fact158 : SigmaCompactSpace Unit :=
  propLogic4 _ _ fact136 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Unit)))
theorem fact159 : T2Space Unit :=
  propLogic4 _ _ fact145 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (Unit)))
theorem fact160 : T1Space Unit :=
  propLogic2 _ _ fact159 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Unit)))
theorem fact161 : TotallyDisconnectedSpace Unit :=
  propLogic18 _ _ _ fact136 fact155 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (Unit)))
theorem fact162 : TopologyByExample.WeaklyInfiniteDimensionalSpace Unit :=
  propLogic19 _ _ _ _ fact156 fact142 fact144 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (Unit)))
theorem fact163 : CompactSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact164 : CountablyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ fact163 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact165 : TopologicalSpace.MetrizableSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact166 : RegularSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ fact165 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact167 : BaireSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic9 _ _ _ fact164 fact166 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact168 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PseudoArcConstruction.not_biconnected
theorem fact169 : WeaklyLocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ fact163 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact170 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic9 _ _ _ fact165 fact169 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact171 : PerfectlyNormalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ fact165 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact172 : CompletelyNormalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2 _ _ fact171 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact173 : PreconnectedSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact174 : SecondCountableTopology TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact175 : TopologicalSpace.SeparableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ fact174 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact176 : LocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic9 _ _ _ fact166 fact169 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact177 : ¬(LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PseudoArcConstruction.not_locallyConnectedSpace
theorem fact178 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic36 _ _ _ _ _ _ fact170 fact175 fact173 fact176 fact177 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact179 : TopologyByExample.DimAtMostOneSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PolishSpaces.pseudoArc_dimAtMostOne
theorem fact180 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ fact179 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact181 : TopologyByExample.CountableDimensionalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic22 _ _ _ _ fact180 fact174 fact166 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact182 : ¬(DiscreteTopology TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic6 _ _ fact177 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact183 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PolishSpaces.pseudoArc_not_embeddableInRealLine
theorem fact184 : TopologyByExample.FixedPointProperty TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PolishSpaces.pseudoArc_fixedPointProperty
theorem fact185 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PolishSpaces.pseudoArc_not_hasCountableDispersionSet
theorem fact186 : TopologyByExample.HomogeneousSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PolishSpaces.pseudoArc_homogeneous
theorem fact187 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic37 _ _ _ fact186 fact182 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact188 : ¬(∃ o : LinearOrder TopologyByExample.PseudoArcConstruction.Space, @OrderTopology TopologyByExample.PseudoArcConstruction.Space _ o.toPreorder) := by
  have h299 : (∃ o : LinearOrder TopologyByExample.PseudoArcConstruction.Space, @OrderTopology TopologyByExample.PseudoArcConstruction.Space _ o.toPreorder) → (PreconnectedSpace TopologyByExample.PseudoArcConstruction.Space) → (LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.PseudoArcConstruction.Space
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.PseudoArcConstruction.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space)
  have h298 : ¬(∃ o : LinearOrder TopologyByExample.PseudoArcConstruction.Space, @OrderTopology TopologyByExample.PseudoArcConstruction.Space _ o.toPreorder) := propLogic38 (PreconnectedSpace TopologyByExample.PseudoArcConstruction.Space) (∃ o : LinearOrder TopologyByExample.PseudoArcConstruction.Space, @OrderTopology TopologyByExample.PseudoArcConstruction.Space _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) fact173 fact177 h299
  exact h298
theorem fact189 : T2Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ fact165 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact190 : SigmaCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ fact163 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact191 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic39 _ _ _ _ _ fact189 fact167 fact190 fact184 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-fixed-point-property» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact192 : ¬(TotallyDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic5 _ _ fact185 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact193 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic40 _ _ _ fact163 fact192 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact194 : ¬(Subsingleton TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic5 _ _ fact168 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact195 : ¬(TopologyByExample.RigidSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic40 _ _ _ fact186 fact194 (fun _ _ ↦ «conditional_rule.homogeneous-rigid-implies-subsingleton» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact196 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PseudoArcConstruction.totallyPathDisconnectedSpace
theorem fact197 : T1Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2 _ _ fact196 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact198 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic30 _ _ _ fact197 fact192 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact199 : ¬(TotallySeparatedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic5 _ _ fact192 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact200 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic19 _ _ _ _ fact174 fact172 fact181 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact201 : ¬(ZeroDimensionalSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic41 _ _ _ _ fact174 fact197 fact183 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact202 : CompactSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.compactSpace
theorem fact203 : TopologicalSpace.MetrizableSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.metrizableSpace
theorem fact204 : WeaklyLocallyCompactSpace TopologyByExample.RealProjectivePlane :=
  propLogic4 _ _ fact202 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact205 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RealProjectivePlane :=
  propLogic9 _ _ _ fact203 fact204 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact206 : PerfectlyNormalSpace TopologyByExample.RealProjectivePlane :=
  propLogic4 _ _ fact203 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact207 : CompletelyNormalSpace TopologyByExample.RealProjectivePlane :=
  propLogic2 _ _ fact206 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact208 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.pathPreconnectedSpace
theorem fact209 : PreconnectedSpace TopologyByExample.RealProjectivePlane :=
  propLogic2 _ _ fact208 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact210 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.RealProjectivePlane := TopologyByExample.PolishSpaces.realProjectivePlane_finiteDimensional
theorem fact211 : TopologyByExample.CWComplexSpace TopologyByExample.RealProjectivePlane := TopologyByExample.CWManifolds.realProjectivePlane_cwComplexSpace
theorem fact212 : TopologicalSpace.SeparableSpace TopologyByExample.RealProjectivePlane :=
  propLogic33 _ _ _ fact211 fact202 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact213 : SecondCountableTopology TopologyByExample.RealProjectivePlane :=
  propLogic28 _ _ _ fact203 fact212 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact214 : RegularSpace TopologyByExample.RealProjectivePlane :=
  propLogic4 _ _ fact203 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact215 : TopologyByExample.CountableDimensionalSpace TopologyByExample.RealProjectivePlane :=
  propLogic22 _ _ _ _ fact210 fact213 fact214 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact216 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RealProjectivePlane) := TopologyByExample.PolishSpaces.realProjectivePlane_not_dimAtMostOne
theorem fact217 : ¬(∃ o : LinearOrder TopologyByExample.RealProjectivePlane, @OrderTopology TopologyByExample.RealProjectivePlane _ o.toPreorder) := TopologyByExample.CompactHausdorff.realProjectivePlane_not_linearlyOrderable
theorem fact218 : ¬(DiscreteTopology TopologyByExample.RealProjectivePlane) :=
  propLogic6 _ _ fact217 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact219 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RealProjectivePlane) := TopologyByExample.PolishSpaces.realProjectivePlane_not_hasCountableDispersionSet
theorem fact220 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RealProjectivePlane) :=
  propLogic6 _ _ fact219 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact221 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.locallyArcConnectedSpace
theorem fact222 : LocallyPathConnectedSpace TopologyByExample.RealProjectivePlane :=
  propLogic4 _ _ fact221 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact223 : ¬(TotallyDisconnectedSpace TopologyByExample.RealProjectivePlane) :=
  propLogic5 _ _ fact219 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact224 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RealProjectivePlane) :=
  propLogic40 _ _ _ fact202 fact223 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact225 : T2Space TopologyByExample.RealProjectivePlane :=
  propLogic4 _ _ fact203 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact226 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RealProjectivePlane) :=
  propLogic12 _ _ _ fact222 fact218 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact227 : ¬(TotallySeparatedSpace TopologyByExample.RealProjectivePlane) :=
  propLogic5 _ _ fact223 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact228 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RealProjectivePlane :=
  propLogic19 _ _ _ _ fact213 fact207 fact215 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact229 : ¬(ZeroDimensionalSpace TopologyByExample.RealProjectivePlane) :=
  propLogic42 _ _ _ _ _ fact202 fact225 fact203 fact217 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact230 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RSWSpace := TopologyByExample.rswSpace_completelyMetrizable
theorem fact231 : TopologicalSpace.MetrizableSpace TopologyByExample.RSWSpace :=
  propLogic4 _ _ fact230 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RSWSpace)))
theorem fact232 : PerfectlyNormalSpace TopologyByExample.RSWSpace :=
  propLogic4 _ _ fact231 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RSWSpace)))
theorem fact233 : CompletelyNormalSpace TopologyByExample.RSWSpace :=
  propLogic2 _ _ fact232 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RSWSpace)))
theorem fact234 : TopologicalSpace.SeparableSpace TopologyByExample.RSWSpace := TopologyByExample.rswSpace_separable
theorem fact235 : SecondCountableTopology TopologyByExample.RSWSpace :=
  propLogic28 _ _ _ fact231 fact234 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RSWSpace)))
theorem fact236 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RSWSpace) := TopologyByExample.rswSpace_not_weaklyInfiniteDimensional
theorem fact237 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RSWSpace) :=
  propLogic43 _ _ _ _ fact235 fact233 fact236 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RSWSpace)))
theorem fact238 : RegularSpace TopologyByExample.RSWSpace :=
  propLogic4 _ _ fact231 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RSWSpace)))
theorem fact239 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RSWSpace) :=
  propLogic44 _ _ _ _ fact235 fact238 fact237 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.RSWSpace)))
theorem fact240 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RSWSpace) :=
  propLogic6 _ _ fact239 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.RSWSpace)))
theorem fact241 : TotallySeparatedSpace TopologyByExample.RSWSpace := TopologyByExample.rswSpace_totallySeparated
theorem fact242 : TotallyDisconnectedSpace TopologyByExample.RSWSpace :=
  propLogic2 _ _ fact241 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RSWSpace)))
theorem fact243 : TopologyByExample.PunctiformSpace TopologyByExample.RSWSpace :=
  propLogic2 _ _ fact242 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (TopologyByExample.RSWSpace)))
theorem fact244 : T2Space TopologyByExample.RSWSpace :=
  propLogic2 _ _ fact241 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.RSWSpace)))
theorem fact245 : T1Space TopologyByExample.RSWSpace :=
  propLogic2 _ _ fact244 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RSWSpace)))
theorem fact246 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RSWSpace :=
  propLogic4 _ _ fact242 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.RSWSpace)))
theorem fact247 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact248 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic2 _ _ fact247 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem fact249 : TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic45 _ _ _ fact99 fact248 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact250 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact251 : SecondCountableTopology Bool :=
  propLogic4 _ _ fact250 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact252 : TopologicalSpace.SeparableSpace Bool :=
  propLogic4 _ _ fact251 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact253 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) :=
  propLogic46 _ _ _ _ _ _ _ _ _ _ fact129 fact252 fact112 fact247 fact105 («conditional_rule.sum-crowded-discrete-symmetry» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact254 : TopologyByExample.CountableDimensionalSpace Bool :=
  propLogic2 _ _ fact250 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (Bool)))
theorem fact255 : TopologyByExample.CountableDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic45 _ _ _ fact106 fact254 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact256 : ¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) :=
  propLogic47 _ _ _ fact108 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact257 : ¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) :=
  propLogic47 _ _ _ fact107 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact258 : TopologyByExample.ScatteredSpace Bool :=
  propLogic4 _ _ fact247 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact259 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact260 : TopologyByExample.HasIsolatedPoint Bool :=
  propLogic48 _ _ _ fact258 fact259 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (Bool)) (h2 := h2))
theorem fact261 : TopologyByExample.HasIsolatedPoint ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic49 _ _ _ fact260 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact262 : Finite Bool :=
  have h417 : Finite Bool := inferInstance
  let : Finite Bool := h417
  (by
    let X := Bool
    let h_finite := h417
    exact (inferInstance))
theorem fact263 : AlexandrovDiscrete Bool :=
  propLogic2 _ _ fact262 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Bool)))
theorem fact264 : LocallyCompactSpace Bool :=
  propLogic4 _ _ fact263 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Bool)))
theorem fact265 : LocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic45 _ _ _ fact115 fact264 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact266 : LocallyConnectedSpace Bool :=
  propLogic4 _ _ fact247 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (Bool)))
theorem fact267 : LocallyConnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic45 _ _ _ fact116 fact266 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact268 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) :=
  propLogic47 _ _ _ fact123 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact269 : SecondCountableTopology ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic45 _ _ _ fact113 fact251 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact270 : TopologicalSpace.SeparableSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic45 _ _ _ fact129 fact252 («conditional_rule.sum-separable» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact271 : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h435 : (DiscreteTopology Bool) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) := by
      clear * -
      let X : Type _ := Bool
      intro h1
      let : DiscreteTopology Bool := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder)
    have h434 : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder := propLogic4 (DiscreteTopology Bool) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) fact247 h435
    exact h434
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact272 : CompletelyNormalSpace Bool := by
  first
  | infer_instance
  |
    have h436 : (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) → (CompletelyNormalSpace Bool) := by
      clear * -
      let X : Type _ := Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace Bool)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace Bool)
    have h433 : CompletelyNormalSpace Bool := propLogic2 (CompletelyNormalSpace Bool) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) fact271 h436
    exact h433
theorem fact273 : TopologyByExample.WeaklyInfiniteDimensionalSpace Bool :=
  propLogic19 _ _ _ _ fact251 fact272 fact254 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (Bool)))
theorem fact274 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic45 _ _ _ fact132 fact273 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact275 : ¬(CompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic50 _ _ _ fact3 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact276 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact277 : TopologicalSpace.IsCompletelyMetrizableSpace (ℝ × ℝ) :=
  propLogic51 _ _ fact276 fact276 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact278 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic45 _ _ _ fact277 fact6 («conditional_rule.sum-completely-metrizable» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact279 : TopologyByExample.CountableDenseHomogeneousSpace (ℝ × ℝ) := TopologyByExample.PolishSpaces.plane_countableDenseHomogeneous
theorem fact280 : TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic32 _ _ _ fact279 fact24 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact281 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact282 : TopologyByExample.CountableDimensionalSpace ℝ :=
  propLogic2 _ _ fact281 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℝ)))
theorem fact283 : TopologyByExample.CountableDimensionalSpace (ℝ × ℝ) :=
  propLogic51 _ _ fact282 fact282 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℝ)) (Y := (ℝ)))
theorem fact284 : TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic45 _ _ _ fact283 fact25 («conditional_rule.sum-countable-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact285 : ¬(TopologyByExample.DimAtMostOneSpace (ℝ × ℝ)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_plane
theorem fact286 : ¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic47 _ _ _ fact285 («conditional_rule.sum-dim-at-most-one» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact287 : ¬(DiscreteTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic50 _ _ _ fact31 («conditional_rule.sum-discrete» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact288 : ¬(TopologyByExample.EmbeddableInRealLine (ℝ × ℝ)) := TopologyByExample.PolishSpaces.plane_not_embeddableInRealLine
theorem fact289 : ¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic47 _ _ _ fact288 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact290 : TopologyByExample.FiniteDimensionalSpace (ℝ × ℝ) := TopologyByExample.PolishSpaces.plane_finiteDimensional
theorem fact291 : TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic45 _ _ _ fact290 fact36 («conditional_rule.sum-finite-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact292 : ¬(TopologyByExample.HasCountableDispersionSet (ℝ × ℝ)) := TopologyByExample.PolishSpaces.plane_not_hasCountableDispersionSet
theorem fact293 : ¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic47 _ _ _ fact292 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact294 : ¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic50 _ _ _ fact47 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact295 : ¬(LocallyConnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic50 _ _ _ fact48 («conditional_rule.sum-locally-connected» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact296 : ¬(TopologyByExample.PunctiformSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_punctiform
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition297 : Nonempty ℝ := by
  have h469 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h469
theorem fact298 : ¬(TopologyByExample.PunctiformSpace (ℝ × ℝ)) :=
  have _h470 : Nonempty ℝ := condition297
  have _h471 : Nonempty ℝ := condition297
  propLogic52 _ _ fact296 («conditional_rule.product-punctiform-reflects» (X := (ℝ)) (Y := (ℝ)))
theorem fact299 : ¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic47 _ _ _ fact298 («conditional_rule.sum-punctiform» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact300 : ¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic50 _ _ _ fact52 («conditional_rule.sum-scattered» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact301 : SecondCountableTopology ℝ :=
  propLogic4 _ _ fact281 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact302 : SecondCountableTopology (ℝ × ℝ) :=
  propLogic51 _ _ fact301 fact301 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact303 : SecondCountableTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic45 _ _ _ fact302 fact28 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact304 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic4 _ _ fact301 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (ℝ)))
theorem fact305 : TopologicalSpace.SeparableSpace (ℝ × ℝ) :=
  propLogic51 _ _ fact304 fact304 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℝ)) (Y := (ℝ)))
theorem fact306 : TopologicalSpace.SeparableSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic45 _ _ _ fact305 fact19 («conditional_rule.sum-separable» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact307 : ¬(SigmaCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic50 _ _ _ fact53 («conditional_rule.sum-sigma-compact» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact308 : ¬(TotallyDisconnectedSpace ℝ) :=
  propLogic5 _ _ fact296 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℝ)))
theorem fact309 : ¬(TotallyDisconnectedSpace (ℝ × ℝ)) :=
  have _h494 : Nonempty ℝ := condition297
  have _h495 : Nonempty ℝ := condition297
  propLogic53 _ _ fact308 («conditional_rule.product-totally-disconnected» (X := (ℝ)) (Y := (ℝ)))
theorem fact310 : ¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic47 _ _ _ fact309 («conditional_rule.sum-totally-disconnected» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact311 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact312 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
theorem fact313 : ¬(Subsingleton ℝ) :=
  have _h502 : Nonempty ℝ := condition297
  propLogic5 _ _ fact312 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact314 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ) :=
  propLogic54 _ _ _ fact311 fact313 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (ℝ)))
theorem fact315 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × ℝ)) :=
  have _h505 : Nonempty ℝ := condition297
  have _h506 : Nonempty ℝ := condition297
  propLogic53 _ _ fact314 («conditional_rule.product-totally-path-disconnected» (X := (ℝ)) (Y := (ℝ)))
theorem fact316 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic47 _ _ _ fact315 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact317 : ¬(TotallySeparatedSpace ℝ) :=
  propLogic5 _ _ fact308 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℝ)))
theorem fact318 : ¬(TotallySeparatedSpace (ℝ × ℝ)) :=
  have _h513 : Nonempty ℝ := condition297
  have _h514 : Nonempty ℝ := condition297
  propLogic53 _ _ fact317 («conditional_rule.product-totally-separated» (X := (ℝ)) (Y := (ℝ)))
theorem fact319 : ¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic47 _ _ _ fact318 («conditional_rule.sum-totally-separated» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact320 : TopologicalSpace.MetrizableSpace ℝ :=
  propLogic4 _ _ fact276 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (ℝ)))
theorem fact321 : TopologicalSpace.MetrizableSpace (ℝ × ℝ) :=
  propLogic51 _ _ fact320 fact320 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact322 : PerfectlyNormalSpace (ℝ × ℝ) :=
  propLogic4 _ _ fact321 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℝ × ℝ)))
theorem fact323 : CompletelyNormalSpace (ℝ × ℝ) :=
  propLogic2 _ _ fact322 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℝ × ℝ)))
theorem fact324 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ × ℝ) :=
  propLogic19 _ _ _ _ fact302 fact323 fact283 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℝ × ℝ)))
theorem fact325 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic45 _ _ _ fact324 fact57 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact326 : PreconnectedSpace ℝ :=
  propLogic2 _ _ fact311 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact327 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact328 : ¬(IndiscreteTopology ℝ) :=
  propLogic5 _ _ fact327 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact329 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic25 _ _ _ fact326 fact328 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact330 : ¬(ZeroDimensionalSpace (ℝ × ℝ)) :=
  have _h537 : Nonempty ℝ := condition297
  have _h538 : Nonempty ℝ := condition297
  propLogic53 _ _ fact329 («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (ℝ)))
theorem fact331 : ¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic47 _ _ _ fact330 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact332 : ¬(TopologyByExample.AbelianHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_abelian
theorem fact333 : TopologyByExample.ArcConnectedSpace unitInterval := TopologyByExample.arcConnectedSpace_unitInterval
theorem fact334 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
theorem fact335 : CountablyCompactSpace unitInterval :=
  propLogic4 _ _ fact334 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (unitInterval)))
theorem fact336 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
theorem fact337 : RegularSpace unitInterval :=
  propLogic4 _ _ fact336 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (unitInterval)))
theorem fact338 : BaireSpace unitInterval :=
  propLogic9 _ _ _ fact335 fact337 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (unitInterval)))
theorem fact339 : WeaklyLocallyCompactSpace unitInterval :=
  propLogic4 _ _ fact334 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (unitInterval)))
theorem fact340 : TopologicalSpace.IsCompletelyMetrizableSpace unitInterval :=
  propLogic9 _ _ _ fact336 fact339 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (unitInterval)))
theorem fact341 : ∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder := TopologyByExample.CompactHausdorff.unitInterval_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact342 : CompletelyNormalSpace unitInterval := by
  first
  | infer_instance
  |
    have h552 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (CompletelyNormalSpace unitInterval) := by
      clear * -
      let X : Type _ := unitInterval
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace unitInterval)
    have h551 : CompletelyNormalSpace unitInterval := propLogic2 (CompletelyNormalSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) fact341 h552
    exact h551
theorem fact343 : TopologyByExample.FixedPointProperty unitInterval := TopologyByExample.PolishSpaces.unitInterval_fixedPointProperty
theorem fact344 : PreconnectedSpace unitInterval :=
  propLogic2 _ _ fact343 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (unitInterval)))
theorem fact345 : ContractibleSpace unitInterval := TopologyByExample.PolishSpaces.unitInterval_contractible
theorem fact346 : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous
theorem fact347 : TopologyByExample.EmbeddableInRealLine unitInterval := TopologyByExample.PolishSpaces.unitInterval_embeddableInRealLine
theorem fact348 : TopologyByExample.CountableDimensionalSpace unitInterval :=
  propLogic2 _ _ fact347 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (unitInterval)))
theorem fact349 : TopologyByExample.CWComplexSpace unitInterval := TopologyByExample.CWManifolds.unitInterval_cwComplexSpace
theorem fact350 : TopologyByExample.DimAtMostOneSpace unitInterval := TopologyByExample.PolishSpaces.unitInterval_dimAtMostOne
theorem fact351 : ¬(DiscreteTopology unitInterval) :=
  propLogic5 _ _ fact346 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (unitInterval)))
theorem fact352 : TopologyByExample.FiniteDimensionalSpace unitInterval :=
  propLogic4 _ _ fact350 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (unitInterval)))
theorem fact353 : TopologyByExample.HasCountableDispersionSet unitInterval :=
  propLogic4 _ _ fact347 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (unitInterval)))
theorem fact354 : T2Space unitInterval :=
  propLogic4 _ _ fact336 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
theorem fact355 : T1Space unitInterval :=
  propLogic2 _ _ fact354 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (unitInterval)))
theorem fact356 : ¬(Subsingleton unitInterval) :=
  propLogic5 _ _ fact332 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (unitInterval)))
theorem fact357 : ¬(TopologyByExample.HasIsolatedPoint unitInterval) :=
  propLogic23 _ _ _ _ fact344 fact355 fact356 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (unitInterval)))
theorem fact358 : ¬(TopologyByExample.HomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_homogeneous
theorem fact359 : TopologyByExample.KCSpace unitInterval :=
  propLogic2 _ _ fact354 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (unitInterval)))
theorem fact360 : TopologyByExample.LocallyArcConnectedSpace unitInterval := TopologyByExample.locallyArcConnectedSpace_unitInterval
theorem fact361 : LocallyCompactSpace unitInterval :=
  propLogic33 _ _ _ fact349 fact334 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (unitInterval)))
theorem fact362 : LocallyConnectedSpace unitInterval :=
  propLogic4 _ _ fact349 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (unitInterval)))
theorem fact363 : LocallyPathConnectedSpace unitInterval :=
  propLogic4 _ _ fact360 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (unitInterval)))
theorem fact364 : SigmaCompactSpace unitInterval :=
  propLogic4 _ _ fact334 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (unitInterval)))
theorem fact365 : ¬(TopologyByExample.NowhereLocallyCompactSpace unitInterval) :=
  propLogic39 _ _ _ _ _ fact354 fact338 fact364 fact345 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (unitInterval)))
theorem fact366 : ¬(TopologyByExample.OpenOrbitsSpace unitInterval) :=
  propLogic54 _ _ _ fact344 fact358 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (unitInterval)))
theorem fact367 : TopologyByExample.PathPreconnectedSpace unitInterval :=
  propLogic4 _ _ fact333 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (unitInterval)))
theorem fact368 : PerfectlyNormalSpace unitInterval :=
  propLogic4 _ _ fact336 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (unitInterval)))
theorem fact369 : ¬(TopologyByExample.PunctiformSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_punctiform
theorem fact370 : ¬(TopologyByExample.RigidSpace unitInterval) :=
  propLogic5 _ _ fact332 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (unitInterval)))
theorem fact371 : ¬(TopologyByExample.ScatteredSpace unitInterval) :=
  propLogic31 _ _ _ fact360 fact351 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (unitInterval)))
theorem fact372 : SecondCountableTopology unitInterval :=
  propLogic4 _ _ fact347 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (unitInterval)))
theorem fact373 : TopologicalSpace.SeparableSpace unitInterval :=
  propLogic55 _ _ fact346 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (unitInterval)) (h1 := h1))
theorem fact374 : T0Space unitInterval :=
  propLogic2 _ _ fact355 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (unitInterval)))
theorem fact375 : ¬(TotallyDisconnectedSpace unitInterval) :=
  propLogic5 _ _ fact369 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (unitInterval)))
theorem fact376 : ¬(TopologyByExample.TotallyPathDisconnectedSpace unitInterval) :=
  propLogic12 _ _ _ fact363 fact351 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (unitInterval)))
theorem fact377 : ¬(TotallySeparatedSpace unitInterval) :=
  propLogic5 _ _ fact375 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (unitInterval)))
theorem fact378 : TopologyByExample.WeaklyInfiniteDimensionalSpace unitInterval :=
  propLogic19 _ _ _ _ fact372 fact342 fact348 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (unitInterval)))
theorem fact379 : TopologyByExample.WellFilteredSpace unitInterval :=
  propLogic4 _ _ fact359 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (unitInterval)))
theorem fact380 : ¬(ZeroDimensionalSpace unitInterval) :=
  propLogic54 _ _ _ fact374 fact377 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (unitInterval)))
end TopologyByExample.Slices.PolishSpaces.Witnesses.Shared00
