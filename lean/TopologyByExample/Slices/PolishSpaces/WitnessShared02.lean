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
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosedHalfPlane
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CollapsedErdosInfinity
public import TopologyByExample.Spaces.CompleteErdosInfinity
public import TopologyByExample.Spaces.CompleteErdosInfinityProperties
public import TopologyByExample.Spaces.DisjointCubes
public import TopologyByExample.Spaces.DispersionDouble
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.ErdosStars
public import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.PuncturedInterval
public import TopologyByExample.Spaces.RSWPol
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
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
public import TopologyByExample.Theorems.ErdosInfinityFixed
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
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
  propLogic19 _ _ _ fact0 fact1 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact3 : ¬(CompactSpace (ℕ → ℕ)) :=
  propLogic32 _ _ fact2 («conditional_rule.countable-power-compact» (X := (ℕ)))
theorem fact4 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → ℕ)) := TopologyByExample.HomeoGroups.baire_not_compactOpenHomeoGroup
theorem fact5 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogic3 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
theorem fact6 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℕ) :=
  propLogic23 _ _ fact5 («conditional_rule.countable-power-completely-metrizable» (X := (ℕ)))
theorem fact7 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact8 : TopologicalSpace.MetrizableSpace (ℕ → ℕ) :=
  propLogic23 _ _ fact7 («conditional_rule.countable-power-metrizable» (X := (ℕ)))
theorem fact9 : PerfectlyNormalSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact8 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → ℕ)))
theorem fact10 : CompletelyNormalSpace (ℕ → ℕ) :=
  propLogic3 _ _ fact9 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → ℕ)))
theorem fact11 : ¬(Subsingleton ℕ) :=
  propLogic7 _ _ fact1 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem fact12 : ¬(PreconnectedSpace ℕ) :=
  propLogic19 _ _ _ fact0 fact11 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
theorem fact13 : ¬(PreconnectedSpace (ℕ → ℕ)) :=
  propLogic32 _ _ fact12 («conditional_rule.countable-power-connected» (X := (ℕ)))
theorem fact14 : ¬(TopologyByExample.PathPreconnectedSpace ℕ) :=
  propLogic7 _ _ fact12 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℕ)))
theorem fact15 : ¬(ContractibleSpace ℕ) :=
  propLogic6 _ _ fact14 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℕ)))
theorem fact16 : ¬(ContractibleSpace (ℕ → ℕ)) :=
  propLogic30 _ _ fact15 («conditional_rule.countable-power-contractible-reflection» (X := (ℕ)))
theorem fact17 : TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → ℕ) := TopologyByExample.HomeoGroups.baire_slh
theorem fact18 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℕ) :=
  propLogic13 _ _ _ fact6 fact17 (fun _ _ ↦ «conditional_rule.completely-metrizable-strongly-locally-homogeneous-implies-cdh» (X := (ℕ → ℕ)))
theorem fact19 : ZeroDimensionalSpace ℕ :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact20 : ZeroDimensionalSpace (ℕ → ℕ) :=
  propLogic23 _ _ fact19 («conditional_rule.countable-power-zero-dimensional» (X := (ℕ)))
theorem fact21 : TopologyByExample.CountableDimensionalSpace (ℕ → ℕ) :=
  propLogic3 _ _ fact20 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (ℕ → ℕ)))
theorem fact22 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact23 : SecondCountableTopology ℕ :=
  propLogic0 _ _ fact22 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact24 : SecondCountableTopology (ℕ → ℕ) :=
  propLogic23 _ _ fact23 («conditional_rule.countable-power-second-countable» (X := (ℕ)))
theorem fact25 : LindelofSpace (ℕ → ℕ) :=
  propLogic3 _ _ fact24 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℕ → ℕ)))
theorem fact26 : TopologyByExample.DimAtMostOneSpace (ℕ → ℕ) :=
  propLogic1 _ _ _ fact25 fact20 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (ℕ → ℕ)))
theorem fact27 : ¬(DiscreteTopology (ℕ → ℕ)) :=
  propLogic26 _ _ fact11 («conditional_rule.countable-power-discrete» (X := (ℕ)))
theorem fact28 : T2Space ℕ :=
  propLogic0 _ _ fact7 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact29 : T1Space ℕ :=
  propLogic3 _ _ fact28 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact30 : T1Space (ℕ → ℕ) :=
  propLogic23 _ _ fact29 («conditional_rule.countable-power-t1» (X := (ℕ)))
theorem fact31 : TopologyByExample.EmbeddableInRealLine (ℕ → ℕ) :=
  propLogic66 _ _ _ _ fact20 fact24 fact30 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (ℕ → ℕ)))
theorem fact32 : TopologyByExample.FiniteDimensionalSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact26 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → ℕ)))
theorem fact33 : ¬(TopologyByExample.FixedPointProperty ℕ) :=
  propLogic21 _ _ _ fact22 fact2 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (ℕ)))
theorem fact34 : ¬(TopologyByExample.FixedPointProperty (ℕ → ℕ)) :=
  propLogic71 _ _ _ _ fact33 («conditional_rule.countable-power-polish-clauses» (X := (ℕ)))
theorem fact35 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact36 : T0Space ℕ :=
  propLogic0 _ _ fact35 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact37 : TotallySeparatedSpace ℕ :=
  propLogic20 _ _ _ fact19 fact36 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem fact38 : TotallyDisconnectedSpace ℕ :=
  propLogic3 _ _ fact37 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem fact39 : TotallyDisconnectedSpace (ℕ → ℕ) :=
  propLogic23 _ _ fact38 («conditional_rule.countable-power-totally-disconnected» (X := (ℕ)))
theorem fact40 : TopologyByExample.HasCountableDispersionSet (ℕ → ℕ) :=
  propLogic3 _ _ fact39 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (ℕ → ℕ)))
theorem fact41 : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℕ) :=
  propLogic36 _ _ _ _ fact2 («conditional_rule.countable-power-polish-clauses» (X := (ℕ)))
theorem fact42 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → ℕ)) :=
  propLogic37 _ _ fact41 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact43 : ∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h81 : (ZeroDimensionalSpace (ℕ → ℕ)) → (SecondCountableTopology (ℕ → ℕ)) → (T1Space (ℕ → ℕ)) → (∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) := by
      clear * -
      let X : Type _ := ℕ → ℕ
      intro h1 h2 h3
      let : ZeroDimensionalSpace (ℕ → ℕ) := h1
      let : SecondCountableTopology (ℕ → ℕ) := h2
      let : T1Space (ℕ → ℕ) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder)
    have h80 : ∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder := propLogic66 (∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) (SecondCountableTopology (ℕ → ℕ)) (T1Space (ℕ → ℕ)) (ZeroDimensionalSpace (ℕ → ℕ)) fact20 fact24 fact30 h81
    exact h80
theorem fact44 : ¬(LocallyCompactSpace (ℕ → ℕ)) :=
  propLogic46 _ _ _ fact2 («conditional_rule.countable-power-locally-compact» (X := (ℕ)))
theorem fact45 : ¬(LocallyConnectedSpace (ℕ → ℕ)) :=
  propLogic46 _ _ _ fact12 («conditional_rule.countable-power-locally-connected» (X := (ℕ)))
theorem fact46 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → ℕ)) :=
  propLogic32 _ _ fact14 («conditional_rule.countable-power-path-connected» (X := (ℕ)))
theorem fact47 : TopologyByExample.PunctiformSpace ℕ :=
  propLogic3 _ _ fact38 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℕ)))
theorem fact48 : TopologyByExample.PunctiformSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact47 (fun _ ↦ «conditional_rule.countable-power-punctiform» (X := (ℕ)))
theorem fact49 : ¬(TopologyByExample.RigidSpace (ℕ → ℕ)) :=
  propLogic7 _ _ fact4 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (ℕ → ℕ)))
theorem fact50 : ¬(TopologyByExample.ScatteredSpace (ℕ → ℕ)) :=
  propLogic26 _ _ fact11 («conditional_rule.countable-power-scattered» (X := (ℕ)))
theorem fact51 : Countable ℕ :=
  have h99 : Countable ℕ := inferInstance
  let : Countable ℕ := h99
  (by
    let X := ℕ
    let h_countable := h99
    exact (inferInstance))
theorem fact52 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic0 _ _ fact51 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact53 : TopologicalSpace.SeparableSpace (ℕ → ℕ) :=
  propLogic23 _ _ fact52 («conditional_rule.countable-power-separable» (X := (ℕ)))
theorem fact54 : ¬(SigmaCompactSpace (ℕ → ℕ)) :=
  propLogic62 _ _ fact2 («conditional_rule.countable-power-sigma-compact» (X := (ℕ)))
theorem fact55 : ¬(Subsingleton (ℕ → ℕ)) :=
  propLogic7 _ _ fact4 (fun _ ↦ «conditional_rule.subsingleton-implies-compact-open-homeo-group» (X := (ℕ → ℕ)))
theorem fact56 : ExtremallyDisconnected ℕ :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (ℕ)))
theorem fact57 : TopologyByExample.SequentiallyDiscreteSpace ℕ :=
  propLogic13 _ _ _ fact56 fact28 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (ℕ)))
theorem fact58 : TopologyByExample.TotallyPathDisconnectedSpace ℕ :=
  propLogic0 _ _ fact57 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (ℕ)))
theorem fact59 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → ℕ) :=
  propLogic23 _ _ fact58 («conditional_rule.countable-power-totally-path-disconnected» (X := (ℕ)))
