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
public import TopologyByExample.Spaces.BaireSpace
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CombSpace
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.DisjointCubes
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.SuslinCantorCone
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
public import TopologyByExample.Theorems.CombBroomArcs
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
public import TopologyByExample.Theorems.HomeomorphismGroupBoost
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
public import TopologyByExample.Theorems.OpenProblemSpaceProperties
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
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
Generated shared intermediate witness facts (shard 03).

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
namespace TopologyByExample.Slices.PolishSpaces.Witnesses.Shared03
open TopologyByExample.Slices.PolishSpaces.Witnesses.Core
theorem fact0 : CompactSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact1 : CountablyCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact2 : TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact3 : RegularSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic1 _ _ fact2 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact4 : BaireSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic12 _ _ _ fact1 fact3 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact5 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.SineInsertionConstruction.not_biconnected
theorem fact6 : WeaklyLocallyCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact7 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic12 _ _ _ fact2 fact6 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact8 : PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact9 : SecondCountableTopology TopologyByExample.SineInsertionConstruction.Space := TopologyByExample.SineInsertionConstruction.secondCountableTopology
theorem fact10 : TopologicalSpace.SeparableSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic1 _ _ fact9 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact11 : LocallyCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic12 _ _ _ fact3 fact6 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact12 : ¬(LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.SineInsertionConstruction.not_locallyConnectedSpace
theorem fact13 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic97 _ _ _ _ _ _ fact7 fact10 fact8 fact11 fact12 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact14 : SigmaCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact15 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact16 : T1Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic2 _ _ fact15 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact17 : TopologyByExample.HasCountableDispersionSet TopologyByExample.SineInsertionConstruction.Space := TopologyByExample.OpenProblemSpaceProperties.arclessDecomposableContinuum_hasCountableDispersionSet
theorem fact18 : TopologyByExample.DimAtMostOneSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic77 _ _ _ _ _ fact14 fact3 fact16 fact17 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact19 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic1 _ _ fact18 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact20 : TopologyByExample.CountableDimensionalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic68 _ _ _ _ fact19 fact9 fact3 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact21 : ¬(DiscreteTopology TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic4 _ _ fact12 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact22 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.PolishSpaces.sineInsertion_not_embeddableInRealLine
theorem fact23 : ¬(Subsingleton TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic3 _ _ fact5 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact24 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic15 _ _ _ _ fact8 fact16 fact23 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact25 : T2Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic1 _ _ fact2 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact26 : ¬(TotallyDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic18 _ _ _ fact8 fact21 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact27 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic8 _ _ _ fact0 fact26 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact28 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic106 _ _ _ _ _ _ _ _ fact25 fact3 fact9 fact4 fact17 fact27 fact12 (fun _ _ _ _ _ _ h7 ↦ «conditional_rule.homogeneous-baire-cds-not-punctiform-implies-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (h7 := h7))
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
  have h41 : ¬(∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) := propLogic89 (PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space) (∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) fact8 fact12 h42
  exact h41
theorem fact30 : NormalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic10 _ _ _ fact0 fact25 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition31 : Nonempty TopologyByExample.SineInsertionConstruction.Space := by
  have h46 : Nonempty TopologyByExample.SineInsertionConstruction.Space := inferInstance
  exact h46
theorem fact32 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.SineInsertionConstruction.Space) :=
  have _h47 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition31
  propLogic9 _ _ fact6 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact33 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic16 _ _ _ fact8 fact28 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact34 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic14 _ _ _ fact16 fact26 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact35 : ¬(TotallySeparatedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic3 _ _ fact26 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact36 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic11 _ _ _ fact30 fact19 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact37 : ¬(ZeroDimensionalSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic26 _ _ _ _ fact9 fact16 fact22 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact38 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact39 : ¬(Finite ℕ) :=
  have h63 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h63
  (by
    let X := ℕ
    let h_infinite := h63
    exact (Infinite.not_finite))
theorem fact40 : ¬(CompactSpace ℕ) :=
  propLogic0 _ _ _ fact38 fact39 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact41 : ¬(CompactSpace (ℕ → ℕ)) :=
  propLogic42 _ _ fact40 («conditional_rule.countable-power-compact» (X := (ℕ)))
theorem fact42 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → ℕ)) := TopologyByExample.HomeoGroups.baire_not_compactOpenHomeoGroup
theorem fact43 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogic2 _ _ fact38 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
theorem fact44 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℕ) :=
  propLogic28 _ _ fact43 («conditional_rule.countable-power-completely-metrizable» (X := (ℕ)))
theorem fact45 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic1 _ _ fact38 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact46 : TopologicalSpace.MetrizableSpace (ℕ → ℕ) :=
  propLogic28 _ _ fact45 («conditional_rule.countable-power-metrizable» (X := (ℕ)))
theorem fact47 : PerfectlyNormalSpace (ℕ → ℕ) :=
  propLogic1 _ _ fact46 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → ℕ)))
theorem fact48 : CompletelyNormalSpace (ℕ → ℕ) :=
  propLogic2 _ _ fact47 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → ℕ)))
theorem fact49 : ¬(Subsingleton ℕ) :=
  propLogic3 _ _ fact39 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem fact50 : ¬(PreconnectedSpace ℕ) :=
  propLogic0 _ _ _ fact38 fact49 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
theorem fact51 : ¬(PreconnectedSpace (ℕ → ℕ)) :=
  propLogic42 _ _ fact50 («conditional_rule.countable-power-connected» (X := (ℕ)))
theorem fact52 : ¬(TopologyByExample.PathPreconnectedSpace ℕ) :=
  propLogic3 _ _ fact50 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℕ)))
theorem fact53 : ¬(ContractibleSpace ℕ) :=
  propLogic4 _ _ fact52 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℕ)))
theorem fact54 : ¬(ContractibleSpace (ℕ → ℕ)) :=
  propLogic40 _ _ fact53 («conditional_rule.countable-power-contractible-reflection» (X := (ℕ)))
theorem fact55 : TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → ℕ) := TopologyByExample.HomeoGroups.baire_slh
theorem fact56 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℕ) :=
  propLogic10 _ _ _ fact44 fact55 (fun _ _ ↦ «conditional_rule.completely-metrizable-strongly-locally-homogeneous-implies-cdh» (X := (ℕ → ℕ)))
