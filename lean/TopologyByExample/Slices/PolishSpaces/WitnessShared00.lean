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
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CombSpace
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DisjointCubes
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HilbertCube
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.RationalTangentDisc
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidAttachments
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
public import TopologyByExample.Theorems.CompactHausdorffBatch2Harvest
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
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesCDHAndTail
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesClassic2
public import TopologyByExample.Theorems.PolishSpacesClassic3
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesGlue
public import TopologyByExample.Theorems.PolishSpacesKeller
public import TopologyByExample.Theorems.PolishSpacesProperties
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
theorem fact0 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact1 : ¬(Finite ℕ) :=
  have h4 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h4
  (by
    let X := ℕ
    let h_infinite := h4
    exact (Infinite.not_finite))
theorem fact2 : ¬(TopologyByExample.AbelianHomeomorphismGroup ℕ) :=
  propLogic0 _ _ _ fact0 fact1 (fun _ _ ↦ «conditional_rule.discrete-abelian-homeo-implies-finite» (X := (ℕ)))
theorem fact3 : TopologyByExample.AdmitsTopologicalGroupStructure ℕ := TopologyByExample.PolishSpaces.nat_admitsTopologicalGroupStructure
theorem fact4 : TopologyByExample.BihomogeneousSpace ℕ :=
  propLogic1 _ _ fact3 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ)))
theorem fact5 : ¬(CompactSpace ℕ) :=
  propLogic0 _ _ _ fact0 fact1 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact6 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
theorem fact7 : CompletelyRegularSpace ℕ :=
  propLogic1 _ _ fact3 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℕ)))
theorem fact8 : ¬(Subsingleton ℕ) :=
  propLogic3 _ _ fact1 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem fact9 : ¬(PreconnectedSpace ℕ) :=
  propLogic0 _ _ _ fact0 fact8 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
theorem fact10 : ¬(TopologyByExample.PathPreconnectedSpace ℕ) :=
  propLogic3 _ _ fact9 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℕ)))
theorem fact11 : ¬(ContractibleSpace ℕ) :=
  propLogic4 _ _ fact10 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℕ)))
theorem fact12 : LocallyConnectedSpace ℕ :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact13 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact14 : LocallyCompactSpace ℕ :=
  propLogic5 _ _ _ fact12 fact13 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (ℕ)))
theorem fact15 : TopologyByExample.CoreCompactSpace ℕ :=
  propLogic2 _ _ fact14 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (ℕ)))
theorem fact16 : Countable ℕ :=
  have h29 : Countable ℕ := inferInstance
  let : Countable ℕ := h29
  (by
    let X := ℕ
    let h_countable := h29
    exact (inferInstance))
theorem fact17 : TopologyByExample.CountableDenseHomogeneousSpace ℕ :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (ℕ)))
theorem fact18 : TopologyByExample.CountableDimensionalSpace ℕ :=
  propLogic1 _ _ fact16 (fun _ ↦ «conditional_rule.countable-implies-countable-dimensional» (X := (ℕ)))
theorem fact19 : TopologyByExample.DimAtMostOneSpace ℕ :=
  propLogic2 _ _ fact13 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ)))
theorem fact20 : TopologyByExample.FiniteDimensionalSpace ℕ :=
  propLogic1 _ _ fact19 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ)))
theorem fact21 : ¬(TopologyByExample.FixedPointProperty ℕ) :=
  propLogic6 _ _ _ fact13 fact5 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (ℕ)))
theorem fact22 : TopologyByExample.FullyT4Space ℕ :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (ℕ)))
theorem fact23 : TopologyByExample.HasCountableDispersionSet ℕ :=
  propLogic1 _ _ fact16 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (ℕ)))
theorem fact24 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact25 : TopologyByExample.HasIsolatedPoint ℕ :=
  propLogic7 _ _ _ fact24 fact3 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (ℕ)) (h2 := h2))
theorem fact26 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ℕ) :=
  propLogic8 _ _ _ fact0 fact8 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (ℕ)))
theorem fact27 : TopologyByExample.HomogeneousSpace ℕ :=
  propLogic1 _ _ fact4 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ)))
theorem fact28 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact29 : T2Space ℕ :=
  propLogic1 _ _ fact28 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact30 : TopologyByExample.KCSpace ℕ :=
  propLogic2 _ _ fact29 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ)))
theorem fact31 : LindelofSpace ℕ :=
  propLogic1 _ _ fact16 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact32 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h61 : (DiscreteTopology ℕ) → (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) := by
      clear * -
      let X : Type _ := ℕ
      intro h1
      let : DiscreteTopology ℕ := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder)
    have h60 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := propLogic1 (DiscreteTopology ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) fact0 h61
    exact h60
theorem fact33 : NormalSpace ℕ :=
  propLogic1 _ _ fact22 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (ℕ)))
theorem fact34 : ¬(TopologyByExample.NowhereLocallyCompactSpace ℕ) :=
  propLogic9 _ _ fact25 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ)))
theorem fact35 : ZeroDimensionalSpace ℕ :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact36 : T0Space ℕ :=
  propLogic1 _ _ fact24 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact37 : TotallySeparatedSpace ℕ :=
  propLogic5 _ _ _ fact35 fact36 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem fact38 : TotallyDisconnectedSpace ℕ :=
  propLogic2 _ _ fact37 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem fact39 : TopologyByExample.PunctiformSpace ℕ :=
  propLogic2 _ _ fact38 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℕ)))
theorem fact40 : RegularSpace ℕ :=
  propLogic1 _ _ fact7 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℕ)))
theorem fact41 : ¬(TopologyByExample.RigidSpace ℕ) :=
  propLogic3 _ _ fact2 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (ℕ)))
theorem fact42 : SecondCountableTopology ℕ :=
  propLogic1 _ _ fact13 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact43 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic1 _ _ fact16 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact44 : SigmaCompactSpace ℕ :=
  propLogic1 _ _ fact16 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ)))
theorem fact45 : T1Space ℕ :=
  propLogic2 _ _ fact29 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact46 : TopologyByExample.TotallyPathDisconnectedSpace ℕ :=
  propLogic10 _ _ _ fact16 fact45 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (ℕ)))
theorem fact47 : TopologyByExample.WeaklyInfiniteDimensionalSpace ℕ :=
  propLogic11 _ _ _ fact33 fact20 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (ℕ)))
theorem fact48 : WeaklyLocallyCompactSpace ℕ :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
theorem fact49 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
theorem fact50 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
theorem fact51 : WeaklyLocallyCompactSpace unitInterval :=
  propLogic1 _ _ fact50 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (unitInterval)))
theorem fact52 : TopologicalSpace.IsCompletelyMetrizableSpace unitInterval :=
  propLogic12 _ _ _ fact49 fact51 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (unitInterval)))
theorem fact53 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → unitInterval) :=
  propLogic13 _ _ fact52 («conditional_rule.countable-power-completely-metrizable» (X := (unitInterval)))
theorem fact54 : BaireSpace (ℕ → unitInterval) :=
  propLogic2 _ _ fact53 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → unitInterval)))
theorem fact55 : TopologyByExample.BihomogeneousSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_bihomogeneous
theorem fact56 : CompactSpace (ℕ → unitInterval) :=
  propLogic13 _ _ fact50 («conditional_rule.countable-power-compact» (X := (unitInterval)))
theorem fact57 : TopologyByExample.FixedPointProperty unitInterval := TopologyByExample.PolishSpaces.unitInterval_fixedPointProperty
theorem fact58 : PreconnectedSpace unitInterval :=
  propLogic2 _ _ fact57 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (unitInterval)))
theorem fact59 : PreconnectedSpace (ℕ → unitInterval) :=
  propLogic13 _ _ fact58 («conditional_rule.countable-power-connected» (X := (unitInterval)))
theorem fact60 : ContractibleSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_contractible
theorem fact61 : T2Space unitInterval :=
  propLogic1 _ _ fact49 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
theorem fact62 : TopologyByExample.LocallyArcConnectedSpace unitInterval := TopologyByExample.locallyArcConnectedSpace_unitInterval
theorem fact63 : LocallyPathConnectedSpace unitInterval :=
  propLogic1 _ _ fact62 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (unitInterval)))
theorem fact64 : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous
theorem fact65 : ¬(DiscreteTopology unitInterval) :=
  propLogic3 _ _ fact64 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (unitInterval)))
theorem fact66 : ¬(TopologyByExample.TotallyPathDisconnectedSpace unitInterval) :=
  propLogic6 _ _ _ fact63 fact65 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (unitInterval)))
