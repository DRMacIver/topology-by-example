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
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.DisjointCubes
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.FiniteRealIntervalSums
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.RealExtensions
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.UnitInterval
import TopologyByExample.Theorems.AlexandrovSpaces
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
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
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
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesCDHAndTail
public import TopologyByExample.Theorems.PolishSpacesClassic2
public import TopologyByExample.Theorems.PolishSpacesClassic3
public import TopologyByExample.Theorems.PolishSpacesCore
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
namespace TopologyByExample.Slices.PolishSpaces.Witnesses.Shared02
open TopologyByExample.Slices.PolishSpaces.Witnesses.Core
theorem fact0 : ¬(Finite ℕ) :=
  have h4 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h4
  (by
    let X := ℕ
    let h_infinite := h4
    exact (Infinite.not_finite))
theorem fact1 : ¬(Subsingleton ℕ) :=
  propLogic7 _ _ fact0 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem fact2 : ¬(TopologyByExample.BiconnectedSpace (ℕ → ℕ)) :=
  propLogic20 _ _ fact1 («conditional_rule.countable-power-biconnected» (X := (ℕ)))
theorem fact3 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact4 : ¬(CompactSpace ℕ) :=
  propLogic21 _ _ _ fact3 fact0 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact5 : ¬(CompactSpace (ℕ → ℕ)) :=
  propLogic22 _ _ fact4 («conditional_rule.countable-power-compact» (X := (ℕ)))
theorem fact6 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → ℕ)) := TopologyByExample.HomeoGroups.baire_not_compactOpenHomeoGroup
theorem fact7 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogic3 _ _ fact3 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
theorem fact8 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℕ) :=
  propLogic19 _ _ fact7 («conditional_rule.countable-power-completely-metrizable» (X := (ℕ)))
theorem fact9 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic0 _ _ fact3 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact10 : TopologicalSpace.MetrizableSpace (ℕ → ℕ) :=
  propLogic19 _ _ fact9 («conditional_rule.countable-power-metrizable» (X := (ℕ)))
theorem fact11 : PerfectlyNormalSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact10 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → ℕ)))
theorem fact12 : CompletelyNormalSpace (ℕ → ℕ) :=
  propLogic3 _ _ fact11 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → ℕ)))
theorem fact13 : ¬(PreconnectedSpace ℕ) :=
  propLogic21 _ _ _ fact3 fact1 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
theorem fact14 : ¬(PreconnectedSpace (ℕ → ℕ)) :=
  propLogic22 _ _ fact13 («conditional_rule.countable-power-connected» (X := (ℕ)))
theorem fact15 : ¬(TopologyByExample.PathPreconnectedSpace ℕ) :=
  propLogic7 _ _ fact13 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℕ)))
theorem fact16 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → ℕ)) :=
  propLogic22 _ _ fact15 («conditional_rule.countable-power-path-connected» (X := (ℕ)))
theorem fact17 : ¬(ContractibleSpace (ℕ → ℕ)) :=
  propLogic6 _ _ fact16 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℕ → ℕ)))
theorem fact18 : TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → ℕ) := TopologyByExample.HomeoGroups.baire_slh
theorem fact19 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℕ) :=
  propLogic13 _ _ _ fact8 fact18 (fun _ _ ↦ «conditional_rule.completely-metrizable-strongly-locally-homogeneous-implies-cdh» (X := (ℕ → ℕ)))
theorem fact20 : ZeroDimensionalSpace ℕ :=
  propLogic0 _ _ fact3 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact21 : ZeroDimensionalSpace (ℕ → ℕ) :=
  propLogic19 _ _ fact20 («conditional_rule.countable-power-zero-dimensional» (X := (ℕ)))
theorem fact22 : TopologyByExample.CountableDimensionalSpace (ℕ → ℕ) :=
  propLogic3 _ _ fact21 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (ℕ → ℕ)))
theorem fact23 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact24 : SecondCountableTopology ℕ :=
  propLogic0 _ _ fact23 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact25 : SecondCountableTopology (ℕ → ℕ) :=
  propLogic19 _ _ fact24 («conditional_rule.countable-power-second-countable» (X := (ℕ)))
theorem fact26 : LindelofSpace (ℕ → ℕ) :=
  propLogic3 _ _ fact25 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℕ → ℕ)))
theorem fact27 : TopologyByExample.DimAtMostOneSpace (ℕ → ℕ) :=
  propLogic1 _ _ _ fact26 fact21 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (ℕ → ℕ)))
theorem fact28 : ¬(DiscreteTopology (ℕ → ℕ)) :=
  propLogic20 _ _ fact1 («conditional_rule.countable-power-discrete» (X := (ℕ)))
theorem fact29 : T2Space ℕ :=
  propLogic0 _ _ fact9 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact30 : T1Space ℕ :=
  propLogic3 _ _ fact29 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact31 : T1Space (ℕ → ℕ) :=
  propLogic19 _ _ fact30 («conditional_rule.countable-power-t1» (X := (ℕ)))
theorem fact32 : TopologyByExample.EmbeddableInRealLine (ℕ → ℕ) :=
  propLogic63 _ _ _ _ fact21 fact25 fact31 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (ℕ → ℕ)))
theorem fact33 : TopologyByExample.FiniteDimensionalSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact27 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → ℕ)))
theorem fact34 : ¬(TopologyByExample.FixedPointProperty ℕ) :=
  propLogic35 _ _ _ fact23 fact4 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (ℕ)))
theorem fact35 : ¬(TopologyByExample.FixedPointProperty (ℕ → ℕ)) :=
  propLogic23 _ _ _ _ fact34 («conditional_rule.countable-power-polish-clauses» (X := (ℕ)))
theorem fact36 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic0 _ _ fact3 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact37 : T0Space ℕ :=
  propLogic0 _ _ fact36 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact38 : TotallySeparatedSpace ℕ :=
  propLogic34 _ _ _ fact20 fact37 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem fact39 : TotallyDisconnectedSpace ℕ :=
  propLogic3 _ _ fact38 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem fact40 : TotallyDisconnectedSpace (ℕ → ℕ) :=
  propLogic19 _ _ fact39 («conditional_rule.countable-power-totally-disconnected» (X := (ℕ)))
theorem fact41 : TopologyByExample.HasCountableDispersionSet (ℕ → ℕ) :=
  propLogic3 _ _ fact40 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (ℕ → ℕ)))
theorem fact42 : ParacompactSpace ℕ :=
  propLogic0 _ _ fact9 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℕ)))
theorem fact43 : ¬(TopologyByExample.HasDispersionPoint ℕ) :=
  propLogic36 _ _ _ _ fact42 fact36 fact4 (fun _ _ _ ↦ «conditional_rule.paracompact-scattered-dispersion-point-implies-compact» (X := (ℕ)))
theorem fact44 : ¬(TopologyByExample.HasDispersionPoint (ℕ → ℕ)) :=
  propLogic24 _ _ _ fact43 («conditional_rule.countable-power-has-dispersion-point» (X := (ℕ)))
theorem fact45 : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℕ) :=
  propLogic100 _ _ _ _ fact4 («conditional_rule.countable-power-polish-clauses» (X := (ℕ)))
theorem fact46 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → ℕ)) :=
  propLogic102 _ _ fact45 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact47 : ∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h89 : (ZeroDimensionalSpace (ℕ → ℕ)) → (SecondCountableTopology (ℕ → ℕ)) → (T1Space (ℕ → ℕ)) → (∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) := by
      clear * -
      let X : Type _ := ℕ → ℕ
      intro h1 h2 h3
      let : ZeroDimensionalSpace (ℕ → ℕ) := h1
      let : SecondCountableTopology (ℕ → ℕ) := h2
      let : T1Space (ℕ → ℕ) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder)
    have h88 : ∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder := propLogic63 (∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) (SecondCountableTopology (ℕ → ℕ)) (T1Space (ℕ → ℕ)) (ZeroDimensionalSpace (ℕ → ℕ)) fact21 fact25 fact31 h89
    exact h88