theorem fact60 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℕ) :=
  propLogic57 _ _ _ _ fact24 fact10 fact21 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → ℕ)))
theorem fact61 : TopologyByExample.AdmitsTopologicalGroupStructure Circle := TopologyByExample.PolishSpaces.circle_admitsTopologicalGroupStructure
theorem fact62 : TopologyByExample.ArcConnectedSpace Circle := TopologyByExample.arcConnectedSpace_circle
theorem fact63 : TopologyByExample.BihomogeneousSpace Circle :=
  propLogic0 _ _ fact61 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Circle)))
theorem fact64 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact65 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem fact66 : WeaklyLocallyCompactSpace Circle :=
  propLogic0 _ _ fact64 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Circle)))
theorem fact67 : TopologicalSpace.IsCompletelyMetrizableSpace Circle :=
  propLogic1 _ _ _ fact65 fact66 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (Circle)))
theorem fact68 : TopologyByExample.PathPreconnectedSpace Circle :=
  propLogic0 _ _ fact62 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Circle)))
theorem fact69 : PreconnectedSpace Circle :=
  propLogic3 _ _ fact68 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Circle)))
theorem fact70 : ¬(ContractibleSpace Circle) := TopologyByExample.PolishSpaces.circle_not_contractible
theorem fact71 : TopologyByExample.CountableDenseHomogeneousSpace Circle := TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous
theorem fact72 : TopologyByExample.DimAtMostOneSpace Circle := TopologyByExample.CWManifolds.circle_dimAtMostOne
theorem fact73 : TopologyByExample.FiniteDimensionalSpace Circle :=
  propLogic0 _ _ fact72 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Circle)))
theorem fact74 : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
theorem fact75 : TopologicalSpace.SeparableSpace Circle :=
  propLogic17 _ _ _ fact74 fact64 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (Circle)))
theorem fact76 : SecondCountableTopology Circle :=
  propLogic13 _ _ _ fact65 fact75 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (Circle)))
theorem fact77 : RegularSpace Circle :=
  propLogic0 _ _ fact65 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Circle)))
theorem fact78 : TopologyByExample.CountableDimensionalSpace Circle :=
  propLogic5 _ _ _ _ fact73 fact76 fact77 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (Circle)))
theorem fact79 : PerfectlyNormalSpace Circle :=
  propLogic0 _ _ fact65 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (Circle)))
theorem fact80 : TopologyByExample.CountablyParacompactSpace Circle :=
  propLogic3 _ _ fact79 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (Circle)))
theorem fact81 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
theorem fact82 : ¬(DiscreteTopology Circle) :=
  propLogic6 _ _ fact81 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (Circle)))
theorem fact83 : ¬(TopologyByExample.EmbeddableInRealLine Circle) := TopologyByExample.PolishSpaces.circle_not_embeddableInRealLine
theorem fact84 : TopologyByExample.EulerCharacteristicZeroSpace Circle := TopologyByExample.CWManifolds.circle_eulerCharacteristicZero
theorem fact85 : ¬(TopologyByExample.TorsionHomeomorphismGroup Circle) := TopologyByExample.HomeoGroups.circle_not_torsion
theorem fact86 : ¬(TopologyByExample.FiniteHomeomorphismGroup Circle) :=
  propLogic6 _ _ fact85 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition87 : Nonempty Circle := by
  have h146 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h146
theorem fact88 : ¬(Subsingleton Circle) :=
  have _h147 : Nonempty Circle := condition87
  propLogic7 _ _ fact70 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (Circle)))
theorem fact89 : ¬(TopologyByExample.FixedPointProperty Circle) :=
  propLogic10 _ _ _ fact61 fact88 (fun _ _ ↦ «conditional_rule.admits-topological-group-structure-fixed-point-property-implies-subsingleton» (X := (Circle)))
theorem fact90 : TopologyByExample.HasCountableDispersionSet Circle := TopologyByExample.PolishSpaces.circle_hasCountableDispersionSet
theorem fact91 : TopologyByExample.HomogeneousSpace Circle :=
  propLogic0 _ _ fact63 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Circle)))
theorem fact92 : ¬(TopologyByExample.HasIsolatedPoint Circle) :=
  propLogic27 _ _ _ fact91 fact82 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (Circle)))
theorem fact93 : TopologyByExample.LocallyArcConnectedSpace Circle := TopologyByExample.locallyArcConnectedSpace_circle
theorem fact94 : LocallyCompactSpace Circle :=
  propLogic17 _ _ _ fact74 fact64 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (Circle)))
theorem fact95 : LocallyConnectedSpace Circle :=
  propLogic0 _ _ fact74 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Circle)))
theorem fact96 : T2Space Circle :=
  propLogic0 _ _ fact65 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem fact97 : NormalSpace Circle :=
  propLogic13 _ _ _ fact64 fact96 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (Circle)))
theorem fact98 : ¬(TopologyByExample.NowhereLocallyCompactSpace Circle) := TopologyByExample.PolishSpaces.circle_not_nowhereLocallyCompact
theorem fact99 : ¬(TopologyByExample.PunctiformSpace Circle) := TopologyByExample.PolishSpaces.circle_not_punctiform
theorem fact100 : ¬(TopologyByExample.RigidSpace Circle) :=
  propLogic7 _ _ fact86 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (Circle)))
theorem fact101 : ¬(TopologyByExample.ScatteredSpace Circle) :=
  propLogic55 _ _ _ fact93 fact82 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (Circle)))
theorem fact102 : SigmaCompactSpace Circle :=
  propLogic0 _ _ fact64 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Circle)))
theorem fact103 : T1Space Circle :=
  propLogic3 _ _ fact96 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
theorem fact104 : ¬(TotallyDisconnectedSpace Circle) :=
  propLogic7 _ _ fact99 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (Circle)))
theorem fact105 : ¬(TopologyByExample.TotallyPathDisconnectedSpace Circle) :=
  have _h173 : Nonempty Circle := condition87
  propLogic109 _ _ fact84 (fun _ ↦ «conditional_rule.nonempty-totally-path-disconnected-implies-not-euler-characteristic-zero» (X := (Circle)))
theorem fact106 : ¬(TotallySeparatedSpace Circle) :=
  propLogic7 _ _ fact104 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Circle)))
theorem fact107 : TopologyByExample.WeaklyInfiniteDimensionalSpace Circle :=
  propLogic17 _ _ _ fact97 fact73 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (Circle)))
theorem fact108 : ¬(ZeroDimensionalSpace Circle) :=
  propLogic110 _ _ _ _ _ fact64 fact96 fact65 fact81 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (Circle)))