theorem fact57 : ZeroDimensionalSpace ℕ :=
  propLogic1 _ _ fact38 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact58 : ZeroDimensionalSpace (ℕ → ℕ) :=
  propLogic28 _ _ fact57 («conditional_rule.countable-power-zero-dimensional» (X := (ℕ)))
theorem fact59 : TopologyByExample.CountableDimensionalSpace (ℕ → ℕ) :=
  propLogic2 _ _ fact58 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (ℕ → ℕ)))
theorem fact60 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact61 : SecondCountableTopology ℕ :=
  propLogic1 _ _ fact60 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact62 : SecondCountableTopology (ℕ → ℕ) :=
  propLogic28 _ _ fact61 («conditional_rule.countable-power-second-countable» (X := (ℕ)))
theorem fact63 : LindelofSpace (ℕ → ℕ) :=
  propLogic2 _ _ fact62 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℕ → ℕ)))
theorem fact64 : TopologyByExample.DimAtMostOneSpace (ℕ → ℕ) :=
  propLogic12 _ _ _ fact63 fact58 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (ℕ → ℕ)))
theorem fact65 : ¬(DiscreteTopology (ℕ → ℕ)) :=
  propLogic33 _ _ fact49 («conditional_rule.countable-power-discrete» (X := (ℕ)))
theorem fact66 : T2Space ℕ :=
  propLogic1 _ _ fact45 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact67 : T1Space ℕ :=
  propLogic2 _ _ fact66 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact68 : T1Space (ℕ → ℕ) :=
  propLogic28 _ _ fact67 («conditional_rule.countable-power-t1» (X := (ℕ)))
theorem fact69 : TopologyByExample.EmbeddableInRealLine (ℕ → ℕ) :=
  propLogic58 _ _ _ _ fact58 fact62 fact68 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (ℕ → ℕ)))
theorem fact70 : TopologyByExample.FiniteDimensionalSpace (ℕ → ℕ) :=
  propLogic1 _ _ fact64 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → ℕ)))
theorem fact71 : ¬(TopologyByExample.FixedPointProperty ℕ) :=
  propLogic6 _ _ _ fact60 fact40 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (ℕ)))
theorem fact72 : ¬(TopologyByExample.FixedPointProperty (ℕ → ℕ)) :=
  propLogic107 _ _ _ _ fact71 («conditional_rule.countable-power-polish-clauses» (X := (ℕ)))
theorem fact73 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic1 _ _ fact38 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact74 : T0Space ℕ :=
  propLogic1 _ _ fact73 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact75 : TotallySeparatedSpace ℕ :=
  propLogic5 _ _ _ fact57 fact74 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem fact76 : TotallyDisconnectedSpace ℕ :=
  propLogic2 _ _ fact75 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem fact77 : TotallyDisconnectedSpace (ℕ → ℕ) :=
  propLogic28 _ _ fact76 («conditional_rule.countable-power-totally-disconnected» (X := (ℕ)))
theorem fact78 : TopologyByExample.HasCountableDispersionSet (ℕ → ℕ) :=
  propLogic2 _ _ fact77 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (ℕ → ℕ)))
theorem fact79 : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℕ) :=
  propLogic108 _ _ _ _ fact40 («conditional_rule.countable-power-polish-clauses» (X := (ℕ)))
theorem fact80 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → ℕ)) :=
  propLogic98 _ _ fact79 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact81 : ∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h139 : (ZeroDimensionalSpace (ℕ → ℕ)) → (SecondCountableTopology (ℕ → ℕ)) → (T1Space (ℕ → ℕ)) → (∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) := by
      clear * -
      let X : Type _ := ℕ → ℕ
      intro h1 h2 h3
      let : ZeroDimensionalSpace (ℕ → ℕ) := h1
      let : SecondCountableTopology (ℕ → ℕ) := h2
      let : T1Space (ℕ → ℕ) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder)
    have h138 : ∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder := propLogic58 (∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) (SecondCountableTopology (ℕ → ℕ)) (T1Space (ℕ → ℕ)) (ZeroDimensionalSpace (ℕ → ℕ)) fact58 fact62 fact68 h139
    exact h138
theorem fact82 : ¬(LocallyCompactSpace (ℕ → ℕ)) :=
  propLogic64 _ _ _ fact40 («conditional_rule.countable-power-locally-compact» (X := (ℕ)))
theorem fact83 : ¬(LocallyConnectedSpace (ℕ → ℕ)) :=
  propLogic64 _ _ _ fact50 («conditional_rule.countable-power-locally-connected» (X := (ℕ)))
theorem fact84 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → ℕ)) :=
  propLogic42 _ _ fact52 («conditional_rule.countable-power-path-connected» (X := (ℕ)))
theorem fact85 : TopologyByExample.PunctiformSpace ℕ :=
  propLogic2 _ _ fact76 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℕ)))
theorem fact86 : TopologyByExample.PunctiformSpace (ℕ → ℕ) :=
  propLogic1 _ _ fact85 (fun _ ↦ «conditional_rule.countable-power-punctiform» (X := (ℕ)))
theorem fact87 : ¬(TopologyByExample.RigidSpace (ℕ → ℕ)) :=
  propLogic3 _ _ fact42 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (ℕ → ℕ)))
theorem fact88 : ¬(TopologyByExample.ScatteredSpace (ℕ → ℕ)) :=
  propLogic33 _ _ fact49 («conditional_rule.countable-power-scattered» (X := (ℕ)))
theorem fact89 : Countable ℕ :=
  have h157 : Countable ℕ := inferInstance
  let : Countable ℕ := h157
  (by
    let X := ℕ
    let h_countable := h157
    exact (inferInstance))
theorem fact90 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic1 _ _ fact89 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact91 : TopologicalSpace.SeparableSpace (ℕ → ℕ) :=
  propLogic28 _ _ fact90 («conditional_rule.countable-power-separable» (X := (ℕ)))
theorem fact92 : ¬(SigmaCompactSpace (ℕ → ℕ)) :=
  propLogic101 _ _ fact40 («conditional_rule.countable-power-sigma-compact» (X := (ℕ)))