theorem fact67 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → unitInterval)) :=
  propLogic14 _ _ _ _ _ fact61 fact66 («conditional_rule.countable-power-closed-arc-dimension» (X := (unitInterval)))
theorem fact68 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → unitInterval)) :=
  propLogic15 _ _ _ _ _ fact61 fact66 («conditional_rule.countable-power-closed-arc-dimension» (X := (unitInterval)))
theorem fact69 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → unitInterval)) :=
  propLogic4 _ _ fact68 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → unitInterval)))
theorem fact70 : ¬(TopologyByExample.AbelianHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_abelian
theorem fact71 : ¬(Subsingleton unitInterval) :=
  propLogic3 _ _ fact70 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (unitInterval)))
theorem fact72 : ¬(DiscreteTopology (ℕ → unitInterval)) :=
  propLogic16 _ _ fact71 («conditional_rule.countable-power-discrete» (X := (unitInterval)))
theorem fact73 : ¬(TopologyByExample.EmbeddableInRealLine (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_embeddableInRealLine
theorem fact74 : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_hasCountableDispersionSet
theorem fact75 : TopologyByExample.HomogeneousSpace (ℕ → unitInterval) :=
  propLogic1 _ _ fact55 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ → unitInterval)))
theorem fact76 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → unitInterval)) :=
  propLogic17 _ _ _ fact75 fact72 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → unitInterval)))
theorem fact77 : ¬(∃ o : LinearOrder (ℕ → unitInterval), @OrderTopology (ℕ → unitInterval) _ o.toPreorder) := TopologyByExample.CompactHausdorff.hilbertCube_not_linearlyOrderable
theorem fact78 : TopologyByExample.CWComplexSpace unitInterval := TopologyByExample.CWManifolds.unitInterval_cwComplexSpace
theorem fact79 : LocallyCompactSpace unitInterval :=
  propLogic11 _ _ _ fact78 fact50 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (unitInterval)))
theorem fact80 : LocallyCompactSpace (ℕ → unitInterval) :=
  propLogic18 _ _ _ fact79 fact50 («conditional_rule.countable-power-locally-compact» (X := (unitInterval)))
theorem fact81 : LocallyConnectedSpace unitInterval :=
  propLogic1 _ _ fact78 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (unitInterval)))
theorem fact82 : LocallyConnectedSpace (ℕ → unitInterval) :=
  propLogic18 _ _ _ fact81 fact58 («conditional_rule.countable-power-locally-connected» (X := (unitInterval)))
theorem fact83 : T2Space (ℕ → unitInterval) :=
  propLogic13 _ _ fact61 («conditional_rule.countable-power-t2» (X := (unitInterval)))
theorem fact84 : SigmaCompactSpace (ℕ → unitInterval) :=
  propLogic19 _ _ fact50 («conditional_rule.countable-power-sigma-compact» (X := (unitInterval)))
theorem fact85 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → unitInterval)) :=
  propLogic20 _ _ _ _ _ fact83 fact54 fact84 fact60 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (ℕ → unitInterval)))
theorem fact86 : TopologyByExample.ArcConnectedSpace unitInterval := TopologyByExample.arcConnectedSpace_unitInterval
theorem fact87 : TopologyByExample.PathPreconnectedSpace unitInterval :=
  propLogic1 _ _ fact86 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (unitInterval)))
theorem fact88 : TopologyByExample.PathPreconnectedSpace (ℕ → unitInterval) :=
  propLogic13 _ _ fact87 («conditional_rule.countable-power-path-connected» (X := (unitInterval)))
theorem fact89 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic21 _ _ fact66 («conditional_rule.countable-power-totally-path-disconnected» (X := (unitInterval)))
theorem fact90 : ¬(TopologyByExample.PunctiformSpace (ℕ → unitInterval)) :=
  propLogic4 _ _ fact89 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (ℕ → unitInterval)))
theorem fact91 : ¬(TopologyByExample.RigidSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_rigid
theorem fact92 : ¬(TopologyByExample.ScatteredSpace (ℕ → unitInterval)) :=
  propLogic16 _ _ fact71 («conditional_rule.countable-power-scattered» (X := (unitInterval)))
theorem fact93 : TopologyByExample.EmbeddableInRealLine unitInterval := TopologyByExample.PolishSpaces.unitInterval_embeddableInRealLine
theorem fact94 : SecondCountableTopology unitInterval :=
  propLogic1 _ _ fact93 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (unitInterval)))
theorem fact95 : SecondCountableTopology (ℕ → unitInterval) :=
  propLogic13 _ _ fact94 («conditional_rule.countable-power-second-countable» (X := (unitInterval)))
theorem fact96 : TopologicalSpace.SeparableSpace unitInterval :=
  propLogic22 _ _ fact64 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (unitInterval)) (h1 := h1))
theorem fact97 : TopologicalSpace.SeparableSpace (ℕ → unitInterval) :=
  propLogic13 _ _ fact96 («conditional_rule.countable-power-separable» (X := (unitInterval)))
theorem fact98 : ¬(Subsingleton (ℕ → unitInterval)) :=
  propLogic3 _ _ fact72 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (ℕ → unitInterval)))
theorem fact99 : T1Space unitInterval :=
  propLogic2 _ _ fact61 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (unitInterval)))
theorem fact100 : T1Space (ℕ → unitInterval) :=
  propLogic13 _ _ fact99 («conditional_rule.countable-power-t1» (X := (unitInterval)))
theorem fact101 : ¬(TopologyByExample.PunctiformSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_punctiform
theorem fact102 : ¬(TotallyDisconnectedSpace unitInterval) :=
  propLogic3 _ _ fact101 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (unitInterval)))
theorem fact103 : ¬(TotallyDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic21 _ _ fact102 («conditional_rule.countable-power-totally-disconnected» (X := (unitInterval)))
theorem fact104 : ¬(TotallySeparatedSpace unitInterval) :=
  propLogic3 _ _ fact102 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (unitInterval)))
theorem fact105 : ¬(TotallySeparatedSpace (ℕ → unitInterval)) :=
  propLogic21 _ _ fact104 («conditional_rule.countable-power-totally-separated» (X := (unitInterval)))
theorem fact106 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.not_weaklyInfiniteDimensionalSpace_hilbertCube
theorem fact107 : T0Space unitInterval :=
  propLogic2 _ _ fact99 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (unitInterval)))
theorem fact108 : ¬(ZeroDimensionalSpace unitInterval) :=
  propLogic23 _ _ _ fact107 fact104 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (unitInterval)))
theorem fact109 : ¬(ZeroDimensionalSpace (ℕ → unitInterval)) :=
  propLogic21 _ _ fact108 («conditional_rule.countable-power-zero-dimensional» (X := (unitInterval)))
theorem fact110 : TopologyByExample.RigidSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.rigidSpace
theorem fact111 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact110 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact112 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.isCompletelyMetrizableSpace
theorem fact113 : BaireSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact112 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact114 : ¬(CompactSpace TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_compactSpace
theorem fact115 : ContractibleSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.contractibleSpace
theorem fact116 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenRigidDendrite :=
  propLogic1 _ _ fact115 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact117 : PreconnectedSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact116 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact118 : SecondCountableTopology TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.secondCountableTopology
theorem fact119 : LindelofSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact118 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact120 : LocallyCompactSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.locallyCompactSpace
theorem fact121 : WeaklyLocallyCompactSpace TopologyByExample.OpenRigidDendrite :=
  propLogic1 _ _ fact120 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact122 : SigmaCompactSpace TopologyByExample.OpenRigidDendrite :=
  propLogic24 _ _ _ fact119 fact121 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact123 : TopologicalSpace.MetrizableSpace TopologyByExample.OpenRigidDendrite :=
  propLogic1 _ _ fact112 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact124 : RegularSpace TopologyByExample.OpenRigidDendrite :=
  propLogic1 _ _ fact123 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact125 : T2Space TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.t2Space
theorem fact126 : T1Space TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact125 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact127 : TopologyByExample.HasCountableDispersionSet TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.hasCountableDispersionSet
theorem fact128 : TopologyByExample.DimAtMostOneSpace TopologyByExample.OpenRigidDendrite :=
  propLogic25 _ _ _ _ _ fact122 fact124 fact126 fact127 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact129 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic1 _ _ fact128 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact130 : TopologyByExample.CountableDimensionalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic26 _ _ _ _ fact129 fact118 fact124 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact131 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_embeddableInRealLine
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact132 : ¬(∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) := by
  have h210 : (SecondCountableTopology TopologyByExample.OpenRigidDendrite) → (∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenRigidDendrite
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.OpenRigidDendrite := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite)
  have h209 : ¬(∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) := propLogic17 (TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) (∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) (SecondCountableTopology TopologyByExample.OpenRigidDendrite) fact118 fact131 h210
  exact h209
theorem fact133 : ¬(DiscreteTopology TopologyByExample.OpenRigidDendrite) :=
  propLogic4 _ _ fact132 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact134 : ¬(Finite TopologyByExample.OpenRigidDendrite) :=
  propLogic3 _ _ fact114 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact135 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition136 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h216 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h216
theorem fact137 : ¬(Subsingleton TopologyByExample.OpenRigidDendrite) :=
  have _h217 : Nonempty TopologyByExample.OpenRigidDendrite := condition136
  propLogic3 _ _ fact135 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact138 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.OpenRigidDendrite) :=
  propLogic27 _ _ _ _ fact117 fact126 fact137 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact139 : LocallyConnectedSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.locallyConnectedSpace