theorem fact109 : ¬(CompactSpace (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HalfOpenInterval.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition110 : Nonempty ℝ := by
  have h182 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h182
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition111 : Nonempty (Set.Ico (0 : ℝ) 1) := by
  have h184 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  exact h184
theorem fact112 : ¬(CompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h183 : Nonempty ℝ := condition110
  have _h185 : Nonempty (Set.Ico (0 : ℝ) 1) := condition111
  propLogic89 _ _ _ fact109 («conditional_rule.product-compact» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact113 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact114 : TopologicalSpace.MetrizableSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.metrizableSpace
theorem fact115 : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) ∧ WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.sigmaLocallyCompact
theorem fact116 : WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact115 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem fact117 : TopologicalSpace.IsCompletelyMetrizableSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ _ fact114 fact116 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact118 : TopologicalSpace.IsCompletelyMetrizableSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic17 _ _ _ fact113 fact117 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact119 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact120 : PreconnectedSpace ℝ :=
  propLogic3 _ _ fact119 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact121 : TopologyByExample.ArcConnectedSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.arcConnectedSpace_halfOpenInterval
theorem fact122 : TopologyByExample.PathPreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact121 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact123 : PreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact122 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact124 : PreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic17 _ _ _ fact120 fact123 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact125 : ContractibleSpace (ℝ × Set.Ico (0 : ℝ) 1) := TopologyByExample.PolishSpaces.closedHalfPlane_contractible
theorem fact126 : ¬(TopologyByExample.DimAtMostOneSpace (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_closedHalfPlane
theorem fact127 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
theorem fact128 : ¬(Subsingleton ℝ) :=
  have _h204 : Nonempty ℝ := condition110
  propLogic7 _ _ fact127 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact129 : ¬(DiscreteTopology ℝ) :=
  propLogic12 _ _ _ fact120 fact128 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact130 : ¬(DiscreteTopology (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h207 : Nonempty (Set.Ico (0 : ℝ) 1) := condition111
  propLogic30 _ _ fact129 («conditional_rule.product-discrete-first-factor» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact131 : ¬(TopologyByExample.FixedPointProperty (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_fixedPointProperty
theorem fact132 : ¬(TopologyByExample.HasCountableDispersionSet (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_hasCountableDispersionSet
theorem fact133 : T2Space (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact114 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact134 : T1Space (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact133 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact135 : ¬(TopologyByExample.FixedPointProperty (Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.halfOpenInterval_not_fixedPointProperty
theorem fact136 : ¬(Subsingleton (Set.Ico (0 : ℝ) 1)) :=
  have _h216 : Nonempty (Set.Ico (0 : ℝ) 1) := condition111
  propLogic7 _ _ fact135 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact137 : ¬(TopologyByExample.HasIsolatedPoint (Set.Ico (0 : ℝ) 1)) :=
  propLogic8 _ _ _ _ fact123 fact134 fact136 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact138 : ¬(TopologyByExample.HasIsolatedPoint (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic89 _ _ _ fact137 («conditional_rule.product-has-isolated-point» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact139 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact140 : LocallyConnectedSpace ℝ :=
  propLogic3 _ _ fact139 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact141 : TopologyByExample.CWComplexSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.CWManifolds.halfOpenInterval_cwComplexSpace
theorem fact142 : LocallyConnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact141 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact143 : LocallyConnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic17 _ _ _ fact140 fact142 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact144 : ¬(TopologyByExample.NowhereLocallyCompactSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_nowhereLocallyCompact
theorem fact145 : ¬(TopologyByExample.NowhereLocallyCompactSpace (Set.Ico (0 : ℝ) 1)) :=
  have _h228 : Nonempty (Set.Ico (0 : ℝ) 1) := condition111
  propLogic14 _ _ fact116 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact146 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic92 _ _ _ fact144 fact145 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact147 : TopologyByExample.PathPreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic17 _ _ _ fact119 fact122 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact148 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic15 _ _ _ fact122 fact136 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact149 : ¬(TopologyByExample.PunctiformSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic6 _ _ fact148 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact150 : ¬(TopologyByExample.PunctiformSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h238 : Nonempty ℝ := condition110
  have _h239 : Nonempty (Set.Ico (0 : ℝ) 1) := condition111
  propLogic111 _ _ _ fact149 («conditional_rule.product-punctiform-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact151 : ¬(TopologyByExample.AbelianHomeomorphismGroup (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HomeoGroups.halfOpenInterval_not_abelian
theorem fact152 : ¬(TopologyByExample.RigidSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic7 _ _ fact151 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact153 : ¬(TopologyByExample.RigidSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h244 : Nonempty ℝ := condition110
  have _h245 : Nonempty (Set.Ico (0 : ℝ) 1) := condition111
  propLogic111 _ _ _ fact152 («conditional_rule.product-rigid-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact154 : ¬(TopologyByExample.ScatteredSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic10 _ _ _ fact121 fact136 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact155 : ¬(TopologyByExample.ScatteredSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h250 : Nonempty ℝ := condition110
  have _h251 : Nonempty (Set.Ico (0 : ℝ) 1) := condition111
  propLogic89 _ _ _ fact154 («conditional_rule.product-scattered» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact156 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact157 : SecondCountableTopology ℝ :=
  propLogic0 _ _ fact156 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact158 : TopologyByExample.EmbeddableInRealLine (Set.Ico (0 : ℝ) 1) := TopologyByExample.PolishSpaces.halfOpenInterval_embeddableInRealLine
theorem fact159 : SecondCountableTopology (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact158 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact160 : SecondCountableTopology (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic17 _ _ _ fact157 fact159 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact161 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic0 _ _ fact157 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (ℝ)))
theorem fact162 : TopologicalSpace.SeparableSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact159 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact163 : TopologicalSpace.SeparableSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic17 _ _ _ fact161 fact162 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact164 : ¬(TotallyDisconnectedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic6 _ _ fact148 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact165 : ¬(TotallyDisconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h268 : Nonempty ℝ := condition110
  have _h269 : Nonempty (Set.Ico (0 : ℝ) 1) := condition111
  propLogic89 _ _ _ fact164 («conditional_rule.product-totally-disconnected» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact166 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h272 : Nonempty ℝ := condition110
  have _h273 : Nonempty (Set.Ico (0 : ℝ) 1) := condition111
  propLogic89 _ _ _ fact148 («conditional_rule.product-totally-path-disconnected» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact167 : ¬(TotallySeparatedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic7 _ _ fact164 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact168 : ¬(TotallySeparatedSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h278 : Nonempty ℝ := condition110
  have _h279 : Nonempty (Set.Ico (0 : ℝ) 1) := condition111
  propLogic89 _ _ _ fact167 («conditional_rule.product-totally-separated» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact169 : ¬(IndiscreteTopology (Set.Ico (0 : ℝ) 1)) :=
  propLogic7 _ _ fact109 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact170 : ¬(ZeroDimensionalSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic9 _ _ _ fact123 fact169 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact171 : ¬(ZeroDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h286 : Nonempty ℝ := condition110
  have _h287 : Nonempty (Set.Ico (0 : ℝ) 1) := condition111
  propLogic89 _ _ _ fact170 («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact172 : TopologyByExample.HasDispersionPoint TopologyByExample.CompleteErdosInfinity := inferInstance
theorem fact173 : TopologyByExample.BiconnectedSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic3 _ _ fact172 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact174 : ¬(SigmaCompactSpace TopologyByExample.CompleteErdosInfinity) := TopologyByExample.CompleteErdosInfinity.not_sigmaCompactSpace
theorem fact175 : ¬(CompactSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic6 _ _ fact174 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact176 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CompleteErdosInfinity := inferInstance
theorem fact177 : TopologyByExample.FixedPointProperty TopologyByExample.CompleteErdosInfinity := TopologyByExample.CompleteErdosInfinity.fixedPointProperty
theorem fact178 : PreconnectedSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic3 _ _ fact177 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact179 : SecondCountableTopology TopologyByExample.CompleteErdosInfinity := inferInstance
theorem fact180 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic19 _ _ _ fact179 fact174 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact181 : ¬(DiscreteTopology TopologyByExample.CompleteErdosInfinity) :=
  propLogic6 _ _ fact180 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact182 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CompleteErdosInfinity) := TopologyByExample.PolishSpaces.completeErdosDispersion_not_embeddableInRealLine
theorem fact183 : TopologicalSpace.MetrizableSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic0 _ _ fact176 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact184 : T2Space TopologyByExample.CompleteErdosInfinity :=
  propLogic0 _ _ fact183 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact185 : T1Space TopologyByExample.CompleteErdosInfinity :=
  propLogic3 _ _ fact184 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact186 : ¬(Subsingleton TopologyByExample.CompleteErdosInfinity) :=
  propLogic7 _ _ fact181 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact187 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CompleteErdosInfinity) :=
  propLogic8 _ _ _ _ fact178 fact185 fact186 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact188 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic95 _ _ _ _ fact172 fact185 fact186 (fun _ _ _ ↦ «conditional_rule.homogeneous-has-dispersion-point-t1-implies-subsingleton» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact189 : ParacompactSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic0 _ _ fact183 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact190 : ¬(PreirreducibleSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic27 _ _ _ fact189 fact175 (fun _ _ ↦ «conditional_rule.paracompact-hyperconnected-implies-compact» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact191 : ¬(IndiscreteTopology TopologyByExample.CompleteErdosInfinity) :=
  propLogic7 _ _ fact175 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact192 : ¬(LocallyCompactSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic106 _ _ _ _ fact178 fact183 fact174 (fun _ _ _ ↦ «conditional_rule.connected-locally-compact-metrizable-implies-sigma-compact» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact193 : ¬(LocallyConnectedSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic100 _ _ _ _ fact185 fact173 fact190 (fun _ _ _ ↦ «conditional_rule.t1-locally-connected-biconnected-implies-hyperconnected» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact194 : TopologyByExample.PunctiformSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic20 _ _ _ fact184 fact173 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-punctiform» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact195 : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic101 _ _ _ _ _ fact178 fact184 fact194 fact186 (fun _ _ _ h4 ↦ «conditional_rule.connected-t2-punctiform-not-nlc-implies-subsingleton» (X := (TopologyByExample.CompleteErdosInfinity)) (h4 := h4))
theorem fact196 : ¬(TopologyByExample.RigidSpace TopologyByExample.CompleteErdosInfinity) := TopologyByExample.PolishSpaces.completeErdosDispersion_not_rigid
theorem fact197 : TopologicalSpace.SeparableSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic0 _ _ fact179 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact198 : ¬(TotallyDisconnectedSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic9 _ _ _ fact178 fact181 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact199 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic49 _ _ _ fact173 fact184 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact200 : ¬(TotallySeparatedSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic7 _ _ fact198 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact201 : ¬(ZeroDimensionalSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic9 _ _ _ fact178 fact191 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact202 : TopologyByExample.HasDispersionPoint TopologyByExample.CountableErdosStar.Space := TopologyByExample.CountableErdosStar.hasDispersionPoint
theorem fact203 : TopologyByExample.BiconnectedSpace TopologyByExample.CountableErdosStar.Space :=
  propLogic3 _ _ fact202 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact204 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CountableErdosStar.Space := TopologyByExample.CountableErdosStar.isCompletelyMetrizableSpace
theorem fact205 : TopologicalSpace.MetrizableSpace TopologyByExample.CountableErdosStar.Space :=
  propLogic0 _ _ fact204 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact206 : RegularSpace TopologyByExample.CountableErdosStar.Space :=
  propLogic0 _ _ fact205 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact207 : T2Space TopologyByExample.CountableErdosStar.Space :=
  propLogic0 _ _ fact205 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact208 : T1Space TopologyByExample.CountableErdosStar.Space :=
  propLogic3 _ _ fact207 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact209 : TopologyByExample.HasCountableDispersionSet TopologyByExample.CountableErdosStar.Space :=
  propLogic3 _ _ fact202 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact210 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.CountableErdosStar.Space) := TopologyByExample.CountableErdosStar.not_finiteDimensional
theorem fact211 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.CountableErdosStar.Space) :=
  propLogic6 _ _ fact210 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact212 : ¬(SigmaCompactSpace TopologyByExample.CountableErdosStar.Space) :=
  propLogic112 _ _ _ _ _ fact206 fact208 fact209 fact211 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact213 : ¬(CompactSpace TopologyByExample.CountableErdosStar.Space) :=
  propLogic6 _ _ fact212 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact214 : PerfectlyNormalSpace TopologyByExample.CountableErdosStar.Space :=
  propLogic0 _ _ fact205 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact215 : CompletelyNormalSpace TopologyByExample.CountableErdosStar.Space :=
  propLogic3 _ _ fact214 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact216 : TopologyByExample.FixedPointProperty TopologyByExample.CountableErdosStar.Space := TopologyByExample.CountableErdosStar.fixedPointProperty
theorem fact217 : PreconnectedSpace TopologyByExample.CountableErdosStar.Space :=
  propLogic3 _ _ fact216 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact218 : ParacompactSpace TopologyByExample.CountableErdosStar.Space :=
  propLogic0 _ _ fact205 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact219 : NormalSpace TopologyByExample.CountableErdosStar.Space :=
  propLogic1 _ _ _ fact218 fact207 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact220 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.CountableErdosStar.Space) :=
  propLogic7 _ _ fact211 (fun _ ↦ «conditional_rule.ultraconnected-implies-dim-at-most-one» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact221 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.CountableErdosStar.Space) :=
  propLogic10 _ _ _ fact219 fact220 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact222 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CountableErdosStar.Space) :=
  propLogic10 _ _ _ fact203 fact221 (fun _ _ ↦ «conditional_rule.biconnected-path-connected-implies-strongly-connected» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact223 : ¬(ContractibleSpace TopologyByExample.CountableErdosStar.Space) :=
  propLogic6 _ _ fact222 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact224 : TopologyByExample.CountableDimensionalSpace TopologyByExample.CountableErdosStar.Space := TopologyByExample.CountableErdosStar.countableDimensional
theorem fact225 : TopologicalSpace.SeparableSpace TopologyByExample.CountableErdosStar.Space := TopologyByExample.CountableErdosStar.separableSpace
theorem fact226 : SecondCountableTopology TopologyByExample.CountableErdosStar.Space :=
  propLogic13 _ _ _ fact205 fact225 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact227 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CountableErdosStar.Space) :=
  propLogic7 _ _ fact211 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (TopologyByExample.CountableErdosStar.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact228 : ¬(∃ o : LinearOrder TopologyByExample.CountableErdosStar.Space, @OrderTopology TopologyByExample.CountableErdosStar.Space _ o.toPreorder) := by
  have h377 : (SecondCountableTopology TopologyByExample.CountableErdosStar.Space) → (∃ o : LinearOrder TopologyByExample.CountableErdosStar.Space, @OrderTopology TopologyByExample.CountableErdosStar.Space _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.CountableErdosStar.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.CountableErdosStar.Space
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.CountableErdosStar.Space := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.CountableErdosStar.Space)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.CountableErdosStar.Space)
  have h372 : ¬(∃ o : LinearOrder TopologyByExample.CountableErdosStar.Space, @OrderTopology TopologyByExample.CountableErdosStar.Space _ o.toPreorder) := propLogic27 (TopologyByExample.EmbeddableInRealLine TopologyByExample.CountableErdosStar.Space) (∃ o : LinearOrder TopologyByExample.CountableErdosStar.Space, @OrderTopology TopologyByExample.CountableErdosStar.Space _ o.toPreorder) (SecondCountableTopology TopologyByExample.CountableErdosStar.Space) fact226 fact227 h377
  exact h372
theorem fact229 : ¬(DiscreteTopology TopologyByExample.CountableErdosStar.Space) :=
  propLogic6 _ _ fact228 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact230 : ¬(IndiscreteTopology TopologyByExample.CountableErdosStar.Space) :=
  propLogic6 _ _ fact220 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact231 : ¬(Subsingleton TopologyByExample.CountableErdosStar.Space) :=
  propLogic7 _ _ fact230 (fun _ ↦ «conditional_rule.subsingleton-implies-indiscrete» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact232 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CountableErdosStar.Space) :=
  propLogic8 _ _ _ _ fact217 fact208 fact231 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact233 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.CountableErdosStar.Space) :=
  propLogic95 _ _ _ _ fact202 fact208 fact231 (fun _ _ _ ↦ «conditional_rule.homogeneous-has-dispersion-point-t1-implies-subsingleton» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact234 : LindelofSpace TopologyByExample.CountableErdosStar.Space :=
  propLogic3 _ _ fact226 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact235 : ¬(LocallyCompactSpace TopologyByExample.CountableErdosStar.Space) :=
  propLogic106 _ _ _ _ fact217 fact205 fact212 (fun _ _ _ ↦ «conditional_rule.connected-locally-compact-metrizable-implies-sigma-compact» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact236 : ¬(LocallyConnectedSpace TopologyByExample.CountableErdosStar.Space) :=
  propLogic10 _ _ _ fact203 fact221 (fun _ _ ↦ «conditional_rule.biconnected-locally-connected-implies-strongly-connected» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact237 : TopologyByExample.PunctiformSpace TopologyByExample.CountableErdosStar.Space :=
  propLogic20 _ _ _ fact207 fact203 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-punctiform» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact238 : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CountableErdosStar.Space :=
  propLogic101 _ _ _ _ _ fact217 fact207 fact237 fact231 (fun _ _ _ h4 ↦ «conditional_rule.connected-t2-punctiform-not-nlc-implies-subsingleton» (X := (TopologyByExample.CountableErdosStar.Space)) (h4 := h4))
theorem fact239 : ¬(TopologyByExample.RigidSpace TopologyByExample.CountableErdosStar.Space) := TopologyByExample.CountableErdosStar.not_rigid
theorem fact240 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CountableErdosStar.Space) :=
  propLogic19 _ _ _ fact226 fact212 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact241 : ¬(TotallyDisconnectedSpace TopologyByExample.CountableErdosStar.Space) :=
  propLogic9 _ _ _ fact217 fact229 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact242 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CountableErdosStar.Space :=
  propLogic49 _ _ _ fact203 fact207 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact243 : ¬(TotallySeparatedSpace TopologyByExample.CountableErdosStar.Space) :=
  propLogic7 _ _ fact241 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact244 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.CountableErdosStar.Space :=
  propLogic57 _ _ _ _ fact226 fact215 fact224 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact245 : ¬(ZeroDimensionalSpace TopologyByExample.CountableErdosStar.Space) :=
  propLogic55 _ _ _ fact234 fact211 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact246 : ¬(CompactSpace TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_compactSpace
theorem fact247 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.isCompletelyMetrizableSpace
theorem fact248 : TopologyByExample.CWComplexSpace TopologyByExample.DisjointCubes := TopologyByExample.CWComplexes.disjointCubes_cw
theorem fact249 : PerfectlyNormalSpace TopologyByExample.DisjointCubes :=
  propLogic0 _ _ fact248 (fun _ ↦ «conditional_rule.cw-complex-implies-perfectly-normal» (X := (TopologyByExample.DisjointCubes)))
theorem fact250 : CompletelyNormalSpace TopologyByExample.DisjointCubes :=
  propLogic3 _ _ fact249 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.DisjointCubes)))
theorem fact251 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DisjointCubes) := TopologyByExample.PolishSpaces.disjointCubes_not_countableDenseHomogeneous
theorem fact252 : TopologyByExample.CountableDimensionalSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.countableDimensionalSpace
theorem fact253 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.DisjointCubes) := TopologyByExample.PolishSpaces.disjointCubes_not_finiteDimensional
theorem fact254 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.DisjointCubes) :=
  propLogic6 _ _ fact253 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.DisjointCubes)))
theorem fact255 : ¬(DiscreteTopology TopologyByExample.DisjointCubes) :=
  propLogic7 _ _ fact251 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (TopologyByExample.DisjointCubes)))
theorem fact256 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_embeddableInRealLine
theorem fact257 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_hasCountableDispersionSet
theorem fact258 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_hasIsolatedPoint
theorem fact259 : SecondCountableTopology TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.secondCountableTopology
theorem fact260 : LindelofSpace TopologyByExample.DisjointCubes :=
  propLogic3 _ _ fact259 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.DisjointCubes)))
theorem fact261 : LocallyCompactSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.locallyCompactSpace
theorem fact262 : LocallyConnectedSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.locallyConnectedSpace
theorem fact263 : LocallyPathConnectedSpace TopologyByExample.DisjointCubes :=
  propLogic49 _ _ _ fact247 fact262 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.DisjointCubes)))
theorem fact264 : WeaklyLocallyCompactSpace TopologyByExample.DisjointCubes :=
  propLogic0 _ _ fact261 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.DisjointCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition265 : Nonempty TopologyByExample.DisjointCubes := by
  have h424 : Nonempty TopologyByExample.DisjointCubes := inferInstance
  exact h424
theorem fact266 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.DisjointCubes) :=
  have _h425 : Nonempty TopologyByExample.DisjointCubes := condition265
  propLogic14 _ _ fact264 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.DisjointCubes)))
theorem fact267 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_punctiformSpace
theorem fact268 : ¬(TopologyByExample.RigidSpace TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_rigidSpace
theorem fact269 : T2Space TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.t2Space
theorem fact270 : T1Space TopologyByExample.DisjointCubes :=
  propLogic3 _ _ fact269 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DisjointCubes)))
theorem fact271 : ¬(TotallyDisconnectedSpace TopologyByExample.DisjointCubes) :=
  propLogic7 _ _ fact257 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.DisjointCubes)))
theorem fact272 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.DisjointCubes) :=
  propLogic16 _ _ _ fact270 fact271 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.DisjointCubes)))
theorem fact273 : TopologicalSpace.SeparableSpace TopologyByExample.DisjointCubes :=
  propLogic0 _ _ fact259 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.DisjointCubes)))
theorem fact274 : SigmaCompactSpace TopologyByExample.DisjointCubes :=
  propLogic13 _ _ _ fact260 fact264 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.DisjointCubes)))
theorem fact275 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DisjointCubes) :=
  propLogic21 _ _ _ fact263 fact255 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.DisjointCubes)))
theorem fact276 : ¬(TotallySeparatedSpace TopologyByExample.DisjointCubes) :=
  propLogic7 _ _ fact271 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DisjointCubes)))
theorem fact277 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.DisjointCubes :=
  propLogic57 _ _ _ _ fact259 fact250 fact252 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.DisjointCubes)))
theorem fact278 : ¬(ZeroDimensionalSpace TopologyByExample.DisjointCubes) :=
  propLogic55 _ _ _ fact260 fact254 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.DisjointCubes)))