theorem fact93 : ExtremallyDisconnected ℕ :=
  propLogic1 _ _ fact38 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (ℕ)))
theorem fact94 : TopologyByExample.SequentiallyDiscreteSpace ℕ :=
  propLogic10 _ _ _ fact93 fact66 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (ℕ)))
theorem fact95 : TopologyByExample.TotallyPathDisconnectedSpace ℕ :=
  propLogic1 _ _ fact94 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (ℕ)))
theorem fact96 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → ℕ) :=
  propLogic28 _ _ fact95 («conditional_rule.countable-power-totally-path-disconnected» (X := (ℕ)))
theorem fact97 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℕ) :=
  propLogic17 _ _ _ _ fact62 fact48 fact59 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → ℕ)))
theorem fact98 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact99 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic2 _ _ fact98 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem fact100 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic28 _ _ fact99 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
theorem fact101 : BaireSpace (ℕ → Bool) :=
  propLogic2 _ _ fact100 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → Bool)))
theorem fact102 : Finite Bool :=
  have h182 : Finite Bool := inferInstance
  let : Finite Bool := h182
  (by
    let X := Bool
    let h_finite := h182
    exact (inferInstance))
theorem fact103 : CompactSpace Bool :=
  propLogic2 _ _ fact102 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact104 : CompactSpace (ℕ → Bool) :=
  propLogic28 _ _ fact103 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact105 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact106 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h186 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * -
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h185 : CompletelyNormalSpace (ℕ → Bool) := propLogic2 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact105 h186
    exact h185
theorem fact107 : ¬(Subsingleton Bool) :=
  have h190 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h190
  (by
    let X := Bool
    let h_nontrivial := h190
    exact (not_subsingleton X))
theorem fact108 : ¬(PreconnectedSpace Bool) :=
  propLogic0 _ _ _ fact98 fact107 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact109 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic42 _ _ fact108 («conditional_rule.countable-power-connected» (X := (Bool)))
theorem fact110 : ¬(TopologyByExample.PathPreconnectedSpace Bool) :=
  propLogic3 _ _ fact108 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Bool)))
theorem fact111 : ¬(ContractibleSpace Bool) :=
  propLogic4 _ _ fact110 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (Bool)))
theorem fact112 : ¬(ContractibleSpace (ℕ → Bool)) :=
  propLogic40 _ _ fact111 («conditional_rule.countable-power-contractible-reflection» (X := (Bool)))
theorem fact113 : TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → Bool) := TopologyByExample.HomeoGroups.cantor_slh
theorem fact114 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) :=
  propLogic10 _ _ _ fact100 fact113 (fun _ _ ↦ «conditional_rule.completely-metrizable-strongly-locally-homogeneous-implies-cdh» (X := (ℕ → Bool)))
theorem fact115 : TopologyByExample.EmbeddableInRealLine (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_embeddableInRealLine
theorem fact116 : TopologyByExample.CountableDimensionalSpace (ℕ → Bool) :=
  propLogic2 _ _ fact115 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ → Bool)))
theorem fact117 : TopologyByExample.DimAtMostOneSpace (ℕ → Bool) :=
  propLogic2 _ _ fact115 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ → Bool)))
theorem fact118 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic33 _ _ fact107 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact119 : TopologyByExample.FiniteDimensionalSpace (ℕ → Bool) :=
  propLogic1 _ _ fact117 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → Bool)))
theorem fact120 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact121 : ¬(TopologyByExample.FixedPointProperty Bool) :=
  propLogic8 _ _ _ fact120 fact107 (fun _ _ ↦ «conditional_rule.admits-topological-group-structure-fixed-point-property-implies-subsingleton» (X := (Bool)))
theorem fact122 : ¬(TopologyByExample.FixedPointProperty (ℕ → Bool)) :=
  propLogic107 _ _ _ _ fact121 («conditional_rule.countable-power-polish-clauses» (X := (Bool)))
theorem fact123 : TopologyByExample.HasCountableDispersionSet (ℕ → Bool) :=
  propLogic1 _ _ fact115 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℕ → Bool)))
theorem fact124 : TopologyByExample.BihomogeneousSpace Bool :=
  propLogic1 _ _ fact120 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Bool)))
theorem fact125 : TopologyByExample.HomogeneousSpace Bool :=
  propLogic1 _ _ fact124 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Bool)))
theorem fact126 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic1 _ _ fact125 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
theorem fact127 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic25 _ _ _ fact126 fact118 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
theorem fact128 : ¬(TopologyByExample.HomeomorphismFixedPointProperty Bool) :=
  propLogic8 _ _ _ fact98 fact107 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Bool)))
theorem fact129 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → Bool)) :=
  propLogic40 _ _ fact128 («conditional_rule.countable-power-hfpp-reflects» (X := (Bool)))
theorem fact130 : AlexandrovDiscrete Bool :=
  propLogic2 _ _ fact102 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Bool)))
theorem fact131 : LocallyCompactSpace Bool :=
  propLogic1 _ _ fact130 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Bool)))
theorem fact132 : LocallyCompactSpace (ℕ → Bool) :=
  propLogic37 _ _ _ fact131 fact103 («conditional_rule.countable-power-locally-compact» (X := (Bool)))
theorem fact133 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic64 _ _ _ fact108 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
theorem fact134 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic38 _ _ fact103 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition135 : Nonempty (ℕ → Bool) := by
  have h238 : Nonempty (ℕ → Bool) := inferInstance
  exact h238
theorem fact136 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → Bool)) :=
  have _h239 : Nonempty (ℕ → Bool) := condition135
  propLogic9 _ _ fact134 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (ℕ → Bool)))
theorem fact137 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → Bool)) :=
  propLogic42 _ _ fact110 («conditional_rule.countable-power-path-connected» (X := (Bool)))
theorem fact138 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact139 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic2 _ _ fact98 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact140 : TotallyDisconnectedSpace Bool :=
  propLogic67 _ _ _ _ fact103 fact138 fact139 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact141 : TopologyByExample.PunctiformSpace Bool :=
  propLogic2 _ _ fact140 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (Bool)))