theorem fact48 : ¬(LocallyCompactSpace (ℕ → ℕ)) :=
  propLogic28 _ _ _ fact4 («conditional_rule.countable-power-locally-compact» (X := (ℕ)))
theorem fact49 : ¬(LocallyConnectedSpace (ℕ → ℕ)) :=
  propLogic28 _ _ _ fact13 («conditional_rule.countable-power-locally-connected» (X := (ℕ)))
theorem fact50 : TopologyByExample.PunctiformSpace ℕ :=
  propLogic3 _ _ fact39 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℕ)))
theorem fact51 : TopologyByExample.PunctiformSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact50 (fun _ ↦ «conditional_rule.countable-power-punctiform» (X := (ℕ)))
theorem fact52 : ¬(TopologyByExample.RigidSpace (ℕ → ℕ)) :=
  propLogic7 _ _ fact6 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (ℕ → ℕ)))
theorem fact53 : ¬(TopologyByExample.ScatteredSpace (ℕ → ℕ)) :=
  propLogic20 _ _ fact1 («conditional_rule.countable-power-scattered» (X := (ℕ)))
theorem fact54 : Countable ℕ :=
  have h105 : Countable ℕ := inferInstance
  let : Countable ℕ := h105
  (by
    let X := ℕ
    let h_countable := h105
    exact (inferInstance))
theorem fact55 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic0 _ _ fact54 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact56 : TopologicalSpace.SeparableSpace (ℕ → ℕ) :=
  propLogic19 _ _ fact55 («conditional_rule.countable-power-separable» (X := (ℕ)))
theorem fact57 : ¬(SigmaCompactSpace (ℕ → ℕ)) :=
  propLogic103 _ _ fact4 («conditional_rule.countable-power-sigma-compact» (X := (ℕ)))
theorem fact58 : ExtremallyDisconnected ℕ :=
  propLogic0 _ _ fact3 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (ℕ)))
theorem fact59 : TopologyByExample.SequentiallyDiscreteSpace ℕ :=
  propLogic13 _ _ _ fact58 fact29 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (ℕ)))
theorem fact60 : TopologyByExample.TotallyPathDisconnectedSpace ℕ :=
  propLogic0 _ _ fact59 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (ℕ)))
theorem fact61 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → ℕ) :=
  propLogic19 _ _ fact60 («conditional_rule.countable-power-totally-path-disconnected» (X := (ℕ)))
theorem fact62 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℕ) :=
  propLogic33 _ _ _ _ fact25 fact12 fact22 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → ℕ)))
theorem fact63 : ¬(PreconnectedSpace TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_preconnectedSpace
theorem fact64 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.CompactCubes) :=
  propLogic6 _ _ fact63 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.CompactCubes)))
theorem fact65 : CompactSpace TopologyByExample.CompactCubes := TopologyByExample.CompactCubes.compactSpace
theorem fact66 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CompactCubes := TopologyByExample.CompactCubes.isCompletelyMetrizableSpace
theorem fact67 : TopologicalSpace.MetrizableSpace TopologyByExample.CompactCubes :=
  propLogic0 _ _ fact66 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.CompactCubes)))
theorem fact68 : PerfectlyNormalSpace TopologyByExample.CompactCubes :=
  propLogic0 _ _ fact67 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CompactCubes)))
theorem fact69 : CompletelyNormalSpace TopologyByExample.CompactCubes :=
  propLogic3 _ _ fact68 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CompactCubes)))
theorem fact70 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CompactCubes) :=
  propLogic7 _ _ fact63 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CompactCubes)))
theorem fact71 : ¬(ContractibleSpace TopologyByExample.CompactCubes) :=
  propLogic6 _ _ fact70 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.CompactCubes)))
theorem fact72 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.CompactCubes) := TopologyByExample.PolishSpaces.compactCubes_not_countableDenseHomogeneous
theorem fact73 : TopologyByExample.CountableDimensionalSpace TopologyByExample.CompactCubes := TopologyByExample.CompactCubes.countableDimensionalSpace
theorem fact74 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.CompactCubes) := TopologyByExample.PolishSpaces.compactCubes_not_finiteDimensional
theorem fact75 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.CompactCubes) :=
  propLogic6 _ _ fact74 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.CompactCubes)))
theorem fact76 : ¬(LocallyConnectedSpace TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_locallyConnectedSpace
theorem fact77 : ¬(DiscreteTopology TopologyByExample.CompactCubes) :=
  propLogic6 _ _ fact76 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.CompactCubes)))
theorem fact78 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_embeddableInRealLine
theorem fact79 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.CompactCubes) :=
  propLogic7 _ _ fact63 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.CompactCubes)))
theorem fact80 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_hasCountableDispersionSet
theorem fact81 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.CompactCubes) :=
  propLogic7 _ _ fact80 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.CompactCubes)))
theorem fact82 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_hasIsolatedPoint
theorem fact83 : SecondCountableTopology TopologyByExample.CompactCubes := TopologyByExample.CompactCubes.secondCountableTopology
theorem fact84 : LindelofSpace TopologyByExample.CompactCubes :=
  propLogic3 _ _ fact83 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.CompactCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact85 : ¬(∃ o : LinearOrder TopologyByExample.CompactCubes, @OrderTopology TopologyByExample.CompactCubes _ o.toPreorder) := by
  have h143 : (SecondCountableTopology TopologyByExample.CompactCubes) → (∃ o : LinearOrder TopologyByExample.CompactCubes, @OrderTopology TopologyByExample.CompactCubes _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes) := by
    clear * -
    let X : Type _ := TopologyByExample.CompactCubes
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.CompactCubes := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes)
  have h142 : ¬(∃ o : LinearOrder TopologyByExample.CompactCubes, @OrderTopology TopologyByExample.CompactCubes _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes) (∃ o : LinearOrder TopologyByExample.CompactCubes, @OrderTopology TopologyByExample.CompactCubes _ o.toPreorder) (SecondCountableTopology TopologyByExample.CompactCubes) fact83 fact78 h143
  exact h142
theorem fact86 : RegularSpace TopologyByExample.CompactCubes :=
  propLogic0 _ _ fact67 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CompactCubes)))
theorem fact87 : WeaklyLocallyCompactSpace TopologyByExample.CompactCubes :=
  propLogic0 _ _ fact65 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CompactCubes)))
theorem fact88 : LocallyCompactSpace TopologyByExample.CompactCubes :=
  propLogic1 _ _ _ fact86 fact87 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.CompactCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition89 : Nonempty TopologyByExample.CompactCubes := by
  have h151 : Nonempty TopologyByExample.CompactCubes := inferInstance
  exact h151
theorem fact90 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CompactCubes) :=
  have _h152 : Nonempty TopologyByExample.CompactCubes := condition89
  propLogic14 _ _ fact87 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.CompactCubes)))
theorem fact91 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_punctiformSpace
theorem fact92 : ¬(TopologyByExample.RigidSpace TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_rigidSpace
theorem fact93 : T2Space TopologyByExample.CompactCubes := TopologyByExample.CompactCubes.t2Space
theorem fact94 : T1Space TopologyByExample.CompactCubes :=
  propLogic3 _ _ fact93 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CompactCubes)))
theorem fact95 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CompactCubes) := TopologyByExample.PolishSpaces.compactCubes_not_totallyPathDisconnected
theorem fact96 : ¬(TotallyDisconnectedSpace TopologyByExample.CompactCubes) :=
  propLogic6 _ _ fact95 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.CompactCubes)))
theorem fact97 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CompactCubes) :=
  propLogic16 _ _ _ fact94 fact96 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.CompactCubes)))
theorem fact98 : TopologicalSpace.SeparableSpace TopologyByExample.CompactCubes :=
  propLogic0 _ _ fact83 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CompactCubes)))