theorem fact140 : ParacompactSpace TopologyByExample.OpenRigidDendrite :=
  propLogic1 _ _ fact123 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact141 : NormalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic12 _ _ _ fact140 fact125 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact142 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic20 _ _ _ _ _ fact125 fact113 fact122 fact115 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact143 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic23 _ _ _ fact116 fact137 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact144 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic4 _ _ fact143 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact145 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic28 _ _ _ _ fact126 fact111 fact134 (fun _ _ _ ↦ «conditional_rule.scattered-t1-abelian-homeo-implies-finite» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact146 : TopologicalSpace.SeparableSpace TopologyByExample.OpenRigidDendrite :=
  propLogic1 _ _ fact118 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact147 : ¬(TotallyDisconnectedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic4 _ _ fact143 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact148 : ¬(TotallySeparatedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic3 _ _ fact147 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact149 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic11 _ _ _ fact141 fact129 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact150 : ¬(ZeroDimensionalSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic29 _ _ _ _ fact118 fact126 fact131 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact151 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact152 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic2 _ _ fact151 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem fact153 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic13 _ _ fact152 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
theorem fact154 : TopologicalSpace.MetrizableSpace TopologyByExample.CombSpace := TopologyByExample.CombSpace.metrizableSpace
theorem fact155 : CompactSpace TopologyByExample.CombSpace := TopologyByExample.CombSpace.instCompactSpace
theorem fact156 : WeaklyLocallyCompactSpace TopologyByExample.CombSpace :=
  propLogic1 _ _ fact155 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CombSpace)))
theorem fact157 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CombSpace :=
  propLogic12 _ _ _ fact154 fact156 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.CombSpace)))
theorem fact158 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic30 _ _ _ fact153 fact157 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact159 : TopologyByExample.EmbeddableInRealLine (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_embeddableInRealLine
theorem fact160 : TopologyByExample.CountableDimensionalSpace (ℕ → Bool) :=
  propLogic2 _ _ fact159 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ → Bool)))
theorem fact161 : SigmaCompactSpace TopologyByExample.CombSpace :=
  propLogic1 _ _ fact155 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CombSpace)))
theorem fact162 : RegularSpace TopologyByExample.CombSpace :=
  propLogic1 _ _ fact154 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CombSpace)))
theorem fact163 : T2Space TopologyByExample.CombSpace :=
  propLogic1 _ _ fact154 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CombSpace)))
theorem fact164 : T1Space TopologyByExample.CombSpace :=
  propLogic2 _ _ fact163 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CombSpace)))
theorem fact165 : TopologyByExample.HasCountableDispersionSet TopologyByExample.CombSpace := TopologyByExample.PolishSpaces.combSpace_hasCountableDispersionSet
theorem fact166 : TopologyByExample.DimAtMostOneSpace TopologyByExample.CombSpace :=
  propLogic25 _ _ _ _ _ fact161 fact162 fact164 fact165 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.CombSpace)))
theorem fact167 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.CombSpace :=
  propLogic1 _ _ fact166 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.CombSpace)))
theorem fact168 : CountablyCompactSpace TopologyByExample.CombSpace :=
  propLogic1 _ _ fact155 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CombSpace)))
theorem fact169 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.CombSpace :=
  propLogic1 _ _ fact154 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.CombSpace)))
theorem fact170 : SecondCountableTopology TopologyByExample.CombSpace :=
  propLogic24 _ _ _ fact168 fact169 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.CombSpace)))
theorem fact171 : TopologyByExample.CountableDimensionalSpace TopologyByExample.CombSpace :=
  propLogic26 _ _ _ _ fact167 fact170 fact162 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.CombSpace)))
theorem fact172 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic30 _ _ _ fact160 fact171 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact173 : Finite Bool :=
  have h281 : Finite Bool := inferInstance
  let : Finite Bool := h281
  (by
    let X := Bool
    let h_finite := h281
    exact (inferInstance))
theorem fact174 : CompactSpace Bool :=
  propLogic2 _ _ fact173 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact175 : CompactSpace (ℕ → Bool) :=
  propLogic13 _ _ fact174 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact176 : ZeroDimensionalSpace Bool :=
  propLogic1 _ _ fact151 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact177 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic13 _ _ fact176 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact178 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic31 _ _ _ _ _ _ _ _ fact175 fact177 fact155 fact166 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact179 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic32 _ _ _ _ _ _ _ _ fact175 fact177 fact155 fact167 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact180 : BaireSpace (ℕ → Bool) :=
  propLogic2 _ _ fact153 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → Bool)))
theorem fact181 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic1 _ _ fact151 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact182 : T2Space Bool :=
  propLogic1 _ _ fact181 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact183 : T1Space Bool :=
  propLogic2 _ _ fact182 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact184 : T1Space (ℕ → Bool) :=
  propLogic13 _ _ fact183 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact185 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact186 : TopologyByExample.BihomogeneousSpace Bool :=
  propLogic1 _ _ fact185 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Bool)))
theorem fact187 : TopologyByExample.HomogeneousSpace Bool :=
  propLogic1 _ _ fact186 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Bool)))
theorem fact188 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic1 _ _ fact187 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
theorem fact189 : ¬(Subsingleton Bool) :=
  have h311 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h311
  (by
    let X := Bool
    let h_nontrivial := h311
    exact (not_subsingleton X))
theorem fact190 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic16 _ _ fact189 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact191 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic17 _ _ _ fact188 fact190 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
theorem fact192 : TopologyByExample.FixedPointProperty TopologyByExample.CombSpace := TopologyByExample.PolishSpaces.combSpace_fixedPointProperty
theorem fact193 : PreconnectedSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact192 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.CombSpace)))
theorem fact194 : ¬(LocallyConnectedSpace TopologyByExample.CombSpace) := TopologyByExample.CombSpace.not_locallyConnectedSpace
theorem fact195 : ¬(DiscreteTopology TopologyByExample.CombSpace) :=
  propLogic4 _ _ fact194 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.CombSpace)))
theorem fact196 : ¬(TotallyDisconnectedSpace TopologyByExample.CombSpace) :=
  propLogic33 _ _ _ fact193 fact195 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CombSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition197 : Nonempty (ℕ → Bool) := by
  have h320 : Nonempty (ℕ → Bool) := inferInstance
  exact h320
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition198 : Nonempty TopologyByExample.CombSpace := by
  have h322 : Nonempty TopologyByExample.CombSpace := inferInstance
  exact h322
theorem fact199 : ¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h321 : Nonempty (ℕ → Bool) := condition197
  have _h323 : Nonempty TopologyByExample.CombSpace := condition198
  propLogic34 _ _ _ _ _ _ _ _ _ _ _ _ _ fact180 fact184 fact191 fact196 («conditional_rule.product-cds-polish-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact200 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  propLogic35 _ _ _ fact191 («conditional_rule.product-has-isolated-point» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact201 : AlexandrovDiscrete Bool :=
  propLogic2 _ _ fact173 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Bool)))
theorem fact202 : LocallyCompactSpace Bool :=
  propLogic1 _ _ fact201 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Bool)))
theorem fact203 : LocallyCompactSpace (ℕ → Bool) :=
  propLogic18 _ _ _ fact202 fact174 («conditional_rule.countable-power-locally-compact» (X := (Bool)))
theorem fact204 : LocallyCompactSpace TopologyByExample.CombSpace :=
  propLogic12 _ _ _ fact162 fact156 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.CombSpace)))
