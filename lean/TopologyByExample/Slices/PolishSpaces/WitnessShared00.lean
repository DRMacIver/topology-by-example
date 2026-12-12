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
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.RSWPol
public import TopologyByExample.Spaces.RationalTangentDisc
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealPower
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.WheelAdditionalProperties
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
import TopologyByExample.Theorems.DispersionPoint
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
theorem fact0 : CompactSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact1 : CompactSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic0 _ _ fact0 («conditional_rule.countable-power-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact2 : TopologicalSpace.MetrizableSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact3 : WeaklyLocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact4 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2 _ _ _ fact2 fact3 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact5 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic0 _ _ fact4 («conditional_rule.countable-power-completely-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact6 : TopologicalSpace.MetrizableSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic0 _ _ fact2 («conditional_rule.countable-power-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact7 : PerfectlyNormalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic1 _ _ fact6 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact8 : CompletelyNormalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic3 _ _ fact7 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact9 : SecondCountableTopology TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact10 : SecondCountableTopology (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic0 _ _ fact9 («conditional_rule.countable-power-second-countable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact11 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) := TopologyByExample.OpenProblemSpaceProperties.countablePower_pseudoArc_not_weaklyInfiniteDimensional
theorem fact12 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic4 _ _ _ _ fact10 fact8 fact11 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact13 : T2Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic1 _ _ fact2 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact14 : T2Space (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic0 _ _ fact13 («conditional_rule.countable-power-t2» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact15 : NormalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic5 _ _ _ fact1 fact14 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact16 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic6 _ _ _ fact15 fact11 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact17 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic7 _ _ fact16 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact18 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PolishSpaces.pseudoArc_not_hasCountableDispersionSet
theorem fact19 : ¬(TotallyDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic8 _ _ fact18 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact20 : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic9 _ _ _ fact19 («conditional_rule.countable-power-not-cds-of-not-td» (X := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition21 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := by
  have h34 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h34
theorem fact22 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  have _h35 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition21
  propLogic10 _ _ («conditional_rule.countable-power-nontrivial-clauses» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact23 : RegularSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic1 _ _ fact2 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact24 : LocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2 _ _ _ fact23 fact3 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact25 : LocallyCompactSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic11 _ _ _ fact24 fact0 («conditional_rule.countable-power-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact26 : ¬(TopologyByExample.RigidSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  have _h44 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition21
  propLogic12 _ _ («conditional_rule.countable-power-nontrivial-clauses» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact27 : TopologicalSpace.SeparableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic1 _ _ fact9 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact28 : TopologicalSpace.SeparableSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic0 _ _ fact27 («conditional_rule.countable-power-separable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact29 : SigmaCompactSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic13 _ _ fact0 («conditional_rule.countable-power-sigma-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact30 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PseudoArcConstruction.totallyPathDisconnectedSpace
theorem fact31 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic0 _ _ fact30 («conditional_rule.countable-power-totally-path-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact32 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact33 : ¬(Finite ℕ) :=
  have h57 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h57
  (by
    let X := ℕ
    let h_infinite := h57
    exact (Infinite.not_finite))
theorem fact34 : ¬(TopologyByExample.AbelianHomeomorphismGroup ℕ) :=
  propLogic6 _ _ _ fact32 fact33 (fun _ _ ↦ «conditional_rule.discrete-abelian-homeo-implies-finite» (X := (ℕ)))
theorem fact35 : TopologyByExample.AdmitsTopologicalGroupStructure ℕ := TopologyByExample.PolishSpaces.nat_admitsTopologicalGroupStructure
theorem fact36 : TopologyByExample.BihomogeneousSpace ℕ :=
  propLogic1 _ _ fact35 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ)))
theorem fact37 : ¬(CompactSpace ℕ) :=
  propLogic6 _ _ _ fact32 fact33 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact38 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogic3 _ _ fact32 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
theorem fact39 : CompletelyRegularSpace ℕ :=
  propLogic1 _ _ fact35 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℕ)))
theorem fact40 : ¬(Subsingleton ℕ) :=
  propLogic8 _ _ fact33 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem fact41 : ¬(PreconnectedSpace ℕ) :=
  propLogic6 _ _ _ fact32 fact40 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
theorem fact42 : ¬(TopologyByExample.PathPreconnectedSpace ℕ) :=
  propLogic8 _ _ fact41 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℕ)))
theorem fact43 : ¬(ContractibleSpace ℕ) :=
  propLogic7 _ _ fact42 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℕ)))
theorem fact44 : LocallyConnectedSpace ℕ :=
  propLogic1 _ _ fact32 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact45 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact46 : LocallyCompactSpace ℕ :=
  propLogic14 _ _ _ fact44 fact45 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (ℕ)))
theorem fact47 : TopologyByExample.CoreCompactSpace ℕ :=
  propLogic3 _ _ fact46 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (ℕ)))
theorem fact48 : Countable ℕ :=
  have h82 : Countable ℕ := inferInstance
  let : Countable ℕ := h82
  (by
    let X := ℕ
    let h_countable := h82
    exact (inferInstance))
theorem fact49 : TopologyByExample.CountableDenseHomogeneousSpace ℕ :=
  propLogic3 _ _ fact32 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (ℕ)))
theorem fact50 : TopologyByExample.CountableDimensionalSpace ℕ :=
  propLogic1 _ _ fact48 (fun _ ↦ «conditional_rule.countable-implies-countable-dimensional» (X := (ℕ)))
theorem fact51 : TopologyByExample.DimAtMostOneSpace ℕ :=
  propLogic3 _ _ fact45 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ)))
theorem fact52 : TopologyByExample.FiniteDimensionalSpace ℕ :=
  propLogic1 _ _ fact51 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ)))
theorem fact53 : ¬(TopologyByExample.FixedPointProperty ℕ) :=
  propLogic15 _ _ _ fact45 fact37 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (ℕ)))
theorem fact54 : TopologyByExample.FullyT4Space ℕ :=
  propLogic1 _ _ fact32 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (ℕ)))
theorem fact55 : TopologyByExample.HasCountableDispersionSet ℕ :=
  propLogic1 _ _ fact48 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (ℕ)))
theorem fact56 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic1 _ _ fact32 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact57 : TopologyByExample.HasIsolatedPoint ℕ :=
  propLogic16 _ _ _ fact56 fact35 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (ℕ)) (h2 := h2))
theorem fact58 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ℕ) :=
  propLogic17 _ _ _ fact32 fact40 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (ℕ)))
theorem fact59 : TopologyByExample.HomogeneousSpace ℕ :=
  propLogic1 _ _ fact36 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ)))
theorem fact60 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic1 _ _ fact32 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact61 : T2Space ℕ :=
  propLogic1 _ _ fact60 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact62 : TopologyByExample.KCSpace ℕ :=
  propLogic3 _ _ fact61 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ)))
theorem fact63 : LindelofSpace ℕ :=
  propLogic1 _ _ fact48 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact64 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h114 : (DiscreteTopology ℕ) → (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) := by
      clear * -
      let X : Type _ := ℕ
      intro h1
      let : DiscreteTopology ℕ := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder)
    have h113 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := propLogic1 (DiscreteTopology ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) fact32 h114
    exact h113
theorem fact65 : NormalSpace ℕ :=
  propLogic1 _ _ fact54 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (ℕ)))
