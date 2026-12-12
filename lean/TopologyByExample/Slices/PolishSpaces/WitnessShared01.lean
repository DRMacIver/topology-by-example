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
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.PuncturedInterval
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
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
public import TopologyByExample.Theorems.OpenProblemSpaceProperties
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesCDHAndTail
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesClassic3
public import TopologyByExample.Theorems.PolishSpacesExamples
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
theorem fact0 : CompactSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact1 : CountablyCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact2 : TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact3 : RegularSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ fact2 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact4 : BaireSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic1 _ _ _ fact1 fact3 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact5 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.SineInsertionConstruction.not_biconnected
theorem fact6 : WeaklyLocallyCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact7 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic1 _ _ _ fact2 fact6 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact8 : PerfectlyNormalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ fact2 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact9 : CompletelyNormalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic2 _ _ fact8 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact10 : PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact11 : SecondCountableTopology TopologyByExample.SineInsertionConstruction.Space := TopologyByExample.SineInsertionConstruction.secondCountableTopology
theorem fact12 : TopologicalSpace.SeparableSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ fact11 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact13 : LocallyCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic1 _ _ _ fact3 fact6 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact14 : ¬(LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.SineInsertionConstruction.not_locallyConnectedSpace
theorem fact15 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic60 _ _ _ _ _ _ fact7 fact12 fact10 fact13 fact14 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact16 : SigmaCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact17 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact18 : T1Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic2 _ _ fact17 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact19 : TopologyByExample.HasCountableDispersionSet TopologyByExample.SineInsertionConstruction.Space := TopologyByExample.OpenProblemSpaceProperties.arclessDecomposableContinuum_hasCountableDispersionSet
theorem fact20 : TopologyByExample.DimAtMostOneSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic61 _ _ _ _ _ fact16 fact3 fact18 fact19 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact21 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ fact20 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact22 : TopologyByExample.CountableDimensionalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic5 _ _ _ _ fact21 fact11 fact3 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact23 : ¬(DiscreteTopology TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic6 _ _ fact14 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact24 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.PolishSpaces.sineInsertion_not_embeddableInRealLine
theorem fact25 : ¬(Subsingleton TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic7 _ _ fact5 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact26 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic41 _ _ _ _ fact10 fact18 fact25 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact27 : T2Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ fact2 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact28 : ¬(TotallyDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic49 _ _ _ fact10 fact23 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact29 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic8 _ _ _ fact0 fact28 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact30 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic62 _ _ _ _ _ _ _ _ fact27 fact3 fact11 fact4 fact19 fact29 fact14 (fun _ _ _ _ _ _ h7 ↦ «conditional_rule.homogeneous-baire-cds-not-punctiform-implies-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (h7 := h7))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact31 : ¬(∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) := by
  have h46 : (∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) → (PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space) → (LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.SineInsertionConstruction.Space
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space)
  have h45 : ¬(∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) := propLogic63 (PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space) (∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) fact10 fact14 h46
  exact h45
theorem fact32 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic15 _ _ _ _ _ fact27 fact4 fact16 fact25 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact33 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic48 _ _ _ fact10 fact30 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact34 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic16 _ _ _ fact18 fact28 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact35 : ¬(TotallySeparatedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic7 _ _ fact28 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact36 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic12 _ _ _ _ fact11 fact9 fact22 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact37 : ¬(ZeroDimensionalSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic64 _ _ _ _ fact11 fact18 fact24 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact38 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact39 : ¬(Finite ℕ) :=
  have h62 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h62
  (by
    let X := ℕ
    let h_infinite := h62
    exact (Infinite.not_finite))
theorem fact40 : ¬(TopologyByExample.AbelianHomeomorphismGroup ℕ) :=
  propLogic34 _ _ _ fact38 fact39 (fun _ _ ↦ «conditional_rule.discrete-abelian-homeo-implies-finite» (X := (ℕ)))
theorem fact41 : TopologyByExample.AdmitsTopologicalGroupStructure ℕ := TopologyByExample.PolishSpaces.nat_admitsTopologicalGroupStructure
theorem fact42 : TopologyByExample.BihomogeneousSpace ℕ :=
  propLogic0 _ _ fact41 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ)))
theorem fact43 : ¬(CompactSpace ℕ) :=
  propLogic34 _ _ _ fact38 fact39 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact44 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogic2 _ _ fact38 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact45 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h72 : (DiscreteTopology ℕ) → (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) := by
      clear * -
      let X : Type _ := ℕ
      intro h1
      let : DiscreteTopology ℕ := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder)
    have h71 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := propLogic0 (DiscreteTopology ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) fact38 h72
    exact h71
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact46 : CompletelyNormalSpace ℕ := by
  first
  | infer_instance
  |
    have h73 : (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) → (CompletelyNormalSpace ℕ) := by
      clear * -
      let X : Type _ := ℕ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℕ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℕ)
    have h70 : CompletelyNormalSpace ℕ := propLogic2 (CompletelyNormalSpace ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) fact45 h73
    exact h70
theorem fact47 : ¬(Subsingleton ℕ) :=
  propLogic7 _ _ fact39 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem fact48 : ¬(PreconnectedSpace ℕ) :=
  propLogic34 _ _ _ fact38 fact47 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
theorem fact49 : ¬(TopologyByExample.PathPreconnectedSpace ℕ) :=
  propLogic7 _ _ fact48 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℕ)))
theorem fact50 : ¬(ContractibleSpace ℕ) :=
  propLogic6 _ _ fact49 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℕ)))
theorem fact51 : Countable ℕ :=
  have h83 : Countable ℕ := inferInstance
  let : Countable ℕ := h83
  (by
    let X := ℕ
    let h_countable := h83
    exact (inferInstance))
theorem fact52 : TopologyByExample.CountableDenseHomogeneousSpace ℕ :=
  propLogic2 _ _ fact38 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (ℕ)))
theorem fact53 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact54 : TopologyByExample.CountableDimensionalSpace ℕ :=
  propLogic2 _ _ fact53 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ)))
theorem fact55 : TopologyByExample.DimAtMostOneSpace ℕ :=
  propLogic2 _ _ fact53 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ)))
theorem fact56 : ExtremallyDisconnected ℕ :=
  propLogic0 _ _ fact38 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (ℕ)))
theorem fact57 : TopologyByExample.FiniteDimensionalSpace ℕ :=
  propLogic0 _ _ fact55 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ)))