theorem fact205 : LocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic30 _ _ _ fact203 fact204 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact206 : CompletelyRegularSpace Bool :=
  propLogic1 _ _ fact185 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (Bool)))
theorem fact207 : RegularSpace Bool :=
  propLogic1 _ _ fact206 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Bool)))
theorem fact208 : RegularSpace (ℕ → Bool) :=
  propLogic13 _ _ fact207 («conditional_rule.countable-power-regular» (X := (Bool)))
theorem fact209 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact210 : SecondCountableTopology Bool :=
  propLogic1 _ _ fact209 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact211 : SecondCountableTopology (ℕ → Bool) :=
  propLogic13 _ _ fact210 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact212 : NormalSpace TopologyByExample.CombSpace :=
  propLogic24 _ _ _ fact155 fact163 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.CombSpace)))
theorem fact213 : PerfectlyNormalSpace TopologyByExample.CombSpace :=
  propLogic1 _ _ fact154 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CombSpace)))
theorem fact214 : TopologyByExample.CountablyParacompactSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact213 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.CombSpace)))
theorem fact215 : NormalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic36 _ _ _ _ _ _ _ _ _ _ _ fact175 fact208 fact211 fact212 fact214 («conditional_rule.product-normal-compact-regular-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact216 : SecondCountableTopology ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic30 _ _ _ fact211 fact170 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact217 : TopologicalSpace.SeparableSpace Bool :=
  propLogic1 _ _ fact210 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact218 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic13 _ _ fact217 («conditional_rule.countable-power-separable» (X := (Bool)))
theorem fact219 : TopologicalSpace.SeparableSpace TopologyByExample.CombSpace :=
  propLogic1 _ _ fact170 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CombSpace)))
theorem fact220 : TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic30 _ _ _ fact218 fact219 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact221 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic19 _ _ fact174 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
theorem fact222 : SigmaCompactSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic30 _ _ _ fact221 fact161 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact223 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic11 _ _ _ fact215 fact179 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition224 : Nonempty ℕ := by
  have h374 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h374
  have h373 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h374
    exact (inferInstance))
  exact h373
theorem fact225 : ¬(CompactSpace ((ℕ → Bool) × (ℕ))) :=
  have _h372 : Nonempty (ℕ → Bool) := condition197
  have _h375 : Nonempty ℕ := condition224
  propLogic37 _ _ _ fact5 («conditional_rule.product-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact226 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic30 _ _ _ fact153 fact6 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact227 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact228 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h381 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * -
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h380 : CompletelyNormalSpace (ℕ → Bool) := propLogic2 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact227 h381
    exact h380
theorem fact229 : CompletelyNormalSpace ((ℕ → Bool) × (ℕ)) :=
  have _h382 : Nonempty ℕ := condition224
  propLogic38 _ _ _ fact0 fact228 («conditional_rule.product-with-discrete-second-factor-completely-normal» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact230 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) :=
  have _h386 : Nonempty (ℕ → Bool) := condition197
  propLogic39 _ _ _ _ _ _ fact175 fact177 fact211 fact184 fact191 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (ℕ → Bool)) (h5 := h5))
theorem fact231 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic40 _ _ _ _ _ fact230 fact0 («conditional_rule.product-discrete-cdh» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact232 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic30 _ _ _ fact160 fact18 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact233 : LindelofSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic41 _ _ _ _ _ fact175 fact31 («conditional_rule.product-lindelof-compact-factor» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact234 : ZeroDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic30 _ _ _ fact177 fact35 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact235 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic12 _ _ _ fact233 fact234 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := ((ℕ → Bool) × (ℕ))))
theorem fact236 : ¬(DiscreteTopology ((ℕ → Bool) × (ℕ))) :=
  have _h398 : Nonempty ℕ := condition224
  propLogic42 _ _ fact190 («conditional_rule.product-discrete-first-factor» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact237 : SecondCountableTopology ((ℕ → Bool) × (ℕ)) :=
  propLogic30 _ _ _ fact211 fact42 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact238 : T1Space ((ℕ → Bool) × (ℕ)) :=
  propLogic30 _ _ _ fact184 fact45 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact239 : TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) × (ℕ)) :=
  propLogic43 _ _ _ _ fact234 fact237 fact238 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := ((ℕ → Bool) × (ℕ))))
theorem fact240 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic1 _ _ fact235 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := ((ℕ → Bool) × (ℕ))))
theorem fact241 : TopologyByExample.HasCountableDispersionSet (ℕ → Bool) :=
  propLogic1 _ _ fact159 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℕ → Bool)))
theorem fact242 : TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) × (ℕ)) :=
  have _h411 : Nonempty (ℕ → Bool) := condition197
  have _h412 : Nonempty ℕ := condition224
  propLogic44 _ _ _ _ _ _ _ _ _ _ _ _ _ fact241 fact16 fact38 («conditional_rule.product-cds-polish-clauses» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact243 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (ℕ))) :=
  propLogic35 _ _ _ fact191 («conditional_rule.product-has-isolated-point» (X := (ℕ → Bool)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact244 : ∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h417 : (ZeroDimensionalSpace ((ℕ → Bool) × (ℕ))) → (SecondCountableTopology ((ℕ → Bool) × (ℕ))) → (T1Space ((ℕ → Bool) × (ℕ))) → (∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder) := by
      clear * -
      let X : Type _ := (ℕ → Bool) × (ℕ)
      intro h1 h2 h3
      let : ZeroDimensionalSpace ((ℕ → Bool) × (ℕ)) := h1
      let : SecondCountableTopology ((ℕ → Bool) × (ℕ)) := h2
      let : T1Space ((ℕ → Bool) × (ℕ)) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder)
    have h416 : ∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder := propLogic43 (∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder) (SecondCountableTopology ((ℕ → Bool) × (ℕ))) (T1Space ((ℕ → Bool) × (ℕ))) (ZeroDimensionalSpace ((ℕ → Bool) × (ℕ))) fact234 fact237 fact238 h417
    exact h416
theorem fact245 : LocallyCompactSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic30 _ _ _ fact203 fact14 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact246 : ¬(PreconnectedSpace Bool) :=
  propLogic0 _ _ _ fact151 fact189 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact247 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic45 _ _ _ fact246 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
theorem fact248 : ¬(LocallyConnectedSpace ((ℕ → Bool) × (ℕ))) :=
  have _h425 : Nonempty (ℕ → Bool) := condition197
  have _h426 : Nonempty ℕ := condition224
  propLogic35 _ _ _ fact247 («conditional_rule.product-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact249 : T2Space (ℕ → Bool) :=
  propLogic13 _ _ fact182 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact250 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
theorem fact251 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → Bool)) :=
  propLogic46 _ _ _ _ _ fact249 fact180 fact221 fact250 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-groupable» (X := (ℕ → Bool)))
theorem fact252 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (ℕ))) :=
  propLogic47 _ _ _ fact251 fact34 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact253 : ¬(TopologyByExample.RigidSpace (ℕ → Bool)) :=
  propLogic48 _ _ _ _ _ fact177 fact153 fact211 fact190 (fun _ _ _ _ ↦ «conditional_rule.zero-dim-polish-rigid-implies-discrete» (X := (ℕ → Bool)))
theorem fact254 : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (ℕ))) :=
  have _h437 : Nonempty (ℕ → Bool) := condition197
  have _h438 : Nonempty ℕ := condition224
  propLogic49 _ _ _ fact253 («conditional_rule.product-rigid-reflects» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact255 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic16 _ _ fact189 («conditional_rule.countable-power-scattered» (X := (Bool)))
theorem fact256 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (ℕ))) :=
  have _h443 : Nonempty (ℕ → Bool) := condition197
  have _h444 : Nonempty ℕ := condition224
  propLogic35 _ _ _ fact255 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact257 : TopologicalSpace.SeparableSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic30 _ _ _ fact218 fact43 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact258 : SigmaCompactSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic30 _ _ _ fact221 fact44 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact259 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic2 _ _ fact151 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact260 : TotallyDisconnectedSpace Bool :=
  propLogic50 _ _ _ _ fact174 fact209 fact259 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact261 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic13 _ _ fact260 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
theorem fact262 : TotallyDisconnectedSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic30 _ _ _ fact261 fact38 (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact263 : TopologyByExample.TotallyPathDisconnectedSpace Bool :=
  propLogic1 _ _ fact260 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Bool)))
theorem fact264 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool) :=
  propLogic13 _ _ fact263 («conditional_rule.countable-power-totally-path-disconnected» (X := (Bool)))