theorem fact99 : SigmaCompactSpace TopologyByExample.CompactCubes :=
  propLogic0 _ _ fact65 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CompactCubes)))
theorem fact100 : ¬(TotallySeparatedSpace TopologyByExample.CompactCubes) :=
  propLogic7 _ _ fact96 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CompactCubes)))
theorem fact101 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.CompactCubes :=
  propLogic33 _ _ _ _ fact83 fact69 fact73 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.CompactCubes)))
theorem fact102 : ¬(ZeroDimensionalSpace TopologyByExample.CompactCubes) :=
  propLogic39 _ _ _ fact84 fact75 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.CompactCubes)))
theorem fact103 : CompactSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact104 : CompactSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic19 _ _ fact103 («conditional_rule.countable-power-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact105 : TopologicalSpace.MetrizableSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact106 : WeaklyLocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact103 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact107 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic1 _ _ _ fact105 fact106 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact108 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic19 _ _ fact107 («conditional_rule.countable-power-completely-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact109 : TopologicalSpace.MetrizableSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic19 _ _ fact105 («conditional_rule.countable-power-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact110 : PerfectlyNormalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic0 _ _ fact109 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact111 : CompletelyNormalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic3 _ _ fact110 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact112 : SecondCountableTopology TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact113 : SecondCountableTopology (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic19 _ _ fact112 («conditional_rule.countable-power-second-countable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact114 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) := TopologyByExample.OpenProblemSpaceProperties.countablePower_pseudoArc_not_weaklyInfiniteDimensional
theorem fact115 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic49 _ _ _ _ fact113 fact111 fact114 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact116 : T2Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact105 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact117 : T2Space (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic19 _ _ fact116 («conditional_rule.countable-power-t2» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact118 : NormalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic13 _ _ _ fact104 fact117 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact119 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic21 _ _ _ fact118 fact114 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact120 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic6 _ _ fact119 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact121 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PolishSpaces.pseudoArc_not_hasCountableDispersionSet
theorem fact122 : ¬(TotallyDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic7 _ _ fact121 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact123 : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic52 _ _ _ fact122 («conditional_rule.countable-power-not-cds-of-not-td» (X := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition124 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := by
  have h203 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h203
theorem fact125 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  have _h204 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition124
  propLogic53 _ _ («conditional_rule.countable-power-nontrivial-clauses» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact126 : RegularSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact105 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact127 : LocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic1 _ _ _ fact126 fact106 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact128 : LocallyCompactSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic27 _ _ _ fact127 fact103 («conditional_rule.countable-power-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact129 : ¬(TopologyByExample.RigidSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  have _h213 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition124
  propLogic55 _ _ («conditional_rule.countable-power-nontrivial-clauses» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact130 : TopologicalSpace.SeparableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact112 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact131 : TopologicalSpace.SeparableSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic19 _ _ fact130 («conditional_rule.countable-power-separable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact132 : SigmaCompactSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic29 _ _ fact103 («conditional_rule.countable-power-sigma-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact133 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PseudoArcConstruction.totallyPathDisconnectedSpace
theorem fact134 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic19 _ _ fact133 («conditional_rule.countable-power-totally-path-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact135 : ¬(LocallyCompactSpace TopologyByExample.DiscreteRationalExtension) := TopologyByExample.PolishSpaces.discreteRationalExtension_not_locallyCompact
theorem fact136 : ¬(AlexandrovDiscrete TopologyByExample.DiscreteRationalExtension) :=
  propLogic6 _ _ fact135 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact137 : ¬(SigmaCompactSpace TopologyByExample.DiscreteRationalExtension) := TopologyByExample.DiscreteRationalExtension.not_sigmaCompactSpace
theorem fact138 : ¬(CompactSpace TopologyByExample.DiscreteRationalExtension) :=
  propLogic6 _ _ fact137 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact139 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.DiscreteRationalExtension) := TopologyByExample.HomeoGroups.discreteRationalExtension_not_compactOpenHomeoGroup
theorem fact140 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.DiscreteRationalExtension := TopologyByExample.DiscreteRationalExtension.isCompletelyMetrizableSpace
theorem fact141 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DiscreteRationalExtension) := TopologyByExample.PolishSpaces.discreteRationalExtension_not_countableDenseHomogeneous
theorem fact142 : ZeroDimensionalSpace TopologyByExample.DiscreteRationalExtension := TopologyByExample.DiscreteRationalExtension.zeroDimensionalSpace
theorem fact143 : TopologyByExample.CountableDimensionalSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic3 _ _ fact142 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact144 : SecondCountableTopology TopologyByExample.DiscreteRationalExtension := TopologyByExample.DiscreteRationalExtension.secondCountableTopology
theorem fact145 : LindelofSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic3 _ _ fact144 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact146 : TopologyByExample.DimAtMostOneSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic1 _ _ _ fact145 fact142 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact147 : ¬(DiscreteTopology TopologyByExample.DiscreteRationalExtension) :=
  propLogic7 _ _ fact139 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact148 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic0 _ _ fact146 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact149 : TopologyByExample.HasIsolatedPoint TopologyByExample.DiscreteRationalExtension := TopologyByExample.PolishSpaces.discreteRationalExtension_hasIsolatedPoint
theorem fact150 : ¬(LocallyConnectedSpace TopologyByExample.DiscreteRationalExtension) :=
  propLogic105 _ _ _ fact142 fact136 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact151 : TopologicalSpace.MetrizableSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic0 _ _ fact140 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact152 : ParacompactSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic0 _ _ fact151 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact153 : T2Space TopologyByExample.DiscreteRationalExtension :=
  propLogic0 _ _ fact151 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact154 : NormalSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic1 _ _ _ fact152 fact153 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact155 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.DiscreteRationalExtension) := TopologyByExample.PolishSpaces.discreteRationalExtension_not_nowhereLocallyCompact
theorem fact156 : ¬(TopologyByExample.RigidSpace TopologyByExample.DiscreteRationalExtension) := TopologyByExample.PolishSpaces.discreteRationalExtension_not_rigid
theorem fact157 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.DiscreteRationalExtension) :=
  propLogic21 _ _ _ fact144 fact137 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact158 : TopologicalSpace.SeparableSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic0 _ _ fact144 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact159 : T1Space TopologyByExample.DiscreteRationalExtension :=
  propLogic3 _ _ fact153 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact160 : T0Space TopologyByExample.DiscreteRationalExtension :=
  propLogic3 _ _ fact159 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact161 : TotallySeparatedSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic34 _ _ _ fact142 fact160 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact162 : TotallyDisconnectedSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic3 _ _ fact161 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact163 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic17 _ _ _ fact154 fact148 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact164 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact165 : Finite Bool :=
  have h263 : Finite Bool := inferInstance
  let : Finite Bool := h263
  (by
    let X := Bool
    let h_finite := h263
    exact (inferInstance))
theorem fact166 : AlexandrovDiscrete Bool :=
  propLogic3 _ _ fact165 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Bool)))
theorem fact167 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact168 : ¬(Subsingleton Bool) :=
  have h269 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h269
  (by
    let X := Bool
    let h_nontrivial := h269
    exact (not_subsingleton X))
theorem fact169 : ¬(PreconnectedSpace Bool) :=
  propLogic21 _ _ _ fact167 fact168 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact170 : ¬(TopologyByExample.BiconnectedSpace Bool) :=
  propLogic6 _ _ fact169 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (Bool)))
theorem fact171 : TopologyByExample.BihomogeneousSpace Bool :=
  propLogic0 _ _ fact164 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Bool)))
theorem fact172 : CompactSpace Bool :=
  propLogic3 _ _ fact165 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact173 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic3 _ _ fact167 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem fact174 : CompletelyRegularSpace Bool :=
  propLogic0 _ _ fact164 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (Bool)))
theorem fact175 : ¬(TopologyByExample.PathPreconnectedSpace Bool) :=
  propLogic7 _ _ fact169 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Bool)))