theorem fact58 : ¬(TopologyByExample.FixedPointProperty ℕ) :=
  propLogic11 _ _ _ fact53 fact43 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (ℕ)))
theorem fact59 : TopologyByExample.HasCountableDispersionSet ℕ :=
  propLogic0 _ _ fact51 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (ℕ)))
theorem fact60 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic0 _ _ fact38 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact61 : TopologyByExample.HasIsolatedPoint ℕ :=
  propLogic54 _ _ _ fact60 fact41 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (ℕ)) (h2 := h2))
theorem fact62 : TopologyByExample.HomogeneousSpace ℕ :=
  propLogic0 _ _ fact42 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ)))
theorem fact63 : LindelofSpace ℕ :=
  propLogic0 _ _ fact51 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (ℕ)))
theorem fact64 : LocallyConnectedSpace ℕ :=
  propLogic0 _ _ fact38 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact65 : LocallyCompactSpace ℕ :=
  propLogic21 _ _ _ fact64 fact53 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (ℕ)))
theorem fact66 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic0 _ _ fact38 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact67 : ¬(TopologyByExample.NowhereLocallyCompactSpace ℕ) :=
  propLogic65 _ _ fact61 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ)))
theorem fact68 : ZeroDimensionalSpace ℕ :=
  propLogic0 _ _ fact38 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact69 : T0Space ℕ :=
  propLogic0 _ _ fact60 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact70 : TotallySeparatedSpace ℕ :=
  propLogic21 _ _ _ fact68 fact69 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem fact71 : TotallyDisconnectedSpace ℕ :=
  propLogic2 _ _ fact70 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem fact72 : TopologyByExample.PunctiformSpace ℕ :=
  propLogic2 _ _ fact71 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℕ)))
theorem fact73 : RegularSpace ℕ :=
  propLogic0 _ _ fact66 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (ℕ)))
theorem fact74 : ¬(TopologyByExample.RigidSpace ℕ) :=
  propLogic7 _ _ fact40 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (ℕ)))
theorem fact75 : SecondCountableTopology ℕ :=
  propLogic0 _ _ fact53 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact76 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic0 _ _ fact51 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact77 : T2Space ℕ :=
  propLogic0 _ _ fact66 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact78 : TopologyByExample.SequentiallyDiscreteSpace ℕ :=
  propLogic4 _ _ _ fact56 fact77 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (ℕ)))
theorem fact79 : SigmaCompactSpace ℕ :=
  propLogic0 _ _ fact51 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ)))
theorem fact80 : T1Space ℕ :=
  propLogic2 _ _ fact77 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact81 : TopologyByExample.TotallyPathDisconnectedSpace ℕ :=
  propLogic0 _ _ fact78 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (ℕ)))
theorem fact82 : TopologyByExample.WeaklyInfiniteDimensionalSpace ℕ :=
  propLogic12 _ _ _ _ fact75 fact46 fact54 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ)))
theorem fact83 : WeaklyLocallyCompactSpace ℕ :=
  propLogic0 _ _ fact38 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
theorem fact84 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact85 : Finite Bool :=
  have h148 : Finite Bool := inferInstance
  let : Finite Bool := h148
  (by
    let X := Bool
    let h_finite := h148
    exact (inferInstance))
theorem fact86 : AlexandrovDiscrete Bool :=
  propLogic2 _ _ fact85 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Bool)))
theorem fact87 : TopologyByExample.BihomogeneousSpace Bool :=
  propLogic0 _ _ fact84 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Bool)))
theorem fact88 : CompactSpace Bool :=
  propLogic2 _ _ fact85 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact89 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact90 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic2 _ _ fact89 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact91 : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h159 : (DiscreteTopology Bool) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) := by
      clear * -
      let X : Type _ := Bool
      intro h1
      let : DiscreteTopology Bool := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder)
    have h158 : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder := propLogic0 (DiscreteTopology Bool) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) fact89 h159
    exact h158
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact92 : CompletelyNormalSpace Bool := by
  first
  | infer_instance
  |
    have h160 : (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) → (CompletelyNormalSpace Bool) := by
      clear * -
      let X : Type _ := Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace Bool)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace Bool)
    have h157 : CompletelyNormalSpace Bool := propLogic2 (CompletelyNormalSpace Bool) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) fact91 h160
    exact h157
theorem fact93 : ¬(Subsingleton Bool) :=
  have h163 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h163
  (by
    let X := Bool
    let h_nontrivial := h163
    exact (not_subsingleton X))
theorem fact94 : ¬(PreconnectedSpace Bool) :=
  propLogic34 _ _ _ fact89 fact93 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact95 : ¬(TopologyByExample.PathPreconnectedSpace Bool) :=
  propLogic7 _ _ fact94 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Bool)))
theorem fact96 : ¬(ContractibleSpace Bool) :=
  propLogic6 _ _ fact95 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (Bool)))
theorem fact97 : Countable Bool :=
  propLogic2 _ _ fact85 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Bool)))
theorem fact98 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic2 _ _ fact89 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact99 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact100 : TopologyByExample.CountableDimensionalSpace Bool :=
  propLogic2 _ _ fact99 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (Bool)))
theorem fact101 : TopologyByExample.DimAtMostOneSpace Bool :=
  propLogic2 _ _ fact99 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (Bool)))
theorem fact102 : TopologyByExample.FiniteDimensionalSpace Bool :=
  propLogic0 _ _ fact101 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Bool)))
theorem fact103 : ¬(TopologyByExample.FixedPointProperty Bool) :=
  propLogic8 _ _ _ fact84 fact93 (fun _ _ ↦ «conditional_rule.admits-topological-group-structure-fixed-point-property-implies-subsingleton» (X := (Bool)))
theorem fact104 : TopologyByExample.HasCountableDispersionSet Bool :=
  propLogic0 _ _ fact99 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (Bool)))
theorem fact105 : TopologyByExample.ScatteredSpace Bool :=
  propLogic0 _ _ fact89 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact106 : TopologyByExample.HasIsolatedPoint Bool :=
  propLogic54 _ _ _ fact105 fact84 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (Bool)) (h2 := h2))
theorem fact107 : ¬(TopologyByExample.HomeomorphismFixedPointProperty Bool) :=
  propLogic8 _ _ _ fact89 fact93 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Bool)))