theorem fact66 : ¬(TopologyByExample.NowhereLocallyCompactSpace ℕ) :=
  propLogic18 _ _ fact57 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ)))
theorem fact67 : ZeroDimensionalSpace ℕ :=
  propLogic1 _ _ fact32 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact68 : T0Space ℕ :=
  propLogic1 _ _ fact56 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact69 : TotallySeparatedSpace ℕ :=
  propLogic14 _ _ _ fact67 fact68 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem fact70 : TotallyDisconnectedSpace ℕ :=
  propLogic3 _ _ fact69 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem fact71 : TopologyByExample.PunctiformSpace ℕ :=
  propLogic3 _ _ fact70 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℕ)))
theorem fact72 : RegularSpace ℕ :=
  propLogic1 _ _ fact39 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℕ)))
theorem fact73 : ¬(TopologyByExample.RigidSpace ℕ) :=
  propLogic8 _ _ fact34 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (ℕ)))
theorem fact74 : SecondCountableTopology ℕ :=
  propLogic1 _ _ fact45 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact75 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic1 _ _ fact48 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact76 : SigmaCompactSpace ℕ :=
  propLogic1 _ _ fact48 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ)))
theorem fact77 : T1Space ℕ :=
  propLogic3 _ _ fact61 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact78 : TopologyByExample.TotallyPathDisconnectedSpace ℕ :=
  propLogic19 _ _ _ fact48 fact77 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (ℕ)))
theorem fact79 : TopologyByExample.WeaklyInfiniteDimensionalSpace ℕ :=
  propLogic20 _ _ _ fact65 fact52 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (ℕ)))
theorem fact80 : WeaklyLocallyCompactSpace ℕ :=
  propLogic1 _ _ fact32 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
theorem fact81 : CompactSpace (OnePoint (ℕ)) :=
  propLogic21 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
theorem fact82 : RegularSpace (OnePoint (ℕ)) :=
  propLogic22 _ _ _ _ fact61 fact80 («conditional_rule.one-point-compactification-regular-iff» (X := (ℕ)))
theorem fact83 : T2Space (OnePoint (ℕ)) :=
  propLogic23 _ _ _ fact61 fact80 («conditional_rule.one-point-compactification-t2» (X := (ℕ)))
theorem fact84 : TopologyByExample.EmbeddableInRealLine (OnePoint (ℕ)) :=
  propLogic24 _ _ _ _ _ _ _ _ fact32 fact48 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem fact85 : SecondCountableTopology (OnePoint (ℕ)) :=
  propLogic1 _ _ fact84 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (OnePoint (ℕ))))
theorem fact86 : TopologicalSpace.MetrizableSpace (OnePoint (ℕ)) :=
  propLogic25 _ _ _ _ fact82 fact83 fact85 (fun _ _ _ ↦ «conditional_rule.regular-t2-second-countable-implies-metrizable» (X := (OnePoint (ℕ))))
theorem fact87 : WeaklyLocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic1 _ _ fact81 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint (ℕ))))
theorem fact88 : TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint (ℕ)) :=
  propLogic2 _ _ _ fact86 fact87 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (OnePoint (ℕ))))
theorem fact89 : TopologyByExample.CoreCompactSpace (OnePoint (ℕ)) :=
  propLogic26 _ _ _ _ fact62 fact47 («conditional_rule.one-point-compactification-core-compact» (X := (ℕ)))
theorem fact90 : Countable (OnePoint (ℕ)) :=
  propLogic27 _ _ fact48 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
theorem fact91 : TopologyByExample.CountableDimensionalSpace (OnePoint (ℕ)) :=
  propLogic28 _ _ fact50 («conditional_rule.one-point-compactification-countable-dimensional» (X := (ℕ)))
theorem fact92 : TopologyByExample.DimAtMostOneSpace (OnePoint (ℕ)) :=
  propLogic29 _ _ _ _ fact61 fact80 fact51 («conditional_rule.one-point-compactification-dim-at-most-one» (X := (ℕ)))
theorem fact93 : ¬(DiscreteTopology (OnePoint (ℕ))) :=
  propLogic30 _ _ fact37 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
theorem fact94 : TopologyByExample.FiniteDimensionalSpace (OnePoint (ℕ)) :=
  propLogic3 _ _ fact52 (fun _ ↦ «conditional_rule.one-point-compactification-finite-dimensional» (X := (ℕ)))
theorem fact95 : TopologyByExample.HasCountableDispersionSet (OnePoint (ℕ)) :=
  propLogic31 _ _ _ _ _ _ _ _ fact55 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem fact96 : TopologyByExample.ScatteredSpace (OnePoint (ℕ)) :=
  propLogic27 _ _ fact56 («conditional_rule.one-point-compactification-scattered» (X := (ℕ)))
theorem fact97 : ¬(TopologyByExample.NowhereLocallyCompactSpace (OnePoint (ℕ))) :=
  propLogic32 _ _ _ _ _ _ _ _ («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem fact98 : TopologyByExample.HasIsolatedPoint (OnePoint (ℕ)) :=
  propLogic33 _ _ _ fact96 fact97 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-nowhere-locally-compact» (X := (OnePoint (ℕ))) (h2 := h2))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact99 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h184 : (((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℕ
      exact («conditional_rule.one-point-compactification-countable-discrete-linearly-orderable» (X := X) : ((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder)))
    have h183 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := propLogic34 (Countable ℕ) (DiscreteTopology ℕ) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) fact48 fact32 h184
    exact h183
theorem fact100 : TopologyByExample.SoberSpace (OnePoint (ℕ)) :=
  propLogic35 _ _ _ _ _ _ _ _ _ _ fact61 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℕ)))
theorem fact101 : LocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic14 _ _ _ fact100 fact89 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (OnePoint (ℕ))))
theorem fact102 : T1Space (OnePoint (ℕ)) :=
  propLogic27 _ _ fact77 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
theorem fact103 : TotallyDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic19 _ _ _ fact96 fact102 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (ℕ))))
theorem fact104 : ¬(LocallyConnectedSpace (OnePoint (ℕ))) :=
  propLogic36 _ _ _ fact103 fact93 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (OnePoint (ℕ))))
theorem fact105 : NormalSpace (OnePoint (ℕ)) :=
  propLogic22 _ _ _ _ fact61 fact80 («conditional_rule.one-point-compactification-normal» (X := (ℕ)))
theorem fact106 : TopologyByExample.PunctiformSpace (OnePoint (ℕ)) :=
  propLogic3 _ _ fact103 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (OnePoint (ℕ))))
theorem fact107 : ¬(TopologyByExample.RigidSpace (OnePoint (ℕ))) :=
  propLogic37 _ _ _ _ fact96 fact102 fact93 (fun _ _ _ ↦ «conditional_rule.scattered-t1-rigid-implies-discrete» (X := (OnePoint (ℕ))))
theorem fact108 : TopologicalSpace.SeparableSpace (OnePoint (ℕ)) :=
  propLogic27 _ _ fact75 («conditional_rule.one-point-compactification-separable» (X := (ℕ)))
theorem fact109 : SigmaCompactSpace (OnePoint (ℕ)) :=
  propLogic1 _ _ fact81 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (OnePoint (ℕ))))
theorem fact110 : T0Space (OnePoint (ℕ)) :=
  propLogic27 _ _ fact68 («conditional_rule.one-point-compactification-t0» (X := (ℕ)))
