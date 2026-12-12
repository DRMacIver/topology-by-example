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
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.DisjointCubes
public import TopologyByExample.Spaces.FiniteRealIntervalSums
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.RationalTangentDisc
public import TopologyByExample.Spaces.RealExtensions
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
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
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
public import TopologyByExample.Theorems.PolishSpacesClassic3
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesGlue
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
theorem fact0 : CompactSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact1 : CountablyCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 _ _ fact0 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact2 : TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact3 : RegularSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 _ _ fact2 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact4 : BaireSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic9 _ _ _ fact1 fact3 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact5 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.SineInsertionConstruction.not_biconnected
theorem fact6 : WeaklyLocallyCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 _ _ fact0 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact7 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic9 _ _ _ fact2 fact6 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact8 : PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact9 : SecondCountableTopology TopologyByExample.SineInsertionConstruction.Space := TopologyByExample.SineInsertionConstruction.secondCountableTopology
theorem fact10 : TopologicalSpace.SeparableSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 _ _ fact9 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact11 : LocallyCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic9 _ _ _ fact3 fact6 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact12 : ¬(LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.SineInsertionConstruction.not_locallyConnectedSpace
theorem fact13 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic92 _ _ _ _ _ _ fact7 fact10 fact8 fact11 fact12 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact14 : SigmaCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 _ _ fact0 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact15 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact16 : T1Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic2 _ _ fact15 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact17 : TopologyByExample.HasCountableDispersionSet TopologyByExample.SineInsertionConstruction.Space := TopologyByExample.OpenProblemSpaceProperties.arclessDecomposableContinuum_hasCountableDispersionSet
theorem fact18 : TopologyByExample.DimAtMostOneSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic39 _ _ _ _ _ fact14 fact3 fact16 fact17 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact19 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 _ _ fact18 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact20 : TopologyByExample.CountableDimensionalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic40 _ _ _ _ fact19 fact9 fact3 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact21 : ¬(DiscreteTopology TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic6 _ _ fact12 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact22 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.PolishSpaces.sineInsertion_not_embeddableInRealLine
theorem fact23 : ¬(Subsingleton TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic5 _ _ fact5 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact24 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic41 _ _ _ _ fact8 fact16 fact23 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact25 : T2Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 _ _ fact2 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact26 : ¬(TotallyDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic49 _ _ _ fact8 fact21 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact27 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic22 _ _ _ fact0 fact26 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact28 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic61 _ _ _ _ _ _ _ _ fact25 fact3 fact9 fact4 fact17 fact27 fact12 (fun _ _ _ _ _ _ h7 ↦ «conditional_rule.homogeneous-baire-cds-not-punctiform-implies-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (h7 := h7))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact29 : ¬(∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) := by
  have h42 : (∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) → (PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space) → (LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.SineInsertionConstruction.Space
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space)
  have h41 : ¬(∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) := propLogic46 (PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space) (∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) fact8 fact12 h42
  exact h41
theorem fact30 : NormalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic38 _ _ _ fact0 fact25 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact31 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic60 _ _ _ _ _ fact25 fact4 fact14 fact23 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact32 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic37 _ _ _ fact8 fact28 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact33 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic64 _ _ _ fact16 fact26 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact34 : ¬(TotallySeparatedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic5 _ _ fact26 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact35 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic32 _ _ _ fact30 fact19 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact36 : ¬(ZeroDimensionalSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic43 _ _ _ _ fact9 fact16 fact22 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact37 : CompactSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact38 : CompactSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic3 _ _ fact37 («conditional_rule.countable-power-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact39 : TopologicalSpace.MetrizableSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact40 : WeaklyLocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ fact37 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact41 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic9 _ _ _ fact39 fact40 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact42 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic3 _ _ fact41 («conditional_rule.countable-power-completely-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact43 : TopologicalSpace.MetrizableSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic3 _ _ fact39 («conditional_rule.countable-power-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact44 : PerfectlyNormalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic4 _ _ fact43 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact45 : CompletelyNormalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic2 _ _ fact44 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact46 : SecondCountableTopology TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact47 : SecondCountableTopology (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic3 _ _ fact46 («conditional_rule.countable-power-second-countable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact48 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) := TopologyByExample.OpenProblemSpaceProperties.countablePower_pseudoArc_not_weaklyInfiniteDimensional
theorem fact49 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic51 _ _ _ _ fact47 fact45 fact48 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact50 : T2Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ fact39 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact51 : T2Space (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic3 _ _ fact50 («conditional_rule.countable-power-t2» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact52 : NormalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic38 _ _ _ fact38 fact51 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact53 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic0 _ _ _ fact52 fact48 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact54 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic6 _ _ fact53 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact55 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PolishSpaces.pseudoArc_not_hasCountableDispersionSet
theorem fact56 : ¬(TotallyDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic5 _ _ fact55 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact57 : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic57 _ _ _ fact56 («conditional_rule.countable-power-not-cds-of-not-td» (X := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition58 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := by
  have h90 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h90
theorem fact59 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  have _h91 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition58
  propLogic58 _ _ («conditional_rule.countable-power-nontrivial-clauses» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact60 : RegularSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ fact39 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact61 : LocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic9 _ _ _ fact60 fact40 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact62 : LocallyCompactSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic24 _ _ _ fact61 fact37 («conditional_rule.countable-power-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact63 : ¬(TopologyByExample.RigidSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  have _h100 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition58
  propLogic62 _ _ («conditional_rule.countable-power-nontrivial-clauses» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact64 : TopologicalSpace.SeparableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ fact46 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact65 : TopologicalSpace.SeparableSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic3 _ _ fact64 («conditional_rule.countable-power-separable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact66 : SigmaCompactSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic25 _ _ fact37 («conditional_rule.countable-power-sigma-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact67 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PseudoArcConstruction.totallyPathDisconnectedSpace
theorem fact68 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic3 _ _ fact67 («conditional_rule.countable-power-totally-path-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact69 : ¬(LocallyCompactSpace TopologyByExample.DiscreteRationalExtension) := TopologyByExample.PolishSpaces.discreteRationalExtension_not_locallyCompact
theorem fact70 : ¬(AlexandrovDiscrete TopologyByExample.DiscreteRationalExtension) :=
  propLogic6 _ _ fact69 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact71 : ¬(SigmaCompactSpace TopologyByExample.DiscreteRationalExtension) := TopologyByExample.DiscreteRationalExtension.not_sigmaCompactSpace
theorem fact72 : ¬(CompactSpace TopologyByExample.DiscreteRationalExtension) :=
  propLogic6 _ _ fact71 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact73 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.DiscreteRationalExtension) := TopologyByExample.HomeoGroups.discreteRationalExtension_not_compactOpenHomeoGroup
theorem fact74 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.DiscreteRationalExtension := TopologyByExample.DiscreteRationalExtension.isCompletelyMetrizableSpace
theorem fact75 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DiscreteRationalExtension) := TopologyByExample.PolishSpaces.discreteRationalExtension_not_countableDenseHomogeneous
theorem fact76 : ZeroDimensionalSpace TopologyByExample.DiscreteRationalExtension := TopologyByExample.DiscreteRationalExtension.zeroDimensionalSpace
theorem fact77 : TopologyByExample.CountableDimensionalSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic2 _ _ fact76 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact78 : SecondCountableTopology TopologyByExample.DiscreteRationalExtension := TopologyByExample.DiscreteRationalExtension.secondCountableTopology
theorem fact79 : LindelofSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic2 _ _ fact78 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact80 : TopologyByExample.DimAtMostOneSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic9 _ _ _ fact79 fact76 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact81 : ¬(DiscreteTopology TopologyByExample.DiscreteRationalExtension) :=
  propLogic5 _ _ fact73 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact82 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic4 _ _ fact80 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact83 : TopologyByExample.HasIsolatedPoint TopologyByExample.DiscreteRationalExtension := TopologyByExample.PolishSpaces.discreteRationalExtension_hasIsolatedPoint
theorem fact84 : ¬(LocallyConnectedSpace TopologyByExample.DiscreteRationalExtension) :=
  propLogic93 _ _ _ fact76 fact70 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact85 : TopologicalSpace.MetrizableSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic4 _ _ fact74 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact86 : ParacompactSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic4 _ _ fact85 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact87 : T2Space TopologyByExample.DiscreteRationalExtension :=
  propLogic4 _ _ fact85 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact88 : NormalSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic9 _ _ _ fact86 fact87 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact89 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.DiscreteRationalExtension) := TopologyByExample.PolishSpaces.discreteRationalExtension_not_nowhereLocallyCompact
theorem fact90 : ¬(TopologyByExample.RigidSpace TopologyByExample.DiscreteRationalExtension) := TopologyByExample.PolishSpaces.discreteRationalExtension_not_rigid
theorem fact91 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.DiscreteRationalExtension) :=
  propLogic0 _ _ _ fact78 fact71 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact92 : TopologicalSpace.SeparableSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic4 _ _ fact78 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact93 : T1Space TopologyByExample.DiscreteRationalExtension :=
  propLogic2 _ _ fact87 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact94 : T0Space TopologyByExample.DiscreteRationalExtension :=
  propLogic2 _ _ fact93 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact95 : TotallySeparatedSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic14 _ _ _ fact76 fact94 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact96 : TotallyDisconnectedSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic2 _ _ fact95 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact97 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic32 _ _ _ fact88 fact82 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact98 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.isCompletelyMetrizableSpace
theorem fact99 : BaireSpace TopologyByExample.DisjointCubes :=
  propLogic2 _ _ fact98 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.DisjointCubes)))
theorem fact100 : ¬(CompactSpace TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_compactSpace
theorem fact101 : TopologicalSpace.MetrizableSpace TopologyByExample.DisjointCubes :=
  propLogic4 _ _ fact98 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.DisjointCubes)))
theorem fact102 : PerfectlyNormalSpace TopologyByExample.DisjointCubes :=
  propLogic4 _ _ fact101 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.DisjointCubes)))
theorem fact103 : CompletelyNormalSpace TopologyByExample.DisjointCubes :=
  propLogic2 _ _ fact102 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.DisjointCubes)))
theorem fact104 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DisjointCubes) := TopologyByExample.PolishSpaces.disjointCubes_not_countableDenseHomogeneous
theorem fact105 : TopologyByExample.CountableDimensionalSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.countableDimensionalSpace
theorem fact106 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.DisjointCubes) := TopologyByExample.PolishSpaces.disjointCubes_not_finiteDimensional
theorem fact107 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.DisjointCubes) :=
  propLogic6 _ _ fact106 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.DisjointCubes)))
theorem fact108 : ¬(DiscreteTopology TopologyByExample.DisjointCubes) :=
  propLogic5 _ _ fact104 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (TopologyByExample.DisjointCubes)))