theorem fact108 : TopologyByExample.HomogeneousSpace Bool :=
  propLogic0 _ _ fact87 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Bool)))
theorem fact109 : LocallyCompactSpace Bool :=
  propLogic0 _ _ fact86 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Bool)))
theorem fact110 : LocallyConnectedSpace Bool :=
  propLogic0 _ _ fact89 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (Bool)))
theorem fact111 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic0 _ _ fact89 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact112 : ¬(TopologyByExample.NowhereLocallyCompactSpace Bool) :=
  propLogic65 _ _ fact106 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (Bool)))
theorem fact113 : TotallyDisconnectedSpace Bool :=
  propLogic40 _ _ _ _ fact88 fact99 fact98 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact114 : TopologyByExample.PunctiformSpace Bool :=
  propLogic2 _ _ fact113 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (Bool)))
theorem fact115 : RegularSpace Bool :=
  propLogic0 _ _ fact111 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Bool)))
theorem fact116 : ¬(TopologyByExample.RigidSpace Bool) :=
  propLogic66 _ _ _ fact107 fact84 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-not-admits-group» (X := (Bool)) (h2 := h2))
theorem fact117 : SecondCountableTopology Bool :=
  propLogic0 _ _ fact99 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact118 : TopologicalSpace.SeparableSpace Bool :=
  propLogic0 _ _ fact117 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact119 : SigmaCompactSpace Bool :=
  propLogic0 _ _ fact88 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Bool)))
theorem fact120 : TopologyByExample.StronglyTwoHomogeneousSpace Bool :=
  propLogic0 _ _ fact89 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (Bool)))
theorem fact121 : T2Space Bool :=
  propLogic0 _ _ fact111 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact122 : T1Space Bool :=
  propLogic2 _ _ fact121 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact123 : TopologyByExample.TotallyPathDisconnectedSpace Bool :=
  propLogic0 _ _ fact113 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Bool)))
theorem fact124 : TotallySeparatedSpace Bool :=
  propLogic67 _ _ _ fact120 fact94 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (Bool)) (h2 := h2))
theorem fact125 : TopologyByExample.WeaklyInfiniteDimensionalSpace Bool :=
  propLogic12 _ _ _ _ fact117 fact92 fact100 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (Bool)))
theorem fact126 : ZeroDimensionalSpace Bool :=
  propLogic0 _ _ fact89 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact127 : ¬(TopologyByExample.AbelianHomeomorphismGroup (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HomeoGroups.halfOpenInterval_not_abelian
theorem fact128 : TopologyByExample.ArcConnectedSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.arcConnectedSpace_halfOpenInterval
theorem fact129 : TopologicalSpace.MetrizableSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.metrizableSpace
theorem fact130 : RegularSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact129 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact131 : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) ∧ WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.sigmaLocallyCompact
theorem fact132 : WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact131 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem fact133 : BaireSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ _ fact130 fact132 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact134 : ¬(CompactSpace (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HalfOpenInterval.not_compactSpace
theorem fact135 : TopologicalSpace.IsCompletelyMetrizableSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ _ fact129 fact132 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact136 : TopologyByExample.PathPreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact128 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact137 : PreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact136 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact138 : TopologyByExample.EmbeddableInRealLine (Set.Ico (0 : ℝ) 1) := TopologyByExample.PolishSpaces.halfOpenInterval_embeddableInRealLine
theorem fact139 : TopologyByExample.CountableDimensionalSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact138 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact140 : TopologyByExample.CWComplexSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.CWManifolds.halfOpenInterval_cwComplexSpace
theorem fact141 : ¬(TopologyByExample.FixedPointProperty (Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.halfOpenInterval_not_fixedPointProperty
theorem fact142 : T2Space (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact129 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact143 : T1Space (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact142 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Set.Ico (0 : ℝ) 1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition144 : Nonempty (Set.Ico (0 : ℝ) 1) := by
  have h247 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  exact h247
theorem fact145 : ¬(Subsingleton (Set.Ico (0 : ℝ) 1)) :=
  have _h248 : Nonempty (Set.Ico (0 : ℝ) 1) := condition144
  propLogic7 _ _ fact141 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact146 : ¬(TopologyByExample.HasIsolatedPoint (Set.Ico (0 : ℝ) 1)) :=
  propLogic41 _ _ _ _ fact137 fact143 fact145 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact147 : ¬(IndiscreteTopology (Set.Ico (0 : ℝ) 1)) :=
  propLogic7 _ _ fact134 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact148 : LocallyCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ _ fact130 fact132 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact149 : LocallyConnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact140 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact150 : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact131 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem fact151 : ¬(TopologyByExample.NowhereLocallyCompactSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic15 _ _ _ _ _ fact142 fact133 fact150 fact145 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact152 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic48 _ _ _ fact136 fact145 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact153 : ¬(TopologyByExample.PunctiformSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic6 _ _ fact152 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact154 : ¬(TopologyByExample.RigidSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic7 _ _ fact127 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact155 : ¬(TopologyByExample.ScatteredSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic8 _ _ _ fact128 fact145 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact156 : SecondCountableTopology (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact138 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact157 : TopologicalSpace.SeparableSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact156 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact158 : ¬(TotallyDisconnectedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic6 _ _ fact152 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact159 : ¬(TotallySeparatedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic7 _ _ fact158 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact160 : ¬(ZeroDimensionalSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic49 _ _ _ fact137 fact147 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact161 : CompactSpace (OnePoint (ℕ)) :=
  propLogic68 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
theorem fact162 : RegularSpace (OnePoint (ℕ)) :=
  propLogic69 _ _ _ _ fact77 fact83 («conditional_rule.one-point-compactification-regular-iff» (X := (ℕ)))
theorem fact163 : T2Space (OnePoint (ℕ)) :=
  propLogic70 _ _ _ fact77 fact83 («conditional_rule.one-point-compactification-t2» (X := (ℕ)))
theorem fact164 : TopologyByExample.EmbeddableInRealLine (OnePoint (ℕ)) :=
  propLogic71 _ _ _ _ _ _ _ _ fact38 fact51 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem fact165 : SecondCountableTopology (OnePoint (ℕ)) :=
  propLogic0 _ _ fact164 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (OnePoint (ℕ))))
theorem fact166 : TopologicalSpace.MetrizableSpace (OnePoint (ℕ)) :=
  propLogic5 _ _ _ _ fact162 fact163 fact165 (fun _ _ _ ↦ «conditional_rule.regular-t2-second-countable-implies-metrizable» (X := (OnePoint (ℕ))))
theorem fact167 : WeaklyLocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic0 _ _ fact161 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint (ℕ))))
theorem fact168 : TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint (ℕ)) :=
  propLogic1 _ _ _ fact166 fact167 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (OnePoint (ℕ))))
theorem fact169 : Countable (OnePoint (ℕ)) :=
  propLogic43 _ _ fact51 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
theorem fact170 : TopologyByExample.CountableDimensionalSpace (OnePoint (ℕ)) :=
  propLogic72 _ _ fact54 («conditional_rule.one-point-compactification-countable-dimensional» (X := (ℕ)))
theorem fact171 : TopologyByExample.DimAtMostOneSpace (OnePoint (ℕ)) :=
  propLogic73 _ _ _ _ fact77 fact83 fact55 («conditional_rule.one-point-compactification-dim-at-most-one» (X := (ℕ)))
theorem fact172 : ¬(DiscreteTopology (OnePoint (ℕ))) :=
  propLogic74 _ _ fact43 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
theorem fact173 : TopologyByExample.FiniteDimensionalSpace (OnePoint (ℕ)) :=
  propLogic73 _ _ _ _ fact77 fact83 fact57 («conditional_rule.one-point-compactification-finite-dimensional» (X := (ℕ)))
theorem fact174 : TopologyByExample.HasCountableDispersionSet (OnePoint (ℕ)) :=
  propLogic75 _ _ _ _ _ _ _ _ fact59 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem fact175 : TopologyByExample.ScatteredSpace (OnePoint (ℕ)) :=
  propLogic43 _ _ fact60 («conditional_rule.one-point-compactification-scattered» (X := (ℕ)))
theorem fact176 : ¬(TopologyByExample.NowhereLocallyCompactSpace (OnePoint (ℕ))) :=
  propLogic76 _ _ _ _ _ _ _ _ («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem fact177 : TopologyByExample.HasIsolatedPoint (OnePoint (ℕ)) :=
  propLogic77 _ _ _ fact175 fact176 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-nowhere-locally-compact» (X := (OnePoint (ℕ))) (h2 := h2))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact178 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h314 : (((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℕ
      exact («conditional_rule.one-point-compactification-countable-discrete-linearly-orderable» (X := X) : ((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder)))
    have h313 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := propLogic78 (Countable ℕ) (DiscreteTopology ℕ) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) fact51 fact38 h314
    exact h313
theorem fact179 : LocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic1 _ _ _ fact162 fact167 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (OnePoint (ℕ))))
theorem fact180 : T1Space (OnePoint (ℕ)) :=
  propLogic43 _ _ fact80 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
theorem fact181 : TotallyDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic14 _ _ _ fact175 fact180 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (ℕ))))
theorem fact182 : ¬(LocallyConnectedSpace (OnePoint (ℕ))) :=
  propLogic20 _ _ _ fact181 fact172 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (OnePoint (ℕ))))
theorem fact183 : NormalSpace (OnePoint (ℕ)) :=
  propLogic69 _ _ _ _ fact77 fact83 («conditional_rule.one-point-compactification-normal» (X := (ℕ)))
theorem fact184 : TopologyByExample.PunctiformSpace (OnePoint (ℕ)) :=
  propLogic2 _ _ fact181 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (OnePoint (ℕ))))