theorem fact176 : ¬(ContractibleSpace Bool) :=
  propLogic6 _ _ fact175 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (Bool)))
theorem fact177 : Countable Bool :=
  propLogic3 _ _ fact165 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Bool)))
theorem fact178 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic3 _ _ fact167 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact179 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact180 : TopologyByExample.CountableDimensionalSpace Bool :=
  propLogic3 _ _ fact179 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (Bool)))
theorem fact181 : TopologyByExample.DimAtMostOneSpace Bool :=
  propLogic3 _ _ fact179 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (Bool)))
theorem fact182 : TopologyByExample.FiniteDimensionalSpace Bool :=
  propLogic0 _ _ fact181 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Bool)))
theorem fact183 : ¬(TopologyByExample.FixedPointProperty Bool) :=
  propLogic10 _ _ _ fact164 fact168 (fun _ _ ↦ «conditional_rule.admits-topological-group-structure-fixed-point-property-implies-subsingleton» (X := (Bool)))
theorem fact184 : TopologyByExample.FullyT4Space Bool :=
  propLogic0 _ _ fact167 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (Bool)))
theorem fact185 : TopologyByExample.HasCountableDispersionSet Bool :=
  propLogic0 _ _ fact179 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (Bool)))
theorem fact186 : ¬(TopologyByExample.HasDispersionPoint Bool) :=
  propLogic7 _ _ fact170 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (Bool)))
theorem fact187 : TopologyByExample.ScatteredSpace Bool :=
  propLogic0 _ _ fact167 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact188 : TopologyByExample.HasIsolatedPoint Bool :=
  propLogic37 _ _ _ fact187 fact164 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (Bool)) (h2 := h2))
theorem fact189 : ¬(TopologyByExample.HomeomorphismFixedPointProperty Bool) :=
  propLogic10 _ _ _ fact167 fact168 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Bool)))
theorem fact190 : TopologyByExample.HomogeneousSpace Bool :=
  propLogic0 _ _ fact171 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact191 : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h311 : (DiscreteTopology Bool) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) := by
      clear * -
      let X : Type _ := Bool
      intro h1
      let : DiscreteTopology Bool := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder)
    have h310 : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder := propLogic0 (DiscreteTopology Bool) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) fact167 h311
    exact h310
theorem fact192 : LocallyCompactSpace Bool :=
  propLogic0 _ _ fact166 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Bool)))
theorem fact193 : LocallyConnectedSpace Bool :=
  propLogic0 _ _ fact167 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (Bool)))
theorem fact194 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic0 _ _ fact167 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact195 : NormalSpace Bool :=
  propLogic0 _ _ fact184 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (Bool)))
theorem fact196 : WeaklyLocallyCompactSpace Bool :=
  propLogic0 _ _ fact167 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition197 : Nonempty Bool := by
  have h324 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h324
  have h323 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h324
    exact (inferInstance))
  exact h323
theorem fact198 : ¬(TopologyByExample.NowhereLocallyCompactSpace Bool) :=
  have _h325 : Nonempty Bool := condition197
  propLogic14 _ _ fact196 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (Bool)))
theorem fact199 : TotallyDisconnectedSpace Bool :=
  propLogic30 _ _ _ _ fact172 fact179 fact178 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact200 : TopologyByExample.PunctiformSpace Bool :=
  propLogic3 _ _ fact199 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (Bool)))
theorem fact201 : RegularSpace Bool :=
  propLogic0 _ _ fact174 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Bool)))
theorem fact202 : ¬(TopologyByExample.RigidSpace Bool) :=
  propLogic106 _ _ _ fact189 fact164 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-not-admits-group» (X := (Bool)) (h2 := h2))
theorem fact203 : SecondCountableTopology Bool :=
  propLogic0 _ _ fact179 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact204 : TopologicalSpace.SeparableSpace Bool :=
  propLogic0 _ _ fact203 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact205 : SigmaCompactSpace Bool :=
  propLogic0 _ _ fact172 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Bool)))
theorem fact206 : TopologyByExample.StronglyTwoHomogeneousSpace Bool :=
  propLogic0 _ _ fact167 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (Bool)))
theorem fact207 : T2Space Bool :=
  propLogic0 _ _ fact194 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact208 : T1Space Bool :=
  propLogic3 _ _ fact207 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact209 : TopologyByExample.TotallyPathDisconnectedSpace Bool :=
  propLogic0 _ _ fact199 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Bool)))
theorem fact210 : TotallySeparatedSpace Bool :=
  propLogic32 _ _ _ fact206 fact169 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (Bool)) (h2 := h2))
theorem fact211 : TopologyByExample.WeaklyInfiniteDimensionalSpace Bool :=
  propLogic17 _ _ _ fact195 fact182 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (Bool)))
theorem fact212 : ZeroDimensionalSpace Bool :=
  propLogic0 _ _ fact167 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact213 : ¬(LocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_locallyCompact
theorem fact214 : ¬(AlexandrovDiscrete TopologyByExample.MetricFan) :=
  propLogic6 _ _ fact213 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.MetricFan)))
theorem fact215 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.MetricFan := TopologyByExample.MetricFan.instAlmostDiscreteSpace
theorem fact216 : Countable TopologyByExample.MetricFan := inferInstance
theorem fact217 : Cardinal.mk TopologyByExample.MetricFan < Cardinal.continuum :=
  propLogic3 _ _ fact216 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.MetricFan)))
theorem fact218 : ¬(WeaklyLocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.MetricFan.not_weaklyLocallyCompactSpace
theorem fact219 : ¬(CompactSpace TopologyByExample.MetricFan) :=
  propLogic6 _ _ fact218 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.MetricFan)))
theorem fact220 : TopologyByExample.ScatteredSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact215 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.MetricFan)))
theorem fact221 : TopologicalSpace.MetrizableSpace TopologyByExample.MetricFan := inferInstance
theorem fact222 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.MetricFan :=
  propLogic60 _ _ _ fact220 fact221 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-completely-metrizable» (X := (TopologyByExample.MetricFan)))
theorem fact223 : CompletelyNormalSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact215 (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (TopologyByExample.MetricFan)))
theorem fact224 : ZeroDimensionalSpace TopologyByExample.MetricFan :=
  propLogic17 _ _ _ fact220 fact221 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.MetricFan)))
theorem fact225 : ¬(IndiscreteTopology TopologyByExample.MetricFan) :=
  propLogic7 _ _ fact219 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.MetricFan)))
theorem fact226 : ¬(PreconnectedSpace TopologyByExample.MetricFan) :=
  propLogic42 _ _ _ fact224 fact225 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.MetricFan)))
theorem fact227 : TopologyByExample.CountableDimensionalSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact216 (fun _ ↦ «conditional_rule.countable-implies-countable-dimensional» (X := (TopologyByExample.MetricFan)))
theorem fact228 : PerfectlyNormalSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact221 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.MetricFan)))
theorem fact229 : TopologyByExample.CountablyParacompactSpace TopologyByExample.MetricFan :=
  propLogic3 _ _ fact228 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.MetricFan)))
theorem fact230 : NormalSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact223 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.MetricFan)))
theorem fact231 : TopologyByExample.DimAtMostOneSpace TopologyByExample.MetricFan :=
  propLogic34 _ _ _ fact230 fact217 (fun _ h2 ↦ «conditional_rule.normal-less-than-continuum-implies-dim-at-most-one» (X := (TopologyByExample.MetricFan)) (h2 := h2))
theorem fact232 : ¬(DiscreteTopology TopologyByExample.MetricFan) :=
  propLogic6 _ _ fact218 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.MetricFan)))
theorem fact233 : FirstCountableTopology TopologyByExample.MetricFan :=
  propLogic3 _ _ fact221 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.MetricFan)))
theorem fact234 : SecondCountableTopology TopologyByExample.MetricFan :=
  propLogic38 _ _ _ fact216 fact233 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.MetricFan)))