theorem fact111 : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic19 _ _ _ fact90 fact102 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (OnePoint (ℕ))))
theorem fact112 : ZeroDimensionalSpace (OnePoint (ℕ)) :=
  propLogic38 _ _ _ fact67 fact80 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (ℕ)))
theorem fact113 : TotallySeparatedSpace (OnePoint (ℕ)) :=
  propLogic14 _ _ _ fact112 fact110 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (OnePoint (ℕ))))
theorem fact114 : TopologyByExample.WeaklyInfiniteDimensionalSpace (OnePoint (ℕ)) :=
  propLogic39 _ _ _ _ fact61 fact80 fact79 («conditional_rule.one-point-compactification-weakly-infinite-dimensional» (X := (ℕ)))
theorem fact115 : TopologyByExample.RigidSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.rigidSpace
theorem fact116 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.OpenRigidDendrite :=
  propLogic3 _ _ fact115 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact117 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.isCompletelyMetrizableSpace
theorem fact118 : BaireSpace TopologyByExample.OpenRigidDendrite :=
  propLogic3 _ _ fact117 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact119 : ¬(CompactSpace TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_compactSpace
theorem fact120 : ContractibleSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.contractibleSpace
theorem fact121 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenRigidDendrite :=
  propLogic1 _ _ fact120 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact122 : PreconnectedSpace TopologyByExample.OpenRigidDendrite :=
  propLogic3 _ _ fact121 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact123 : SecondCountableTopology TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.secondCountableTopology
theorem fact124 : LindelofSpace TopologyByExample.OpenRigidDendrite :=
  propLogic3 _ _ fact123 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact125 : LocallyCompactSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.locallyCompactSpace
theorem fact126 : WeaklyLocallyCompactSpace TopologyByExample.OpenRigidDendrite :=
  propLogic1 _ _ fact125 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact127 : SigmaCompactSpace TopologyByExample.OpenRigidDendrite :=
  propLogic5 _ _ _ fact124 fact126 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact128 : TopologicalSpace.MetrizableSpace TopologyByExample.OpenRigidDendrite :=
  propLogic1 _ _ fact117 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact129 : RegularSpace TopologyByExample.OpenRigidDendrite :=
  propLogic1 _ _ fact128 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact130 : T2Space TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.t2Space
theorem fact131 : T1Space TopologyByExample.OpenRigidDendrite :=
  propLogic3 _ _ fact130 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact132 : TopologyByExample.HasCountableDispersionSet TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.hasCountableDispersionSet
theorem fact133 : TopologyByExample.DimAtMostOneSpace TopologyByExample.OpenRigidDendrite :=
  propLogic40 _ _ _ _ _ fact127 fact129 fact131 fact132 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact134 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic1 _ _ fact133 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact135 : TopologyByExample.CountableDimensionalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic25 _ _ _ _ fact134 fact123 fact129 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact136 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_embeddableInRealLine
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact137 : ¬(∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) := by
  have h243 : (SecondCountableTopology TopologyByExample.OpenRigidDendrite) → (∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenRigidDendrite
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.OpenRigidDendrite := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite)
  have h242 : ¬(∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) := propLogic41 (TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) (∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) (SecondCountableTopology TopologyByExample.OpenRigidDendrite) fact123 fact136 h243
  exact h242
theorem fact138 : ¬(DiscreteTopology TopologyByExample.OpenRigidDendrite) :=
  propLogic7 _ _ fact137 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact139 : ¬(Finite TopologyByExample.OpenRigidDendrite) :=
  propLogic8 _ _ fact119 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact140 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition141 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h249 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h249
theorem fact142 : ¬(Subsingleton TopologyByExample.OpenRigidDendrite) :=
  have _h250 : Nonempty TopologyByExample.OpenRigidDendrite := condition141
  propLogic8 _ _ fact140 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact143 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.OpenRigidDendrite) :=
  propLogic42 _ _ _ _ fact122 fact131 fact142 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact144 : LocallyConnectedSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.locallyConnectedSpace
theorem fact145 : ParacompactSpace TopologyByExample.OpenRigidDendrite :=
  propLogic1 _ _ fact128 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact146 : NormalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ _ fact145 fact130 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact147 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic43 _ _ _ _ _ fact130 fact118 fact127 fact120 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact148 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic44 _ _ _ fact121 fact142 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact149 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic7 _ _ fact148 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact150 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic45 _ _ _ _ fact131 fact116 fact139 (fun _ _ _ ↦ «conditional_rule.scattered-t1-abelian-homeo-implies-finite» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact151 : TopologicalSpace.SeparableSpace TopologyByExample.OpenRigidDendrite :=
  propLogic1 _ _ fact123 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact152 : ¬(TotallyDisconnectedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic7 _ _ fact148 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact153 : ¬(TotallySeparatedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic8 _ _ fact152 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact154 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic20 _ _ _ fact146 fact134 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact155 : ¬(ZeroDimensionalSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic46 _ _ _ _ fact123 fact131 fact136 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact156 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition157 : Nonempty ℝ := by
  have h276 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h276
theorem fact158 : ¬(CompactSpace (ℝ × ℝ)) :=
  have _h277 : Nonempty ℝ := condition157
  have _h278 : Nonempty ℝ := condition157
  propLogic47 _ _ fact156 («conditional_rule.product-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact159 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact160 : TopologicalSpace.IsCompletelyMetrizableSpace (ℝ × ℝ) :=
  propLogic48 _ _ fact159 fact159 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact161 : TopologyByExample.CountableDenseHomogeneousSpace (ℝ × ℝ) := TopologyByExample.PolishSpaces.plane_countableDenseHomogeneous
theorem fact162 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact163 : TopologyByExample.CountableDimensionalSpace ℝ :=
  propLogic3 _ _ fact162 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℝ)))
theorem fact164 : TopologyByExample.CountableDimensionalSpace (ℝ × ℝ) :=
  propLogic48 _ _ fact163 fact163 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℝ)) (Y := (ℝ)))
theorem fact165 : ¬(TopologyByExample.DimAtMostOneSpace (ℝ × ℝ)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_plane
theorem fact166 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact167 : PreconnectedSpace ℝ :=
  propLogic3 _ _ fact166 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact168 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
theorem fact169 : ¬(Subsingleton ℝ) :=
  have _h291 : Nonempty ℝ := condition157
  propLogic8 _ _ fact168 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact170 : ¬(DiscreteTopology ℝ) :=
  propLogic49 _ _ _ fact167 fact169 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact171 : ¬(DiscreteTopology (ℝ × ℝ)) :=
  have _h294 : Nonempty ℝ := condition157
  propLogic30 _ _ fact170 («conditional_rule.product-discrete-first-factor» (X := (ℝ)) (Y := (ℝ)))
theorem fact172 : ¬(TopologyByExample.EmbeddableInRealLine (ℝ × ℝ)) := TopologyByExample.PolishSpaces.plane_not_embeddableInRealLine
theorem fact173 : TopologyByExample.FiniteDimensionalSpace (ℝ × ℝ) := TopologyByExample.PolishSpaces.plane_finiteDimensional
theorem fact174 : ¬(TopologyByExample.HasCountableDispersionSet (ℝ × ℝ)) := TopologyByExample.PolishSpaces.plane_not_hasCountableDispersionSet
theorem fact175 : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem fact176 : TopologyByExample.BihomogeneousSpace ℝ :=
  propLogic1 _ _ fact175 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ)))