theorem fact185 : ¬(TopologyByExample.RigidSpace (OnePoint (ℕ))) :=
  propLogic79 _ _ _ _ fact175 fact180 fact172 (fun _ _ _ ↦ «conditional_rule.scattered-t1-rigid-implies-discrete» (X := (OnePoint (ℕ))))
theorem fact186 : TopologicalSpace.SeparableSpace (OnePoint (ℕ)) :=
  propLogic43 _ _ fact76 («conditional_rule.one-point-compactification-separable» (X := (ℕ)))
theorem fact187 : SigmaCompactSpace (OnePoint (ℕ)) :=
  propLogic0 _ _ fact161 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (OnePoint (ℕ))))
theorem fact188 : T0Space (OnePoint (ℕ)) :=
  propLogic43 _ _ fact69 («conditional_rule.one-point-compactification-t0» (X := (ℕ)))
theorem fact189 : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic14 _ _ _ fact169 fact180 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (OnePoint (ℕ))))
theorem fact190 : ZeroDimensionalSpace (OnePoint (ℕ)) :=
  propLogic80 _ _ _ fact68 fact83 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (ℕ)))
theorem fact191 : TotallySeparatedSpace (OnePoint (ℕ)) :=
  propLogic21 _ _ _ fact190 fact188 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (OnePoint (ℕ))))
theorem fact192 : TopologyByExample.WeaklyInfiniteDimensionalSpace (OnePoint (ℕ)) :=
  propLogic81 _ _ _ _ fact77 fact83 fact82 («conditional_rule.one-point-compactification-weakly-infinite-dimensional» (X := (ℕ)))
theorem fact193 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.isCompletelyMetrizableSpace
theorem fact194 : BaireSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact193 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact195 : ¬(CompactSpace TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_compactSpace
theorem fact196 : TopologicalSpace.MetrizableSpace TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact193 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact197 : PerfectlyNormalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact196 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact198 : CompletelyNormalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact197 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact199 : ContractibleSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.contractibleSpace
theorem fact200 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact199 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact201 : PreconnectedSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact200 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact202 : SecondCountableTopology TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.secondCountableTopology
theorem fact203 : LindelofSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact202 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact204 : LocallyCompactSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.locallyCompactSpace
theorem fact205 : WeaklyLocallyCompactSpace TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact204 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact206 : SigmaCompactSpace TopologyByExample.OpenRigidDendrite :=
  propLogic4 _ _ _ fact203 fact205 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact207 : RegularSpace TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact196 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact208 : T2Space TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.t2Space
theorem fact209 : T1Space TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact208 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact210 : TopologyByExample.HasCountableDispersionSet TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.hasCountableDispersionSet
theorem fact211 : TopologyByExample.DimAtMostOneSpace TopologyByExample.OpenRigidDendrite :=
  propLogic61 _ _ _ _ _ fact206 fact207 fact209 fact210 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact212 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact211 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact213 : TopologyByExample.CountableDimensionalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic5 _ _ _ _ fact212 fact202 fact207 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact214 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_embeddableInRealLine
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact215 : ¬(∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) := by
  have h373 : (SecondCountableTopology TopologyByExample.OpenRigidDendrite) → (∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenRigidDendrite
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.OpenRigidDendrite := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite)
  have h372 : ¬(∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) (∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) (SecondCountableTopology TopologyByExample.OpenRigidDendrite) fact202 fact214 h373
  exact h372
theorem fact216 : ¬(DiscreteTopology TopologyByExample.OpenRigidDendrite) :=
  propLogic6 _ _ fact215 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact217 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition218 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h377 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h377
theorem fact219 : ¬(Subsingleton TopologyByExample.OpenRigidDendrite) :=
  have _h378 : Nonempty TopologyByExample.OpenRigidDendrite := condition218
  propLogic7 _ _ fact217 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact220 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.OpenRigidDendrite) :=
  propLogic41 _ _ _ _ fact201 fact209 fact219 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact221 : LocallyConnectedSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.locallyConnectedSpace