theorem fact265 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic30 _ _ _ fact264 fact46 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact266 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic51 _ _ _ _ fact237 fact229 fact232 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (ℕ))))
theorem fact267 : ¬(WeaklyLocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.MetricFan.not_weaklyLocallyCompactSpace
theorem fact268 : ¬(CompactSpace TopologyByExample.MetricFan) :=
  propLogic4 _ _ fact267 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition269 : Nonempty TopologyByExample.MetricFan := by
  have h470 : Nonempty TopologyByExample.MetricFan := inferInstance
  exact h470
theorem fact270 : ¬(CompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h469 : Nonempty (ℕ → Bool) := condition197
  have _h471 : Nonempty TopologyByExample.MetricFan := condition269
  propLogic37 _ _ _ fact268 («conditional_rule.product-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact271 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.MetricFan := TopologyByExample.MetricFan.instAlmostDiscreteSpace
theorem fact272 : TopologyByExample.ScatteredSpace TopologyByExample.MetricFan :=
  propLogic1 _ _ fact271 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.MetricFan)))
theorem fact273 : TopologicalSpace.MetrizableSpace TopologyByExample.MetricFan := inferInstance
theorem fact274 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.MetricFan :=
  propLogic30 _ _ _ fact272 fact273 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-completely-metrizable» (X := (TopologyByExample.MetricFan)))
theorem fact275 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic30 _ _ _ fact153 fact274 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact276 : Countable TopologyByExample.MetricFan := inferInstance
theorem fact277 : SigmaCompactSpace TopologyByExample.MetricFan :=
  propLogic1 _ _ fact276 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.MetricFan)))
theorem fact278 : SigmaCompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic30 _ _ _ fact221 fact277 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact279 : FirstCountableTopology TopologyByExample.MetricFan :=
  propLogic2 _ _ fact273 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.MetricFan)))
theorem fact280 : SecondCountableTopology TopologyByExample.MetricFan :=
  propLogic10 _ _ _ fact276 fact279 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.MetricFan)))
theorem fact281 : SecondCountableTopology ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic30 _ _ _ fact211 fact280 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact282 : T2Space TopologyByExample.MetricFan :=
  propLogic1 _ _ fact273 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.MetricFan)))
theorem fact283 : T2Space ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic30 _ _ _ fact249 fact282 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact284 : ¬(LocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_locallyCompact
theorem fact285 : ¬(LocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h495 : Nonempty (ℕ → Bool) := condition197
  have _h496 : Nonempty TopologyByExample.MetricFan := condition269
  propLogic52 _ _ _ fact284 («conditional_rule.product-locally-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact286 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  propLogic53 _ _ _ _ _ fact278 fact281 fact283 fact285 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
theorem fact287 : TopologyByExample.CountableDimensionalSpace TopologyByExample.MetricFan :=
  propLogic1 _ _ fact276 (fun _ ↦ «conditional_rule.countable-implies-countable-dimensional» (X := (TopologyByExample.MetricFan)))
theorem fact288 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic30 _ _ _ fact160 fact287 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact289 : LindelofSpace TopologyByExample.MetricFan :=
  propLogic1 _ _ fact276 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.MetricFan)))
theorem fact290 : LindelofSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic41 _ _ _ _ _ fact175 fact289 («conditional_rule.product-lindelof-compact-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact291 : ZeroDimensionalSpace TopologyByExample.MetricFan :=
  propLogic11 _ _ _ fact272 fact273 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.MetricFan)))
theorem fact292 : ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic30 _ _ _ fact177 fact291 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact293 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic12 _ _ _ fact290 fact292 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
theorem fact294 : ¬(DiscreteTopology ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h514 : Nonempty TopologyByExample.MetricFan := condition269
  propLogic42 _ _ fact190 («conditional_rule.product-discrete-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact295 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic1 _ _ fact293 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
theorem fact296 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  propLogic35 _ _ _ fact191 («conditional_rule.product-has-isolated-point» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact297 : ¬(LocallyConnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h521 : Nonempty (ℕ → Bool) := condition197
  have _h522 : Nonempty TopologyByExample.MetricFan := condition269
  propLogic35 _ _ _ fact247 («conditional_rule.product-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact298 : CompletelyNormalSpace TopologyByExample.MetricFan :=
  propLogic1 _ _ fact271 (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (TopologyByExample.MetricFan)))
theorem fact299 : NormalSpace TopologyByExample.MetricFan :=
  propLogic1 _ _ fact298 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.MetricFan)))
theorem fact300 : PerfectlyNormalSpace TopologyByExample.MetricFan :=
  propLogic1 _ _ fact273 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.MetricFan)))
theorem fact301 : TopologyByExample.CountablyParacompactSpace TopologyByExample.MetricFan :=
  propLogic2 _ _ fact300 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.MetricFan)))
theorem fact302 : NormalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic36 _ _ _ _ _ _ _ _ _ _ _ fact175 fact208 fact211 fact299 fact301 («conditional_rule.product-normal-compact-regular-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact303 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_nowhereLocallyCompact
theorem fact304 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  propLogic47 _ _ _ fact251 fact303 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact305 : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h537 : Nonempty (ℕ → Bool) := condition197
  have _h538 : Nonempty TopologyByExample.MetricFan := condition269
  propLogic49 _ _ _ fact253 («conditional_rule.product-rigid-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact306 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h541 : Nonempty (ℕ → Bool) := condition197
  have _h542 : Nonempty TopologyByExample.MetricFan := condition269
  propLogic35 _ _ _ fact255 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact307 : TopologicalSpace.SeparableSpace TopologyByExample.MetricFan :=
  propLogic1 _ _ fact276 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.MetricFan)))
theorem fact308 : TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic30 _ _ _ fact218 fact307 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact309 : T1Space TopologyByExample.MetricFan :=
  propLogic2 _ _ fact282 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MetricFan)))
theorem fact310 : TotallyDisconnectedSpace TopologyByExample.MetricFan :=
  propLogic10 _ _ _ fact272 fact309 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.MetricFan)))
theorem fact311 : TotallyDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic30 _ _ _ fact261 fact310 (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact312 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MetricFan :=
  propLogic10 _ _ _ fact276 fact309 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.MetricFan)))
theorem fact313 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic30 _ _ _ fact264 fact312 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact314 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic11 _ _ _ fact302 fact295 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
theorem fact315 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RationalTangentDisc := TopologyByExample.RationalTangentDisc.isCompletelyMetrizableSpace
theorem fact316 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic30 _ _ _ fact53 fact315 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact317 : BaireSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic2 _ _ fact316 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))))
theorem fact318 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.RationalTangentDisc.not_weaklyLocallyCompactSpace
theorem fact319 : ¬(CompactSpace TopologyByExample.RationalTangentDisc) :=
  propLogic4 _ _ fact318 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition320 : Nonempty (ℕ → unitInterval) := by
  have h567 : Nonempty (ℕ → unitInterval) := inferInstance
  exact h567
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition321 : Nonempty TopologyByExample.RationalTangentDisc := by
  have h569 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  exact h569