theorem fact142 : TopologyByExample.PunctiformSpace (ℕ → Bool) :=
  propLogic1 _ _ fact141 (fun _ ↦ «conditional_rule.countable-power-punctiform» (X := (Bool)))
theorem fact143 : CompletelyRegularSpace Bool :=
  propLogic1 _ _ fact120 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (Bool)))
theorem fact144 : RegularSpace Bool :=
  propLogic1 _ _ fact143 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Bool)))
theorem fact145 : RegularSpace (ℕ → Bool) :=
  propLogic28 _ _ fact144 («conditional_rule.countable-power-regular» (X := (Bool)))
theorem fact146 : ZeroDimensionalSpace Bool :=
  propLogic1 _ _ fact98 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact147 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic28 _ _ fact146 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact148 : SecondCountableTopology Bool :=
  propLogic1 _ _ fact138 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact149 : SecondCountableTopology (ℕ → Bool) :=
  propLogic28 _ _ fact148 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact150 : ¬(TopologyByExample.RigidSpace (ℕ → Bool)) :=
  propLogic85 _ _ _ _ _ fact147 fact100 fact149 fact118 (fun _ _ _ _ ↦ «conditional_rule.zero-dim-polish-rigid-implies-discrete» (X := (ℕ → Bool)))
theorem fact151 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic33 _ _ fact107 («conditional_rule.countable-power-scattered» (X := (Bool)))
theorem fact152 : TopologicalSpace.SeparableSpace Bool :=
  propLogic1 _ _ fact148 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact153 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic28 _ _ fact152 («conditional_rule.countable-power-separable» (X := (Bool)))
theorem fact154 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic38 _ _ fact103 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
theorem fact155 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → Bool)) := TopologyByExample.HomeoGroups.cantor_not_torsion
theorem fact156 : ¬(Subsingleton (ℕ → Bool)) :=
  propLogic4 _ _ fact155 (fun _ ↦ «conditional_rule.subsingleton-implies-torsion-homeomorphism-group» (X := (ℕ → Bool)))
theorem fact157 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic1 _ _ fact98 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact158 : T2Space Bool :=
  propLogic1 _ _ fact157 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact159 : T1Space Bool :=
  propLogic2 _ _ fact158 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact160 : T1Space (ℕ → Bool) :=
  propLogic28 _ _ fact159 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact161 : T2Space (ℕ → Bool) :=
  propLogic28 _ _ fact158 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact162 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic28 _ _ fact140 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
theorem fact163 : TopologyByExample.TotallyPathDisconnectedSpace Bool :=
  propLogic1 _ _ fact140 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Bool)))
theorem fact164 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool) :=
  propLogic28 _ _ fact163 («conditional_rule.countable-power-totally-path-disconnected» (X := (Bool)))
theorem fact165 : TopologyByExample.StronglyTwoHomogeneousSpace Bool :=
  propLogic1 _ _ fact98 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (Bool)))
theorem fact166 : TotallySeparatedSpace Bool :=
  propLogic93 _ _ _ fact165 fact108 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (Bool)) (h2 := h2))
theorem fact167 : TotallySeparatedSpace (ℕ → Bool) :=
  propLogic28 _ _ fact166 («conditional_rule.countable-power-totally-separated» (X := (Bool)))
theorem fact168 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → Bool) :=
  propLogic17 _ _ _ _ fact149 fact106 fact116 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → Bool)))
theorem fact169 : TopologyByExample.ArcConnectedSpace TopologyByExample.CombSpace := TopologyByExample.CombSpace.arcConnectedSpace
theorem fact170 : CompactSpace TopologyByExample.CombSpace := TopologyByExample.CombSpace.instCompactSpace
theorem fact171 : TopologicalSpace.MetrizableSpace TopologyByExample.CombSpace := TopologyByExample.CombSpace.metrizableSpace
theorem fact172 : WeaklyLocallyCompactSpace TopologyByExample.CombSpace :=
  propLogic1 _ _ fact170 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CombSpace)))
theorem fact173 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CombSpace :=
  propLogic12 _ _ _ fact171 fact172 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.CombSpace)))
theorem fact174 : TopologyByExample.FixedPointProperty TopologyByExample.CombSpace := TopologyByExample.PolishSpaces.combSpace_fixedPointProperty
theorem fact175 : PreconnectedSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact174 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.CombSpace)))
theorem fact176 : ContractibleSpace TopologyByExample.CombSpace := TopologyByExample.PolishSpaces.combSpace_contractible
theorem fact177 : CountablyCompactSpace TopologyByExample.CombSpace :=
  propLogic1 _ _ fact170 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CombSpace)))
theorem fact178 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.CombSpace :=
  propLogic1 _ _ fact171 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.CombSpace)))
theorem fact179 : SecondCountableTopology TopologyByExample.CombSpace :=
  propLogic10 _ _ _ fact177 fact178 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.CombSpace)))
theorem fact180 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.CombSpace) := TopologyByExample.PolishSpaces.combSpace_not_homogeneous
theorem fact181 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.CombSpace) :=
  propLogic16 _ _ _ fact175 fact180 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.CombSpace)))
theorem fact182 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.CombSpace) :=
  propLogic96 _ _ _ fact179 fact181 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (TopologyByExample.CombSpace)))
theorem fact183 : SigmaCompactSpace TopologyByExample.CombSpace :=
  propLogic1 _ _ fact170 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CombSpace)))
theorem fact184 : RegularSpace TopologyByExample.CombSpace :=
  propLogic1 _ _ fact171 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CombSpace)))
theorem fact185 : T2Space TopologyByExample.CombSpace :=
  propLogic1 _ _ fact171 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CombSpace)))
theorem fact186 : T1Space TopologyByExample.CombSpace :=
  propLogic2 _ _ fact185 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CombSpace)))
theorem fact187 : TopologyByExample.HasCountableDispersionSet TopologyByExample.CombSpace := TopologyByExample.PolishSpaces.combSpace_hasCountableDispersionSet
theorem fact188 : TopologyByExample.DimAtMostOneSpace TopologyByExample.CombSpace :=
  propLogic77 _ _ _ _ _ fact183 fact184 fact186 fact187 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.CombSpace)))
theorem fact189 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.CombSpace :=
  propLogic1 _ _ fact188 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.CombSpace)))