theorem fact177 : TopologyByExample.HomogeneousSpace ℝ :=
  propLogic1 _ _ fact176 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ)))
theorem fact178 : ¬(TopologyByExample.HasIsolatedPoint ℝ) :=
  propLogic41 _ _ _ fact177 fact170 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℝ)))
theorem fact179 : ¬(TopologyByExample.HasIsolatedPoint (ℝ × ℝ)) :=
  propLogic47 _ _ fact178 («conditional_rule.product-has-isolated-point» (X := (ℝ)) (Y := (ℝ)))
theorem fact180 : LocallyCompactSpace ℝ :=
  propLogic19 _ _ _ fact167 fact162 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (ℝ)))
theorem fact181 : LocallyCompactSpace (ℝ × ℝ) :=
  propLogic48 _ _ fact180 fact180 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact182 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact183 : LocallyConnectedSpace ℝ :=
  propLogic3 _ _ fact182 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact184 : LocallyConnectedSpace (ℝ × ℝ) :=
  propLogic48 _ _ fact183 fact183 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact185 : CompletelyRegularSpace ℝ :=
  propLogic1 _ _ fact175 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℝ)))
theorem fact186 : RegularSpace ℝ :=
  propLogic1 _ _ fact185 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℝ)))
theorem fact187 : RegularSpace (ℝ × ℝ) :=
  propLogic48 _ _ fact186 fact186 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact188 : SecondCountableTopology ℝ :=
  propLogic1 _ _ fact162 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact189 : TopologyByExample.SigmaLocallyFiniteBase ℝ :=
  propLogic1 _ _ fact188 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (ℝ)))
theorem fact190 : TopologyByExample.SigmaLocallyFiniteBase (ℝ × ℝ) :=
  propLogic48 _ _ fact189 fact189 (fun _ _ ↦ «conditional_rule.product-sigma-locally-finite-base.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact191 : NormalSpace (ℝ × ℝ) :=
  propLogic2 _ _ _ fact187 fact190 (fun _ _ ↦ «conditional_rule.regular-sigma-locally-finite-base-implies-normal» (X := (ℝ × ℝ)))
theorem fact192 : ¬(TopologyByExample.NowhereLocallyCompactSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_nowhereLocallyCompact
theorem fact193 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ × ℝ)) :=
  propLogic50 _ _ fact192 fact192 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℝ)) (Y := (ℝ)))
theorem fact194 : ¬(TopologyByExample.PunctiformSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_punctiform
theorem fact195 : ¬(TopologyByExample.PunctiformSpace (ℝ × ℝ)) :=
  have _h329 : Nonempty ℝ := condition157
  have _h330 : Nonempty ℝ := condition157
  propLogic51 _ _ fact194 («conditional_rule.product-punctiform-reflects» (X := (ℝ)) (Y := (ℝ)))
theorem fact196 : ¬(TopologyByExample.RigidSpace ℝ) :=
  propLogic52 _ _ _ fact162 fact194 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (ℝ)) (h2 := h2))
theorem fact197 : ¬(TopologyByExample.RigidSpace (ℝ × ℝ)) :=
  have _h335 : Nonempty ℝ := condition157
  have _h336 : Nonempty ℝ := condition157
  propLogic51 _ _ fact196 («conditional_rule.product-rigid-reflects» (X := (ℝ)) (Y := (ℝ)))
theorem fact198 : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem fact199 : ¬(TopologyByExample.ScatteredSpace ℝ) :=
  propLogic17 _ _ _ fact198 fact169 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (ℝ)))
theorem fact200 : ¬(TopologyByExample.ScatteredSpace (ℝ × ℝ)) :=
  have _h341 : Nonempty ℝ := condition157
  have _h342 : Nonempty ℝ := condition157
  propLogic47 _ _ fact199 («conditional_rule.product-scattered» (X := (ℝ)) (Y := (ℝ)))
theorem fact201 : SecondCountableTopology (ℝ × ℝ) :=
  propLogic48 _ _ fact188 fact188 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact202 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic1 _ _ fact188 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (ℝ)))
theorem fact203 : TopologicalSpace.SeparableSpace (ℝ × ℝ) :=
  propLogic48 _ _ fact202 fact202 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℝ)) (Y := (ℝ)))
theorem fact204 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact205 : SigmaCompactSpace ℝ :=
  propLogic3 _ _ fact204 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact206 : SigmaCompactSpace (ℝ × ℝ) :=
  propLogic48 _ _ fact205 fact205 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact207 : ¬(TotallyDisconnectedSpace ℝ) :=
  propLogic8 _ _ fact194 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℝ)))
theorem fact208 : ¬(TotallyDisconnectedSpace (ℝ × ℝ)) :=
  have _h357 : Nonempty ℝ := condition157
  have _h358 : Nonempty ℝ := condition157
  propLogic47 _ _ fact207 («conditional_rule.product-totally-disconnected» (X := (ℝ)) (Y := (ℝ)))
theorem fact209 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ) :=
  propLogic44 _ _ _ fact166 fact169 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (ℝ)))
theorem fact210 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × ℝ)) :=
  have _h363 : Nonempty ℝ := condition157
  have _h364 : Nonempty ℝ := condition157
  propLogic47 _ _ fact209 («conditional_rule.product-totally-path-disconnected» (X := (ℝ)) (Y := (ℝ)))
theorem fact211 : ¬(TotallySeparatedSpace ℝ) :=
  propLogic8 _ _ fact207 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℝ)))
theorem fact212 : ¬(TotallySeparatedSpace (ℝ × ℝ)) :=
  have _h369 : Nonempty ℝ := condition157
  have _h370 : Nonempty ℝ := condition157
  propLogic47 _ _ fact211 («conditional_rule.product-totally-separated» (X := (ℝ)) (Y := (ℝ)))
theorem fact213 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ × ℝ) :=
  propLogic20 _ _ _ fact191 fact173 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (ℝ × ℝ)))
theorem fact214 : ¬(IndiscreteTopology ℝ) :=
  propLogic8 _ _ fact156 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact215 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic53 _ _ _ fact167 fact214 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact216 : ¬(ZeroDimensionalSpace (ℝ × ℝ)) :=
  have _h379 : Nonempty ℝ := condition157
  have _h380 : Nonempty ℝ := condition157
  propLogic47 _ _ fact215 («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (ℝ)))
theorem fact217 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.RationalTangentDisc.not_weaklyLocallyCompactSpace
theorem fact218 : ¬(CompactSpace TopologyByExample.RationalTangentDisc) :=
  propLogic7 _ _ fact217 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact219 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RationalTangentDisc := TopologyByExample.RationalTangentDisc.isCompletelyMetrizableSpace
theorem fact220 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RationalTangentDisc := inferInstance
theorem fact221 : PreconnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic3 _ _ fact220 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact222 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_countableDenseHomogeneous
theorem fact223 : TopologyByExample.CountableDimensionalSpace TopologyByExample.RationalTangentDisc := TopologyByExample.PolishSpaces.rationalTangentDisc_countableDimensional
theorem fact224 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_dimAtMostOne
theorem fact225 : ¬(DiscreteTopology TopologyByExample.RationalTangentDisc) :=
  propLogic7 _ _ fact217 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact226 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_embeddableInRealLine