theorem fact222 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic50 _ _ _ _ _ fact208 fact194 fact206 fact199 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact223 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic48 _ _ _ fact200 fact219 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact224 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic6 _ _ fact223 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact225 : TopologyByExample.RigidSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.rigidSpace
theorem fact226 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic82 _ _ _ _ fact209 fact225 fact219 (fun _ _ _ ↦ «conditional_rule.scattered-t1-rigid-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact227 : TopologicalSpace.SeparableSpace TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact202 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact228 : ¬(TotallyDisconnectedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic6 _ _ fact223 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact229 : ¬(TotallySeparatedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic7 _ _ fact228 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact230 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic12 _ _ _ _ fact202 fact198 fact213 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact231 : ¬(ZeroDimensionalSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic64 _ _ _ _ fact202 fact209 fact214 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact232 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition233 : Nonempty ℝ := by
  have h400 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h400
theorem fact234 : ¬(CompactSpace (ℝ × ℝ)) :=
  have _h401 : Nonempty ℝ := condition233
  have _h402 : Nonempty ℝ := condition233
  propLogic59 _ _ fact232 («conditional_rule.product-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact235 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact236 : TopologicalSpace.IsCompletelyMetrizableSpace (ℝ × ℝ) :=
  propLogic83 _ _ fact235 fact235 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact237 : TopologicalSpace.MetrizableSpace ℝ :=
  propLogic0 _ _ fact235 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (ℝ)))
theorem fact238 : TopologicalSpace.MetrizableSpace (ℝ × ℝ) :=
  propLogic83 _ _ fact237 fact237 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact239 : PerfectlyNormalSpace (ℝ × ℝ) :=
  propLogic0 _ _ fact238 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℝ × ℝ)))
theorem fact240 : CompletelyNormalSpace (ℝ × ℝ) :=
  propLogic2 _ _ fact239 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℝ × ℝ)))
theorem fact241 : TopologyByExample.CountableDenseHomogeneousSpace (ℝ × ℝ) := TopologyByExample.PolishSpaces.plane_countableDenseHomogeneous
theorem fact242 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact243 : TopologyByExample.CountableDimensionalSpace ℝ :=
  propLogic2 _ _ fact242 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℝ)))
theorem fact244 : TopologyByExample.CountableDimensionalSpace (ℝ × ℝ) :=
  propLogic83 _ _ fact243 fact243 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℝ)) (Y := (ℝ)))
theorem fact245 : ¬(TopologyByExample.DimAtMostOneSpace (ℝ × ℝ)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_plane
theorem fact246 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact247 : PreconnectedSpace ℝ :=
  propLogic2 _ _ fact246 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact248 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
theorem fact249 : ¬(Subsingleton ℝ) :=
  have _h423 : Nonempty ℝ := condition233
  propLogic7 _ _ fact248 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact250 : ¬(DiscreteTopology ℝ) :=
  propLogic63 _ _ _ fact247 fact249 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact251 : ¬(DiscreteTopology (ℝ × ℝ)) :=
  have _h426 : Nonempty ℝ := condition233
  propLogic74 _ _ fact250 («conditional_rule.product-discrete-first-factor» (X := (ℝ)) (Y := (ℝ)))
theorem fact252 : ¬(TopologyByExample.EmbeddableInRealLine (ℝ × ℝ)) := TopologyByExample.PolishSpaces.plane_not_embeddableInRealLine
theorem fact253 : TopologyByExample.FiniteDimensionalSpace (ℝ × ℝ) := TopologyByExample.PolishSpaces.plane_finiteDimensional
theorem fact254 : ¬(TopologyByExample.HasCountableDispersionSet (ℝ × ℝ)) := TopologyByExample.PolishSpaces.plane_not_hasCountableDispersionSet
theorem fact255 : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem fact256 : TopologyByExample.BihomogeneousSpace ℝ :=
  propLogic0 _ _ fact255 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ)))
theorem fact257 : TopologyByExample.HomogeneousSpace ℝ :=
  propLogic0 _ _ fact256 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ)))
theorem fact258 : ¬(TopologyByExample.HasIsolatedPoint ℝ) :=
  propLogic9 _ _ _ fact257 fact250 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℝ)))
theorem fact259 : ¬(TopologyByExample.HasIsolatedPoint (ℝ × ℝ)) :=
  propLogic59 _ _ fact258 («conditional_rule.product-has-isolated-point» (X := (ℝ)) (Y := (ℝ)))
theorem fact260 : LocallyCompactSpace ℝ :=
  propLogic14 _ _ _ fact247 fact242 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (ℝ)))
theorem fact261 : LocallyCompactSpace (ℝ × ℝ) :=
  propLogic83 _ _ fact260 fact260 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact262 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact263 : LocallyConnectedSpace ℝ :=
  propLogic2 _ _ fact262 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact264 : LocallyConnectedSpace (ℝ × ℝ) :=
  propLogic83 _ _ fact263 fact263 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact265 : ¬(TopologyByExample.NowhereLocallyCompactSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_nowhereLocallyCompact
theorem fact266 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ × ℝ)) :=
  propLogic57 _ _ fact265 fact265 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℝ)) (Y := (ℝ)))