theorem fact235 : T2Space TopologyByExample.MetricFan :=
  propLogic0 _ _ fact221 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.MetricFan)))
theorem fact236 : T1Space TopologyByExample.MetricFan :=
  propLogic3 _ _ fact235 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MetricFan)))
theorem fact237 : TopologyByExample.EmbeddableInRealLine TopologyByExample.MetricFan :=
  propLogic63 _ _ _ _ fact224 fact234 fact236 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.MetricFan)))
theorem fact238 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact231 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.MetricFan)))
theorem fact239 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.MetricFan) :=
  propLogic7 _ _ fact226 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.MetricFan)))
theorem fact240 : TopologyByExample.HasCountableDispersionSet TopologyByExample.MetricFan :=
  propLogic0 _ _ fact216 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.MetricFan)))
theorem fact241 : TopologyByExample.HasIsolatedPoint TopologyByExample.MetricFan := TopologyByExample.PolishSpaces.metricFan_hasIsolatedPoint
theorem fact242 : LindelofSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact216 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact243 : ∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h404 : (ZeroDimensionalSpace TopologyByExample.MetricFan) → (SecondCountableTopology TopologyByExample.MetricFan) → (T1Space TopologyByExample.MetricFan) → (∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder) := by
      clear * -
      let X : Type _ := TopologyByExample.MetricFan
      intro h1 h2 h3
      let : ZeroDimensionalSpace TopologyByExample.MetricFan := h1
      let : SecondCountableTopology TopologyByExample.MetricFan := h2
      let : T1Space TopologyByExample.MetricFan := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder)
    have h403 : ∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder := propLogic63 (∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder) (SecondCountableTopology TopologyByExample.MetricFan) (T1Space TopologyByExample.MetricFan) (ZeroDimensionalSpace TopologyByExample.MetricFan) fact224 fact234 fact236 h404
    exact h403
theorem fact244 : ¬(LocallyConnectedSpace TopologyByExample.MetricFan) :=
  propLogic105 _ _ _ fact224 fact214 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (TopologyByExample.MetricFan)))
theorem fact245 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_nowhereLocallyCompact
theorem fact246 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.MetricFan) :=
  propLogic7 _ _ fact226 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.MetricFan)))
theorem fact247 : TotallyDisconnectedSpace TopologyByExample.MetricFan :=
  propLogic38 _ _ _ fact220 fact236 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.MetricFan)))
theorem fact248 : TopologyByExample.PunctiformSpace TopologyByExample.MetricFan :=
  propLogic3 _ _ fact247 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (TopologyByExample.MetricFan)))
theorem fact249 : RegularSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact221 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.MetricFan)))
theorem fact250 : ¬(TopologyByExample.RigidSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_rigid
theorem fact251 : TopologicalSpace.SeparableSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact216 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.MetricFan)))
theorem fact252 : SigmaCompactSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact216 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.MetricFan)))
theorem fact253 : T0Space TopologyByExample.MetricFan :=
  propLogic0 _ _ fact220 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.MetricFan)))
theorem fact254 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MetricFan :=
  propLogic38 _ _ _ fact216 fact236 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.MetricFan)))
theorem fact255 : TotallySeparatedSpace TopologyByExample.MetricFan :=
  propLogic34 _ _ _ fact224 fact253 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.MetricFan)))
theorem fact256 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.MetricFan :=
  propLogic33 _ _ _ _ fact234 fact223 fact227 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.MetricFan)))
theorem fact257 : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
theorem fact258 : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
theorem fact259 : CompactSpace Unit :=
  propLogic60 _ _ _ fact257 fact258 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (Unit)))
theorem fact260 : Subsingleton Unit := inferInstance
theorem fact261 : DiscreteTopology Unit :=
  propLogic3 _ _ fact260 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Unit)))
theorem fact262 : TopologicalSpace.IsCompletelyMetrizableSpace Unit :=
  propLogic3 _ _ fact261 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Unit)))
theorem fact263 : TopologyByExample.CountableDenseHomogeneousSpace Unit :=
  propLogic3 _ _ fact261 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Unit)))
theorem fact264 : TopologyByExample.CountableDimensionalSpace Unit :=
  propLogic3 _ _ fact258 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (Unit)))
theorem fact265 : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
theorem fact266 : TopologyByExample.DimAtMostOneSpace Unit :=
  propLogic3 _ _ fact258 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (Unit)))
theorem fact267 : TopologyByExample.FiniteDimensionalSpace Unit :=
  propLogic0 _ _ fact266 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Unit)))
theorem fact268 : TopologyByExample.HasCountableDispersionSet Unit :=
  propLogic0 _ _ fact258 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition269 : Nonempty Unit := by
  have h444 : Nonempty Unit := inferInstance
  exact h444
theorem fact270 : TopologyByExample.HasIsolatedPoint Unit :=
  have _h445 : Nonempty Unit := condition269
  propLogic3 _ _ fact260 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (Unit)))
theorem fact271 : LocallyCompactSpace Unit :=
  propLogic17 _ _ _ fact265 fact259 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (Unit)))
theorem fact272 : LocallyConnectedSpace Unit :=
  propLogic0 _ _ fact265 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Unit)))
theorem fact273 : T2Space Unit :=
  propLogic0 _ _ fact265 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (Unit)))
theorem fact274 : NormalSpace Unit :=
  propLogic13 _ _ _ fact259 fact273 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (Unit)))
theorem fact275 : ¬(TopologyByExample.NowhereLocallyCompactSpace Unit) :=
  propLogic107 _ _ fact270 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (Unit)))
theorem fact276 : TopologyByExample.RigidSpace Unit := TopologyByExample.PolishSpaces.rigid_of_subsingleton
theorem fact277 : TopologyByExample.PunctiformSpace Unit :=
  propLogic108 _ _ _ fact258 fact276 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (Unit)) (h2 := h2))
theorem fact278 : SecondCountableTopology Unit :=
  propLogic0 _ _ fact258 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Unit)))
theorem fact279 : TopologicalSpace.SeparableSpace Unit :=
  propLogic0 _ _ fact278 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Unit)))
theorem fact280 : SigmaCompactSpace Unit :=
  propLogic0 _ _ fact259 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Unit)))
theorem fact281 : T1Space Unit :=
  propLogic3 _ _ fact273 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Unit)))
theorem fact282 : TotallyDisconnectedSpace Unit :=
  propLogic38 _ _ _ fact259 fact277 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (Unit)))
theorem fact283 : TopologyByExample.WeaklyInfiniteDimensionalSpace Unit :=
  propLogic17 _ _ _ fact274 fact267 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (Unit)))