theorem fact227 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.RationalTangentDisc := TopologyByExample.PolishSpaces.rationalTangentDisc_finiteDimensional
theorem fact228 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_fixedPointProperty
theorem fact229 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_hasCountableDispersionSet
theorem fact230 : TopologicalSpace.MetrizableSpace TopologyByExample.RationalTangentDisc :=
  propLogic1 _ _ fact219 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact231 : T2Space TopologyByExample.RationalTangentDisc :=
  propLogic1 _ _ fact230 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact232 : T1Space TopologyByExample.RationalTangentDisc :=
  propLogic3 _ _ fact231 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition233 : Nonempty TopologyByExample.RationalTangentDisc := by
  have h396 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  exact h396
theorem fact234 : ¬(Subsingleton TopologyByExample.RationalTangentDisc) :=
  have _h397 : Nonempty TopologyByExample.RationalTangentDisc := condition233
  propLogic8 _ _ fact228 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact235 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RationalTangentDisc) :=
  propLogic42 _ _ _ _ fact221 fact232 fact234 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact236 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_homogeneous
theorem fact237 : SigmaCompactSpace TopologyByExample.RationalTangentDisc := inferInstance
theorem fact238 : LindelofSpace TopologyByExample.RationalTangentDisc :=
  propLogic3 _ _ fact237 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact239 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RationalTangentDisc := TopologyByExample.RationalTangentDisc.locallyArcConnectedSpace
theorem fact240 : ¬(LocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_locallyCompact
theorem fact241 : LocallyPathConnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic1 _ _ fact239 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact242 : LocallyConnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic3 _ _ fact241 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact243 : ParacompactSpace TopologyByExample.RationalTangentDisc :=
  propLogic1 _ _ fact230 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact244 : NormalSpace TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ _ fact243 fact231 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact245 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_nowhereLocallyCompact
theorem fact246 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.RationalTangentDisc) :=
  propLogic44 _ _ _ fact221 fact236 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact247 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RationalTangentDisc) :=
  propLogic15 _ _ _ fact241 fact225 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact248 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RationalTangentDisc) :=
  propLogic7 _ _ fact247 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact249 : ¬(TopologyByExample.RigidSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_rigid
theorem fact250 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RationalTangentDisc) :=
  propLogic54 _ _ _ fact239 fact225 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact251 : TopologicalSpace.SeparableSpace TopologyByExample.RationalTangentDisc :=
  propLogic55 _ _ fact222 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.RationalTangentDisc)) (h1 := h1))
theorem fact252 : SecondCountableTopology TopologyByExample.RationalTangentDisc :=
  propLogic5 _ _ _ fact230 fact251 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact253 : ¬(TotallyDisconnectedSpace TopologyByExample.RationalTangentDisc) :=
  propLogic8 _ _ fact229 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact254 : ¬(TotallySeparatedSpace TopologyByExample.RationalTangentDisc) :=
  propLogic8 _ _ fact253 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact255 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RationalTangentDisc :=
  propLogic20 _ _ _ fact244 fact227 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact256 : ¬(ZeroDimensionalSpace TopologyByExample.RationalTangentDisc) :=
  propLogic54 _ _ _ fact238 fact224 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact257 : ¬(CompactSpace (ℕ → ℝ)) :=
  propLogic56 _ _ fact156 («conditional_rule.countable-power-compact» (X := (ℝ)))
theorem fact258 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → ℝ)) := TopologyByExample.HomeoGroups.realPower_not_compactOpenHomeoGroup
theorem fact259 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℝ) :=
  propLogic27 _ _ fact159 («conditional_rule.countable-power-completely-metrizable» (X := (ℝ)))
theorem fact260 : PreconnectedSpace (ℕ → ℝ) :=
  propLogic27 _ _ fact167 («conditional_rule.countable-power-connected» (X := (ℝ)))
theorem fact261 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℝ) := TopologyByExample.PolishSpaces.realPower_countableDenseHomogeneous
theorem fact262 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact263 : T2Space ℝ :=
  propLogic1 _ _ fact262 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact264 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → ℝ)) :=
  propLogic57 _ _ _ _ _ fact263 fact209 («conditional_rule.countable-power-closed-arc-dimension» (X := (ℝ)))
theorem fact265 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → ℝ)) :=
  propLogic58 _ _ _ _ _ fact263 fact209 («conditional_rule.countable-power-closed-arc-dimension» (X := (ℝ)))
theorem fact266 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → ℝ)) :=
  propLogic7 _ _ fact265 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → ℝ)))
theorem fact267 : ¬(DiscreteTopology (ℕ → ℝ)) :=
  propLogic59 _ _ fact169 («conditional_rule.countable-power-discrete» (X := (ℝ)))
theorem fact268 : ¬(TopologyByExample.EmbeddableInRealLine (ℕ → ℝ)) := TopologyByExample.PolishSpaces.realPower_not_embeddableInRealLine
theorem fact269 : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → ℝ)) := TopologyByExample.PolishSpaces.realPower_not_hasCountableDispersionSet
theorem fact270 : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℝ) := TopologyByExample.PolishSpaces.realPower_nowhereLocallyCompact
theorem fact271 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → ℝ)) :=
  propLogic60 _ _ fact270 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ → ℝ)))
theorem fact272 : TopologyByExample.HomogeneousSpace (ℕ → ℝ) :=
  propLogic3 _ _ fact177 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (ℝ)))
theorem fact273 : ¬(LocallyCompactSpace (ℕ → ℝ)) :=
  propLogic61 _ _ _ fact156 («conditional_rule.countable-power-locally-compact» (X := (ℝ)))
theorem fact274 : LocallyConnectedSpace (ℕ → ℝ) :=
  propLogic62 _ _ _ fact183 fact167 («conditional_rule.countable-power-locally-connected» (X := (ℝ)))
theorem fact275 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → ℝ)) :=
  propLogic56 _ _ fact209 («conditional_rule.countable-power-totally-path-disconnected» (X := (ℝ)))
theorem fact276 : ¬(TopologyByExample.PunctiformSpace (ℕ → ℝ)) :=
  propLogic7 _ _ fact275 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (ℕ → ℝ)))
theorem fact277 : ¬(TopologyByExample.RigidSpace (ℕ → ℝ)) :=
  propLogic8 _ _ fact258 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (ℕ → ℝ)))
theorem fact278 : ¬(TopologyByExample.ScatteredSpace (ℕ → ℝ)) :=
  propLogic59 _ _ fact169 («conditional_rule.countable-power-scattered» (X := (ℝ)))
theorem fact279 : SecondCountableTopology (ℕ → ℝ) :=
  propLogic27 _ _ fact188 («conditional_rule.countable-power-second-countable» (X := (ℝ)))
theorem fact280 : TopologicalSpace.SeparableSpace (ℕ → ℝ) :=
  propLogic27 _ _ fact202 («conditional_rule.countable-power-separable» (X := (ℝ)))
theorem fact281 : ¬(SigmaCompactSpace (ℕ → ℝ)) :=
  propLogic63 _ _ fact156 («conditional_rule.countable-power-sigma-compact» (X := (ℝ)))
theorem fact282 : ¬(TotallyDisconnectedSpace (ℕ → ℝ)) :=
  propLogic56 _ _ fact207 («conditional_rule.countable-power-totally-disconnected» (X := (ℝ)))