theorem fact190 : TopologyByExample.CountableDimensionalSpace TopologyByExample.CombSpace :=
  propLogic68 _ _ _ _ fact189 fact179 fact184 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.CombSpace)))
theorem fact191 : PerfectlyNormalSpace TopologyByExample.CombSpace :=
  propLogic1 _ _ fact171 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CombSpace)))
theorem fact192 : TopologyByExample.CountablyParacompactSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact191 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.CombSpace)))
theorem fact193 : ¬(LocallyConnectedSpace TopologyByExample.CombSpace) := TopologyByExample.CombSpace.not_locallyConnectedSpace
theorem fact194 : ¬(DiscreteTopology TopologyByExample.CombSpace) :=
  propLogic4 _ _ fact193 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.CombSpace)))
theorem fact195 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CombSpace) := TopologyByExample.PolishSpaces.combSpace_not_embeddableInRealLine
theorem fact196 : ¬(Subsingleton TopologyByExample.CombSpace) :=
  propLogic3 _ _ fact194 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.CombSpace)))
theorem fact197 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CombSpace) :=
  propLogic15 _ _ _ _ fact175 fact186 fact196 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.CombSpace)))
theorem fact198 : ¬(LocallyPathConnectedSpace TopologyByExample.CombSpace) :=
  propLogic3 _ _ fact193 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CombSpace)))
theorem fact199 : ¬(IndiscreteTopology TopologyByExample.CombSpace) :=
  propLogic4 _ _ fact198 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.CombSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact200 : ¬(∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) := by
  have h346 : (∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) → (PreconnectedSpace TopologyByExample.CombSpace) → (LocallyConnectedSpace TopologyByExample.CombSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.CombSpace
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.CombSpace := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.CombSpace)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.CombSpace)
  have h345 : ¬(∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) := propLogic89 (PreconnectedSpace TopologyByExample.CombSpace) (∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.CombSpace) fact175 fact193 h346
  exact h345
theorem fact201 : LocallyCompactSpace TopologyByExample.CombSpace :=
  propLogic12 _ _ _ fact184 fact172 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.CombSpace)))
theorem fact202 : NormalSpace TopologyByExample.CombSpace :=
  propLogic10 _ _ _ fact170 fact185 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.CombSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition203 : Nonempty TopologyByExample.CombSpace := by
  have h352 : Nonempty TopologyByExample.CombSpace := inferInstance
  exact h352
theorem fact204 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CombSpace) :=
  have _h353 : Nonempty TopologyByExample.CombSpace := condition203
  propLogic9 _ _ fact172 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.CombSpace)))
theorem fact205 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CombSpace :=
  propLogic1 _ _ fact169 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.CombSpace)))
theorem fact206 : ¬(TotallyDisconnectedSpace TopologyByExample.CombSpace) :=
  propLogic18 _ _ _ fact175 fact194 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CombSpace)))
theorem fact207 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.CombSpace) :=
  propLogic8 _ _ _ fact170 fact206 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (TopologyByExample.CombSpace)))
theorem fact208 : ¬(TopologyByExample.RigidSpace TopologyByExample.CombSpace) := TopologyByExample.PolishSpaces.combSpace_not_rigid
theorem fact209 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CombSpace) :=
  propLogic14 _ _ _ fact186 fact206 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.CombSpace)))
theorem fact210 : TopologicalSpace.SeparableSpace TopologyByExample.CombSpace :=
  propLogic1 _ _ fact179 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CombSpace)))
theorem fact211 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CombSpace) :=
  propLogic16 _ _ _ fact205 fact196 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.CombSpace)))
theorem fact212 : ¬(TotallySeparatedSpace TopologyByExample.CombSpace) :=
  propLogic3 _ _ fact206 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CombSpace)))
theorem fact213 : ¬(ZeroDimensionalSpace TopologyByExample.CombSpace) :=
  propLogic18 _ _ _ fact175 fact199 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CombSpace)))
theorem fact214 : CompactSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact215 : CompactSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic28 _ _ fact214 («conditional_rule.countable-power-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact216 : TopologicalSpace.MetrizableSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact217 : WeaklyLocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic1 _ _ fact214 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact218 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic12 _ _ _ fact216 fact217 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact219 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic28 _ _ fact218 («conditional_rule.countable-power-completely-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact220 : TopologicalSpace.MetrizableSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic28 _ _ fact216 («conditional_rule.countable-power-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact221 : PerfectlyNormalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic1 _ _ fact220 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact222 : CompletelyNormalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic2 _ _ fact221 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact223 : SecondCountableTopology TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact224 : SecondCountableTopology (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic28 _ _ fact223 («conditional_rule.countable-power-second-countable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact225 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) := TopologyByExample.OpenProblemSpaceProperties.countablePower_pseudoArc_not_weaklyInfiniteDimensional
theorem fact226 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic19 _ _ _ _ fact224 fact222 fact225 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact227 : T2Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic1 _ _ fact216 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact228 : T2Space (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic28 _ _ fact227 («conditional_rule.countable-power-t2» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact229 : NormalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic10 _ _ _ fact215 fact228 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact230 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic0 _ _ _ fact229 fact225 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact231 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic4 _ _ fact230 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact232 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PolishSpaces.pseudoArc_not_hasCountableDispersionSet
theorem fact233 : ¬(TotallyDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic3 _ _ fact232 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact234 : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic109 _ _ _ fact233 («conditional_rule.countable-power-not-cds-of-not-td» (X := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition235 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := by
  have h404 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h404
theorem fact236 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  have _h405 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition235
  propLogic110 _ _ («conditional_rule.countable-power-nontrivial-clauses» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact237 : RegularSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic1 _ _ fact216 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact238 : LocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic12 _ _ _ fact237 fact217 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact239 : LocallyCompactSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic37 _ _ _ fact238 fact214 («conditional_rule.countable-power-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact240 : ¬(TopologyByExample.RigidSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  have _h414 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition235
  propLogic111 _ _ («conditional_rule.countable-power-nontrivial-clauses» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact241 : TopologicalSpace.SeparableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic1 _ _ fact223 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact242 : TopologicalSpace.SeparableSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic28 _ _ fact241 («conditional_rule.countable-power-separable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact243 : SigmaCompactSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic38 _ _ fact214 («conditional_rule.countable-power-sigma-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact244 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PseudoArcConstruction.totallyPathDisconnectedSpace
theorem fact245 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic28 _ _ fact244 («conditional_rule.countable-power-totally-path-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact246 : ¬(CompactSpace TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_compactSpace
theorem fact247 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.isCompletelyMetrizableSpace
theorem fact248 : TopologicalSpace.MetrizableSpace TopologyByExample.DisjointCubes :=
  propLogic1 _ _ fact247 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.DisjointCubes)))
theorem fact249 : PerfectlyNormalSpace TopologyByExample.DisjointCubes :=
  propLogic1 _ _ fact248 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.DisjointCubes)))
theorem fact250 : CompletelyNormalSpace TopologyByExample.DisjointCubes :=
  propLogic2 _ _ fact249 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.DisjointCubes)))
theorem fact251 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DisjointCubes) := TopologyByExample.PolishSpaces.disjointCubes_not_countableDenseHomogeneous
theorem fact252 : TopologyByExample.CountableDimensionalSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.countableDimensionalSpace
theorem fact253 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.DisjointCubes) := TopologyByExample.PolishSpaces.disjointCubes_not_finiteDimensional
theorem fact254 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.DisjointCubes) :=
  propLogic4 _ _ fact253 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.DisjointCubes)))
theorem fact255 : ¬(DiscreteTopology TopologyByExample.DisjointCubes) :=
  propLogic3 _ _ fact251 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (TopologyByExample.DisjointCubes)))