theorem fact109 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_embeddableInRealLine
theorem fact110 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_hasCountableDispersionSet
theorem fact111 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_hasIsolatedPoint
theorem fact112 : SecondCountableTopology TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.secondCountableTopology
theorem fact113 : LindelofSpace TopologyByExample.DisjointCubes :=
  propLogic2 _ _ fact112 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.DisjointCubes)))
theorem fact114 : LocallyCompactSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.locallyCompactSpace
theorem fact115 : LocallyConnectedSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.locallyConnectedSpace
theorem fact116 : LocallyPathConnectedSpace TopologyByExample.DisjointCubes :=
  propLogic18 _ _ _ fact98 fact115 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.DisjointCubes)))
theorem fact117 : T2Space TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.t2Space
theorem fact118 : WeaklyLocallyCompactSpace TopologyByExample.DisjointCubes :=
  propLogic4 _ _ fact114 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.DisjointCubes)))
theorem fact119 : SigmaCompactSpace TopologyByExample.DisjointCubes :=
  propLogic38 _ _ _ fact113 fact118 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.DisjointCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition120 : Nonempty TopologyByExample.DisjointCubes := by
  have h170 : Nonempty TopologyByExample.DisjointCubes := inferInstance
  exact h170
theorem fact121 : ¬(Subsingleton TopologyByExample.DisjointCubes) :=
  have _h171 : Nonempty TopologyByExample.DisjointCubes := condition120
  propLogic5 _ _ fact111 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.DisjointCubes)))
theorem fact122 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.DisjointCubes) :=
  propLogic60 _ _ _ _ _ fact117 fact99 fact119 fact121 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (TopologyByExample.DisjointCubes)))
theorem fact123 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_punctiformSpace
theorem fact124 : ¬(TopologyByExample.RigidSpace TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_rigidSpace
theorem fact125 : T1Space TopologyByExample.DisjointCubes :=
  propLogic2 _ _ fact117 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DisjointCubes)))
theorem fact126 : ¬(TotallyDisconnectedSpace TopologyByExample.DisjointCubes) :=
  propLogic5 _ _ fact110 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.DisjointCubes)))
theorem fact127 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.DisjointCubes) :=
  propLogic64 _ _ _ fact125 fact126 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.DisjointCubes)))
theorem fact128 : TopologicalSpace.SeparableSpace TopologyByExample.DisjointCubes :=
  propLogic4 _ _ fact112 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.DisjointCubes)))
theorem fact129 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DisjointCubes) :=
  propLogic12 _ _ _ fact116 fact108 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.DisjointCubes)))
theorem fact130 : ¬(TotallySeparatedSpace TopologyByExample.DisjointCubes) :=
  propLogic5 _ _ fact126 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DisjointCubes)))
theorem fact131 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.DisjointCubes :=
  propLogic19 _ _ _ _ fact112 fact103 fact105 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.DisjointCubes)))
theorem fact132 : ¬(ZeroDimensionalSpace TopologyByExample.DisjointCubes) :=
  propLogic52 _ _ _ fact113 fact107 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.DisjointCubes)))
theorem fact133 : ¬(LocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_locallyCompact
theorem fact134 : ¬(AlexandrovDiscrete TopologyByExample.MetricFan) :=
  propLogic6 _ _ fact133 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.MetricFan)))