theorem fact283 : ¬(TotallySeparatedSpace (ℕ → ℝ)) :=
  propLogic56 _ _ fact211 («conditional_rule.countable-power-totally-separated» (X := (ℝ)))
theorem fact284 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℝ)) := TopologyByExample.PolishSpaces.not_weaklyInfiniteDimensionalSpace_realPower
theorem fact285 : ¬(ZeroDimensionalSpace (ℕ → ℝ)) :=
  propLogic56 _ _ fact215 («conditional_rule.countable-power-zero-dimensional» (X := (ℝ)))
theorem fact286 : TopologyByExample.RigidSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.rigidSpace
theorem fact287 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RigidRealPower :=
  propLogic3 _ _ fact286 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.RigidRealPower)))
theorem fact288 : ¬(SigmaCompactSpace TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_sigmaCompactSpace
theorem fact289 : ¬(CompactSpace TopologyByExample.RigidRealPower) :=
  propLogic7 _ _ fact288 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact290 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.isCompletelyMetrizableSpace
theorem fact291 : TopologicalSpace.MetrizableSpace TopologyByExample.RigidRealPower :=
  propLogic1 _ _ fact290 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RigidRealPower)))
theorem fact292 : PerfectlyNormalSpace TopologyByExample.RigidRealPower :=
  propLogic1 _ _ fact291 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RigidRealPower)))
theorem fact293 : CompletelyNormalSpace TopologyByExample.RigidRealPower :=
  propLogic3 _ _ fact292 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RigidRealPower)))
theorem fact294 : ContractibleSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.contractibleSpace
theorem fact295 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidRealPower :=
  propLogic1 _ _ fact294 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.RigidRealPower)))
theorem fact296 : PreconnectedSpace TopologyByExample.RigidRealPower :=
  propLogic3 _ _ fact295 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RigidRealPower)))
theorem fact297 : ¬(Countable TopologyByExample.RigidRealPower) :=
  propLogic7 _ _ fact288 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact298 : TopologicalSpace.SeparableSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.separableSpace
theorem fact299 : ∀ S : Set (Set TopologyByExample.RigidRealPower), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 _ _ fact298 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.RigidRealPower)))
theorem fact300 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidRealPower) :=
  propLogic64 _ _ _ _ fact298 fact287 fact297 (fun _ _ _ ↦ «conditional_rule.separable-cdh-abelian-implies-countable» (X := (TopologyByExample.RigidRealPower)))
theorem fact301 : SecondCountableTopology TopologyByExample.RigidRealPower :=
  propLogic5 _ _ _ fact291 fact298 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RigidRealPower)))
theorem fact302 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_weaklyInfiniteDimensionalSpace
theorem fact303 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidRealPower) :=
  propLogic4 _ _ _ _ fact301 fact293 fact302 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RigidRealPower)))
theorem fact304 : ParacompactSpace TopologyByExample.RigidRealPower :=
  propLogic1 _ _ fact291 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.RigidRealPower)))
theorem fact305 : T2Space TopologyByExample.RigidRealPower :=
  propLogic1 _ _ fact291 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RigidRealPower)))
theorem fact306 : NormalSpace TopologyByExample.RigidRealPower :=
  propLogic2 _ _ _ fact304 fact305 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.RigidRealPower)))
theorem fact307 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidRealPower) :=
  propLogic6 _ _ _ fact306 fact302 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RigidRealPower)))
theorem fact308 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidRealPower) :=
  propLogic7 _ _ fact307 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.RigidRealPower)))
theorem fact309 : ¬(DiscreteTopology TopologyByExample.RigidRealPower) :=
  propLogic54 _ _ _ fact299 fact297 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.RigidRealPower)) (h1 := h1))
theorem fact310 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_hasCountableDispersionSet
theorem fact311 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidRealPower) :=
  propLogic7 _ _ fact310 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.RigidRealPower)))
theorem fact312 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_fixedPointProperty
theorem fact313 : LindelofSpace TopologyByExample.RigidRealPower :=
  propLogic3 _ _ fact301 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.RigidRealPower)))
theorem fact314 : ¬(LocallyCompactSpace TopologyByExample.RigidRealPower) :=
  propLogic65 _ _ _ _ fact296 fact291 fact288 (fun _ _ _ ↦ «conditional_rule.connected-locally-compact-metrizable-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact315 : LocallyConnectedSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.locallyConnectedSpace
theorem fact316 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_nowhereLocallyCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition317 : Nonempty TopologyByExample.RigidRealPower := by
  have h519 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  exact h519
theorem fact318 : ¬(Subsingleton TopologyByExample.RigidRealPower) :=
  have _h520 : Nonempty TopologyByExample.RigidRealPower := condition317
  propLogic8 _ _ fact312 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.RigidRealPower)))
theorem fact319 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidRealPower) :=
  propLogic44 _ _ _ fact295 fact318 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.RigidRealPower)))
theorem fact320 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidRealPower) :=
  propLogic7 _ _ fact319 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.RigidRealPower)))
theorem fact321 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidRealPower) :=
  propLogic6 _ _ _ fact301 fact288 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact322 : T0Space TopologyByExample.RigidRealPower :=
  propLogic1 _ _ fact286 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (TopologyByExample.RigidRealPower)))
theorem fact323 : ¬(TotallyDisconnectedSpace TopologyByExample.RigidRealPower) :=
  propLogic8 _ _ fact310 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RigidRealPower)))
theorem fact324 : ¬(TotallySeparatedSpace TopologyByExample.RigidRealPower) :=
  propLogic8 _ _ fact323 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RigidRealPower)))
theorem fact325 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RigidRealPower) :=
  propLogic53 _ _ _ fact313 fact288 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact326 : ¬(ZeroDimensionalSpace TopologyByExample.RigidRealPower) :=
  propLogic44 _ _ _ fact322 fact324 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.RigidRealPower)))
theorem fact327 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RSWSpace := TopologyByExample.rswSpace_completelyMetrizable
theorem fact328 : TopologicalSpace.MetrizableSpace TopologyByExample.RSWSpace :=
  propLogic1 _ _ fact327 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RSWSpace)))
theorem fact329 : PerfectlyNormalSpace TopologyByExample.RSWSpace :=
  propLogic1 _ _ fact328 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RSWSpace)))
theorem fact330 : CompletelyNormalSpace TopologyByExample.RSWSpace :=
  propLogic3 _ _ fact329 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RSWSpace)))
theorem fact331 : TopologicalSpace.SeparableSpace TopologyByExample.RSWSpace := TopologyByExample.rswSpace_separable
theorem fact332 : SecondCountableTopology TopologyByExample.RSWSpace :=
  propLogic5 _ _ _ fact328 fact331 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RSWSpace)))
theorem fact333 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RSWSpace) := TopologyByExample.rswSpace_not_weaklyInfiniteDimensional
theorem fact334 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RSWSpace) :=
  propLogic4 _ _ _ _ fact332 fact330 fact333 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RSWSpace)))
theorem fact335 : ParacompactSpace TopologyByExample.RSWSpace :=
  propLogic1 _ _ fact328 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.RSWSpace)))
theorem fact336 : TotallySeparatedSpace TopologyByExample.RSWSpace := TopologyByExample.rswSpace_totallySeparated
theorem fact337 : T2Space TopologyByExample.RSWSpace :=
  propLogic3 _ _ fact336 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.RSWSpace)))
theorem fact338 : NormalSpace TopologyByExample.RSWSpace :=
  propLogic2 _ _ _ fact335 fact337 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.RSWSpace)))