theorem fact267 : ¬(TopologyByExample.PunctiformSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_punctiform
theorem fact268 : ¬(TopologyByExample.PunctiformSpace (ℝ × ℝ)) :=
  have _h447 : Nonempty ℝ := condition233
  have _h448 : Nonempty ℝ := condition233
  propLogic84 _ _ fact267 («conditional_rule.product-punctiform-reflects» (X := (ℝ)) (Y := (ℝ)))
theorem fact269 : ¬(TopologyByExample.RigidSpace ℝ) :=
  propLogic85 _ _ _ fact242 fact267 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (ℝ)) (h2 := h2))
theorem fact270 : ¬(TopologyByExample.RigidSpace (ℝ × ℝ)) :=
  have _h453 : Nonempty ℝ := condition233
  have _h454 : Nonempty ℝ := condition233
  propLogic84 _ _ fact269 («conditional_rule.product-rigid-reflects» (X := (ℝ)) (Y := (ℝ)))
theorem fact271 : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem fact272 : ¬(TopologyByExample.ScatteredSpace ℝ) :=
  propLogic8 _ _ _ fact271 fact249 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (ℝ)))
theorem fact273 : ¬(TopologyByExample.ScatteredSpace (ℝ × ℝ)) :=
  have _h459 : Nonempty ℝ := condition233
  have _h460 : Nonempty ℝ := condition233
  propLogic59 _ _ fact272 («conditional_rule.product-scattered» (X := (ℝ)) (Y := (ℝ)))
theorem fact274 : SecondCountableTopology ℝ :=
  propLogic0 _ _ fact242 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact275 : SecondCountableTopology (ℝ × ℝ) :=
  propLogic83 _ _ fact274 fact274 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact276 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic0 _ _ fact274 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (ℝ)))
theorem fact277 : TopologicalSpace.SeparableSpace (ℝ × ℝ) :=
  propLogic83 _ _ fact276 fact276 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℝ)) (Y := (ℝ)))
theorem fact278 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact279 : SigmaCompactSpace ℝ :=
  propLogic2 _ _ fact278 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact280 : SigmaCompactSpace (ℝ × ℝ) :=
  propLogic83 _ _ fact279 fact279 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact281 : ¬(TotallyDisconnectedSpace ℝ) :=
  propLogic7 _ _ fact267 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℝ)))
theorem fact282 : ¬(TotallyDisconnectedSpace (ℝ × ℝ)) :=
  have _h477 : Nonempty ℝ := condition233
  have _h478 : Nonempty ℝ := condition233
  propLogic59 _ _ fact281 («conditional_rule.product-totally-disconnected» (X := (ℝ)) (Y := (ℝ)))
theorem fact283 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ) :=
  propLogic48 _ _ _ fact246 fact249 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (ℝ)))
theorem fact284 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × ℝ)) :=
  have _h483 : Nonempty ℝ := condition233
  have _h484 : Nonempty ℝ := condition233
  propLogic59 _ _ fact283 («conditional_rule.product-totally-path-disconnected» (X := (ℝ)) (Y := (ℝ)))
theorem fact285 : ¬(TotallySeparatedSpace ℝ) :=
  propLogic7 _ _ fact281 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℝ)))
theorem fact286 : ¬(TotallySeparatedSpace (ℝ × ℝ)) :=
  have _h489 : Nonempty ℝ := condition233
  have _h490 : Nonempty ℝ := condition233
  propLogic59 _ _ fact285 («conditional_rule.product-totally-separated» (X := (ℝ)) (Y := (ℝ)))
theorem fact287 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ × ℝ) :=
  propLogic12 _ _ _ _ fact275 fact240 fact244 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℝ × ℝ)))
theorem fact288 : ¬(IndiscreteTopology ℝ) :=
  propLogic7 _ _ fact232 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact289 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic49 _ _ _ fact247 fact288 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact290 : ¬(ZeroDimensionalSpace (ℝ × ℝ)) :=
  have _h499 : Nonempty ℝ := condition233
  have _h500 : Nonempty ℝ := condition233
  propLogic59 _ _ fact289 («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (ℝ)))
theorem fact291 : ¬(CompactSpace (ℝ ⊕ ℝ)) :=
  propLogic59 _ _ fact232 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact292 : TopologicalSpace.IsCompletelyMetrizableSpace (ℝ ⊕ ℝ) :=
  propLogic56 _ _ fact235 fact235 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := (ℝ)))
theorem fact293 : TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ ℝ) := TopologyByExample.PolishSpaces.puncturedOpenInterval_countableDenseHomogeneous
theorem fact294 : TopologyByExample.CountableDimensionalSpace (ℝ ⊕ ℝ) :=
  propLogic56 _ _ fact243 fact243 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := (ℝ)))
theorem fact295 : TopologyByExample.DimAtMostOneSpace ℝ :=
  propLogic2 _ _ fact242 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℝ)))
theorem fact296 : TopologyByExample.DimAtMostOneSpace (ℝ ⊕ ℝ) :=
  propLogic56 _ _ fact295 fact295 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := (ℝ)))
theorem fact297 : TopologyByExample.EmbeddableInRealLine (ℝ ⊕ ℝ) :=
  propLogic56 _ _ fact242 fact242 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := (ℝ)))
theorem fact298 : TopologyByExample.FiniteDimensionalSpace ℝ :=
  propLogic0 _ _ fact295 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℝ)))
theorem fact299 : TopologyByExample.FiniteDimensionalSpace (ℝ ⊕ ℝ) :=
  propLogic56 _ _ fact298 fact298 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := (ℝ)))
theorem fact300 : TopologyByExample.HasCountableDispersionSet ℝ :=
  propLogic0 _ _ fact242 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℝ)))
theorem fact301 : TopologyByExample.HasCountableDispersionSet (ℝ ⊕ ℝ) :=
  propLogic56 _ _ fact300 fact300 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := (ℝ)))
theorem fact302 : ¬(TopologyByExample.HasIsolatedPoint (ℝ ⊕ ℝ)) :=
  propLogic57 _ _ fact258 fact258 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := (ℝ)))
theorem fact303 : ∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder := TopologyByExample.PolishSpaces.realLine_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact304 : ∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h525 : (((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ℝ) ∨ (∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℝ
      let Y : Type _ := ℝ
      exact («conditional_rule.sum-linearly-orderable-noncompact» (X := X) (Y := Y) : ((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ℝ) ∨ (∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder)))
    have h524 : ∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder := propLogic86 (CompactSpace ℝ) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) (∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder) fact303 fact303 fact232 fact232 h525
    exact h524
theorem fact305 : LocallyConnectedSpace (ℝ ⊕ ℝ) :=
  propLogic56 _ _ fact263 fact263 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := (ℝ)))