theorem fact256 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_embeddableInRealLine
theorem fact257 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_hasCountableDispersionSet
theorem fact258 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_hasIsolatedPoint
theorem fact259 : SecondCountableTopology TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.secondCountableTopology
theorem fact260 : LindelofSpace TopologyByExample.DisjointCubes :=
  propLogic2 _ _ fact259 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.DisjointCubes)))
theorem fact261 : LocallyCompactSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.locallyCompactSpace
theorem fact262 : LocallyConnectedSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.locallyConnectedSpace
theorem fact263 : LocallyPathConnectedSpace TopologyByExample.DisjointCubes :=
  propLogic24 _ _ _ fact247 fact262 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.DisjointCubes)))
theorem fact264 : WeaklyLocallyCompactSpace TopologyByExample.DisjointCubes :=
  propLogic1 _ _ fact261 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.DisjointCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition265 : Nonempty TopologyByExample.DisjointCubes := by
  have h441 : Nonempty TopologyByExample.DisjointCubes := inferInstance
  exact h441
theorem fact266 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.DisjointCubes) :=
  have _h442 : Nonempty TopologyByExample.DisjointCubes := condition265
  propLogic9 _ _ fact264 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.DisjointCubes)))
theorem fact267 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_punctiformSpace
theorem fact268 : ¬(TopologyByExample.RigidSpace TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_rigidSpace
theorem fact269 : T2Space TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.t2Space
theorem fact270 : T1Space TopologyByExample.DisjointCubes :=
  propLogic2 _ _ fact269 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DisjointCubes)))
theorem fact271 : ¬(TotallyDisconnectedSpace TopologyByExample.DisjointCubes) :=
  propLogic3 _ _ fact257 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.DisjointCubes)))
theorem fact272 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.DisjointCubes) :=
  propLogic14 _ _ _ fact270 fact271 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.DisjointCubes)))
theorem fact273 : TopologicalSpace.SeparableSpace TopologyByExample.DisjointCubes :=
  propLogic1 _ _ fact259 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.DisjointCubes)))
theorem fact274 : SigmaCompactSpace TopologyByExample.DisjointCubes :=
  propLogic10 _ _ _ fact260 fact264 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.DisjointCubes)))
theorem fact275 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DisjointCubes) :=
  propLogic6 _ _ _ fact263 fact255 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.DisjointCubes)))
theorem fact276 : ¬(TotallySeparatedSpace TopologyByExample.DisjointCubes) :=
  propLogic3 _ _ fact271 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DisjointCubes)))
theorem fact277 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.DisjointCubes :=
  propLogic17 _ _ _ _ fact259 fact250 fact252 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.DisjointCubes)))
theorem fact278 : ¬(ZeroDimensionalSpace TopologyByExample.DisjointCubes) :=
  propLogic43 _ _ _ fact260 fact254 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.DisjointCubes)))
theorem fact279 : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
theorem fact280 : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
theorem fact281 : CompactSpace Unit :=
  propLogic29 _ _ _ fact279 fact280 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (Unit)))
theorem fact282 : Subsingleton Unit := inferInstance
theorem fact283 : DiscreteTopology Unit :=
  propLogic2 _ _ fact282 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Unit)))
theorem fact284 : TopologicalSpace.IsCompletelyMetrizableSpace Unit :=
  propLogic2 _ _ fact283 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Unit)))
theorem fact285 : TopologyByExample.CountableDenseHomogeneousSpace Unit :=
  propLogic2 _ _ fact283 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Unit)))
theorem fact286 : TopologyByExample.CountableDimensionalSpace Unit :=
  propLogic2 _ _ fact280 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (Unit)))
theorem fact287 : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
theorem fact288 : TopologyByExample.DimAtMostOneSpace Unit :=
  propLogic2 _ _ fact280 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (Unit)))
theorem fact289 : TopologyByExample.FiniteDimensionalSpace Unit :=
  propLogic1 _ _ fact288 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Unit)))
theorem fact290 : TopologyByExample.HasCountableDispersionSet Unit :=
  propLogic1 _ _ fact280 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition291 : Nonempty Unit := by
  have h479 : Nonempty Unit := inferInstance
  exact h479
theorem fact292 : TopologyByExample.HasIsolatedPoint Unit :=
  have _h480 : Nonempty Unit := condition291
  propLogic2 _ _ fact282 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (Unit)))
theorem fact293 : LocallyCompactSpace Unit :=
  propLogic11 _ _ _ fact287 fact281 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (Unit)))
theorem fact294 : LocallyConnectedSpace Unit :=
  propLogic1 _ _ fact287 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Unit)))
theorem fact295 : T2Space Unit :=
  propLogic1 _ _ fact287 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (Unit)))