theorem fact284 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PseudoArcConstruction.not_biconnected
theorem fact285 : PreconnectedSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact286 : ¬(LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PseudoArcConstruction.not_locallyConnectedSpace
theorem fact287 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic2 _ _ _ _ _ _ fact107 fact130 fact285 fact127 fact286 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact288 : TopologyByExample.DimAtMostOneSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PolishSpaces.pseudoArc_dimAtMostOne
theorem fact289 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact288 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact290 : TopologyByExample.CountableDimensionalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic5 _ _ _ _ fact289 fact112 fact126 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact291 : ¬(DiscreteTopology TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic6 _ _ fact286 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact292 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PolishSpaces.pseudoArc_not_embeddableInRealLine
theorem fact293 : TopologyByExample.HomogeneousSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PolishSpaces.pseudoArc_homogeneous
theorem fact294 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic25 _ _ _ fact293 fact291 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact295 : NormalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic13 _ _ _ fact103 fact116 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition296 : Nonempty TopologyByExample.PseudoArcConstruction.Space := by
  have h484 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h484
theorem fact297 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space) :=
  have _h485 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition296
  propLogic14 _ _ fact106 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact298 : ¬(Subsingleton TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic7 _ _ fact284 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact299 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic109 _ _ _ fact133 fact298 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact300 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic10 _ _ _ fact103 fact122 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact301 : ¬(TopologyByExample.RigidSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic10 _ _ _ fact293 fact298 (fun _ _ ↦ «conditional_rule.homogeneous-rigid-implies-subsingleton» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact302 : T1Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic3 _ _ fact133 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact303 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic16 _ _ _ fact302 fact122 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact304 : SigmaCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact103 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact305 : ¬(TotallySeparatedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic7 _ _ fact122 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact306 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic17 _ _ _ fact295 fact289 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact307 : ¬(ZeroDimensionalSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic18 _ _ _ _ fact112 fact302 fact292 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact308 : ¬(CompactSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic50 _ _ _ fact4 («conditional_rule.sum-compact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact309 : TopologyByExample.EmbeddableInRealLine (OnePoint (ℕ)) :=
  propLogic70 _ _ _ _ _ _ _ _ fact3 fact54 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem fact310 : TopologicalSpace.MetrizableSpace (OnePoint (ℕ)) :=
  propLogic0 _ _ fact309 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-metrizable» (X := (OnePoint (ℕ))))
theorem fact311 : CompactSpace (OnePoint (ℕ)) :=
  propLogic69 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
theorem fact312 : WeaklyLocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic0 _ _ fact311 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint (ℕ))))
theorem fact313 : TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint (ℕ)) :=
  propLogic1 _ _ _ fact310 fact312 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (OnePoint (ℕ))))
theorem fact314 : TopologicalSpace.IsCompletelyMetrizableSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic48 _ _ _ fact313 fact7 («conditional_rule.sum-completely-metrizable» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact315 : TopologyByExample.CountableDimensionalSpace ℕ :=
  propLogic0 _ _ fact54 (fun _ ↦ «conditional_rule.countable-implies-countable-dimensional» (X := (ℕ)))
theorem fact316 : TopologyByExample.CountableDimensionalSpace (OnePoint (ℕ)) :=
  propLogic73 _ _ fact315 («conditional_rule.one-point-compactification-countable-dimensional» (X := (ℕ)))
theorem fact317 : TopologyByExample.CountableDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic48 _ _ _ fact316 fact315 («conditional_rule.sum-countable-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact318 : WeaklyLocallyCompactSpace ℕ :=
  propLogic0 _ _ fact3 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
theorem fact319 : TopologyByExample.DimAtMostOneSpace ℕ :=
  propLogic3 _ _ fact23 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ)))
theorem fact320 : TopologyByExample.DimAtMostOneSpace (OnePoint (ℕ)) :=
  propLogic74 _ _ _ _ fact29 fact318 fact319 («conditional_rule.one-point-compactification-dim-at-most-one» (X := (ℕ)))
theorem fact321 : TopologyByExample.DimAtMostOneSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic48 _ _ _ fact320 fact319 («conditional_rule.sum-dim-at-most-one» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact322 : ¬(DiscreteTopology (OnePoint (ℕ))) :=
  propLogic26 _ _ fact4 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
theorem fact323 : ¬(DiscreteTopology ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic51 _ _ _ fact322 («conditional_rule.sum-discrete» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact324 : TopologyByExample.EmbeddableInRealLine ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic48 _ _ _ fact309 fact23 («conditional_rule.sum-embeddable-in-real-line» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact325 : TopologyByExample.FiniteDimensionalSpace ℕ :=
  propLogic0 _ _ fact319 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ)))
theorem fact326 : TopologyByExample.FiniteDimensionalSpace (OnePoint (ℕ)) :=
  propLogic3 _ _ fact325 (fun _ ↦ «conditional_rule.one-point-compactification-finite-dimensional» (X := (ℕ)))
theorem fact327 : TopologyByExample.FiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic48 _ _ _ fact326 fact325 («conditional_rule.sum-finite-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact328 : TopologyByExample.HasCountableDispersionSet ℕ :=
  propLogic0 _ _ fact54 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (ℕ)))
theorem fact329 : TopologyByExample.HasCountableDispersionSet (OnePoint (ℕ)) :=
  propLogic76 _ _ _ _ _ _ _ _ fact328 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem fact330 : TopologyByExample.HasCountableDispersionSet ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic48 _ _ _ fact329 fact328 («conditional_rule.sum-has-countable-dispersion-set» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact331 : TopologyByExample.AdmitsTopologicalGroupStructure ℕ := TopologyByExample.PolishSpaces.nat_admitsTopologicalGroupStructure
theorem fact332 : TopologyByExample.HasIsolatedPoint ℕ :=
  propLogic37 _ _ _ fact36 fact331 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (ℕ)) (h2 := h2))
theorem fact333 : TopologyByExample.HasIsolatedPoint ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic110 _ _ _ fact332 («conditional_rule.sum-has-isolated-point-clauses» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact334 : ZeroDimensionalSpace (OnePoint (ℕ)) :=
  propLogic81 _ _ _ fact20 fact318 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (ℕ)))
theorem fact335 : ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic48 _ _ _ fact334 fact20 («conditional_rule.sum-zero-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact336 : SecondCountableTopology (OnePoint (ℕ)) :=
  propLogic0 _ _ fact309 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (OnePoint (ℕ))))
theorem fact337 : SecondCountableTopology ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic48 _ _ _ fact336 fact24 («conditional_rule.sum-second-countable» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact338 : T1Space (OnePoint (ℕ)) :=
  propLogic72 _ _ fact30 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
theorem fact339 : T1Space ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic48 _ _ _ fact338 fact30 («conditional_rule.sum-t1» (X := (OnePoint (ℕ))) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact340 : ∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h570 : (ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ))) → (SecondCountableTopology ((OnePoint (ℕ)) ⊕ (ℕ))) → (T1Space ((OnePoint (ℕ)) ⊕ (ℕ))) → (∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder) := by
      clear * -
      let X : Type _ := (OnePoint (ℕ)) ⊕ (ℕ)
      intro h1 h2 h3
      let : ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) := h1
      let : SecondCountableTopology ((OnePoint (ℕ)) ⊕ (ℕ)) := h2
      let : T1Space ((OnePoint (ℕ)) ⊕ (ℕ)) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder)
    have h557 : ∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder := propLogic63 (∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder) (SecondCountableTopology ((OnePoint (ℕ)) ⊕ (ℕ))) (T1Space ((OnePoint (ℕ)) ⊕ (ℕ))) (ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ))) fact335 fact337 fact339 h570
    exact h557
theorem fact341 : TopologyByExample.SoberSpace (OnePoint (ℕ)) :=
  propLogic80 _ _ _ _ _ _ _ _ _ _ fact29 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℕ)))
theorem fact342 : TopologyByExample.KCSpace ℕ :=
  propLogic3 _ _ fact29 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ)))
theorem fact343 : LocallyConnectedSpace ℕ :=
  propLogic0 _ _ fact3 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact344 : LocallyCompactSpace ℕ :=
  propLogic34 _ _ _ fact343 fact23 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (ℕ)))
theorem fact345 : TopologyByExample.CoreCompactSpace ℕ :=
  propLogic3 _ _ fact344 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (ℕ)))
theorem fact346 : TopologyByExample.CoreCompactSpace (OnePoint (ℕ)) :=
  propLogic71 _ _ _ _ fact342 fact345 («conditional_rule.one-point-compactification-core-compact» (X := (ℕ)))
theorem fact347 : LocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic34 _ _ _ fact341 fact346 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (OnePoint (ℕ))))
theorem fact348 : LocallyCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic48 _ _ _ fact347 fact344 («conditional_rule.sum-locally-compact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact349 : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic72 _ _ fact60 («conditional_rule.one-point-compactification-totally-path-disconnected» (X := (ℕ)))
theorem fact350 : ¬(LocallyPathConnectedSpace (OnePoint (ℕ))) :=
  propLogic25 _ _ _ fact349 fact322 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (OnePoint (ℕ))))