theorem fact339 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RSWSpace) :=
  propLogic6 _ _ _ fact338 fact333 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RSWSpace)))
theorem fact340 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RSWSpace) :=
  propLogic7 _ _ fact339 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.RSWSpace)))
theorem fact341 : TotallyDisconnectedSpace TopologyByExample.RSWSpace :=
  propLogic3 _ _ fact336 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RSWSpace)))
theorem fact342 : TopologyByExample.HasCountableDispersionSet TopologyByExample.RSWSpace :=
  propLogic3 _ _ fact341 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RSWSpace)))
theorem fact343 : TopologyByExample.HasIsolatedPoint TopologyByExample.RSWSpace := TopologyByExample.rswSpace_hasIsolatedPoint
theorem fact344 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RSWSpace) :=
  propLogic18 _ _ fact343 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (TopologyByExample.RSWSpace)))
theorem fact345 : TopologyByExample.PunctiformSpace TopologyByExample.RSWSpace :=
  propLogic3 _ _ fact341 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (TopologyByExample.RSWSpace)))
theorem fact346 : ¬(TopologyByExample.RigidSpace TopologyByExample.RSWSpace) := TopologyByExample.rswSpace_not_rigid
theorem fact347 : T1Space TopologyByExample.RSWSpace :=
  propLogic3 _ _ fact337 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RSWSpace)))
theorem fact348 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RSWSpace :=
  propLogic1 _ _ fact341 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.RSWSpace)))
theorem fact349 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact350 : Finite Bool :=
  have h572 : Finite Bool := inferInstance
  let : Finite Bool := h572
  (by
    let X := Bool
    let h_finite := h572
    exact (inferInstance))
theorem fact351 : CompactSpace Bool :=
  propLogic3 _ _ fact350 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact352 : CompactSpace (ℕ → Bool) :=
  propLogic0 _ _ fact351 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact353 : CompactSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic66 _ _ _ fact349 fact352 («conditional_rule.sum-compact» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact354 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem fact355 : WeaklyLocallyCompactSpace Circle :=
  propLogic1 _ _ fact349 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Circle)))
theorem fact356 : TopologicalSpace.IsCompletelyMetrizableSpace Circle :=
  propLogic2 _ _ _ fact354 fact355 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (Circle)))
theorem fact357 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact358 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic3 _ _ fact357 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem fact359 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic0 _ _ fact358 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
theorem fact360 : TopologicalSpace.IsCompletelyMetrizableSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic66 _ _ _ fact356 fact359 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact361 : TopologyByExample.CountableDenseHomogeneousSpace Circle := TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous
theorem fact362 : ZeroDimensionalSpace Bool :=
  propLogic1 _ _ fact357 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact363 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic0 _ _ fact362 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact364 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact365 : SecondCountableTopology Bool :=
  propLogic1 _ _ fact364 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact366 : SecondCountableTopology (ℕ → Bool) :=
  propLogic0 _ _ fact365 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact367 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic1 _ _ fact357 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact368 : T2Space Bool :=
  propLogic1 _ _ fact367 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact369 : T1Space Bool :=
  propLogic3 _ _ fact368 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact370 : T1Space (ℕ → Bool) :=
  propLogic0 _ _ fact369 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact371 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact372 : TopologyByExample.BihomogeneousSpace Bool :=
  propLogic1 _ _ fact371 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Bool)))
theorem fact373 : TopologyByExample.HomogeneousSpace Bool :=
  propLogic1 _ _ fact372 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Bool)))
theorem fact374 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic1 _ _ fact373 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
theorem fact375 : ¬(Subsingleton Bool) :=
  have h614 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h614
  (by
    let X := Bool
    let h_nontrivial := h614
    exact (not_subsingleton X))
theorem fact376 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic59 _ _ fact375 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact377 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic41 _ _ _ fact374 fact376 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition378 : Nonempty (ℕ → Bool) := by
  have h617 : Nonempty (ℕ → Bool) := inferInstance
  exact h617
theorem fact379 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) :=
  have _h618 : Nonempty (ℕ → Bool) := condition378
  propLogic67 _ _ _ _ _ _ fact352 fact363 fact366 fact370 fact377 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (ℕ → Bool)) (h5 := h5))
theorem fact380 : TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic2 _ _ _ fact361 fact379 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact381 : TopologyByExample.DimAtMostOneSpace Circle := TopologyByExample.CWManifolds.circle_dimAtMostOne
theorem fact382 : TopologyByExample.FiniteDimensionalSpace Circle :=
  propLogic1 _ _ fact381 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Circle)))
theorem fact383 : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
theorem fact384 : TopologicalSpace.SeparableSpace Circle :=
  propLogic20 _ _ _ fact383 fact349 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (Circle)))
theorem fact385 : SecondCountableTopology Circle :=
  propLogic5 _ _ _ fact354 fact384 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (Circle)))
theorem fact386 : RegularSpace Circle :=
  propLogic1 _ _ fact354 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Circle)))
theorem fact387 : TopologyByExample.CountableDimensionalSpace Circle :=
  propLogic25 _ _ _ _ fact382 fact385 fact386 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (Circle)))
theorem fact388 : TopologyByExample.EmbeddableInRealLine (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_embeddableInRealLine
theorem fact389 : TopologyByExample.CountableDimensionalSpace (ℕ → Bool) :=
  propLogic3 _ _ fact388 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ → Bool)))
theorem fact390 : TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic66 _ _ _ fact387 fact389 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact391 : TopologyByExample.DimAtMostOneSpace (ℕ → Bool) :=
  propLogic3 _ _ fact388 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ → Bool)))
theorem fact392 : TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic66 _ _ _ fact381 fact391 («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact393 : ¬(DiscreteTopology ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic68 _ _ _ fact376 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact394 : ¬(TopologyByExample.EmbeddableInRealLine Circle) := TopologyByExample.PolishSpaces.circle_not_embeddableInRealLine
theorem fact395 : ¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic69 _ _ _ fact394 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact396 : TopologyByExample.FiniteDimensionalSpace (ℕ → Bool) :=
  propLogic1 _ _ fact391 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → Bool)))
theorem fact397 : TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic66 _ _ _ fact382 fact396 («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact398 : TopologyByExample.HasCountableDispersionSet Circle := TopologyByExample.PolishSpaces.circle_hasCountableDispersionSet
theorem fact399 : TopologyByExample.HasCountableDispersionSet (ℕ → Bool) :=
  propLogic1 _ _ fact388 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℕ → Bool)))
theorem fact400 : TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic66 _ _ _ fact398 fact399 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact401 : TopologyByExample.AdmitsTopologicalGroupStructure Circle := TopologyByExample.PolishSpaces.circle_admitsTopologicalGroupStructure
theorem fact402 : TopologyByExample.BihomogeneousSpace Circle :=
  propLogic1 _ _ fact401 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Circle)))
theorem fact403 : TopologyByExample.HomogeneousSpace Circle :=
  propLogic1 _ _ fact402 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Circle)))
theorem fact404 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
theorem fact405 : ¬(DiscreteTopology Circle) :=
  propLogic7 _ _ fact404 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (Circle)))
theorem fact406 : ¬(TopologyByExample.HasIsolatedPoint Circle) :=
  propLogic41 _ _ _ fact403 fact405 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (Circle)))