theorem fact135 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.MetricFan := TopologyByExample.MetricFan.instAlmostDiscreteSpace
theorem fact136 : Countable TopologyByExample.MetricFan := inferInstance
theorem fact137 : Cardinal.mk TopologyByExample.MetricFan < Cardinal.continuum :=
  propLogic2 _ _ fact136 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.MetricFan)))
theorem fact138 : ¬(WeaklyLocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.MetricFan.not_weaklyLocallyCompactSpace
theorem fact139 : ¬(CompactSpace TopologyByExample.MetricFan) :=
  propLogic6 _ _ fact138 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.MetricFan)))
theorem fact140 : TopologyByExample.ScatteredSpace TopologyByExample.MetricFan :=
  propLogic4 _ _ fact135 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.MetricFan)))
theorem fact141 : TopologicalSpace.MetrizableSpace TopologyByExample.MetricFan := inferInstance
theorem fact142 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.MetricFan :=
  propLogic68 _ _ _ fact140 fact141 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-completely-metrizable» (X := (TopologyByExample.MetricFan)))
theorem fact143 : CompletelyNormalSpace TopologyByExample.MetricFan :=
  propLogic4 _ _ fact135 (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (TopologyByExample.MetricFan)))
theorem fact144 : ZeroDimensionalSpace TopologyByExample.MetricFan :=
  propLogic32 _ _ _ fact140 fact141 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.MetricFan)))
theorem fact145 : ¬(IndiscreteTopology TopologyByExample.MetricFan) :=
  propLogic5 _ _ fact139 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.MetricFan)))
theorem fact146 : ¬(PreconnectedSpace TopologyByExample.MetricFan) :=
  propLogic94 _ _ _ fact144 fact145 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.MetricFan)))
theorem fact147 : TopologyByExample.CountableDimensionalSpace TopologyByExample.MetricFan :=
  propLogic4 _ _ fact136 (fun _ ↦ «conditional_rule.countable-implies-countable-dimensional» (X := (TopologyByExample.MetricFan)))
theorem fact148 : PerfectlyNormalSpace TopologyByExample.MetricFan :=
  propLogic4 _ _ fact141 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.MetricFan)))
theorem fact149 : TopologyByExample.CountablyParacompactSpace TopologyByExample.MetricFan :=
  propLogic2 _ _ fact148 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.MetricFan)))
theorem fact150 : NormalSpace TopologyByExample.MetricFan :=
  propLogic4 _ _ fact143 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.MetricFan)))
theorem fact151 : TopologyByExample.DimAtMostOneSpace TopologyByExample.MetricFan :=
  propLogic14 _ _ _ fact150 fact137 (fun _ h2 ↦ «conditional_rule.normal-less-than-continuum-implies-dim-at-most-one» (X := (TopologyByExample.MetricFan)) (h2 := h2))
theorem fact152 : ¬(DiscreteTopology TopologyByExample.MetricFan) :=
  propLogic6 _ _ fact138 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.MetricFan)))
theorem fact153 : FirstCountableTopology TopologyByExample.MetricFan :=
  propLogic2 _ _ fact141 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.MetricFan)))
theorem fact154 : SecondCountableTopology TopologyByExample.MetricFan :=
  propLogic18 _ _ _ fact136 fact153 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.MetricFan)))
theorem fact155 : T2Space TopologyByExample.MetricFan :=
  propLogic4 _ _ fact141 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.MetricFan)))
theorem fact156 : T1Space TopologyByExample.MetricFan :=
  propLogic2 _ _ fact155 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MetricFan)))
theorem fact157 : TopologyByExample.EmbeddableInRealLine TopologyByExample.MetricFan :=
  propLogic11 _ _ _ _ fact144 fact154 fact156 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.MetricFan)))
theorem fact158 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.MetricFan :=
  propLogic4 _ _ fact151 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.MetricFan)))
theorem fact159 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.MetricFan) :=
  propLogic5 _ _ fact146 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.MetricFan)))
theorem fact160 : TopologyByExample.HasCountableDispersionSet TopologyByExample.MetricFan :=
  propLogic4 _ _ fact136 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.MetricFan)))
theorem fact161 : TopologyByExample.HasIsolatedPoint TopologyByExample.MetricFan := TopologyByExample.PolishSpaces.metricFan_hasIsolatedPoint
theorem fact162 : LindelofSpace TopologyByExample.MetricFan :=
  propLogic4 _ _ fact136 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact163 : ∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h239 : (ZeroDimensionalSpace TopologyByExample.MetricFan) → (SecondCountableTopology TopologyByExample.MetricFan) → (T1Space TopologyByExample.MetricFan) → (∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder) := by
      clear * -
      let X : Type _ := TopologyByExample.MetricFan
      intro h1 h2 h3
      let : ZeroDimensionalSpace TopologyByExample.MetricFan := h1
      let : SecondCountableTopology TopologyByExample.MetricFan := h2
      let : T1Space TopologyByExample.MetricFan := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder)
    have h238 : ∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder := propLogic11 (∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder) (SecondCountableTopology TopologyByExample.MetricFan) (T1Space TopologyByExample.MetricFan) (ZeroDimensionalSpace TopologyByExample.MetricFan) fact144 fact154 fact156 h239
    exact h238
theorem fact164 : ¬(LocallyConnectedSpace TopologyByExample.MetricFan) :=
  propLogic93 _ _ _ fact144 fact134 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (TopologyByExample.MetricFan)))
theorem fact165 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_nowhereLocallyCompact
theorem fact166 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.MetricFan) :=
  propLogic5 _ _ fact146 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.MetricFan)))
theorem fact167 : TotallyDisconnectedSpace TopologyByExample.MetricFan :=
  propLogic18 _ _ _ fact140 fact156 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.MetricFan)))
theorem fact168 : TopologyByExample.PunctiformSpace TopologyByExample.MetricFan :=
  propLogic2 _ _ fact167 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (TopologyByExample.MetricFan)))
theorem fact169 : RegularSpace TopologyByExample.MetricFan :=
  propLogic4 _ _ fact141 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.MetricFan)))
theorem fact170 : ¬(TopologyByExample.RigidSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_rigid
theorem fact171 : TopologicalSpace.SeparableSpace TopologyByExample.MetricFan :=
  propLogic4 _ _ fact136 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.MetricFan)))
theorem fact172 : SigmaCompactSpace TopologyByExample.MetricFan :=
  propLogic4 _ _ fact136 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.MetricFan)))
theorem fact173 : ¬(Subsingleton TopologyByExample.MetricFan) :=
  propLogic5 _ _ fact152 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.MetricFan)))
theorem fact174 : T0Space TopologyByExample.MetricFan :=
  propLogic4 _ _ fact140 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.MetricFan)))
theorem fact175 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MetricFan :=
  propLogic18 _ _ _ fact136 fact156 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.MetricFan)))
theorem fact176 : TotallySeparatedSpace TopologyByExample.MetricFan :=
  propLogic14 _ _ _ fact144 fact174 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.MetricFan)))
theorem fact177 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.MetricFan :=
  propLogic19 _ _ _ _ fact154 fact143 fact147 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.MetricFan)))