theorem fact279 : ¬(LocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_locallyCompact
theorem fact280 : ¬(AlexandrovDiscrete TopologyByExample.MetricFan) :=
  propLogic6 _ _ fact279 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.MetricFan)))
theorem fact281 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.MetricFan := TopologyByExample.MetricFan.instAlmostDiscreteSpace
theorem fact282 : Countable TopologyByExample.MetricFan := inferInstance
theorem fact283 : Cardinal.mk TopologyByExample.MetricFan < Cardinal.continuum :=
  propLogic3 _ _ fact282 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.MetricFan)))
theorem fact284 : ¬(WeaklyLocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.MetricFan.not_weaklyLocallyCompactSpace
theorem fact285 : ¬(CompactSpace TopologyByExample.MetricFan) :=
  propLogic6 _ _ fact284 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.MetricFan)))
theorem fact286 : TopologyByExample.ScatteredSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact281 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.MetricFan)))
theorem fact287 : TopologicalSpace.MetrizableSpace TopologyByExample.MetricFan := inferInstance
theorem fact288 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.MetricFan :=
  propLogic33 _ _ _ fact286 fact287 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-completely-metrizable» (X := (TopologyByExample.MetricFan)))
theorem fact289 : CompletelyNormalSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact281 (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (TopologyByExample.MetricFan)))
theorem fact290 : ZeroDimensionalSpace TopologyByExample.MetricFan :=
  propLogic17 _ _ _ fact286 fact287 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.MetricFan)))