theorem fact306 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ ⊕ ℝ)) :=
  propLogic59 _ _ fact265 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact307 : ¬(TopologyByExample.PunctiformSpace (ℝ ⊕ ℝ)) :=
  propLogic59 _ _ fact267 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := (ℝ)))
theorem fact308 : TopologicalSpace.SeparableSpace (ℝ ⊕ ℝ) :=
  propLogic56 _ _ fact276 fact276 («conditional_rule.sum-separable» (X := (ℝ)) (Y := (ℝ)))
theorem fact309 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact310 : T2Space ℝ :=
  propLogic0 _ _ fact309 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact311 : T1Space ℝ :=
  propLogic2 _ _ fact310 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact312 : T1Space (ℝ ⊕ ℝ) :=
  propLogic56 _ _ fact311 fact311 («conditional_rule.sum-t1» (X := (ℝ)) (Y := (ℝ)))
theorem fact313 : ¬(TotallyDisconnectedSpace (ℝ ⊕ ℝ)) :=
  propLogic59 _ _ fact281 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := (ℝ)))
theorem fact314 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ ⊕ ℝ)) :=
  propLogic59 _ _ fact283 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := (ℝ)))
theorem fact315 : ¬(TotallySeparatedSpace (ℝ ⊕ ℝ)) :=
  propLogic59 _ _ fact285 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact316 : CompletelyNormalSpace ℝ := by
  first
  | infer_instance
  |
    have h549 : (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (CompletelyNormalSpace ℝ) := by
      clear * -
      let X : Type _ := ℝ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℝ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℝ)
    have h548 : CompletelyNormalSpace ℝ := propLogic2 (CompletelyNormalSpace ℝ) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) fact303 h549
    exact h548
theorem fact317 : TopologyByExample.WeaklyInfiniteDimensionalSpace ℝ :=
  propLogic12 _ _ _ _ fact274 fact316 fact243 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℝ)))
theorem fact318 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ ⊕ ℝ) :=
  propLogic56 _ _ fact317 fact317 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := (ℝ)))
theorem fact319 : ¬(ZeroDimensionalSpace (ℝ ⊕ ℝ)) :=
  propLogic59 _ _ fact289 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := (ℝ)))
theorem fact320 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic26 _ _ fact90 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
theorem fact321 : TopologicalSpace.MetrizableSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact322 : CompactSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact323 : WeaklyLocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact322 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact324 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic1 _ _ _ fact321 fact323 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact325 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic51 _ _ _ fact320 fact324 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact326 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic0 _ _ fact108 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
theorem fact327 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic31 _ _ fact93 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact328 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic9 _ _ _ fact326 fact327 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
theorem fact329 : TopologyByExample.HomogeneousSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PolishSpaces.pseudoArc_homogeneous
theorem fact330 : ¬(LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PseudoArcConstruction.not_locallyConnectedSpace
theorem fact331 : ¬(DiscreteTopology TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic6 _ _ fact330 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact332 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic9 _ _ _ fact329 fact331 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact333 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic37 _ _ _ fact328 fact332 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact334 : RegularSpace (ℕ → Bool) :=
  propLogic26 _ _ fact115 («conditional_rule.countable-power-regular» (X := (Bool)))
theorem fact335 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic27 _ _ fact88 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
theorem fact336 : LocallyCompactSpace (ℕ → Bool) :=
  propLogic1 _ _ _ fact334 fact335 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (ℕ → Bool)))
theorem fact337 : RegularSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact321 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact338 : LocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic1 _ _ _ fact337 fact323 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact339 : LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic51 _ _ _ fact336 fact338 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact340 : T2Space (ℕ → Bool) :=
  propLogic26 _ _ fact121 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact341 : BaireSpace (ℕ → Bool) :=
  propLogic2 _ _ fact320 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → Bool)))
theorem fact342 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic27 _ _ fact88 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
theorem fact343 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
theorem fact344 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → Bool)) :=
  propLogic36 _ _ _ _ _ fact340 fact341 fact342 fact343 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-groupable» (X := (ℕ → Bool)))
theorem fact345 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic33 _ _ _ fact344 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact346 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PolishSpaces.pseudoArc_not_hasCountableDispersionSet
theorem fact347 : ¬(TotallyDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic7 _ _ fact346 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact348 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic8 _ _ _ fact322 fact347 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact349 : ¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic25 _ _ _ fact348 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact350 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic26 _ _ fact118 («conditional_rule.countable-power-separable» (X := (Bool)))
theorem fact351 : SecondCountableTopology TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact352 : TopologicalSpace.SeparableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact351 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact353 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic51 _ _ _ fact350 fact352 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact354 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool) :=
  propLogic26 _ _ fact123 («conditional_rule.countable-power-totally-path-disconnected» (X := (Bool)))