theorem fact178 : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
theorem fact179 : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
theorem fact180 : CompactSpace Unit :=
  propLogic68 _ _ _ fact178 fact179 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (Unit)))
theorem fact181 : Subsingleton Unit := inferInstance
theorem fact182 : DiscreteTopology Unit :=
  propLogic2 _ _ fact181 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Unit)))
theorem fact183 : TopologicalSpace.IsCompletelyMetrizableSpace Unit :=
  propLogic2 _ _ fact182 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Unit)))
theorem fact184 : TopologyByExample.CountableDenseHomogeneousSpace Unit :=
  propLogic2 _ _ fact182 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Unit)))
theorem fact185 : TopologyByExample.CountableDimensionalSpace Unit :=
  propLogic2 _ _ fact179 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (Unit)))
theorem fact186 : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
theorem fact187 : TopologyByExample.DimAtMostOneSpace Unit :=
  propLogic2 _ _ fact179 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (Unit)))
theorem fact188 : TopologyByExample.FiniteDimensionalSpace Unit :=
  propLogic4 _ _ fact187 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Unit)))
theorem fact189 : TopologyByExample.HasCountableDispersionSet Unit :=
  propLogic4 _ _ fact179 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition190 : Nonempty Unit := by
  have h281 : Nonempty Unit := inferInstance
  exact h281
theorem fact191 : TopologyByExample.HasIsolatedPoint Unit :=
  have _h282 : Nonempty Unit := condition190
  propLogic2 _ _ fact181 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (Unit)))
theorem fact192 : LocallyCompactSpace Unit :=
  propLogic32 _ _ _ fact186 fact180 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (Unit)))
theorem fact193 : LocallyConnectedSpace Unit :=
  propLogic4 _ _ fact186 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Unit)))
theorem fact194 : T2Space Unit :=
  propLogic4 _ _ fact186 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (Unit)))
theorem fact195 : NormalSpace Unit :=
  propLogic38 _ _ _ fact180 fact194 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (Unit)))
theorem fact196 : ¬(TopologyByExample.NowhereLocallyCompactSpace Unit) :=
  propLogic31 _ _ fact191 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (Unit)))
theorem fact197 : TopologyByExample.RigidSpace Unit := TopologyByExample.PolishSpaces.rigid_of_subsingleton
theorem fact198 : TopologyByExample.PunctiformSpace Unit :=
  propLogic95 _ _ _ fact179 fact197 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (Unit)) (h2 := h2))
theorem fact199 : SecondCountableTopology Unit :=
  propLogic4 _ _ fact179 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Unit)))
theorem fact200 : TopologicalSpace.SeparableSpace Unit :=
  propLogic4 _ _ fact199 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Unit)))
theorem fact201 : SigmaCompactSpace Unit :=
  propLogic4 _ _ fact180 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Unit)))
theorem fact202 : T1Space Unit :=
  propLogic2 _ _ fact194 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Unit)))
theorem fact203 : TotallyDisconnectedSpace Unit :=
  propLogic18 _ _ _ fact180 fact198 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (Unit)))
theorem fact204 : TopologyByExample.WeaklyInfiniteDimensionalSpace Unit :=
  propLogic32 _ _ _ fact195 fact188 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (Unit)))
theorem fact205 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.RationalTangentDisc.not_weaklyLocallyCompactSpace
theorem fact206 : ¬(CompactSpace TopologyByExample.RationalTangentDisc) :=
  propLogic6 _ _ fact205 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact207 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RationalTangentDisc := TopologyByExample.RationalTangentDisc.isCompletelyMetrizableSpace
theorem fact208 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RationalTangentDisc := inferInstance
theorem fact209 : PreconnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact208 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact210 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_countableDenseHomogeneous
theorem fact211 : TopologyByExample.CountableDimensionalSpace TopologyByExample.RationalTangentDisc := TopologyByExample.PolishSpaces.rationalTangentDisc_countableDimensional
theorem fact212 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_dimAtMostOne
theorem fact213 : ¬(DiscreteTopology TopologyByExample.RationalTangentDisc) :=
  propLogic6 _ _ fact205 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact214 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_embeddableInRealLine
theorem fact215 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.RationalTangentDisc := TopologyByExample.PolishSpaces.rationalTangentDisc_finiteDimensional
theorem fact216 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_fixedPointProperty
theorem fact217 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_hasCountableDispersionSet
theorem fact218 : TopologicalSpace.MetrizableSpace TopologyByExample.RationalTangentDisc :=
  propLogic4 _ _ fact207 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact219 : T2Space TopologyByExample.RationalTangentDisc :=
  propLogic4 _ _ fact218 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact220 : T1Space TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact219 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition221 : Nonempty TopologyByExample.RationalTangentDisc := by
  have h322 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  exact h322
theorem fact222 : ¬(Subsingleton TopologyByExample.RationalTangentDisc) :=
  have _h323 : Nonempty TopologyByExample.RationalTangentDisc := condition221
  propLogic5 _ _ fact216 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact223 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RationalTangentDisc) :=
  propLogic41 _ _ _ _ fact209 fact220 fact222 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact224 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_homogeneous
theorem fact225 : SigmaCompactSpace TopologyByExample.RationalTangentDisc := inferInstance
theorem fact226 : LindelofSpace TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact225 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact227 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RationalTangentDisc := TopologyByExample.RationalTangentDisc.locallyArcConnectedSpace
theorem fact228 : ¬(LocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_locallyCompact
theorem fact229 : LocallyPathConnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic4 _ _ fact227 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact230 : LocallyConnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact229 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact231 : ParacompactSpace TopologyByExample.RationalTangentDisc :=
  propLogic4 _ _ fact218 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact232 : NormalSpace TopologyByExample.RationalTangentDisc :=
  propLogic9 _ _ _ fact231 fact219 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact233 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_nowhereLocallyCompact
theorem fact234 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.RationalTangentDisc) :=
  propLogic37 _ _ _ fact209 fact224 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact235 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RationalTangentDisc) :=
  propLogic12 _ _ _ fact229 fact213 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact236 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RationalTangentDisc) :=
  propLogic6 _ _ fact235 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact237 : ¬(TopologyByExample.RigidSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_rigid
theorem fact238 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RationalTangentDisc) :=
  propLogic52 _ _ _ fact227 fact213 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact239 : TopologicalSpace.SeparableSpace TopologyByExample.RationalTangentDisc :=
  propLogic36 _ _ fact210 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.RationalTangentDisc)) (h1 := h1))
theorem fact240 : SecondCountableTopology TopologyByExample.RationalTangentDisc :=
  propLogic38 _ _ _ fact218 fact239 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact241 : ¬(TotallyDisconnectedSpace TopologyByExample.RationalTangentDisc) :=
  propLogic5 _ _ fact217 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact242 : ¬(TotallySeparatedSpace TopologyByExample.RationalTangentDisc) :=
  propLogic5 _ _ fact241 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact243 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RationalTangentDisc :=
  propLogic32 _ _ _ fact232 fact215 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact244 : ¬(ZeroDimensionalSpace TopologyByExample.RationalTangentDisc) :=
  propLogic52 _ _ _ fact226 fact212 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact245 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact246 : ¬(Finite ℕ) :=
  have h360 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h360
  (by
    let X := ℕ
    let h_infinite := h360
    exact (Infinite.not_finite))