theorem fact291 : ¬(IndiscreteTopology TopologyByExample.MetricFan) :=
  propLogic7 _ _ fact285 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.MetricFan)))
theorem fact292 : ¬(PreconnectedSpace TopologyByExample.MetricFan) :=
  propLogic98 _ _ _ fact290 fact291 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.MetricFan)))
theorem fact293 : TopologyByExample.CountableDimensionalSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact282 (fun _ ↦ «conditional_rule.countable-implies-countable-dimensional» (X := (TopologyByExample.MetricFan)))
theorem fact294 : PerfectlyNormalSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact287 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.MetricFan)))
theorem fact295 : TopologyByExample.CountablyParacompactSpace TopologyByExample.MetricFan :=
  propLogic3 _ _ fact294 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.MetricFan)))
theorem fact296 : NormalSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact289 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.MetricFan)))
theorem fact297 : TopologyByExample.DimAtMostOneSpace TopologyByExample.MetricFan :=
  propLogic20 _ _ _ fact296 fact283 (fun _ h2 ↦ «conditional_rule.normal-less-than-continuum-implies-dim-at-most-one» (X := (TopologyByExample.MetricFan)) (h2 := h2))
theorem fact298 : ¬(DiscreteTopology TopologyByExample.MetricFan) :=
  propLogic6 _ _ fact284 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.MetricFan)))
theorem fact299 : FirstCountableTopology TopologyByExample.MetricFan :=
  propLogic3 _ _ fact287 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.MetricFan)))
theorem fact300 : SecondCountableTopology TopologyByExample.MetricFan :=
  propLogic49 _ _ _ fact282 fact299 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.MetricFan)))
theorem fact301 : T2Space TopologyByExample.MetricFan :=
  propLogic0 _ _ fact287 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.MetricFan)))
theorem fact302 : T1Space TopologyByExample.MetricFan :=
  propLogic3 _ _ fact301 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MetricFan)))
theorem fact303 : TopologyByExample.EmbeddableInRealLine TopologyByExample.MetricFan :=
  propLogic66 _ _ _ _ fact290 fact300 fact302 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.MetricFan)))
theorem fact304 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact297 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.MetricFan)))
theorem fact305 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.MetricFan) :=
  propLogic7 _ _ fact292 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.MetricFan)))
theorem fact306 : TopologyByExample.HasCountableDispersionSet TopologyByExample.MetricFan :=
  propLogic0 _ _ fact282 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.MetricFan)))
theorem fact307 : TopologyByExample.HasIsolatedPoint TopologyByExample.MetricFan := TopologyByExample.PolishSpaces.metricFan_hasIsolatedPoint
theorem fact308 : LindelofSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact282 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact309 : ∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h494 : (ZeroDimensionalSpace TopologyByExample.MetricFan) → (SecondCountableTopology TopologyByExample.MetricFan) → (T1Space TopologyByExample.MetricFan) → (∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder) := by
      clear * -
      let X : Type _ := TopologyByExample.MetricFan
      intro h1 h2 h3
      let : ZeroDimensionalSpace TopologyByExample.MetricFan := h1
      let : SecondCountableTopology TopologyByExample.MetricFan := h2
      let : T1Space TopologyByExample.MetricFan := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder)
    have h493 : ∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder := propLogic66 (∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder) (SecondCountableTopology TopologyByExample.MetricFan) (T1Space TopologyByExample.MetricFan) (ZeroDimensionalSpace TopologyByExample.MetricFan) fact290 fact300 fact302 h494
    exact h493
theorem fact310 : ¬(LocallyConnectedSpace TopologyByExample.MetricFan) :=
  propLogic88 _ _ _ fact290 fact280 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (TopologyByExample.MetricFan)))
theorem fact311 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_nowhereLocallyCompact
theorem fact312 : RegularSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact287 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.MetricFan)))
theorem fact313 : ¬(TopologyByExample.RigidSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_rigid
theorem fact314 : TopologicalSpace.SeparableSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact282 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.MetricFan)))
theorem fact315 : SigmaCompactSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact282 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.MetricFan)))
theorem fact316 : ¬(Subsingleton TopologyByExample.MetricFan) :=
  propLogic7 _ _ fact298 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.MetricFan)))
theorem fact317 : TotallyDisconnectedSpace TopologyByExample.MetricFan :=
  propLogic49 _ _ _ fact286 fact302 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.MetricFan)))
theorem fact318 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MetricFan :=
  propLogic49 _ _ _ fact282 fact302 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.MetricFan)))
theorem fact319 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.MetricFan :=
  propLogic57 _ _ _ _ fact300 fact289 fact293 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition320 : Nonempty (ℕ → Bool) := by
  have h512 : Nonempty (ℕ → Bool) := inferInstance
  exact h512
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition321 : Nonempty ℕ := by
  have h515 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h515
  have h514 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h515
    exact (inferInstance))
  exact h514
theorem fact322 : ¬(CompactSpace ((ℕ → Bool) × (ℕ))) :=
  have _h513 : Nonempty (ℕ → Bool) := condition320
  have _h516 : Nonempty ℕ := condition321
  propLogic48 _ _ _ fact2 («conditional_rule.product-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact323 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact324 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic3 _ _ fact323 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem fact325 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic23 _ _ fact324 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
theorem fact326 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic33 _ _ _ fact325 fact5 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact327 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact328 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h527 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * -
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h526 : CompletelyNormalSpace (ℕ → Bool) := propLogic3 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact327 h527
    exact h526
theorem fact329 : CompletelyNormalSpace ((ℕ → Bool) × (ℕ)) :=
  have _h528 : Nonempty ℕ := condition321
  propLogic113 _ _ _ fact0 fact328 («conditional_rule.product-with-discrete-second-factor-completely-normal» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact330 : TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → Bool) := TopologyByExample.HomeoGroups.cantor_slh
theorem fact331 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) :=
  propLogic13 _ _ _ fact325 fact330 (fun _ _ ↦ «conditional_rule.completely-metrizable-strongly-locally-homogeneous-implies-cdh» (X := (ℕ → Bool)))
theorem fact332 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic114 _ _ _ _ _ fact331 fact0 («conditional_rule.product-discrete-cdh» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact333 : TopologyByExample.EmbeddableInRealLine (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_embeddableInRealLine
theorem fact334 : TopologyByExample.CountableDimensionalSpace (ℕ → Bool) :=
  propLogic3 _ _ fact333 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ → Bool)))
theorem fact335 : TopologyByExample.CountableDimensionalSpace ℕ :=
  propLogic0 _ _ fact51 (fun _ ↦ «conditional_rule.countable-implies-countable-dimensional» (X := (ℕ)))
theorem fact336 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic33 _ _ _ fact334 fact335 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact337 : Finite Bool :=
  have h545 : Finite Bool := inferInstance
  let : Finite Bool := h545
  (by
    let X := Bool
    let h_finite := h545
    exact (inferInstance))