theorem fact355 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PseudoArcConstruction.totallyPathDisconnectedSpace
theorem fact356 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic51 _ _ _ fact354 fact355 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact357 : ¬(CompactSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic87 _ _ _ fact43 («conditional_rule.sum-compact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact358 : TopologicalSpace.IsCompletelyMetrizableSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic88 _ _ _ fact168 fact44 («conditional_rule.sum-completely-metrizable» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact359 : TopologyByExample.CountableDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic88 _ _ _ fact170 fact54 («conditional_rule.sum-countable-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact360 : TopologyByExample.DimAtMostOneSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic88 _ _ _ fact171 fact55 («conditional_rule.sum-dim-at-most-one» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact361 : ¬(DiscreteTopology ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic89 _ _ _ fact172 («conditional_rule.sum-discrete» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact362 : TopologyByExample.EmbeddableInRealLine ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic88 _ _ _ fact164 fact53 («conditional_rule.sum-embeddable-in-real-line» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact363 : TopologyByExample.FiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic88 _ _ _ fact173 fact57 («conditional_rule.sum-finite-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact364 : TopologyByExample.HasCountableDispersionSet ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic88 _ _ _ fact174 fact59 («conditional_rule.sum-has-countable-dispersion-set» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact365 : TopologyByExample.HasIsolatedPoint ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic90 _ _ _ fact61 («conditional_rule.sum-has-isolated-point-clauses» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact366 : ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic88 _ _ _ fact190 fact68 («conditional_rule.sum-zero-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact367 : SecondCountableTopology ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic88 _ _ _ fact165 fact75 («conditional_rule.sum-second-countable» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact368 : T1Space ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic88 _ _ _ fact180 fact80 («conditional_rule.sum-t1» (X := (OnePoint (ℕ))) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact369 : ∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h637 : (ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ))) → (SecondCountableTopology ((OnePoint (ℕ)) ⊕ (ℕ))) → (T1Space ((OnePoint (ℕ)) ⊕ (ℕ))) → (∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder) := by
      clear * -
      let X : Type _ := (OnePoint (ℕ)) ⊕ (ℕ)
      intro h1 h2 h3
      let : ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) := h1
      let : SecondCountableTopology ((OnePoint (ℕ)) ⊕ (ℕ)) := h2
      let : T1Space ((OnePoint (ℕ)) ⊕ (ℕ)) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder)
    have h630 : ∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder := propLogic19 (∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder) (SecondCountableTopology ((OnePoint (ℕ)) ⊕ (ℕ))) (T1Space ((OnePoint (ℕ)) ⊕ (ℕ))) (ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ))) fact366 fact367 fact368 h637
    exact h630
theorem fact370 : LocallyCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic88 _ _ _ fact179 fact65 («conditional_rule.sum-locally-compact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact371 : ¬(LocallyConnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic89 _ _ _ fact182 («conditional_rule.sum-locally-connected» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact372 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic87 _ _ _ fact67 («conditional_rule.sum-nowhere-locally-compact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact373 : TopologyByExample.PunctiformSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic88 _ _ _ fact184 fact72 («conditional_rule.sum-punctiform» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact374 : TopologyByExample.ScatteredSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic88 _ _ _ fact175 fact60 («conditional_rule.sum-scattered» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact375 : TopologicalSpace.SeparableSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic88 _ _ _ fact186 fact76 («conditional_rule.sum-separable» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact376 : SigmaCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic88 _ _ _ fact187 fact79 («conditional_rule.sum-sigma-compact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact377 : TotallyDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic88 _ _ _ fact181 fact71 («conditional_rule.sum-totally-disconnected» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact378 : TopologyByExample.TotallyPathDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic88 _ _ _ fact189 fact81 («conditional_rule.sum-totally-path-disconnected» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact379 : TotallySeparatedSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic88 _ _ _ fact191 fact70 («conditional_rule.sum-totally-separated» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact380 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic88 _ _ _ fact192 fact82 («conditional_rule.sum-weakly-infinite-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact381 : ¬(CompactSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic33 _ _ _ fact234 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
theorem fact382 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogic51 _ _ _ fact236 fact320 («conditional_rule.sum-completely-metrizable» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
theorem fact383 : CompactSpace (ℕ → Bool) :=
  propLogic26 _ _ fact88 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact384 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic26 _ _ fact126 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact385 : SecondCountableTopology (ℕ → Bool) :=
  propLogic26 _ _ fact117 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact386 : T1Space (ℕ → Bool) :=
  propLogic26 _ _ fact122 («conditional_rule.countable-power-t1» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition387 : Nonempty (ℕ → Bool) := by
  have h674 : Nonempty (ℕ → Bool) := inferInstance
  exact h674
theorem fact388 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) :=
  have _h675 : Nonempty (ℕ → Bool) := condition387
  propLogic53 _ _ _ _ _ _ fact383 fact384 fact385 fact386 fact328 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (ℕ → Bool)) (h5 := h5))
theorem fact389 : TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogic17 _ _ _ fact241 fact388 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
theorem fact390 : TopologyByExample.EmbeddableInRealLine (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_embeddableInRealLine
theorem fact391 : TopologyByExample.CountableDimensionalSpace (ℕ → Bool) :=
  propLogic2 _ _ fact390 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ → Bool)))
theorem fact392 : TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogic51 _ _ _ fact244 fact391 («conditional_rule.sum-countable-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
theorem fact393 : ¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic33 _ _ _ fact245 («conditional_rule.sum-dim-at-most-one» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
theorem fact394 : ¬(DiscreteTopology ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic25 _ _ _ fact327 («conditional_rule.sum-discrete» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
theorem fact395 : ¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic33 _ _ _ fact252 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
theorem fact396 : TopologyByExample.DimAtMostOneSpace (ℕ → Bool) :=
  propLogic2 _ _ fact390 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ → Bool)))
theorem fact397 : TopologyByExample.FiniteDimensionalSpace (ℕ → Bool) :=
  propLogic0 _ _ fact396 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → Bool)))
theorem fact398 : TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogic51 _ _ _ fact253 fact397 («conditional_rule.sum-finite-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
theorem fact399 : ¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic33 _ _ _ fact254 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
theorem fact400 : LocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogic51 _ _ _ fact261 fact336 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
theorem fact401 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic35 _ _ _ fact94 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
theorem fact402 : ¬(LocallyConnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic25 _ _ _ fact401 («conditional_rule.sum-locally-connected» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
theorem fact403 : ¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic33 _ _ _ fact268 («conditional_rule.sum-punctiform» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
theorem fact404 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic31 _ _ fact93 («conditional_rule.countable-power-scattered» (X := (Bool)))
theorem fact405 : ¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic25 _ _ _ fact404 («conditional_rule.sum-scattered» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
theorem fact406 : TopologicalSpace.SeparableSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogic51 _ _ _ fact277 fact350 («conditional_rule.sum-separable» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
theorem fact407 : SigmaCompactSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogic51 _ _ _ fact280 fact342 («conditional_rule.sum-sigma-compact» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
theorem fact408 : ¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic33 _ _ _ fact282 («conditional_rule.sum-totally-disconnected» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
theorem fact409 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic33 _ _ _ fact284 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
theorem fact410 : ¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic33 _ _ _ fact286 («conditional_rule.sum-totally-separated» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
theorem fact411 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact412 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h721 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * -
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h720 : CompletelyNormalSpace (ℕ → Bool) := propLogic2 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact411 h721
    exact h720
theorem fact413 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → Bool) :=
  propLogic12 _ _ _ _ fact385 fact412 fact391 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → Bool)))
theorem fact414 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogic51 _ _ _ fact287 fact413 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
theorem fact415 : ¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic33 _ _ _ fact290 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
end TopologyByExample.Slices.PolishSpaces.Witnesses.Shared01