theorem fact247 : ¬(CompactSpace ℕ) :=
  propLogic0 _ _ _ fact245 fact246 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact248 : ¬(CompactSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic55 _ _ _ fact247 («conditional_rule.sum-compact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact249 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic4 _ _ fact245 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact250 : T2Space ℕ :=
  propLogic4 _ _ fact249 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact251 : WeaklyLocallyCompactSpace ℕ :=
  propLogic4 _ _ fact245 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
theorem fact252 : RegularSpace (OnePoint (ℕ)) :=
  propLogic96 _ _ _ _ fact250 fact251 («conditional_rule.one-point-compactification-regular-iff» (X := (ℕ)))
theorem fact253 : T2Space (OnePoint (ℕ)) :=
  propLogic97 _ _ _ fact250 fact251 («conditional_rule.one-point-compactification-t2» (X := (ℕ)))
theorem fact254 : Countable ℕ :=
  have h379 : Countable ℕ := inferInstance
  let : Countable ℕ := h379
  (by
    let X := ℕ
    let h_countable := h379
    exact (inferInstance))
theorem fact255 : TopologyByExample.EmbeddableInRealLine (OnePoint (ℕ)) :=
  propLogic98 _ _ _ _ _ _ _ _ fact245 fact254 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem fact256 : SecondCountableTopology (OnePoint (ℕ)) :=
  propLogic4 _ _ fact255 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (OnePoint (ℕ))))
theorem fact257 : TopologicalSpace.MetrizableSpace (OnePoint (ℕ)) :=
  propLogic40 _ _ _ _ fact252 fact253 fact256 (fun _ _ _ ↦ «conditional_rule.regular-t2-second-countable-implies-metrizable» (X := (OnePoint (ℕ))))
theorem fact258 : CompactSpace (OnePoint (ℕ)) :=
  propLogic99 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
theorem fact259 : WeaklyLocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic4 _ _ fact258 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint (ℕ))))
theorem fact260 : TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint (ℕ)) :=
  propLogic9 _ _ _ fact257 fact259 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (OnePoint (ℕ))))
theorem fact261 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogic2 _ _ fact245 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
theorem fact262 : TopologicalSpace.IsCompletelyMetrizableSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic54 _ _ _ fact260 fact261 («conditional_rule.sum-completely-metrizable» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact263 : TopologyByExample.CountableDimensionalSpace ℕ :=
  propLogic4 _ _ fact254 (fun _ ↦ «conditional_rule.countable-implies-countable-dimensional» (X := (ℕ)))
theorem fact264 : TopologyByExample.CountableDimensionalSpace (OnePoint (ℕ)) :=
  propLogic100 _ _ fact263 («conditional_rule.one-point-compactification-countable-dimensional» (X := (ℕ)))
theorem fact265 : TopologyByExample.CountableDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic54 _ _ _ fact264 fact263 («conditional_rule.sum-countable-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact266 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact267 : TopologyByExample.DimAtMostOneSpace ℕ :=
  propLogic2 _ _ fact266 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ)))
theorem fact268 : TopologyByExample.DimAtMostOneSpace (OnePoint (ℕ)) :=
  propLogic101 _ _ _ _ fact250 fact251 fact267 («conditional_rule.one-point-compactification-dim-at-most-one» (X := (ℕ)))
theorem fact269 : TopologyByExample.DimAtMostOneSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic54 _ _ _ fact268 fact267 («conditional_rule.sum-dim-at-most-one» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact270 : ¬(DiscreteTopology (OnePoint (ℕ))) :=
  propLogic23 _ _ fact247 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
theorem fact271 : ¬(DiscreteTopology ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic56 _ _ _ fact270 («conditional_rule.sum-discrete» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact272 : TopologyByExample.EmbeddableInRealLine ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic54 _ _ _ fact255 fact266 («conditional_rule.sum-embeddable-in-real-line» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact273 : TopologyByExample.FiniteDimensionalSpace ℕ :=
  propLogic4 _ _ fact267 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ)))
theorem fact274 : TopologyByExample.FiniteDimensionalSpace (OnePoint (ℕ)) :=
  propLogic2 _ _ fact273 (fun _ ↦ «conditional_rule.one-point-compactification-finite-dimensional» (X := (ℕ)))
theorem fact275 : TopologyByExample.FiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic54 _ _ _ fact274 fact273 («conditional_rule.sum-finite-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact276 : TopologyByExample.HasCountableDispersionSet ℕ :=
  propLogic4 _ _ fact254 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (ℕ)))
theorem fact277 : TopologyByExample.HasCountableDispersionSet (OnePoint (ℕ)) :=
  propLogic102 _ _ _ _ _ _ _ _ fact276 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem fact278 : TopologyByExample.HasCountableDispersionSet ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic54 _ _ _ fact277 fact276 («conditional_rule.sum-has-countable-dispersion-set» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact279 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic4 _ _ fact245 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact280 : TopologyByExample.AdmitsTopologicalGroupStructure ℕ := TopologyByExample.PolishSpaces.nat_admitsTopologicalGroupStructure
theorem fact281 : TopologyByExample.HasIsolatedPoint ℕ :=
  propLogic30 _ _ _ fact279 fact280 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (ℕ)) (h2 := h2))
theorem fact282 : TopologyByExample.HasIsolatedPoint ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic103 _ _ _ fact281 («conditional_rule.sum-has-isolated-point-clauses» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact283 : ZeroDimensionalSpace ℕ :=
  propLogic4 _ _ fact245 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact284 : ZeroDimensionalSpace (OnePoint (ℕ)) :=
  propLogic104 _ _ _ fact283 fact251 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (ℕ)))
theorem fact285 : ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic54 _ _ _ fact284 fact283 («conditional_rule.sum-zero-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact286 : SecondCountableTopology ℕ :=
  propLogic4 _ _ fact266 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact287 : SecondCountableTopology ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic54 _ _ _ fact256 fact286 («conditional_rule.sum-second-countable» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact288 : T1Space ℕ :=
  propLogic2 _ _ fact250 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact289 : T1Space (OnePoint (ℕ)) :=
  propLogic105 _ _ fact288 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
theorem fact290 : T1Space ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic54 _ _ _ fact289 fact288 («conditional_rule.sum-t1» (X := (OnePoint (ℕ))) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact291 : ∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h444 : (ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ))) → (SecondCountableTopology ((OnePoint (ℕ)) ⊕ (ℕ))) → (T1Space ((OnePoint (ℕ)) ⊕ (ℕ))) → (∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder) := by
      clear * -
      let X : Type _ := (OnePoint (ℕ)) ⊕ (ℕ)
      intro h1 h2 h3
      let : ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) := h1
      let : SecondCountableTopology ((OnePoint (ℕ)) ⊕ (ℕ)) := h2
      let : T1Space ((OnePoint (ℕ)) ⊕ (ℕ)) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder)
    have h427 : ∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder := propLogic11 (∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder) (SecondCountableTopology ((OnePoint (ℕ)) ⊕ (ℕ))) (T1Space ((OnePoint (ℕ)) ⊕ (ℕ))) (ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ))) fact285 fact287 fact290 h444
    exact h427