theorem fact351 : ¬(LocallyConnectedSpace (OnePoint (ℕ))) :=
  propLogic42 _ _ _ fact334 fact350 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (OnePoint (ℕ))))
theorem fact352 : ¬(LocallyConnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic51 _ _ _ fact351 («conditional_rule.sum-locally-connected» (X := (OnePoint (ℕ))) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition353 : Nonempty ℕ := by
  have h598 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h598
  have h597 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h598
    exact (inferInstance))
  exact h597
theorem fact354 : ¬(TopologyByExample.NowhereLocallyCompactSpace ℕ) :=
  have _h599 : Nonempty ℕ := condition353
  propLogic14 _ _ fact318 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (ℕ)))
theorem fact355 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic50 _ _ _ fact354 («conditional_rule.sum-nowhere-locally-compact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact356 : TopologyByExample.ScatteredSpace (OnePoint (ℕ)) :=
  propLogic72 _ _ fact36 («conditional_rule.one-point-compactification-scattered» (X := (ℕ)))
theorem fact357 : TotallyDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic38 _ _ _ fact356 fact338 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (ℕ))))
theorem fact358 : TopologyByExample.PunctiformSpace (OnePoint (ℕ)) :=
  propLogic3 _ _ fact357 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (OnePoint (ℕ))))
theorem fact359 : TopologyByExample.PunctiformSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic48 _ _ _ fact358 fact50 («conditional_rule.sum-punctiform» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact360 : TopologyByExample.ScatteredSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic48 _ _ _ fact356 fact36 («conditional_rule.sum-scattered» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact361 : TopologicalSpace.SeparableSpace (OnePoint (ℕ)) :=
  propLogic72 _ _ fact55 («conditional_rule.one-point-compactification-separable» (X := (ℕ)))
theorem fact362 : TopologicalSpace.SeparableSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic48 _ _ _ fact361 fact55 («conditional_rule.sum-separable» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact363 : SigmaCompactSpace (OnePoint (ℕ)) :=
  propLogic0 _ _ fact311 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (OnePoint (ℕ))))
theorem fact364 : SigmaCompactSpace ℕ :=
  propLogic0 _ _ fact54 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ)))
theorem fact365 : SigmaCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic48 _ _ _ fact363 fact364 («conditional_rule.sum-sigma-compact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact366 : TotallyDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic48 _ _ _ fact357 fact39 («conditional_rule.sum-totally-disconnected» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact367 : TopologyByExample.TotallyPathDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic48 _ _ _ fact349 fact60 («conditional_rule.sum-totally-path-disconnected» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact368 : T0Space (OnePoint (ℕ)) :=
  propLogic72 _ _ fact37 («conditional_rule.one-point-compactification-t0» (X := (ℕ)))
theorem fact369 : TotallySeparatedSpace (OnePoint (ℕ)) :=
  propLogic34 _ _ _ fact334 fact368 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (OnePoint (ℕ))))
theorem fact370 : TotallySeparatedSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic48 _ _ _ fact369 fact38 («conditional_rule.sum-totally-separated» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact371 : TopologyByExample.FullyT4Space ℕ :=
  propLogic0 _ _ fact3 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (ℕ)))
theorem fact372 : NormalSpace ℕ :=
  propLogic0 _ _ fact371 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (ℕ)))
theorem fact373 : TopologyByExample.WeaklyInfiniteDimensionalSpace ℕ :=
  propLogic17 _ _ _ fact372 fact325 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (ℕ)))
theorem fact374 : TopologyByExample.WeaklyInfiniteDimensionalSpace (OnePoint (ℕ)) :=
  propLogic86 _ _ _ _ fact29 fact318 fact373 («conditional_rule.one-point-compactification-weakly-infinite-dimensional» (X := (ℕ)))
theorem fact375 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic48 _ _ _ fact374 fact373 («conditional_rule.sum-weakly-infinite-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition376 : Nonempty (ℕ → Bool) := by
  have h644 : Nonempty (ℕ → Bool) := inferInstance
  exact h644
theorem fact377 : ¬(CompactSpace ((ℕ → Bool) × (ℕ))) :=
  have _h645 : Nonempty (ℕ → Bool) := condition376
  have _h646 : Nonempty ℕ := condition353
  propLogic57 _ _ _ fact4 («conditional_rule.product-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact378 : ¬(CompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic51 _ _ _ fact377 («conditional_rule.sum-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact379 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic19 _ _ fact173 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
theorem fact380 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic60 _ _ _ fact379 fact7 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact381 : TopologicalSpace.IsCompletelyMetrizableSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic48 _ _ _ fact380 fact107 («conditional_rule.sum-completely-metrizable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact382 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic0 _ _ fact190 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
theorem fact383 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic20 _ _ fact168 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact384 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic25 _ _ _ fact382 fact383 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
theorem fact385 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (ℕ))) :=
  propLogic61 _ _ _ fact384 («conditional_rule.product-has-isolated-point» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact386 : ¬(TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic54 _ _ _ fact385 fact294 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact387 : LocallyCompactSpace (ℕ → Bool) :=
  propLogic27 _ _ _ fact192 fact172 («conditional_rule.countable-power-locally-compact» (X := (Bool)))
theorem fact388 : LocallyCompactSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic60 _ _ _ fact387 fact344 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact389 : LocallyCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic48 _ _ _ fact388 fact127 («conditional_rule.sum-locally-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact390 : SecondCountableTopology (ℕ → Bool) :=
  propLogic19 _ _ fact203 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact391 : SecondCountableTopology ((ℕ → Bool) × (ℕ)) :=
  propLogic60 _ _ _ fact390 fact24 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact392 : SecondCountableTopology (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic48 _ _ _ fact391 fact112 («conditional_rule.sum-second-countable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact393 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic19 _ _ fact204 («conditional_rule.countable-power-separable» (X := (Bool)))
theorem fact394 : TopologicalSpace.SeparableSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic60 _ _ _ fact393 fact55 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact395 : TopologicalSpace.SeparableSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic48 _ _ _ fact394 fact130 («conditional_rule.sum-separable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact396 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic29 _ _ fact172 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
theorem fact397 : SigmaCompactSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic60 _ _ _ fact396 fact364 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact398 : SigmaCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic48 _ _ _ fact397 fact304 («conditional_rule.sum-sigma-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact399 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool) :=
  propLogic19 _ _ fact209 («conditional_rule.countable-power-totally-path-disconnected» (X := (Bool)))
theorem fact400 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic60 _ _ _ fact399 fact60 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact401 : TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic48 _ _ _ fact400 fact133 («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact402 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
theorem fact403 : CompactSpace (unitInterval ⊕ unitInterval) :=
  propLogic45 _ _ fact402 fact402 («conditional_rule.sum-compact» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact404 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
theorem fact405 : WeaklyLocallyCompactSpace unitInterval :=
  propLogic0 _ _ fact402 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (unitInterval)))
theorem fact406 : TopologicalSpace.IsCompletelyMetrizableSpace unitInterval :=
  propLogic1 _ _ _ fact404 fact405 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (unitInterval)))
theorem fact407 : TopologicalSpace.IsCompletelyMetrizableSpace (unitInterval ⊕ unitInterval) :=
  propLogic45 _ _ fact406 fact406 («conditional_rule.sum-completely-metrizable» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact408 : TopologyByExample.EmbeddableInRealLine unitInterval := TopologyByExample.PolishSpaces.unitInterval_embeddableInRealLine
theorem fact409 : TopologyByExample.CountableDimensionalSpace unitInterval :=
  propLogic3 _ _ fact408 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (unitInterval)))
theorem fact410 : TopologyByExample.CountableDimensionalSpace (unitInterval ⊕ unitInterval) :=
  propLogic45 _ _ fact409 fact409 («conditional_rule.sum-countable-dimensional» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact411 : TopologyByExample.DimAtMostOneSpace unitInterval := TopologyByExample.PolishSpaces.unitInterval_dimAtMostOne
theorem fact412 : TopologyByExample.DimAtMostOneSpace (unitInterval ⊕ unitInterval) :=
  propLogic45 _ _ fact411 fact411 («conditional_rule.sum-dim-at-most-one» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact413 : TopologyByExample.EmbeddableInRealLine (unitInterval ⊕ unitInterval) :=
  propLogic45 _ _ fact408 fact408 («conditional_rule.sum-embeddable-in-real-line» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact414 : TopologyByExample.FiniteDimensionalSpace unitInterval :=
  propLogic0 _ _ fact411 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (unitInterval)))
theorem fact415 : TopologyByExample.FiniteDimensionalSpace (unitInterval ⊕ unitInterval) :=
  propLogic45 _ _ fact414 fact414 («conditional_rule.sum-finite-dimensional» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact416 : TopologyByExample.HasCountableDispersionSet unitInterval :=
  propLogic0 _ _ fact408 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (unitInterval)))
theorem fact417 : TopologyByExample.HasCountableDispersionSet (unitInterval ⊕ unitInterval) :=
  propLogic45 _ _ fact416 fact416 («conditional_rule.sum-has-countable-dispersion-set» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact418 : TopologyByExample.FixedPointProperty unitInterval := TopologyByExample.PolishSpaces.unitInterval_fixedPointProperty
theorem fact419 : PreconnectedSpace unitInterval :=
  propLogic3 _ _ fact418 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (unitInterval)))
theorem fact420 : T2Space unitInterval :=
  propLogic0 _ _ fact404 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
theorem fact421 : T1Space unitInterval :=
  propLogic3 _ _ fact420 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (unitInterval)))
theorem fact422 : ¬(TopologyByExample.AbelianHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_abelian
theorem fact423 : ¬(Subsingleton unitInterval) :=
  propLogic7 _ _ fact422 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (unitInterval)))
theorem fact424 : ¬(TopologyByExample.HasIsolatedPoint unitInterval) :=
  propLogic8 _ _ _ _ fact419 fact421 fact423 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (unitInterval)))