theorem fact296 : NormalSpace Unit :=
  propLogic10 _ _ _ fact281 fact295 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (Unit)))
theorem fact297 : ¬(TopologyByExample.NowhereLocallyCompactSpace Unit) :=
  propLogic104 _ _ fact292 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (Unit)))
theorem fact298 : TopologyByExample.RigidSpace Unit := TopologyByExample.PolishSpaces.rigid_of_subsingleton
theorem fact299 : TopologyByExample.PunctiformSpace Unit :=
  propLogic112 _ _ _ fact280 fact298 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (Unit)) (h2 := h2))
theorem fact300 : SecondCountableTopology Unit :=
  propLogic1 _ _ fact280 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Unit)))
theorem fact301 : TopologicalSpace.SeparableSpace Unit :=
  propLogic1 _ _ fact300 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Unit)))
theorem fact302 : SigmaCompactSpace Unit :=
  propLogic1 _ _ fact281 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Unit)))
theorem fact303 : T1Space Unit :=
  propLogic2 _ _ fact295 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Unit)))
theorem fact304 : TotallyDisconnectedSpace Unit :=
  propLogic24 _ _ _ fact281 fact299 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (Unit)))
theorem fact305 : TopologyByExample.WeaklyInfiniteDimensionalSpace Unit :=
  propLogic11 _ _ _ fact296 fact289 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (Unit)))
theorem fact306 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic29 _ _ _ fact100 fact173 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact307 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic29 _ _ _ fact116 fact190 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact308 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic113 _ _ _ _ _ _ _ _ fact104 fact147 fact170 fact188 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact309 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic114 _ _ _ _ _ _ _ _ fact104 fact147 fact170 fact189 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact310 : ¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h515 : Nonempty (ℕ → Bool) := condition135
  have _h516 : Nonempty TopologyByExample.CombSpace := condition203
  propLogic115 _ _ _ _ _ _ _ _ _ _ _ _ _ fact101 fact160 fact127 fact206 («conditional_rule.product-cds-polish-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact311 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  propLogic36 _ _ _ fact127 («conditional_rule.product-has-isolated-point» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact312 : LocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic29 _ _ _ fact132 fact201 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact313 : NormalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic87 _ _ _ _ _ _ _ _ _ _ _ fact104 fact145 fact149 fact202 fact192 («conditional_rule.product-normal-compact-regular-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact314 : SecondCountableTopology ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic29 _ _ _ fact149 fact179 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact315 : TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic29 _ _ _ fact153 fact210 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact316 : SigmaCompactSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic29 _ _ _ fact154 fact183 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact317 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic11 _ _ _ fact313 fact309 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))))
theorem fact318 : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem fact319 : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem fact320 : TopologyByExample.BihomogeneousSpace ℝ :=
  propLogic1 _ _ fact318 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ)))
theorem fact321 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact322 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact323 : ∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder := TopologyByExample.PolishSpaces.realLine_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact324 : CompletelyNormalSpace ℝ := by
  first
  | infer_instance
  |
    have h535 : (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (CompletelyNormalSpace ℝ) := by
      clear * -
      let X : Type _ := ℝ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℝ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℝ)
    have h534 : CompletelyNormalSpace ℝ := propLogic2 (CompletelyNormalSpace ℝ) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) fact323 h535
    exact h534
theorem fact325 : CompletelyRegularSpace ℝ :=
  propLogic1 _ _ fact318 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℝ)))
theorem fact326 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact327 : PreconnectedSpace ℝ :=
  propLogic2 _ _ fact326 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact328 : TopologyByExample.CountableDenseHomogeneousSpace ℝ := TopologyByExample.PolishSpaces.realLine_countableDenseHomogeneous
theorem fact329 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact330 : TopologyByExample.CountableDimensionalSpace ℝ :=
  propLogic2 _ _ fact329 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℝ)))
theorem fact331 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact332 : TopologyByExample.DimAtMostOneSpace ℝ :=
  propLogic2 _ _ fact329 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℝ)))
theorem fact333 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition334 : Nonempty ℝ := by
  have h546 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h546
theorem fact335 : ¬(Subsingleton ℝ) :=
  have _h547 : Nonempty ℝ := condition334
  propLogic3 _ _ fact333 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact336 : ¬(DiscreteTopology ℝ) :=
  propLogic89 _ _ _ fact327 fact335 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact337 : TopologyByExample.FiniteDimensionalSpace ℝ :=
  propLogic1 _ _ fact332 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℝ)))
theorem fact338 : TopologyByExample.HasCountableDispersionSet ℝ :=
  propLogic1 _ _ fact329 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℝ)))
theorem fact339 : TopologyByExample.HomogeneousSpace ℝ :=
  propLogic1 _ _ fact320 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ)))
theorem fact340 : ¬(TopologyByExample.HasIsolatedPoint ℝ) :=
  propLogic25 _ _ _ fact339 fact336 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℝ)))
theorem fact341 : ¬(IndiscreteTopology ℝ) :=
  propLogic3 _ _ fact321 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact342 : LocallyCompactSpace ℝ :=
  propLogic24 _ _ _ fact327 fact329 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (ℝ)))
theorem fact343 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact344 : LocallyConnectedSpace ℝ :=
  propLogic2 _ _ fact343 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact345 : ¬(TopologyByExample.NowhereLocallyCompactSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_nowhereLocallyCompact
theorem fact346 : ¬(TopologyByExample.PunctiformSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_punctiform
theorem fact347 : RegularSpace ℝ :=
  propLogic1 _ _ fact325 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℝ)))
theorem fact348 : ¬(TopologyByExample.RigidSpace ℝ) :=
  propLogic95 _ _ _ fact329 fact346 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (ℝ)) (h2 := h2))
theorem fact349 : ¬(TopologyByExample.ScatteredSpace ℝ) :=
  propLogic8 _ _ _ fact319 fact335 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (ℝ)))
theorem fact350 : SecondCountableTopology ℝ :=
  propLogic1 _ _ fact329 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact351 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic1 _ _ fact350 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (ℝ)))
theorem fact352 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact353 : SigmaCompactSpace ℝ :=
  propLogic2 _ _ fact352 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact354 : TopologyByExample.SigmaLocallyFiniteBase ℝ :=
  propLogic1 _ _ fact350 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (ℝ)))