theorem fact322 : ¬(CompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h568 : Nonempty (ℕ → unitInterval) := condition320
  have _h570 : Nonempty TopologyByExample.RationalTangentDisc := condition321
  propLogic37 _ _ _ fact319 («conditional_rule.product-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact323 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RationalTangentDisc := inferInstance
theorem fact324 : PreconnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact323 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact325 : PreconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic30 _ _ _ fact59 fact324 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact326 : ¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h577 : Nonempty (ℕ → unitInterval) := condition320
  have _h578 : Nonempty TopologyByExample.RationalTangentDisc := condition321
  propLogic49 _ _ _ fact67 («conditional_rule.product-countable-dimensional-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact327 : ¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h581 : Nonempty (ℕ → unitInterval) := condition320
  have _h582 : Nonempty TopologyByExample.RationalTangentDisc := condition321
  propLogic49 _ _ _ fact69 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact328 : ¬(DiscreteTopology ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h585 : Nonempty TopologyByExample.RationalTangentDisc := condition321
  propLogic42 _ _ fact72 («conditional_rule.product-discrete-first-factor» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact329 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RationalTangentDisc := TopologyByExample.RationalTangentDisc.locallyArcConnectedSpace
theorem fact330 : LocallyPathConnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic1 _ _ fact329 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact331 : ¬(DiscreteTopology TopologyByExample.RationalTangentDisc) :=
  propLogic4 _ _ fact318 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact332 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RationalTangentDisc) :=
  propLogic6 _ _ _ fact330 fact331 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact333 : ¬(TopologyByExample.EmbeddableInRealLine ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h594 : Nonempty (ℕ → unitInterval) := condition320
  have _h595 : Nonempty TopologyByExample.RationalTangentDisc := condition321
  propLogic54 _ _ _ fact89 fact332 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact334 : ¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h598 : Nonempty (ℕ → unitInterval) := condition320
  have _h599 : Nonempty TopologyByExample.RationalTangentDisc := condition321
  propLogic49 _ _ _ fact68 («conditional_rule.product-finite-dimensional-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact335 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_fixedPointProperty
theorem fact336 : ¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  propLogic52 _ _ _ fact335 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact337 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  propLogic35 _ _ _ fact76 («conditional_rule.product-has-isolated-point» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact338 : ¬(LocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_locallyCompact
theorem fact339 : ¬(LocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h606 : Nonempty (ℕ → unitInterval) := condition320
  have _h607 : Nonempty TopologyByExample.RationalTangentDisc := condition321
  propLogic52 _ _ _ fact338 («conditional_rule.product-locally-compact-factors» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact340 : LocallyConnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact330 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact341 : LocallyConnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic30 _ _ _ fact82 fact340 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact342 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_nowhereLocallyCompact
theorem fact343 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  propLogic47 _ _ _ fact85 fact342 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact344 : TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic30 _ _ _ fact88 fact323 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact345 : ¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h618 : Nonempty (ℕ → unitInterval) := condition320
  have _h619 : Nonempty TopologyByExample.RationalTangentDisc := condition321
  propLogic49 _ _ _ fact90 («conditional_rule.product-punctiform-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact346 : ¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h622 : Nonempty (ℕ → unitInterval) := condition320
  have _h623 : Nonempty TopologyByExample.RationalTangentDisc := condition321
  propLogic49 _ _ _ fact91 («conditional_rule.product-rigid-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact347 : ¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h626 : Nonempty (ℕ → unitInterval) := condition320
  have _h627 : Nonempty TopologyByExample.RationalTangentDisc := condition321
  propLogic35 _ _ _ fact92 («conditional_rule.product-scattered» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact348 : TopologicalSpace.MetrizableSpace TopologyByExample.RationalTangentDisc :=
  propLogic1 _ _ fact315 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact349 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_countableDenseHomogeneous
theorem fact350 : TopologicalSpace.SeparableSpace TopologyByExample.RationalTangentDisc :=
  propLogic22 _ _ fact349 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.RationalTangentDisc)) (h1 := h1))
theorem fact351 : SecondCountableTopology TopologyByExample.RationalTangentDisc :=
  propLogic24 _ _ _ fact348 fact350 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact352 : SecondCountableTopology ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic30 _ _ _ fact95 fact351 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact353 : TopologicalSpace.SeparableSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic30 _ _ _ fact97 fact350 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact354 : SigmaCompactSpace TopologyByExample.RationalTangentDisc := inferInstance
theorem fact355 : SigmaCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic30 _ _ _ fact84 fact354 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact356 : ¬(Subsingleton ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  propLogic3 _ _ fact328 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))))
theorem fact357 : T2Space TopologyByExample.RationalTangentDisc :=
  propLogic1 _ _ fact348 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact358 : T1Space TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact357 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact359 : T1Space ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic30 _ _ _ fact100 fact358 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact360 : T2Space ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic30 _ _ _ fact83 fact357 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact361 : ¬(TotallyDisconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h652 : Nonempty (ℕ → unitInterval) := condition320
  have _h653 : Nonempty TopologyByExample.RationalTangentDisc := condition321
  propLogic35 _ _ _ fact103 («conditional_rule.product-totally-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact362 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h656 : Nonempty (ℕ → unitInterval) := condition320
  have _h657 : Nonempty TopologyByExample.RationalTangentDisc := condition321
  propLogic35 _ _ _ fact89 («conditional_rule.product-totally-path-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact363 : ¬(TotallySeparatedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h660 : Nonempty (ℕ → unitInterval) := condition320
  have _h661 : Nonempty TopologyByExample.RationalTangentDisc := condition321
  propLogic35 _ _ _ fact105 («conditional_rule.product-totally-separated» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact364 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h664 : Nonempty (ℕ → unitInterval) := condition320
  have _h665 : Nonempty TopologyByExample.RationalTangentDisc := condition321
  propLogic49 _ _ _ fact106 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact365 : ¬(WeaklyLocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h668 : Nonempty (ℕ → unitInterval) := condition320
  have _h669 : Nonempty TopologyByExample.RationalTangentDisc := condition321
  propLogic37 _ _ _ fact318 («conditional_rule.product-weakly-locally-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact366 : ¬(ZeroDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h672 : Nonempty (ℕ → unitInterval) := condition320
  have _h673 : Nonempty TopologyByExample.RationalTangentDisc := condition321
  propLogic35 _ _ _ fact109 («conditional_rule.product-zero-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact367 : TopologyByExample.CountableDimensionalSpace TopologyByExample.RationalTangentDisc := TopologyByExample.PolishSpaces.rationalTangentDisc_countableDimensional
theorem fact368 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_dimAtMostOne
theorem fact369 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_embeddableInRealLine
theorem fact370 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.RationalTangentDisc := TopologyByExample.PolishSpaces.rationalTangentDisc_finiteDimensional
theorem fact371 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_hasCountableDispersionSet
theorem fact372 : ¬(Subsingleton TopologyByExample.RationalTangentDisc) :=
  have _h677 : Nonempty TopologyByExample.RationalTangentDisc := condition321
  propLogic3 _ _ fact335 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact373 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RationalTangentDisc) :=
  propLogic27 _ _ _ _ fact324 fact358 fact372 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact374 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_homogeneous
theorem fact375 : LindelofSpace TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact354 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact376 : ParacompactSpace TopologyByExample.RationalTangentDisc :=
  propLogic1 _ _ fact348 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact377 : NormalSpace TopologyByExample.RationalTangentDisc :=
  propLogic12 _ _ _ fact376 fact357 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact378 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.RationalTangentDisc) :=
  propLogic23 _ _ _ fact324 fact374 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact379 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RationalTangentDisc) :=
  propLogic4 _ _ fact332 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact380 : ¬(TopologyByExample.RigidSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_rigid
theorem fact381 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RationalTangentDisc) :=
  propLogic55 _ _ _ fact329 fact331 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact382 : ¬(TotallyDisconnectedSpace TopologyByExample.RationalTangentDisc) :=
  propLogic3 _ _ fact371 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact383 : ¬(TotallySeparatedSpace TopologyByExample.RationalTangentDisc) :=
  propLogic3 _ _ fact382 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact384 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RationalTangentDisc :=
  propLogic11 _ _ _ fact377 fact370 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact385 : ¬(ZeroDimensionalSpace TopologyByExample.RationalTangentDisc) :=
  propLogic55 _ _ _ fact375 fact368 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact386 : TopologyByExample.RigidSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.rigidSpace
theorem fact387 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RigidRealPower :=
  propLogic2 _ _ fact386 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.RigidRealPower)))
theorem fact388 : ¬(SigmaCompactSpace TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_sigmaCompactSpace
theorem fact389 : ¬(CompactSpace TopologyByExample.RigidRealPower) :=
  propLogic4 _ _ fact388 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact390 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.isCompletelyMetrizableSpace
theorem fact391 : TopologicalSpace.MetrizableSpace TopologyByExample.RigidRealPower :=
  propLogic1 _ _ fact390 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RigidRealPower)))
theorem fact392 : PerfectlyNormalSpace TopologyByExample.RigidRealPower :=
  propLogic1 _ _ fact391 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RigidRealPower)))
theorem fact393 : CompletelyNormalSpace TopologyByExample.RigidRealPower :=
  propLogic2 _ _ fact392 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RigidRealPower)))
theorem fact394 : ContractibleSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.contractibleSpace
theorem fact395 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidRealPower :=
  propLogic1 _ _ fact394 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.RigidRealPower)))
theorem fact396 : PreconnectedSpace TopologyByExample.RigidRealPower :=
  propLogic2 _ _ fact395 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RigidRealPower)))
theorem fact397 : ¬(Countable TopologyByExample.RigidRealPower) :=
  propLogic4 _ _ fact388 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact398 : TopologicalSpace.SeparableSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.separableSpace