theorem fact425 : ¬(TopologyByExample.HasIsolatedPoint (unitInterval ⊕ unitInterval)) :=
  propLogic46 _ _ fact424 fact424 («conditional_rule.sum-has-isolated-point-clauses» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact426 : ∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder := TopologyByExample.CompactHausdorff.unitInterval_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact427 : ∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h732 : (((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder))) := by
      clear * -
      let X : Type _ := unitInterval
      let Y : Type _ := unitInterval
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)))
    have h731 : ∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder := propLogic111 (CompactSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) fact402 fact402 fact426 fact426 h732
    exact h731
theorem fact428 : TopologyByExample.CWComplexSpace unitInterval := TopologyByExample.CWManifolds.unitInterval_cwComplexSpace
theorem fact429 : LocallyCompactSpace unitInterval :=
  propLogic17 _ _ _ fact428 fact402 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (unitInterval)))
theorem fact430 : LocallyCompactSpace (unitInterval ⊕ unitInterval) :=
  propLogic45 _ _ fact429 fact429 («conditional_rule.sum-locally-compact» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact431 : LocallyConnectedSpace unitInterval :=
  propLogic0 _ _ fact428 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (unitInterval)))
theorem fact432 : LocallyConnectedSpace (unitInterval ⊕ unitInterval) :=
  propLogic45 _ _ fact431 fact431 («conditional_rule.sum-locally-connected» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact433 : ¬(TopologyByExample.HomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_homogeneous
theorem fact434 : ¬(TopologyByExample.OpenOrbitsSpace unitInterval) :=
  propLogic15 _ _ _ fact419 fact433 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (unitInterval)))
theorem fact435 : ¬(TopologyByExample.OpenOrbitsSpace (unitInterval ⊕ unitInterval)) :=
  propLogic44 _ _ fact434 («conditional_rule.sum-open-orbits» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact436 : ¬(TopologyByExample.PunctiformSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_punctiform
theorem fact437 : ¬(TopologyByExample.PunctiformSpace (unitInterval ⊕ unitInterval)) :=
  propLogic44 _ _ fact436 («conditional_rule.sum-punctiform» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact438 : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous
theorem fact439 : TopologicalSpace.SeparableSpace unitInterval :=
  propLogic43 _ _ fact438 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (unitInterval)) (h1 := h1))
theorem fact440 : TopologicalSpace.SeparableSpace (unitInterval ⊕ unitInterval) :=
  propLogic45 _ _ fact439 fact439 («conditional_rule.sum-separable» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact441 : SigmaCompactSpace unitInterval :=
  propLogic0 _ _ fact402 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (unitInterval)))
theorem fact442 : SigmaCompactSpace (unitInterval ⊕ unitInterval) :=
  propLogic45 _ _ fact441 fact441 («conditional_rule.sum-sigma-compact» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact443 : T1Space (unitInterval ⊕ unitInterval) :=
  propLogic45 _ _ fact421 fact421 («conditional_rule.sum-t1» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact444 : ¬(TotallyDisconnectedSpace unitInterval) :=
  propLogic7 _ _ fact436 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (unitInterval)))
theorem fact445 : ¬(TotallyDisconnectedSpace (unitInterval ⊕ unitInterval)) :=
  propLogic44 _ _ fact444 («conditional_rule.sum-totally-disconnected» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact446 : TopologyByExample.LocallyArcConnectedSpace unitInterval := TopologyByExample.locallyArcConnectedSpace_unitInterval
theorem fact447 : LocallyPathConnectedSpace unitInterval :=
  propLogic0 _ _ fact446 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (unitInterval)))
theorem fact448 : ¬(DiscreteTopology unitInterval) :=
  propLogic7 _ _ fact438 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (unitInterval)))
theorem fact449 : ¬(TopologyByExample.TotallyPathDisconnectedSpace unitInterval) :=
  propLogic35 _ _ _ fact447 fact448 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (unitInterval)))
theorem fact450 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (unitInterval ⊕ unitInterval)) :=
  propLogic44 _ _ fact449 («conditional_rule.sum-totally-path-disconnected» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact451 : ¬(TotallySeparatedSpace unitInterval) :=
  propLogic7 _ _ fact444 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (unitInterval)))
theorem fact452 : ¬(TotallySeparatedSpace (unitInterval ⊕ unitInterval)) :=
  propLogic44 _ _ fact451 («conditional_rule.sum-totally-separated» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact453 : SecondCountableTopology unitInterval :=
  propLogic0 _ _ fact408 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact454 : CompletelyNormalSpace unitInterval := by
  first
  | infer_instance
  |
    have h778 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (CompletelyNormalSpace unitInterval) := by
      clear * -
      let X : Type _ := unitInterval
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace unitInterval)
    have h777 : CompletelyNormalSpace unitInterval := propLogic3 (CompletelyNormalSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) fact426 h778
    exact h777
theorem fact455 : TopologyByExample.WeaklyInfiniteDimensionalSpace unitInterval :=
  propLogic33 _ _ _ _ fact453 fact454 fact409 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (unitInterval)))
theorem fact456 : TopologyByExample.WeaklyInfiniteDimensionalSpace (unitInterval ⊕ unitInterval) :=
  propLogic45 _ _ fact455 fact455 («conditional_rule.sum-weakly-infinite-dimensional» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact457 : T0Space unitInterval :=
  propLogic3 _ _ fact421 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (unitInterval)))
theorem fact458 : ¬(ZeroDimensionalSpace unitInterval) :=
  propLogic15 _ _ _ fact457 fact451 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (unitInterval)))
theorem fact459 : ¬(ZeroDimensionalSpace (unitInterval ⊕ unitInterval)) :=
  propLogic44 _ _ fact458 («conditional_rule.sum-zero-dimensional» (X := (unitInterval)) (Y := (unitInterval)))
end TopologyByExample.Slices.PolishSpaces.Witnesses.Shared02