theorem fact355 : T2Space ℝ :=
  propLogic1 _ _ fact331 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact356 : T1Space ℝ :=
  propLogic2 _ _ fact355 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact357 : ¬(TotallyDisconnectedSpace ℝ) :=
  propLogic3 _ _ fact346 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℝ)))
theorem fact358 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ) :=
  propLogic16 _ _ _ fact326 fact335 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (ℝ)))
theorem fact359 : ¬(TotallySeparatedSpace ℝ) :=
  propLogic3 _ _ fact357 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℝ)))
theorem fact360 : TopologyByExample.WeaklyInfiniteDimensionalSpace ℝ :=
  propLogic17 _ _ _ _ fact350 fact324 fact330 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℝ)))
theorem fact361 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic18 _ _ _ fact327 fact341 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact362 : ¬(CompactSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic27 _ _ _ fact40 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact363 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic44 _ _ _ fact100 fact43 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition364 : Nonempty ℕ := by
  have h599 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h599
  have h598 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h599
    exact (inferInstance))
  exact h598
theorem fact365 : ¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  have _h597 : Nonempty (ℕ → Bool) := condition135
  have _h600 : Nonempty ℕ := condition364
  propLogic116 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact366 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  have _h604 : Nonempty (ℕ → Bool) := condition135
  have _h605 : Nonempty ℕ := condition364
  propLogic116 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact367 : ¬(ContractibleSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic4 _ _ fact366 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → Bool) ⊕ (ℕ))))
theorem fact368 : TopologyByExample.CountableDenseHomogeneousSpace ℕ :=
  propLogic2 _ _ fact38 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (ℕ)))
theorem fact369 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic29 _ _ _ fact114 fact368 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact370 : TopologyByExample.CountableDimensionalSpace ℕ :=
  propLogic1 _ _ fact89 (fun _ ↦ «conditional_rule.countable-implies-countable-dimensional» (X := (ℕ)))
theorem fact371 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic44 _ _ _ fact116 fact370 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact372 : TopologyByExample.DimAtMostOneSpace ℕ :=
  propLogic2 _ _ fact60 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ)))
theorem fact373 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic44 _ _ _ fact117 fact372 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact374 : ¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic36 _ _ _ fact118 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact375 : TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic44 _ _ _ fact115 fact60 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact376 : TopologyByExample.FiniteDimensionalSpace ℕ :=
  propLogic1 _ _ fact372 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ)))
theorem fact377 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic44 _ _ _ fact119 fact376 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact378 : ¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic3 _ _ fact365 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → Bool) ⊕ (ℕ))))
theorem fact379 : TopologyByExample.HasCountableDispersionSet ℕ :=
  propLogic1 _ _ fact89 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (ℕ)))
theorem fact380 : TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic44 _ _ _ fact123 fact379 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact381 : TopologyByExample.AdmitsTopologicalGroupStructure ℕ := TopologyByExample.PolishSpaces.nat_admitsTopologicalGroupStructure
theorem fact382 : TopologyByExample.HasIsolatedPoint ℕ :=
  propLogic7 _ _ _ fact73 fact381 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (ℕ)) (h2 := h2))
theorem fact383 : TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic46 _ _ _ fact382 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact384 : ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic44 _ _ _ fact147 fact57 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact385 : SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic44 _ _ _ fact149 fact61 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact386 : T1Space ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic44 _ _ _ fact160 fact67 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact387 : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h645 : (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ))) → (SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ))) → (T1Space ((ℕ → Bool) ⊕ (ℕ))) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder) := by
      clear * -
      let X : Type _ := (ℕ → Bool) ⊕ (ℕ)
      intro h1 h2 h3
      let : ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ)) := h1
      let : SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ)) := h2
      let : T1Space ((ℕ → Bool) ⊕ (ℕ)) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder)
    have h638 : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder := propLogic58 (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder) (SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ))) (T1Space ((ℕ → Bool) ⊕ (ℕ))) (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ))) fact384 fact385 fact386 h645
    exact h638
theorem fact388 : LocallyConnectedSpace ℕ :=
  propLogic1 _ _ fact38 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact389 : LocallyCompactSpace ℕ :=
  propLogic5 _ _ _ fact388 fact60 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (ℕ)))
theorem fact390 : LocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic44 _ _ _ fact132 fact389 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact391 : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic36 _ _ _ fact133 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact392 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic36 _ _ _ fact136 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact393 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic44 _ _ _ fact153 fact90 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact394 : SigmaCompactSpace ℕ :=
  propLogic1 _ _ fact89 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ)))
theorem fact395 : SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic44 _ _ _ fact154 fact394 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact396 : TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic44 _ _ _ fact162 fact76 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact397 : TopologyByExample.FullyT4Space ℕ :=
  propLogic1 _ _ fact38 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (ℕ)))
theorem fact398 : NormalSpace ℕ :=
  propLogic1 _ _ fact397 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (ℕ)))
theorem fact399 : TopologyByExample.WeaklyInfiniteDimensionalSpace ℕ :=
  propLogic11 _ _ _ fact398 fact376 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (ℕ)))
theorem fact400 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic44 _ _ _ fact168 fact399 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact401 : CompactSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic44 _ _ _ fact104 fact103 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact402 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic44 _ _ _ fact100 fact99 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact403 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic29 _ _ _ fact114 fact139 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact404 : TopologyByExample.ScatteredSpace Bool :=
  propLogic1 _ _ fact98 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact405 : TopologyByExample.HasIsolatedPoint Bool :=
  propLogic7 _ _ _ fact404 fact120 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (Bool)) (h2 := h2))
theorem fact406 : TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic46 _ _ _ fact405 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact407 : LocallyCompactSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic44 _ _ _ fact132 fact131 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact408 : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic36 _ _ _ fact133 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact409 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic44 _ _ _ fact153 fact152 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact410 : SigmaCompactSpace Bool :=
  propLogic1 _ _ fact103 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Bool)))
theorem fact411 : SigmaCompactSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic44 _ _ _ fact154 fact410 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (Bool)))
end TopologyByExample.Slices.PolishSpaces.Witnesses.Shared03