theorem fact292 : TopologyByExample.SoberSpace (OnePoint (ℕ)) :=
  propLogic106 _ _ _ _ _ _ _ _ _ _ fact250 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℕ)))
theorem fact293 : TopologyByExample.KCSpace ℕ :=
  propLogic2 _ _ fact250 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ)))
theorem fact294 : LocallyConnectedSpace ℕ :=
  propLogic4 _ _ fact245 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact295 : LocallyCompactSpace ℕ :=
  propLogic14 _ _ _ fact294 fact266 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (ℕ)))
theorem fact296 : TopologyByExample.CoreCompactSpace ℕ :=
  propLogic2 _ _ fact295 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (ℕ)))
theorem fact297 : TopologyByExample.CoreCompactSpace (OnePoint (ℕ)) :=
  propLogic107 _ _ _ _ fact293 fact296 («conditional_rule.one-point-compactification-core-compact» (X := (ℕ)))
theorem fact298 : LocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic14 _ _ _ fact292 fact297 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (OnePoint (ℕ))))
theorem fact299 : LocallyCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic54 _ _ _ fact298 fact295 («conditional_rule.sum-locally-compact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact300 : TopologyByExample.ScatteredSpace (OnePoint (ℕ)) :=
  propLogic105 _ _ fact279 («conditional_rule.one-point-compactification-scattered» (X := (ℕ)))
theorem fact301 : TotallyDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic18 _ _ _ fact300 fact289 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (ℕ))))
theorem fact302 : ¬(LocallyConnectedSpace (OnePoint (ℕ))) :=
  propLogic93 _ _ _ fact301 fact270 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (OnePoint (ℕ))))
theorem fact303 : ¬(LocallyConnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic56 _ _ _ fact302 («conditional_rule.sum-locally-connected» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact304 : ¬(TopologyByExample.NowhereLocallyCompactSpace ℕ) :=
  propLogic31 _ _ fact281 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ)))
theorem fact305 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic55 _ _ _ fact304 («conditional_rule.sum-nowhere-locally-compact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact306 : TopologyByExample.PunctiformSpace (OnePoint (ℕ)) :=
  propLogic2 _ _ fact301 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (OnePoint (ℕ))))
theorem fact307 : T0Space ℕ :=
  propLogic4 _ _ fact279 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact308 : TotallySeparatedSpace ℕ :=
  propLogic14 _ _ _ fact283 fact307 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem fact309 : TotallyDisconnectedSpace ℕ :=
  propLogic2 _ _ fact308 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem fact310 : TopologyByExample.PunctiformSpace ℕ :=
  propLogic2 _ _ fact309 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℕ)))
theorem fact311 : TopologyByExample.PunctiformSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic54 _ _ _ fact306 fact310 («conditional_rule.sum-punctiform» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact312 : TopologyByExample.ScatteredSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic54 _ _ _ fact300 fact279 («conditional_rule.sum-scattered» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact313 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic4 _ _ fact254 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact314 : TopologicalSpace.SeparableSpace (OnePoint (ℕ)) :=
  propLogic105 _ _ fact313 («conditional_rule.one-point-compactification-separable» (X := (ℕ)))
theorem fact315 : TopologicalSpace.SeparableSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic54 _ _ _ fact314 fact313 («conditional_rule.sum-separable» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact316 : SigmaCompactSpace (OnePoint (ℕ)) :=
  propLogic4 _ _ fact258 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (OnePoint (ℕ))))
theorem fact317 : SigmaCompactSpace ℕ :=
  propLogic4 _ _ fact254 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ)))
theorem fact318 : SigmaCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic54 _ _ _ fact316 fact317 («conditional_rule.sum-sigma-compact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact319 : TotallyDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic54 _ _ _ fact301 fact309 («conditional_rule.sum-totally-disconnected» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact320 : Countable (OnePoint (ℕ)) :=
  propLogic105 _ _ fact254 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
theorem fact321 : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic18 _ _ _ fact320 fact289 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (OnePoint (ℕ))))
theorem fact322 : TopologyByExample.TotallyPathDisconnectedSpace ℕ :=
  propLogic18 _ _ _ fact254 fact288 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (ℕ)))
theorem fact323 : TopologyByExample.TotallyPathDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic54 _ _ _ fact321 fact322 («conditional_rule.sum-totally-path-disconnected» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact324 : T0Space (OnePoint (ℕ)) :=
  propLogic105 _ _ fact307 («conditional_rule.one-point-compactification-t0» (X := (ℕ)))
theorem fact325 : TotallySeparatedSpace (OnePoint (ℕ)) :=
  propLogic14 _ _ _ fact284 fact324 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (OnePoint (ℕ))))
theorem fact326 : TotallySeparatedSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic54 _ _ _ fact325 fact308 («conditional_rule.sum-totally-separated» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact327 : TopologyByExample.FullyT4Space ℕ :=
  propLogic4 _ _ fact245 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (ℕ)))
theorem fact328 : NormalSpace ℕ :=
  propLogic4 _ _ fact327 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (ℕ)))
theorem fact329 : TopologyByExample.WeaklyInfiniteDimensionalSpace ℕ :=
  propLogic32 _ _ _ fact328 fact273 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (ℕ)))
theorem fact330 : TopologyByExample.WeaklyInfiniteDimensionalSpace (OnePoint (ℕ)) :=
  propLogic108 _ _ _ _ fact250 fact251 fact329 («conditional_rule.one-point-compactification-weakly-infinite-dimensional» (X := (ℕ)))
theorem fact331 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic54 _ _ _ fact330 fact329 («conditional_rule.sum-weakly-infinite-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition332 : Nonempty (ℕ → Bool) := by
  have h527 : Nonempty (ℕ → Bool) := inferInstance
  exact h527
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition333 : Nonempty ℕ := by
  have h530 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h530
  have h529 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h530
    exact (inferInstance))
  exact h529
theorem fact334 : ¬(CompactSpace ((ℕ → Bool) × (ℕ))) :=
  have _h528 : Nonempty (ℕ → Bool) := condition332
  have _h531 : Nonempty ℕ := condition333
  propLogic65 _ _ _ fact247 («conditional_rule.product-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact335 : ¬(CompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic56 _ _ _ fact334 («conditional_rule.sum-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact336 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact337 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic2 _ _ fact336 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem fact338 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic3 _ _ fact337 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
theorem fact339 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic68 _ _ _ fact338 fact261 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact340 : TopologicalSpace.IsCompletelyMetrizableSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic54 _ _ _ fact339 fact41 («conditional_rule.sum-completely-metrizable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact341 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact342 : TopologyByExample.BihomogeneousSpace Bool :=
  propLogic4 _ _ fact341 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Bool)))
theorem fact343 : TopologyByExample.HomogeneousSpace Bool :=
  propLogic4 _ _ fact342 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Bool)))