theorem fact338 : CompactSpace Bool :=
  propLogic3 _ _ fact337 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact339 : CompactSpace (ℕ → Bool) :=
  propLogic23 _ _ fact338 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact340 : LindelofSpace ℕ :=
  propLogic0 _ _ fact51 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (ℕ)))
theorem fact341 : LindelofSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic51 _ _ _ _ _ fact339 fact340 («conditional_rule.product-lindelof-compact-factor» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact342 : ZeroDimensionalSpace Bool :=
  propLogic0 _ _ fact323 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact343 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic23 _ _ fact342 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact344 : ZeroDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic33 _ _ _ fact343 fact19 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact345 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic1 _ _ _ fact341 fact344 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := ((ℕ → Bool) × (ℕ))))
theorem fact346 : ¬(Subsingleton Bool) :=
  have h561 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h561
  (by
    let X := Bool
    let h_nontrivial := h561
    exact (not_subsingleton X))
theorem fact347 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic26 _ _ fact346 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact348 : ¬(DiscreteTopology ((ℕ → Bool) × (ℕ))) :=
  have _h563 : Nonempty ℕ := condition321
  propLogic42 _ _ fact347 («conditional_rule.product-discrete-first-factor» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact349 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact350 : SecondCountableTopology Bool :=
  propLogic0 _ _ fact349 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact351 : SecondCountableTopology (ℕ → Bool) :=
  propLogic23 _ _ fact350 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact352 : SecondCountableTopology ((ℕ → Bool) × (ℕ)) :=
  propLogic33 _ _ _ fact351 fact23 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact353 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic0 _ _ fact323 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact354 : T2Space Bool :=
  propLogic0 _ _ fact353 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact355 : T1Space Bool :=
  propLogic3 _ _ fact354 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact356 : T1Space (ℕ → Bool) :=
  propLogic23 _ _ fact355 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact357 : T1Space ((ℕ → Bool) × (ℕ)) :=
  propLogic33 _ _ _ fact356 fact29 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact358 : TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) × (ℕ)) :=
  propLogic66 _ _ _ _ fact344 fact352 fact357 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := ((ℕ → Bool) × (ℕ))))
theorem fact359 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic0 _ _ fact345 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := ((ℕ → Bool) × (ℕ))))
theorem fact360 : TopologyByExample.HasCountableDispersionSet (ℕ → Bool) :=
  propLogic0 _ _ fact333 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℕ → Bool)))
theorem fact361 : TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) × (ℕ)) :=
  have _h588 : Nonempty (ℕ → Bool) := condition320
  have _h589 : Nonempty ℕ := condition321
  propLogic115 _ _ _ _ _ _ _ _ _ _ _ _ _ fact360 fact51 fact38 («conditional_rule.product-cds-polish-clauses» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact362 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact363 : TopologyByExample.BihomogeneousSpace Bool :=
  propLogic0 _ _ fact362 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Bool)))
theorem fact364 : TopologyByExample.HomogeneousSpace Bool :=
  propLogic0 _ _ fact363 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Bool)))
theorem fact365 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic0 _ _ fact364 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
theorem fact366 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic27 _ _ _ fact365 fact347 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
theorem fact367 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (ℕ))) :=
  propLogic38 _ _ _ fact366 («conditional_rule.product-has-isolated-point» (X := (ℕ → Bool)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact368 : ∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h602 : (ZeroDimensionalSpace ((ℕ → Bool) × (ℕ))) → (SecondCountableTopology ((ℕ → Bool) × (ℕ))) → (T1Space ((ℕ → Bool) × (ℕ))) → (∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder) := by
      clear * -
      let X : Type _ := (ℕ → Bool) × (ℕ)
      intro h1 h2 h3
      let : ZeroDimensionalSpace ((ℕ → Bool) × (ℕ)) := h1
      let : SecondCountableTopology ((ℕ → Bool) × (ℕ)) := h2
      let : T1Space ((ℕ → Bool) × (ℕ)) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder)
    have h601 : ∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder := propLogic66 (∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder) (SecondCountableTopology ((ℕ → Bool) × (ℕ))) (T1Space ((ℕ → Bool) × (ℕ))) (ZeroDimensionalSpace ((ℕ → Bool) × (ℕ))) fact344 fact352 fact357 h602
    exact h601
theorem fact369 : AlexandrovDiscrete Bool :=
  propLogic3 _ _ fact337 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Bool)))
theorem fact370 : LocallyCompactSpace Bool :=
  propLogic0 _ _ fact369 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Bool)))
theorem fact371 : LocallyCompactSpace (ℕ → Bool) :=
  propLogic28 _ _ _ fact370 fact338 («conditional_rule.countable-power-locally-compact» (X := (Bool)))
theorem fact372 : LocallyConnectedSpace ℕ :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact373 : LocallyCompactSpace ℕ :=
  propLogic20 _ _ _ fact372 fact22 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (ℕ)))
theorem fact374 : LocallyCompactSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic33 _ _ _ fact371 fact373 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact375 : ¬(PreconnectedSpace Bool) :=
  propLogic19 _ _ _ fact323 fact346 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact376 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic46 _ _ _ fact375 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
theorem fact377 : ¬(LocallyConnectedSpace ((ℕ → Bool) × (ℕ))) :=
  have _h620 : Nonempty (ℕ → Bool) := condition320
  have _h621 : Nonempty ℕ := condition321
  propLogic38 _ _ _ fact376 («conditional_rule.product-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact378 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic29 _ _ fact338 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
theorem fact379 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → Bool)) :=
  have _h627 : Nonempty (ℕ → Bool) := condition320
  propLogic14 _ _ fact378 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (ℕ → Bool)))
theorem fact380 : WeaklyLocallyCompactSpace ℕ :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
theorem fact381 : ¬(TopologyByExample.NowhereLocallyCompactSpace ℕ) :=
  have _h632 : Nonempty ℕ := condition321
  propLogic14 _ _ fact380 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (ℕ)))
theorem fact382 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (ℕ))) :=
  propLogic52 _ _ _ fact379 fact381 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact383 : ¬(TopologyByExample.RigidSpace (ℕ → Bool)) :=
  propLogic53 _ _ _ _ _ fact343 fact325 fact351 fact347 (fun _ _ _ _ ↦ «conditional_rule.zero-dim-polish-rigid-implies-discrete» (X := (ℕ → Bool)))
theorem fact384 : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (ℕ))) :=
  have _h638 : Nonempty (ℕ → Bool) := condition320
  have _h639 : Nonempty ℕ := condition321
  propLogic54 _ _ _ fact383 («conditional_rule.product-rigid-reflects» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact385 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic26 _ _ fact346 («conditional_rule.countable-power-scattered» (X := (Bool)))
theorem fact386 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (ℕ))) :=
  have _h644 : Nonempty (ℕ → Bool) := condition320
  have _h645 : Nonempty ℕ := condition321
  propLogic38 _ _ _ fact385 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact387 : TopologicalSpace.SeparableSpace Bool :=
  propLogic0 _ _ fact350 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact388 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic23 _ _ fact387 («conditional_rule.countable-power-separable» (X := (Bool)))
theorem fact389 : TopologicalSpace.SeparableSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic33 _ _ _ fact388 fact52 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact390 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic29 _ _ fact338 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
theorem fact391 : SigmaCompactSpace ℕ :=
  propLogic0 _ _ fact51 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ)))
theorem fact392 : SigmaCompactSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic33 _ _ _ fact390 fact391 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact393 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic3 _ _ fact323 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact394 : TotallyDisconnectedSpace Bool :=
  propLogic39 _ _ _ _ fact338 fact349 fact393 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact395 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic23 _ _ fact394 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
theorem fact396 : TotallyDisconnectedSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic33 _ _ _ fact395 fact38 (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact397 : TopologyByExample.TotallyPathDisconnectedSpace Bool :=
  propLogic0 _ _ fact394 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Bool)))
theorem fact398 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool) :=
  propLogic23 _ _ fact397 («conditional_rule.countable-power-totally-path-disconnected» (X := (Bool)))
theorem fact399 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic33 _ _ _ fact398 fact58 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact400 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic57 _ _ _ _ fact352 fact329 fact336 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition401 : Nonempty TopologyByExample.CompleteErdosInfinity := by
  have h676 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  exact h676
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition402 : Nonempty (ℕ → ℕ) := by
  have h679 : Nonempty (ℕ → ℕ) := inferInstance
  exact h679
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition403 : Nonempty TopologyByExample.RSWSpace := by
  have h681 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  exact h681
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition404 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := by
  have h680 : Nonempty (ℕ → ℕ) := condition402
  let : Nonempty (ℕ → ℕ) := h680
  have h682 : Nonempty TopologyByExample.RSWSpace := condition403
  let : Nonempty TopologyByExample.RSWSpace := h682
  have h678 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := inferInstance
  exact h678
theorem fact405 : ¬(CompactSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) :=
  have _h677 : Nonempty TopologyByExample.CompleteErdosInfinity := condition401
  have _h683 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := condition404
  propLogic38 _ _ _ fact175 («conditional_rule.product-compact» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
theorem fact406 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RSWSpace := TopologyByExample.rswSpace_completelyMetrizable
theorem fact407 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) :=
  propLogic33 _ _ _ fact6 fact406 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