theorem fact399 : ∀ S : Set (Set TopologyByExample.RigidRealPower), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic2 _ _ fact398 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.RigidRealPower)))
theorem fact400 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidRealPower) :=
  propLogic56 _ _ _ _ fact398 fact387 fact397 (fun _ _ _ ↦ «conditional_rule.separable-cdh-abelian-implies-countable» (X := (TopologyByExample.RigidRealPower)))
theorem fact401 : SecondCountableTopology TopologyByExample.RigidRealPower :=
  propLogic24 _ _ _ fact391 fact398 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RigidRealPower)))
theorem fact402 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_weaklyInfiniteDimensionalSpace
theorem fact403 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidRealPower) :=
  propLogic57 _ _ _ _ fact401 fact393 fact402 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RigidRealPower)))
theorem fact404 : ParacompactSpace TopologyByExample.RigidRealPower :=
  propLogic1 _ _ fact391 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.RigidRealPower)))
theorem fact405 : T2Space TopologyByExample.RigidRealPower :=
  propLogic1 _ _ fact391 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RigidRealPower)))
theorem fact406 : NormalSpace TopologyByExample.RigidRealPower :=
  propLogic12 _ _ _ fact404 fact405 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.RigidRealPower)))
theorem fact407 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidRealPower) :=
  propLogic0 _ _ _ fact406 fact402 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RigidRealPower)))
theorem fact408 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidRealPower) :=
  propLogic4 _ _ fact407 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.RigidRealPower)))
theorem fact409 : ¬(DiscreteTopology TopologyByExample.RigidRealPower) :=
  propLogic55 _ _ _ fact399 fact397 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.RigidRealPower)) (h1 := h1))
theorem fact410 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_hasCountableDispersionSet
theorem fact411 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidRealPower) :=
  propLogic4 _ _ fact410 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.RigidRealPower)))
theorem fact412 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_fixedPointProperty
theorem fact413 : LindelofSpace TopologyByExample.RigidRealPower :=
  propLogic2 _ _ fact401 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.RigidRealPower)))
theorem fact414 : ¬(LocallyCompactSpace TopologyByExample.RigidRealPower) :=
  propLogic58 _ _ _ _ fact396 fact391 fact388 (fun _ _ _ ↦ «conditional_rule.connected-locally-compact-metrizable-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact415 : LocallyConnectedSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.locallyConnectedSpace
theorem fact416 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_nowhereLocallyCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition417 : Nonempty TopologyByExample.RigidRealPower := by
  have h745 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  exact h745
theorem fact418 : ¬(Subsingleton TopologyByExample.RigidRealPower) :=
  have _h746 : Nonempty TopologyByExample.RigidRealPower := condition417
  propLogic3 _ _ fact412 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.RigidRealPower)))
theorem fact419 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidRealPower) :=
  propLogic23 _ _ _ fact395 fact418 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.RigidRealPower)))
theorem fact420 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidRealPower) :=
  propLogic4 _ _ fact419 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.RigidRealPower)))
theorem fact421 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidRealPower) :=
  propLogic0 _ _ _ fact401 fact388 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact422 : T0Space TopologyByExample.RigidRealPower :=
  propLogic1 _ _ fact386 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (TopologyByExample.RigidRealPower)))
theorem fact423 : ¬(TotallyDisconnectedSpace TopologyByExample.RigidRealPower) :=
  propLogic3 _ _ fact410 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RigidRealPower)))
theorem fact424 : ¬(TotallySeparatedSpace TopologyByExample.RigidRealPower) :=
  propLogic3 _ _ fact423 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RigidRealPower)))
theorem fact425 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RigidRealPower) :=
  propLogic33 _ _ _ fact413 fact388 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact426 : ¬(ZeroDimensionalSpace TopologyByExample.RigidRealPower) :=
  propLogic23 _ _ _ fact422 fact424 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.RigidRealPower)))
theorem fact427 : ¬(CompactSpace (ℕ → ℕ)) :=
  propLogic21 _ _ fact5 («conditional_rule.countable-power-compact» (X := (ℕ)))
theorem fact428 : ¬(CompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic35 _ _ _ fact427 («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact429 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℕ) :=
  propLogic13 _ _ fact6 («conditional_rule.countable-power-completely-metrizable» (X := (ℕ)))
theorem fact430 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CompactCubes := TopologyByExample.CompactCubes.isCompletelyMetrizableSpace
theorem fact431 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) :=
  propLogic59 _ _ _ fact429 fact430 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact432 : TopologicalSpace.SeparableSpace (ℕ → ℕ) :=
  propLogic13 _ _ fact43 («conditional_rule.countable-power-separable» (X := (ℕ)))
theorem fact433 : SecondCountableTopology TopologyByExample.CompactCubes := TopologyByExample.CompactCubes.secondCountableTopology
theorem fact434 : TopologicalSpace.SeparableSpace TopologyByExample.CompactCubes :=
  propLogic1 _ _ fact433 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CompactCubes)))
theorem fact435 : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℕ) :=
  propLogic60 _ _ _ _ fact5 («conditional_rule.countable-power-polish-clauses» (X := (ℕ)))
theorem fact436 : TopologicalSpace.MetrizableSpace TopologyByExample.CompactCubes :=
  propLogic1 _ _ fact430 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.CompactCubes)))
theorem fact437 : RegularSpace TopologyByExample.CompactCubes :=
  propLogic1 _ _ fact436 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CompactCubes)))
theorem fact438 : CompactSpace TopologyByExample.CompactCubes := TopologyByExample.CompactCubes.compactSpace
theorem fact439 : WeaklyLocallyCompactSpace TopologyByExample.CompactCubes :=
  propLogic1 _ _ fact438 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CompactCubes)))
theorem fact440 : LocallyCompactSpace TopologyByExample.CompactCubes :=
  propLogic12 _ _ _ fact437 fact439 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.CompactCubes)))
theorem fact441 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.CompactCubes) := TopologyByExample.PolishSpaces.compactCubes_not_countableDenseHomogeneous
theorem fact442 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic61 _ _ _ _ _ _ _ _ _ _ fact432 fact434 fact435 fact440 fact441 («conditional_rule.sum-nlc-lc-symmetry» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact443 : ZeroDimensionalSpace (ℕ → ℕ) :=
  propLogic13 _ _ fact35 («conditional_rule.countable-power-zero-dimensional» (X := (ℕ)))
theorem fact444 : TopologyByExample.CountableDimensionalSpace (ℕ → ℕ) :=
  propLogic2 _ _ fact443 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (ℕ → ℕ)))
theorem fact445 : TopologyByExample.CountableDimensionalSpace TopologyByExample.CompactCubes := TopologyByExample.CompactCubes.countableDimensionalSpace
theorem fact446 : TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) :=
  propLogic59 _ _ _ fact444 fact445 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact447 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.CompactCubes) := TopologyByExample.PolishSpaces.compactCubes_not_finiteDimensional
theorem fact448 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.CompactCubes) :=
  propLogic4 _ _ fact447 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.CompactCubes)))
theorem fact449 : ¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic37 _ _ _ fact448 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact450 : ¬(DiscreteTopology (ℕ → ℕ)) :=
  propLogic16 _ _ fact8 («conditional_rule.countable-power-discrete» (X := (ℕ)))
theorem fact451 : ¬(DiscreteTopology ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic35 _ _ _ fact450 («conditional_rule.sum-discrete» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact452 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_embeddableInRealLine
theorem fact453 : ¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic37 _ _ _ fact452 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact454 : ¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic37 _ _ _ fact447 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact455 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_hasCountableDispersionSet
theorem fact456 : ¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic37 _ _ _ fact455 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact457 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → ℕ)) :=
  propLogic62 _ _ fact435 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ → ℕ)))
theorem fact458 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_hasIsolatedPoint
theorem fact459 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic47 _ _ _ fact457 fact458 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact460 : ¬(LocallyCompactSpace (ℕ → ℕ)) :=
  propLogic45 _ _ _ fact5 («conditional_rule.countable-power-locally-compact» (X := (ℕ)))