theorem fact344 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic4 _ _ fact343 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
theorem fact345 : ¬(Subsingleton Bool) :=
  have h554 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h554
  (by
    let X := Bool
    let h_nontrivial := h554
    exact (not_subsingleton X))
theorem fact346 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic10 _ _ fact345 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact347 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic20 _ _ _ fact344 fact346 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
theorem fact348 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (ℕ))) :=
  propLogic69 _ _ _ fact347 («conditional_rule.product-has-isolated-point» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact349 : TopologyByExample.HomogeneousSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PolishSpaces.pseudoArc_homogeneous
theorem fact350 : ¬(LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PseudoArcConstruction.not_locallyConnectedSpace
theorem fact351 : ¬(DiscreteTopology TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic6 _ _ fact350 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact352 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic20 _ _ _ fact349 fact351 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact353 : ¬(TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic59 _ _ _ fact348 fact352 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact354 : Finite Bool :=
  have h569 : Finite Bool := inferInstance
  let : Finite Bool := h569
  (by
    let X := Bool
    let h_finite := h569
    exact (inferInstance))
theorem fact355 : AlexandrovDiscrete Bool :=
  propLogic2 _ _ fact354 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Bool)))
theorem fact356 : LocallyCompactSpace Bool :=
  propLogic4 _ _ fact355 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Bool)))
theorem fact357 : CompactSpace Bool :=
  propLogic2 _ _ fact354 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact358 : LocallyCompactSpace (ℕ → Bool) :=
  propLogic24 _ _ _ fact356 fact357 («conditional_rule.countable-power-locally-compact» (X := (Bool)))
theorem fact359 : LocallyCompactSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic68 _ _ _ fact358 fact295 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact360 : LocallyCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic54 _ _ _ fact359 fact61 («conditional_rule.sum-locally-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact361 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact362 : SecondCountableTopology Bool :=
  propLogic4 _ _ fact361 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact363 : SecondCountableTopology (ℕ → Bool) :=
  propLogic3 _ _ fact362 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact364 : SecondCountableTopology ((ℕ → Bool) × (ℕ)) :=
  propLogic68 _ _ _ fact363 fact286 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact365 : SecondCountableTopology (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic54 _ _ _ fact364 fact46 («conditional_rule.sum-second-countable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact366 : TopologicalSpace.SeparableSpace Bool :=
  propLogic4 _ _ fact362 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact367 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic3 _ _ fact366 («conditional_rule.countable-power-separable» (X := (Bool)))
theorem fact368 : TopologicalSpace.SeparableSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic68 _ _ _ fact367 fact313 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact369 : TopologicalSpace.SeparableSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic54 _ _ _ fact368 fact64 («conditional_rule.sum-separable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact370 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic25 _ _ fact357 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
theorem fact371 : SigmaCompactSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic68 _ _ _ fact370 fact317 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact372 : SigmaCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ fact37 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact373 : SigmaCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic54 _ _ _ fact371 fact372 («conditional_rule.sum-sigma-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact374 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic2 _ _ fact336 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact375 : TotallyDisconnectedSpace Bool :=
  propLogic27 _ _ _ _ fact357 fact361 fact374 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact376 : TopologyByExample.TotallyPathDisconnectedSpace Bool :=
  propLogic4 _ _ fact375 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Bool)))
theorem fact377 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool) :=
  propLogic3 _ _ fact376 («conditional_rule.countable-power-totally-path-disconnected» (X := (Bool)))
theorem fact378 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic68 _ _ _ fact377 fact322 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact379 : TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic54 _ _ _ fact378 fact67 («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact380 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
theorem fact381 : CompactSpace (unitInterval ⊕ unitInterval) :=
  propLogic45 _ _ fact380 fact380 («conditional_rule.sum-compact» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact382 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
theorem fact383 : WeaklyLocallyCompactSpace unitInterval :=
  propLogic4 _ _ fact380 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (unitInterval)))
theorem fact384 : TopologicalSpace.IsCompletelyMetrizableSpace unitInterval :=
  propLogic9 _ _ _ fact382 fact383 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (unitInterval)))
theorem fact385 : TopologicalSpace.IsCompletelyMetrizableSpace (unitInterval ⊕ unitInterval) :=
  propLogic45 _ _ fact384 fact384 («conditional_rule.sum-completely-metrizable» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact386 : TopologyByExample.EmbeddableInRealLine unitInterval := TopologyByExample.PolishSpaces.unitInterval_embeddableInRealLine
theorem fact387 : TopologyByExample.CountableDimensionalSpace unitInterval :=
  propLogic2 _ _ fact386 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (unitInterval)))
theorem fact388 : TopologyByExample.CountableDimensionalSpace (unitInterval ⊕ unitInterval) :=
  propLogic45 _ _ fact387 fact387 («conditional_rule.sum-countable-dimensional» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact389 : TopologyByExample.DimAtMostOneSpace unitInterval := TopologyByExample.PolishSpaces.unitInterval_dimAtMostOne
theorem fact390 : TopologyByExample.DimAtMostOneSpace (unitInterval ⊕ unitInterval) :=
  propLogic45 _ _ fact389 fact389 («conditional_rule.sum-dim-at-most-one» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact391 : TopologyByExample.EmbeddableInRealLine (unitInterval ⊕ unitInterval) :=
  propLogic45 _ _ fact386 fact386 («conditional_rule.sum-embeddable-in-real-line» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact392 : TopologyByExample.FiniteDimensionalSpace unitInterval :=
  propLogic4 _ _ fact389 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (unitInterval)))
theorem fact393 : TopologyByExample.FiniteDimensionalSpace (unitInterval ⊕ unitInterval) :=
  propLogic45 _ _ fact392 fact392 («conditional_rule.sum-finite-dimensional» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact394 : TopologyByExample.HasCountableDispersionSet unitInterval :=
  propLogic4 _ _ fact386 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (unitInterval)))
theorem fact395 : TopologyByExample.HasCountableDispersionSet (unitInterval ⊕ unitInterval) :=
  propLogic45 _ _ fact394 fact394 («conditional_rule.sum-has-countable-dispersion-set» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact396 : TopologyByExample.FixedPointProperty unitInterval := TopologyByExample.PolishSpaces.unitInterval_fixedPointProperty
theorem fact397 : PreconnectedSpace unitInterval :=
  propLogic2 _ _ fact396 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (unitInterval)))
theorem fact398 : T2Space unitInterval :=
  propLogic4 _ _ fact382 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
theorem fact399 : T1Space unitInterval :=
  propLogic2 _ _ fact398 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (unitInterval)))
theorem fact400 : ¬(TopologyByExample.AbelianHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_abelian
theorem fact401 : ¬(Subsingleton unitInterval) :=
  propLogic5 _ _ fact400 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (unitInterval)))
theorem fact402 : ¬(TopologyByExample.HasIsolatedPoint unitInterval) :=
  propLogic41 _ _ _ _ fact397 fact399 fact401 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (unitInterval)))