theorem fact408 : TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  propLogic33 _ _ _ fact176 fact407 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
theorem fact409 : TotallySeparatedSpace TopologyByExample.RSWSpace := TopologyByExample.rswSpace_totallySeparated
theorem fact410 : TotallyDisconnectedSpace TopologyByExample.RSWSpace :=
  propLogic3 _ _ fact409 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RSWSpace)))
theorem fact411 : TotallyDisconnectedSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) :=
  propLogic33 _ _ _ fact39 fact410 (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
theorem fact412 : TopologicalSpace.SeparableSpace TopologyByExample.RSWSpace := TopologyByExample.rswSpace_separable
theorem fact413 : TopologicalSpace.SeparableSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) :=
  propLogic33 _ _ _ fact53 fact412 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
theorem fact414 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) :=
  have _h696 : Nonempty TopologyByExample.CompleteErdosInfinity := condition401
  have _h697 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := condition404
  propLogic116 _ _ _ _ _ _ _ _ _ _ _ _ fact178 fact179 fact188 fact411 fact413 («conditional_rule.product-td-connected-symmetry» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
theorem fact415 : TopologicalSpace.MetrizableSpace TopologyByExample.RSWSpace :=
  propLogic0 _ _ fact406 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RSWSpace)))
theorem fact416 : SecondCountableTopology TopologyByExample.RSWSpace :=
  propLogic13 _ _ _ fact415 fact412 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RSWSpace)))
theorem fact417 : PerfectlyNormalSpace TopologyByExample.RSWSpace :=
  propLogic0 _ _ fact415 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RSWSpace)))
theorem fact418 : CompletelyNormalSpace TopologyByExample.RSWSpace :=
  propLogic3 _ _ fact417 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RSWSpace)))
theorem fact419 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RSWSpace) := TopologyByExample.rswSpace_not_weaklyInfiniteDimensional
theorem fact420 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RSWSpace) :=
  propLogic34 _ _ _ _ fact416 fact418 fact419 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RSWSpace)))
theorem fact421 : ¬(TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  have _h711 : Nonempty (ℕ → ℕ) := condition402
  have _h712 : Nonempty TopologyByExample.RSWSpace := condition403
  propLogic35 _ _ _ fact420 («conditional_rule.product-countable-dimensional-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
theorem fact422 : ¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) :=
  have _h714 : Nonempty TopologyByExample.CompleteErdosInfinity := condition401
  have _h715 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := condition404
  propLogic35 _ _ _ fact421 («conditional_rule.product-countable-dimensional-reflects» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
theorem fact423 : ParacompactSpace TopologyByExample.RSWSpace :=
  propLogic0 _ _ fact415 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.RSWSpace)))
theorem fact424 : T2Space TopologyByExample.RSWSpace :=
  propLogic3 _ _ fact409 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.RSWSpace)))
theorem fact425 : NormalSpace TopologyByExample.RSWSpace :=
  propLogic1 _ _ _ fact423 fact424 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.RSWSpace)))
theorem fact426 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RSWSpace) :=
  propLogic19 _ _ _ fact425 fact419 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RSWSpace)))
theorem fact427 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RSWSpace) :=
  propLogic6 _ _ fact426 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.RSWSpace)))
theorem fact428 : ¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  have _h729 : Nonempty (ℕ → ℕ) := condition402
  have _h730 : Nonempty TopologyByExample.RSWSpace := condition403
  propLogic35 _ _ _ fact427 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
theorem fact429 : ¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) :=
  have _h732 : Nonempty TopologyByExample.CompleteErdosInfinity := condition401
  have _h733 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := condition404
  propLogic35 _ _ _ fact428 («conditional_rule.product-dim-at-most-one-reflects» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
theorem fact430 : ¬(DiscreteTopology ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) :=
  have _h736 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := condition404
  propLogic42 _ _ fact181 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
theorem fact431 : ¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) :=
  have _h739 : Nonempty TopologyByExample.CompleteErdosInfinity := condition401
  have _h740 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := condition404
  propLogic54 _ _ _ fact182 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
theorem fact432 : ¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  have _h744 : Nonempty (ℕ → ℕ) := condition402
  have _h745 : Nonempty TopologyByExample.RSWSpace := condition403
  propLogic35 _ _ _ fact426 («conditional_rule.product-finite-dimensional-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
theorem fact433 : ¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) :=
  have _h747 : Nonempty TopologyByExample.CompleteErdosInfinity := condition401
  have _h748 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := condition404
  propLogic35 _ _ _ fact432 («conditional_rule.product-finite-dimensional-reflects» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
theorem fact434 : BaireSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) :=
  propLogic3 _ _ fact407 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
theorem fact435 : T1Space TopologyByExample.RSWSpace :=
  propLogic3 _ _ fact424 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RSWSpace)))
theorem fact436 : T1Space ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) :=
  propLogic33 _ _ _ fact30 fact435 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
theorem fact437 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  propLogic38 _ _ _ fact42 («conditional_rule.product-has-isolated-point» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
theorem fact438 : ¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) :=
  have _h759 : Nonempty TopologyByExample.CompleteErdosInfinity := condition401
  have _h760 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := condition404
  propLogic117 _ _ _ _ _ _ _ _ _ _ _ _ _ fact198 fact434 fact436 fact437 («conditional_rule.product-cds-polish-clauses» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
theorem fact439 : ¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) :=
  propLogic38 _ _ _ fact187 («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
theorem fact440 : ¬(LocallyCompactSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) :=
  have _h765 : Nonempty TopologyByExample.CompleteErdosInfinity := condition401
  have _h766 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := condition404
  propLogic54 _ _ _ fact192 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
theorem fact441 : ¬(LocallyConnectedSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) :=
  have _h769 : Nonempty TopologyByExample.CompleteErdosInfinity := condition401
  have _h770 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := condition404
  propLogic38 _ _ _ fact193 («conditional_rule.product-locally-connected» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
theorem fact442 : TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  propLogic118 _ _ _ fact195 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
theorem fact443 : TopologyByExample.PunctiformSpace TopologyByExample.RSWSpace :=
  propLogic3 _ _ fact410 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (TopologyByExample.RSWSpace)))
theorem fact444 : TopologyByExample.PunctiformSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) :=
  propLogic33 _ _ _ fact48 fact443 (fun _ _ ↦ «conditional_rule.product-punctiform-preserves» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
theorem fact445 : TopologyByExample.PunctiformSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  propLogic33 _ _ _ fact194 fact444 (fun _ _ ↦ «conditional_rule.product-punctiform-preserves» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
theorem fact446 : ¬(TopologyByExample.RigidSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) :=
  have _h781 : Nonempty TopologyByExample.CompleteErdosInfinity := condition401
  have _h782 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := condition404
  propLogic54 _ _ _ fact196 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
theorem fact447 : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) :=
  have _h785 : Nonempty TopologyByExample.CompleteErdosInfinity := condition401
  have _h786 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := condition404
  propLogic38 _ _ _ fact180 («conditional_rule.product-scattered» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
theorem fact448 : SecondCountableTopology ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) :=
  propLogic33 _ _ _ fact24 fact416 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
theorem fact449 : SecondCountableTopology ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  propLogic33 _ _ _ fact179 fact448 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
theorem fact450 : TopologicalSpace.SeparableSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  propLogic33 _ _ _ fact197 fact413 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
theorem fact451 : ¬(SigmaCompactSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) :=
  have _h795 : Nonempty TopologyByExample.CompleteErdosInfinity := condition401
  have _h796 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := condition404
  propLogic38 _ _ _ fact174 («conditional_rule.product-sigma-compact» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
theorem fact452 : ¬(TotallyDisconnectedSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) :=
  have _h799 : Nonempty TopologyByExample.CompleteErdosInfinity := condition401
  have _h800 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := condition404
  propLogic38 _ _ _ fact198 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
theorem fact453 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RSWSpace :=
  propLogic0 _ _ fact410 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.RSWSpace)))
theorem fact454 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) :=
  propLogic33 _ _ _ fact59 fact453 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
theorem fact455 : TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  propLogic33 _ _ _ fact199 fact454 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
theorem fact456 : ¬(TotallySeparatedSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) :=
  have _h809 : Nonempty TopologyByExample.CompleteErdosInfinity := condition401
  have _h810 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := condition404
  propLogic38 _ _ _ fact200 («conditional_rule.product-totally-separated» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
theorem fact457 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  have _h814 : Nonempty (ℕ → ℕ) := condition402
  have _h815 : Nonempty TopologyByExample.RSWSpace := condition403
  propLogic35 _ _ _ fact419 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
theorem fact458 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) :=
  have _h817 : Nonempty TopologyByExample.CompleteErdosInfinity := condition401
  have _h818 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := condition404
  propLogic35 _ _ _ fact457 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
theorem fact459 : ¬(ZeroDimensionalSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) :=
  have _h821 : Nonempty TopologyByExample.CompleteErdosInfinity := condition401
  have _h822 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := condition404
  propLogic38 _ _ _ fact201 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
theorem fact460 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact461 : ¬(CompactSpace (ℝ ⊕ ℝ)) :=
  propLogic119 _ _ fact460 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact462 : TopologicalSpace.IsCompletelyMetrizableSpace (ℝ ⊕ ℝ) :=
  propLogic120 _ _ fact113 fact113 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := (ℝ)))