theorem fact461 : ¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic35 _ _ _ fact460 («conditional_rule.sum-locally-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact462 : ¬(LocallyConnectedSpace (ℕ → ℕ)) :=
  propLogic45 _ _ _ fact9 («conditional_rule.countable-power-locally-connected» (X := (ℕ)))
theorem fact463 : ¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic35 _ _ _ fact462 («conditional_rule.sum-locally-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact464 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_punctiformSpace
theorem fact465 : ¬(TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic37 _ _ _ fact464 («conditional_rule.sum-punctiform» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact466 : ¬(TopologyByExample.ScatteredSpace (ℕ → ℕ)) :=
  propLogic16 _ _ fact8 («conditional_rule.countable-power-scattered» (X := (ℕ)))
theorem fact467 : ¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic35 _ _ _ fact466 («conditional_rule.sum-scattered» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact468 : SecondCountableTopology (ℕ → ℕ) :=
  propLogic13 _ _ fact42 («conditional_rule.countable-power-second-countable» (X := (ℕ)))
theorem fact469 : SecondCountableTopology ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) :=
  propLogic59 _ _ _ fact468 fact433 («conditional_rule.sum-second-countable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact470 : TopologicalSpace.SeparableSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) :=
  propLogic59 _ _ _ fact432 fact434 («conditional_rule.sum-separable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact471 : ¬(SigmaCompactSpace (ℕ → ℕ)) :=
  propLogic63 _ _ fact5 («conditional_rule.countable-power-sigma-compact» (X := (ℕ)))
theorem fact472 : ¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic35 _ _ _ fact471 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact473 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CompactCubes) := TopologyByExample.PolishSpaces.compactCubes_not_totallyPathDisconnected
theorem fact474 : ¬(TotallyDisconnectedSpace TopologyByExample.CompactCubes) :=
  propLogic4 _ _ fact473 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.CompactCubes)))
theorem fact475 : ¬(TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic37 _ _ _ fact474 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact476 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic37 _ _ _ fact473 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact477 : ¬(TotallySeparatedSpace TopologyByExample.CompactCubes) :=
  propLogic3 _ _ fact474 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CompactCubes)))
theorem fact478 : ¬(TotallySeparatedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic37 _ _ _ fact477 («conditional_rule.sum-totally-separated» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact479 : TopologicalSpace.MetrizableSpace (ℕ → ℕ) :=
  propLogic13 _ _ fact28 («conditional_rule.countable-power-metrizable» (X := (ℕ)))
theorem fact480 : PerfectlyNormalSpace (ℕ → ℕ) :=
  propLogic1 _ _ fact479 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → ℕ)))
theorem fact481 : CompletelyNormalSpace (ℕ → ℕ) :=
  propLogic2 _ _ fact480 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → ℕ)))
theorem fact482 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℕ) :=
  propLogic51 _ _ _ _ fact468 fact481 fact444 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → ℕ)))
theorem fact483 : PerfectlyNormalSpace TopologyByExample.CompactCubes :=
  propLogic1 _ _ fact436 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CompactCubes)))
theorem fact484 : CompletelyNormalSpace TopologyByExample.CompactCubes :=
  propLogic2 _ _ fact483 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CompactCubes)))
theorem fact485 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.CompactCubes :=
  propLogic51 _ _ _ _ fact433 fact484 fact445 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.CompactCubes)))
theorem fact486 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) :=
  propLogic59 _ _ _ fact482 fact485 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact487 : LindelofSpace TopologyByExample.CompactCubes :=
  propLogic2 _ _ fact433 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.CompactCubes)))
theorem fact488 : ¬(ZeroDimensionalSpace TopologyByExample.CompactCubes) :=
  propLogic55 _ _ _ fact487 fact448 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.CompactCubes)))
theorem fact489 : ¬(ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic37 _ _ _ fact488 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact490 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.isCompletelyMetrizableSpace
theorem fact491 : TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic59 _ _ _ fact490 fact152 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact492 : SecondCountableTopology TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.secondCountableTopology
theorem fact493 : TopologicalSpace.SeparableSpace TopologyByExample.DisjointCubes :=
  propLogic1 _ _ fact492 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.DisjointCubes)))
theorem fact494 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_hasIsolatedPoint
theorem fact495 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DisjointCubes) := TopologyByExample.PolishSpaces.disjointCubes_not_countableDenseHomogeneous
theorem fact496 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) :=
  propLogic64 _ _ _ _ _ _ _ _ _ _ fact493 fact217 fact494 fact151 fact495 («conditional_rule.sum-crowded-discrete-symmetry» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact497 : TopologyByExample.CountableDimensionalSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.countableDimensionalSpace
theorem fact498 : TopologyByExample.CountableDimensionalSpace Bool :=
  propLogic2 _ _ fact209 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (Bool)))
theorem fact499 : TopologyByExample.CountableDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic59 _ _ _ fact497 fact498 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact500 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.DisjointCubes) := TopologyByExample.PolishSpaces.disjointCubes_not_finiteDimensional
theorem fact501 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.DisjointCubes) :=
  propLogic4 _ _ fact500 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.DisjointCubes)))
theorem fact502 : ¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) :=
  propLogic35 _ _ _ fact501 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact503 : ¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) :=
  propLogic35 _ _ _ fact500 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact504 : TopologyByExample.ScatteredSpace Bool :=
  propLogic1 _ _ fact151 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact505 : TopologyByExample.HasIsolatedPoint Bool :=
  propLogic7 _ _ _ fact504 fact185 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (Bool)) (h2 := h2))
theorem fact506 : TopologyByExample.HasIsolatedPoint ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic65 _ _ _ fact505 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact507 : LocallyCompactSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.locallyCompactSpace
theorem fact508 : LocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic59 _ _ _ fact507 fact202 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact509 : LocallyConnectedSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.locallyConnectedSpace
theorem fact510 : LocallyConnectedSpace Bool :=
  propLogic1 _ _ fact151 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (Bool)))
theorem fact511 : LocallyConnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic59 _ _ _ fact509 fact510 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact512 : T2Space TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.t2Space
theorem fact513 : BaireSpace TopologyByExample.DisjointCubes :=
  propLogic2 _ _ fact490 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.DisjointCubes)))
theorem fact514 : LindelofSpace TopologyByExample.DisjointCubes :=
  propLogic2 _ _ fact492 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.DisjointCubes)))
theorem fact515 : WeaklyLocallyCompactSpace TopologyByExample.DisjointCubes :=
  propLogic1 _ _ fact507 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.DisjointCubes)))
theorem fact516 : SigmaCompactSpace TopologyByExample.DisjointCubes :=
  propLogic24 _ _ _ fact514 fact515 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.DisjointCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition517 : Nonempty TopologyByExample.DisjointCubes := by
  have h905 : Nonempty TopologyByExample.DisjointCubes := inferInstance
  exact h905
theorem fact518 : ¬(Subsingleton TopologyByExample.DisjointCubes) :=
  have _h906 : Nonempty TopologyByExample.DisjointCubes := condition517
  propLogic3 _ _ fact494 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.DisjointCubes)))
theorem fact519 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.DisjointCubes) :=
  propLogic66 _ _ _ _ _ fact512 fact513 fact516 fact518 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (TopologyByExample.DisjointCubes)))
theorem fact520 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) :=
  propLogic35 _ _ _ fact519 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact521 : SecondCountableTopology ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic59 _ _ _ fact492 fact210 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact522 : TopologicalSpace.SeparableSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic59 _ _ _ fact493 fact217 («conditional_rule.sum-separable» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact523 : SigmaCompactSpace Bool :=
  propLogic1 _ _ fact174 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Bool)))
theorem fact524 : SigmaCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic59 _ _ _ fact516 fact523 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact525 : TopologicalSpace.MetrizableSpace TopologyByExample.DisjointCubes :=
  propLogic1 _ _ fact490 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.DisjointCubes)))
theorem fact526 : PerfectlyNormalSpace TopologyByExample.DisjointCubes :=
  propLogic1 _ _ fact525 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.DisjointCubes)))
theorem fact527 : CompletelyNormalSpace TopologyByExample.DisjointCubes :=
  propLogic2 _ _ fact526 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.DisjointCubes)))
theorem fact528 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.DisjointCubes :=
  propLogic51 _ _ _ _ fact492 fact527 fact497 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.DisjointCubes)))
theorem fact529 : TopologyByExample.FullyT4Space Bool :=
  propLogic1 _ _ fact151 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (Bool)))
theorem fact530 : NormalSpace Bool :=
  propLogic1 _ _ fact529 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (Bool)))
theorem fact531 : TopologyByExample.DimAtMostOneSpace Bool :=
  propLogic2 _ _ fact209 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (Bool)))
theorem fact532 : TopologyByExample.FiniteDimensionalSpace Bool :=
  propLogic1 _ _ fact531 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Bool)))
theorem fact533 : TopologyByExample.WeaklyInfiniteDimensionalSpace Bool :=
  propLogic11 _ _ _ fact530 fact532 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (Bool)))
theorem fact534 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic59 _ _ _ fact528 fact533 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
end TopologyByExample.Slices.PolishSpaces.Witnesses.Shared00