theorem fact403 : ¬(TopologyByExample.HasIsolatedPoint (unitInterval ⊕ unitInterval)) :=
  propLogic47 _ _ fact402 fact402 («conditional_rule.sum-has-isolated-point-clauses» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact404 : ∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder := TopologyByExample.CompactHausdorff.unitInterval_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact405 : ∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h650 : (((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder))) := by
      clear * -
      let X : Type _ := unitInterval
      let Y : Type _ := unitInterval
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)))
    have h649 : ∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder := propLogic109 (CompactSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) fact380 fact380 fact404 fact404 h650
    exact h649
theorem fact406 : TopologyByExample.CWComplexSpace unitInterval := TopologyByExample.CWManifolds.unitInterval_cwComplexSpace
theorem fact407 : LocallyCompactSpace unitInterval :=
  propLogic32 _ _ _ fact406 fact380 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (unitInterval)))
theorem fact408 : LocallyCompactSpace (unitInterval ⊕ unitInterval) :=
  propLogic45 _ _ fact407 fact407 («conditional_rule.sum-locally-compact» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact409 : LocallyConnectedSpace unitInterval :=
  propLogic4 _ _ fact406 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (unitInterval)))
theorem fact410 : LocallyConnectedSpace (unitInterval ⊕ unitInterval) :=
  propLogic45 _ _ fact409 fact409 («conditional_rule.sum-locally-connected» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact411 : ¬(TopologyByExample.HomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_homogeneous
theorem fact412 : ¬(TopologyByExample.OpenOrbitsSpace unitInterval) :=
  propLogic37 _ _ _ fact397 fact411 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (unitInterval)))
theorem fact413 : ¬(TopologyByExample.OpenOrbitsSpace (unitInterval ⊕ unitInterval)) :=
  propLogic44 _ _ fact412 («conditional_rule.sum-open-orbits» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact414 : ¬(TopologyByExample.PunctiformSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_punctiform
theorem fact415 : ¬(TopologyByExample.PunctiformSpace (unitInterval ⊕ unitInterval)) :=
  propLogic44 _ _ fact414 («conditional_rule.sum-punctiform» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact416 : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous
theorem fact417 : TopologicalSpace.SeparableSpace unitInterval :=
  propLogic36 _ _ fact416 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (unitInterval)) (h1 := h1))
theorem fact418 : TopologicalSpace.SeparableSpace (unitInterval ⊕ unitInterval) :=
  propLogic45 _ _ fact417 fact417 («conditional_rule.sum-separable» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact419 : SigmaCompactSpace unitInterval :=
  propLogic4 _ _ fact380 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (unitInterval)))
theorem fact420 : SigmaCompactSpace (unitInterval ⊕ unitInterval) :=
  propLogic45 _ _ fact419 fact419 («conditional_rule.sum-sigma-compact» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact421 : T1Space (unitInterval ⊕ unitInterval) :=
  propLogic45 _ _ fact399 fact399 («conditional_rule.sum-t1» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact422 : ¬(TotallyDisconnectedSpace unitInterval) :=
  propLogic5 _ _ fact414 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (unitInterval)))
theorem fact423 : ¬(TotallyDisconnectedSpace (unitInterval ⊕ unitInterval)) :=
  propLogic44 _ _ fact422 («conditional_rule.sum-totally-disconnected» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact424 : TopologyByExample.LocallyArcConnectedSpace unitInterval := TopologyByExample.locallyArcConnectedSpace_unitInterval
theorem fact425 : LocallyPathConnectedSpace unitInterval :=
  propLogic4 _ _ fact424 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (unitInterval)))
theorem fact426 : ¬(DiscreteTopology unitInterval) :=
  propLogic5 _ _ fact416 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (unitInterval)))
theorem fact427 : ¬(TopologyByExample.TotallyPathDisconnectedSpace unitInterval) :=
  propLogic12 _ _ _ fact425 fact426 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (unitInterval)))
theorem fact428 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (unitInterval ⊕ unitInterval)) :=
  propLogic44 _ _ fact427 («conditional_rule.sum-totally-path-disconnected» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact429 : ¬(TotallySeparatedSpace unitInterval) :=
  propLogic5 _ _ fact422 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (unitInterval)))
theorem fact430 : ¬(TotallySeparatedSpace (unitInterval ⊕ unitInterval)) :=
  propLogic44 _ _ fact429 («conditional_rule.sum-totally-separated» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact431 : SecondCountableTopology unitInterval :=
  propLogic4 _ _ fact386 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact432 : CompletelyNormalSpace unitInterval := by
  first
  | infer_instance
  |
    have h696 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (CompletelyNormalSpace unitInterval) := by
      clear * -
      let X : Type _ := unitInterval
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace unitInterval)
    have h695 : CompletelyNormalSpace unitInterval := propLogic2 (CompletelyNormalSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) fact404 h696
    exact h695
theorem fact433 : TopologyByExample.WeaklyInfiniteDimensionalSpace unitInterval :=
  propLogic19 _ _ _ _ fact431 fact432 fact387 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (unitInterval)))
theorem fact434 : TopologyByExample.WeaklyInfiniteDimensionalSpace (unitInterval ⊕ unitInterval) :=
  propLogic45 _ _ fact433 fact433 («conditional_rule.sum-weakly-infinite-dimensional» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact435 : T0Space unitInterval :=
  propLogic2 _ _ fact399 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (unitInterval)))
theorem fact436 : ¬(ZeroDimensionalSpace unitInterval) :=
  propLogic37 _ _ _ fact435 fact429 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (unitInterval)))
theorem fact437 : ¬(ZeroDimensionalSpace (unitInterval ⊕ unitInterval)) :=
  propLogic44 _ _ fact436 («conditional_rule.sum-zero-dimensional» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact438 : TopologyByExample.ArcConnectedSpace unitInterval := TopologyByExample.arcConnectedSpace_unitInterval
theorem fact439 : CountablyCompactSpace unitInterval :=
  propLogic4 _ _ fact380 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (unitInterval)))
theorem fact440 : RegularSpace unitInterval :=
  propLogic4 _ _ fact382 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (unitInterval)))
theorem fact441 : BaireSpace unitInterval :=
  propLogic9 _ _ _ fact439 fact440 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (unitInterval)))
theorem fact442 : ContractibleSpace unitInterval := TopologyByExample.PolishSpaces.unitInterval_contractible
theorem fact443 : ¬(TopologyByExample.NowhereLocallyCompactSpace unitInterval) :=
  propLogic35 _ _ _ _ _ fact398 fact441 fact419 fact442 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (unitInterval)))
theorem fact444 : TopologyByExample.PathPreconnectedSpace unitInterval :=
  propLogic4 _ _ fact438 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (unitInterval)))
theorem fact445 : ¬(TopologyByExample.RigidSpace unitInterval) :=
  propLogic5 _ _ fact400 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (unitInterval)))
theorem fact446 : ¬(TopologyByExample.ScatteredSpace unitInterval) :=
  propLogic52 _ _ _ fact424 fact426 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (unitInterval)))
end TopologyByExample.Slices.PolishSpaces.Witnesses.Shared02