theorem fact407 : ¬(TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic70 _ _ _ fact406 fact377 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact408 : ¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ → Bool)), @OrderTopology ((Circle) ⊕ (ℕ → Bool)) _ o.toPreorder) :=
  propLogic71 _ _ _ _ _ fact349 fact352 fact404 («conditional_rule.sum-linearly-orderable-compact» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact409 : LocallyCompactSpace Circle :=
  propLogic20 _ _ _ fact383 fact349 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (Circle)))
theorem fact410 : AlexandrovDiscrete Bool :=
  propLogic3 _ _ fact350 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Bool)))
theorem fact411 : LocallyCompactSpace Bool :=
  propLogic1 _ _ fact410 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Bool)))
theorem fact412 : LocallyCompactSpace (ℕ → Bool) :=
  propLogic11 _ _ _ fact411 fact351 («conditional_rule.countable-power-locally-compact» (X := (Bool)))
theorem fact413 : LocallyCompactSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic66 _ _ _ fact409 fact412 («conditional_rule.sum-locally-compact» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact414 : ¬(PreconnectedSpace Bool) :=
  propLogic6 _ _ _ fact357 fact375 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact415 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic72 _ _ _ fact414 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
theorem fact416 : ¬(LocallyConnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic68 _ _ _ fact415 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact417 : ¬(TopologyByExample.PunctiformSpace Circle) := TopologyByExample.PolishSpaces.circle_not_punctiform
theorem fact418 : ¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic69 _ _ _ fact417 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact419 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic59 _ _ fact375 («conditional_rule.countable-power-scattered» (X := (Bool)))
theorem fact420 : ¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic68 _ _ _ fact419 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact421 : SecondCountableTopology ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic66 _ _ _ fact385 fact366 («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact422 : TopologicalSpace.SeparableSpace Bool :=
  propLogic1 _ _ fact365 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact423 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic0 _ _ fact422 («conditional_rule.countable-power-separable» (X := (Bool)))
theorem fact424 : TopologicalSpace.SeparableSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic66 _ _ _ fact384 fact423 («conditional_rule.sum-separable» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact425 : SigmaCompactSpace Circle :=
  propLogic1 _ _ fact349 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Circle)))
theorem fact426 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic13 _ _ fact351 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
theorem fact427 : SigmaCompactSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic66 _ _ _ fact425 fact426 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact428 : T2Space Circle :=
  propLogic1 _ _ fact354 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem fact429 : T1Space Circle :=
  propLogic3 _ _ fact428 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
theorem fact430 : T1Space ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic66 _ _ _ fact429 fact370 («conditional_rule.sum-t1» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact431 : ¬(TotallyDisconnectedSpace Circle) :=
  propLogic8 _ _ fact417 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (Circle)))
theorem fact432 : ¬(TotallyDisconnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic69 _ _ _ fact431 («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact433 : TopologyByExample.EulerCharacteristicZeroSpace Circle := TopologyByExample.CWManifolds.circle_eulerCharacteristicZero
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition434 : Nonempty Circle := by
  have h711 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h711
theorem fact435 : ¬(TopologyByExample.TotallyPathDisconnectedSpace Circle) :=
  have _h712 : Nonempty Circle := condition434
  propLogic73 _ _ fact433 (fun _ ↦ «conditional_rule.nonempty-totally-path-disconnected-implies-not-euler-characteristic-zero» (X := (Circle)))
theorem fact436 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic69 _ _ _ fact435 («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact437 : ¬(TotallySeparatedSpace Circle) :=
  propLogic8 _ _ fact431 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Circle)))
theorem fact438 : ¬(TotallySeparatedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic69 _ _ _ fact437 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact439 : NormalSpace Circle :=
  propLogic5 _ _ _ fact349 fact428 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (Circle)))
theorem fact440 : TopologyByExample.WeaklyInfiniteDimensionalSpace Circle :=
  propLogic20 _ _ _ fact439 fact382 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (Circle)))
theorem fact441 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact442 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h726 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * -
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h725 : CompletelyNormalSpace (ℕ → Bool) := propLogic3 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact441 h726
    exact h725
theorem fact443 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → Bool) :=
  propLogic74 _ _ _ _ fact366 fact442 fact389 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → Bool)))
theorem fact444 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic66 _ _ _ fact440 fact443 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact445 : ¬(ZeroDimensionalSpace Circle) :=
  propLogic75 _ _ _ _ _ fact349 fact428 fact354 fact404 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (Circle)))
theorem fact446 : ¬(ZeroDimensionalSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic69 _ _ _ fact445 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition447 : Nonempty ℕ := by
  have h737 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h737
  have h736 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h737
    exact (inferInstance))
  exact h736
theorem fact448 : ¬(CompactSpace ((ℕ → Bool) × (ℕ))) :=
  have _h735 : Nonempty (ℕ → Bool) := condition378
  have _h738 : Nonempty ℕ := condition447
  propLogic76 _ _ _ fact37 («conditional_rule.product-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact449 : ¬(CompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic69 _ _ _ fact448 («conditional_rule.sum-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact450 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic77 _ _ _ fact359 fact38 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact451 : TopologicalSpace.IsCompletelyMetrizableSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic66 _ _ _ fact450 fact4 («conditional_rule.sum-completely-metrizable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact452 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (ℕ))) :=
  propLogic78 _ _ _ fact377 («conditional_rule.product-has-isolated-point» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact453 : TopologyByExample.HomogeneousSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PolishSpaces.pseudoArc_homogeneous
theorem fact454 : ¬(LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PseudoArcConstruction.not_locallyConnectedSpace
theorem fact455 : ¬(DiscreteTopology TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic7 _ _ fact454 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact456 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic41 _ _ _ fact453 fact455 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact457 : ¬(TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic70 _ _ _ fact452 fact456 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact458 : LocallyCompactSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic77 _ _ _ fact412 fact46 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact459 : LocallyCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic66 _ _ _ fact458 fact24 («conditional_rule.sum-locally-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact460 : SecondCountableTopology ((ℕ → Bool) × (ℕ)) :=
  propLogic77 _ _ _ fact366 fact74 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact461 : SecondCountableTopology (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic66 _ _ _ fact460 fact9 («conditional_rule.sum-second-countable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact462 : TopologicalSpace.SeparableSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic77 _ _ _ fact423 fact75 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact463 : TopologicalSpace.SeparableSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic66 _ _ _ fact462 fact27 («conditional_rule.sum-separable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact464 : SigmaCompactSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic77 _ _ _ fact426 fact76 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact465 : SigmaCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact466 : SigmaCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic66 _ _ _ fact464 fact465 («conditional_rule.sum-sigma-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact467 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic3 _ _ fact357 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact468 : TotallyDisconnectedSpace Bool :=
  propLogic79 _ _ _ _ fact351 fact364 fact467 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact469 : TopologyByExample.TotallyPathDisconnectedSpace Bool :=
  propLogic1 _ _ fact468 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Bool)))
theorem fact470 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool) :=
  propLogic0 _ _ fact469 («conditional_rule.countable-power-totally-path-disconnected» (X := (Bool)))
theorem fact471 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic77 _ _ _ fact470 fact78 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact472 : TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic66 _ _ _ fact471 fact30 («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
end TopologyByExample.Slices.PolishSpaces.Witnesses.Shared00