theorem fact463 : TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ ℝ) := TopologyByExample.PolishSpaces.puncturedOpenInterval_countableDenseHomogeneous
theorem fact464 : TopologyByExample.CountableDimensionalSpace ℝ :=
  propLogic3 _ _ fact156 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℝ)))
theorem fact465 : TopologyByExample.CountableDimensionalSpace (ℝ ⊕ ℝ) :=
  propLogic120 _ _ fact464 fact464 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := (ℝ)))
theorem fact466 : TopologyByExample.DimAtMostOneSpace ℝ :=
  propLogic3 _ _ fact156 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℝ)))
theorem fact467 : TopologyByExample.DimAtMostOneSpace (ℝ ⊕ ℝ) :=
  propLogic120 _ _ fact466 fact466 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := (ℝ)))
theorem fact468 : ¬(DiscreteTopology (ℝ ⊕ ℝ)) :=
  propLogic119 _ _ fact129 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := (ℝ)))
theorem fact469 : TopologyByExample.EmbeddableInRealLine (ℝ ⊕ ℝ) :=
  propLogic120 _ _ fact156 fact156 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := (ℝ)))
theorem fact470 : TopologyByExample.FiniteDimensionalSpace ℝ :=
  propLogic0 _ _ fact466 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℝ)))
theorem fact471 : TopologyByExample.FiniteDimensionalSpace (ℝ ⊕ ℝ) :=
  propLogic120 _ _ fact470 fact470 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := (ℝ)))
theorem fact472 : TopologyByExample.HasCountableDispersionSet ℝ :=
  propLogic0 _ _ fact156 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℝ)))
theorem fact473 : TopologyByExample.HasCountableDispersionSet (ℝ ⊕ ℝ) :=
  propLogic120 _ _ fact472 fact472 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := (ℝ)))
theorem fact474 : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem fact475 : TopologyByExample.BihomogeneousSpace ℝ :=
  propLogic0 _ _ fact474 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ)))
theorem fact476 : TopologyByExample.HomogeneousSpace ℝ :=
  propLogic0 _ _ fact475 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ)))
theorem fact477 : ¬(TopologyByExample.HasIsolatedPoint ℝ) :=
  propLogic27 _ _ _ fact476 fact129 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℝ)))
theorem fact478 : ¬(TopologyByExample.HasIsolatedPoint (ℝ ⊕ ℝ)) :=
  propLogic121 _ _ fact477 fact477 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := (ℝ)))
theorem fact479 : ∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder := TopologyByExample.PolishSpaces.realLine_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact480 : ∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h857 : (((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ℝ) ∨ (∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℝ
      let Y : Type _ := ℝ
      exact («conditional_rule.sum-linearly-orderable-noncompact» (X := X) (Y := Y) : ((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ℝ) ∨ (∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder)))
    have h856 : ∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder := propLogic122 (CompactSpace ℝ) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) (∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder) fact479 fact479 fact460 fact460 h857
    exact h856
theorem fact481 : LocallyCompactSpace ℝ :=
  propLogic49 _ _ _ fact120 fact156 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (ℝ)))
theorem fact482 : LocallyCompactSpace (ℝ ⊕ ℝ) :=
  propLogic120 _ _ fact481 fact481 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact483 : LocallyConnectedSpace (ℝ ⊕ ℝ) :=
  propLogic120 _ _ fact140 fact140 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := (ℝ)))
theorem fact484 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ ⊕ ℝ)) :=
  propLogic119 _ _ fact144 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact485 : ¬(TopologyByExample.PunctiformSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_punctiform
theorem fact486 : ¬(TopologyByExample.PunctiformSpace (ℝ ⊕ ℝ)) :=
  propLogic119 _ _ fact485 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := (ℝ)))
theorem fact487 : TopologicalSpace.SeparableSpace (ℝ ⊕ ℝ) :=
  propLogic120 _ _ fact161 fact161 («conditional_rule.sum-separable» (X := (ℝ)) (Y := (ℝ)))
theorem fact488 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact489 : T2Space ℝ :=
  propLogic0 _ _ fact488 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact490 : T1Space ℝ :=
  propLogic3 _ _ fact489 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact491 : T1Space (ℝ ⊕ ℝ) :=
  propLogic120 _ _ fact490 fact490 («conditional_rule.sum-t1» (X := (ℝ)) (Y := (ℝ)))
theorem fact492 : ¬(TotallyDisconnectedSpace ℝ) :=
  propLogic7 _ _ fact485 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℝ)))
theorem fact493 : ¬(TotallyDisconnectedSpace (ℝ ⊕ ℝ)) :=
  propLogic119 _ _ fact492 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := (ℝ)))
theorem fact494 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ) :=
  propLogic15 _ _ _ fact119 fact128 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (ℝ)))
theorem fact495 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ ⊕ ℝ)) :=
  propLogic119 _ _ fact494 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := (ℝ)))
theorem fact496 : ¬(TotallySeparatedSpace ℝ) :=
  propLogic7 _ _ fact492 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℝ)))
theorem fact497 : ¬(TotallySeparatedSpace (ℝ ⊕ ℝ)) :=
  propLogic119 _ _ fact496 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact498 : CompletelyNormalSpace ℝ := by
  first
  | infer_instance
  |
    have h891 : (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (CompletelyNormalSpace ℝ) := by
      clear * -
      let X : Type _ := ℝ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℝ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℝ)
    have h890 : CompletelyNormalSpace ℝ := propLogic3 (CompletelyNormalSpace ℝ) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) fact479 h891
    exact h890
theorem fact499 : TopologyByExample.WeaklyInfiniteDimensionalSpace ℝ :=
  propLogic57 _ _ _ _ fact157 fact498 fact464 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℝ)))
theorem fact500 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ ⊕ ℝ) :=
  propLogic120 _ _ fact499 fact499 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := (ℝ)))
theorem fact501 : ¬(IndiscreteTopology ℝ) :=
  propLogic7 _ _ fact460 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact502 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic9 _ _ _ fact120 fact501 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact503 : ¬(ZeroDimensionalSpace (ℝ ⊕ ℝ)) :=
  propLogic119 _ _ fact502 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := (ℝ)))
theorem fact504 : TopologicalSpace.IsCompletelyMetrizableSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic68 _ _ _ fact67 fact325 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact505 : TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic1 _ _ _ fact71 fact331 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact506 : TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic68 _ _ _ fact78 fact334 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact507 : TopologyByExample.DimAtMostOneSpace (ℕ → Bool) :=
  propLogic3 _ _ fact333 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ → Bool)))
theorem fact508 : TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic68 _ _ _ fact72 fact507 («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact509 : ¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic69 _ _ _ fact83 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact510 : TopologyByExample.FiniteDimensionalSpace (ℕ → Bool) :=
  propLogic0 _ _ fact507 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → Bool)))
theorem fact511 : TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic68 _ _ _ fact73 fact510 («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact512 : TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic68 _ _ _ fact90 fact360 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact513 : ¬(TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic107 _ _ _ fact92 fact366 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact514 : LocallyCompactSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic68 _ _ _ fact94 fact371 («conditional_rule.sum-locally-compact» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact515 : ¬(LocallyConnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic67 _ _ _ fact376 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact516 : SecondCountableTopology ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic68 _ _ _ fact76 fact351 («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact517 : TopologicalSpace.SeparableSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic68 _ _ _ fact75 fact388 («conditional_rule.sum-separable» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact518 : SigmaCompactSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic68 _ _ _ fact102 fact390 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact519 : T1Space ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic68 _ _ _ fact103 fact356 («conditional_rule.sum-t1» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact520 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → Bool) :=
  propLogic57 _ _ _ _ fact351 fact328 fact334 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → Bool)))
theorem fact521 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic68 _ _ _ fact107 fact520 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact522 : ¬(CompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic69 _ _ _ fact322 («conditional_rule.sum-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact523 : TopologicalSpace.MetrizableSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact524 : CompactSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact525 : WeaklyLocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact524 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact526 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic1 _ _ _ fact523 fact525 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact527 : TopologicalSpace.IsCompletelyMetrizableSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic68 _ _ _ fact326 fact526 («conditional_rule.sum-completely-metrizable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact528 : TopologyByExample.HomogeneousSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PolishSpaces.pseudoArc_homogeneous
theorem fact529 : ¬(LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PseudoArcConstruction.not_locallyConnectedSpace
theorem fact530 : ¬(DiscreteTopology TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic6 _ _ fact529 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact531 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic27 _ _ _ fact528 fact530 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact532 : ¬(TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic107 _ _ _ fact367 fact531 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact533 : RegularSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact523 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact534 : LocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic1 _ _ _ fact533 fact525 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact535 : LocallyCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic68 _ _ _ fact374 fact534 («conditional_rule.sum-locally-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact536 : SecondCountableTopology TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact537 : SecondCountableTopology (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic68 _ _ _ fact352 fact536 («conditional_rule.sum-second-countable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact538 : TopologicalSpace.SeparableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact536 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact539 : TopologicalSpace.SeparableSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic68 _ _ _ fact389 fact538 («conditional_rule.sum-separable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact540 : SigmaCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact524 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact541 : SigmaCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic68 _ _ _ fact392 fact540 («conditional_rule.sum-sigma-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact542 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PseudoArcConstruction.totallyPathDisconnectedSpace
theorem fact543 : TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic68 _ _ _ fact399 fact542 («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
end TopologyByExample.Slices.PolishSpaces.Witnesses.Shared02
