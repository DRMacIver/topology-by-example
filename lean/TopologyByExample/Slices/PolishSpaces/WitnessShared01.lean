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
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CombSpace
public import TopologyByExample.Spaces.HilbertCube
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.RationalTangentDisc
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealPower
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidDendrite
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
public import TopologyByExample.Theorems.CombBroomArcs
public import TopologyByExample.Theorems.CompactHausdorffBatch2Harvest
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffProperties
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
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LowerSetTopology
import TopologyByExample.Theorems.Metacompactness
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
public import TopologyByExample.Theorems.PolishSpacesKeller
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PolishSpacesSmallStrata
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
import TopologyByExample.Theorems.SmallClasses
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
theorem fact0 : TopologyByExample.ArcConnectedSpace TopologyByExample.CombSpace := TopologyByExample.CombSpace.arcConnectedSpace
theorem fact1 : CompactSpace TopologyByExample.CombSpace := TopologyByExample.CombSpace.instCompactSpace
theorem fact2 : CountablyCompactSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact1 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CombSpace)))
theorem fact3 : TopologicalSpace.MetrizableSpace TopologyByExample.CombSpace := TopologyByExample.CombSpace.metrizableSpace
theorem fact4 : RegularSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact3 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CombSpace)))
theorem fact5 : BaireSpace TopologyByExample.CombSpace :=
  propLogic13 _ _ _ fact2 fact4 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.CombSpace)))
theorem fact6 : WeaklyLocallyCompactSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact1 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CombSpace)))
theorem fact7 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CombSpace :=
  propLogic13 _ _ _ fact3 fact6 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.CombSpace)))
theorem fact8 : PerfectlyNormalSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact3 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CombSpace)))
theorem fact9 : CompletelyNormalSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact8 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CombSpace)))
theorem fact10 : TopologyByExample.FixedPointProperty TopologyByExample.CombSpace := TopologyByExample.PolishSpaces.combSpace_fixedPointProperty
theorem fact11 : PreconnectedSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact10 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.CombSpace)))
theorem fact12 : ContractibleSpace TopologyByExample.CombSpace := TopologyByExample.PolishSpaces.combSpace_contractible
theorem fact13 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.CombSpace :=
  propLogic2 _ _ fact3 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.CombSpace)))
theorem fact14 : SecondCountableTopology TopologyByExample.CombSpace :=
  propLogic21 _ _ _ fact2 fact13 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.CombSpace)))
theorem fact15 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.CombSpace) := TopologyByExample.PolishSpaces.combSpace_not_homogeneous
theorem fact16 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.CombSpace) :=
  propLogic46 _ _ _ _ _ fact11 fact14 fact5 fact15 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (TopologyByExample.CombSpace)))
theorem fact17 : SigmaCompactSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact1 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CombSpace)))
theorem fact18 : T2Space TopologyByExample.CombSpace :=
  propLogic2 _ _ fact3 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CombSpace)))
theorem fact19 : T1Space TopologyByExample.CombSpace :=
  propLogic0 _ _ fact18 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CombSpace)))
theorem fact20 : TopologyByExample.HasCountableDispersionSet TopologyByExample.CombSpace := TopologyByExample.PolishSpaces.combSpace_hasCountableDispersionSet
theorem fact21 : TopologyByExample.DimAtMostOneSpace TopologyByExample.CombSpace :=
  propLogic47 _ _ _ _ _ fact17 fact4 fact19 fact20 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.CombSpace)))
theorem fact22 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact21 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.CombSpace)))
theorem fact23 : TopologyByExample.CountableDimensionalSpace TopologyByExample.CombSpace :=
  propLogic22 _ _ _ _ fact22 fact14 fact4 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.CombSpace)))
theorem fact24 : ¬(LocallyConnectedSpace TopologyByExample.CombSpace) := TopologyByExample.CombSpace.not_locallyConnectedSpace
theorem fact25 : ¬(DiscreteTopology TopologyByExample.CombSpace) :=
  propLogic6 _ _ fact24 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.CombSpace)))
theorem fact26 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CombSpace) := TopologyByExample.PolishSpaces.combSpace_not_embeddableInRealLine
theorem fact27 : ¬(Subsingleton TopologyByExample.CombSpace) :=
  propLogic5 _ _ fact25 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.CombSpace)))
theorem fact28 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CombSpace) :=
  propLogic27 _ _ _ _ fact11 fact19 fact27 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.CombSpace)))
theorem fact29 : ¬(LocallyPathConnectedSpace TopologyByExample.CombSpace) :=
  propLogic5 _ _ fact24 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CombSpace)))
theorem fact30 : ¬(IndiscreteTopology TopologyByExample.CombSpace) :=
  propLogic6 _ _ fact29 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.CombSpace)))
theorem fact31 : TopologyByExample.KCSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact18 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.CombSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact32 : ¬(∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) := by
  have h48 : (∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) → (PreconnectedSpace TopologyByExample.CombSpace) → (LocallyConnectedSpace TopologyByExample.CombSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.CombSpace
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.CombSpace := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.CombSpace)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.CombSpace)
  have h47 : ¬(∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) := propLogic23 (PreconnectedSpace TopologyByExample.CombSpace) (∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.CombSpace) fact11 fact24 h48
  exact h47
theorem fact33 : LocallyCompactSpace TopologyByExample.CombSpace :=
  propLogic13 _ _ _ fact4 fact6 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.CombSpace)))
theorem fact34 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CombSpace) :=
  propLogic28 _ _ _ _ _ fact18 fact5 fact17 fact12 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (TopologyByExample.CombSpace)))
theorem fact35 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.CombSpace)))
theorem fact36 : ¬(TotallyDisconnectedSpace TopologyByExample.CombSpace) :=
  propLogic29 _ _ _ fact11 fact25 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CombSpace)))
theorem fact37 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.CombSpace) :=
  propLogic30 _ _ _ _ fact1 fact18 fact36 (fun _ _ _ ↦ «conditional_rule.compact-t2-punctiform-implies-totally-disconnected» (X := (TopologyByExample.CombSpace)))
theorem fact38 : ¬(TopologyByExample.RigidSpace TopologyByExample.CombSpace) := TopologyByExample.PolishSpaces.combSpace_not_rigid
theorem fact39 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CombSpace) :=
  propLogic31 _ _ _ fact19 fact36 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.CombSpace)))
theorem fact40 : TopologicalSpace.SeparableSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact14 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CombSpace)))
theorem fact41 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CombSpace) :=
  propLogic32 _ _ _ fact35 fact27 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.CombSpace)))
theorem fact42 : ¬(TotallySeparatedSpace TopologyByExample.CombSpace) :=
  propLogic5 _ _ fact36 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CombSpace)))
theorem fact43 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.CombSpace :=
  propLogic19 _ _ _ _ fact14 fact9 fact23 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.CombSpace)))
theorem fact44 : TopologyByExample.WellFilteredSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact31 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.CombSpace)))
theorem fact45 : ¬(ZeroDimensionalSpace TopologyByExample.CombSpace) :=
  propLogic29 _ _ _ fact11 fact30 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CombSpace)))
theorem fact46 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
theorem fact47 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
theorem fact48 : WeaklyLocallyCompactSpace unitInterval :=
  propLogic2 _ _ fact47 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (unitInterval)))
theorem fact49 : TopologicalSpace.IsCompletelyMetrizableSpace unitInterval :=
  propLogic13 _ _ _ fact46 fact48 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (unitInterval)))
theorem fact50 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → unitInterval) :=
  propLogic1 _ _ fact49 («conditional_rule.countable-power-completely-metrizable» (X := (unitInterval)))
theorem fact51 : BaireSpace (ℕ → unitInterval) :=
  propLogic0 _ _ fact50 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → unitInterval)))
theorem fact52 : TopologyByExample.BihomogeneousSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_bihomogeneous
theorem fact53 : CompactSpace (ℕ → unitInterval) :=
  propLogic1 _ _ fact47 («conditional_rule.countable-power-compact» (X := (unitInterval)))
theorem fact54 : TopologicalSpace.MetrizableSpace (ℕ → unitInterval) :=
  propLogic1 _ _ fact46 («conditional_rule.countable-power-metrizable» (X := (unitInterval)))
theorem fact55 : PerfectlyNormalSpace (ℕ → unitInterval) :=
  propLogic2 _ _ fact54 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → unitInterval)))
theorem fact56 : CompletelyNormalSpace (ℕ → unitInterval) :=
  propLogic0 _ _ fact55 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → unitInterval)))
theorem fact57 : TopologyByExample.FixedPointProperty unitInterval := TopologyByExample.PolishSpaces.unitInterval_fixedPointProperty
theorem fact58 : PreconnectedSpace unitInterval :=
  propLogic0 _ _ fact57 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (unitInterval)))
theorem fact59 : PreconnectedSpace (ℕ → unitInterval) :=
  propLogic1 _ _ fact58 («conditional_rule.countable-power-connected» (X := (unitInterval)))
theorem fact60 : ContractibleSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_contractible
theorem fact61 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_countableDenseHomogeneous
theorem fact62 : TopologyByExample.CWComplexSpace unitInterval := TopologyByExample.CWManifolds.unitInterval_cwComplexSpace
theorem fact63 : TopologicalSpace.SeparableSpace unitInterval :=
  propLogic20 _ _ _ fact62 fact47 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (unitInterval)))
theorem fact64 : SecondCountableTopology unitInterval :=
  propLogic21 _ _ _ fact46 fact63 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (unitInterval)))
theorem fact65 : SecondCountableTopology (ℕ → unitInterval) :=
  propLogic1 _ _ fact64 («conditional_rule.countable-power-second-countable» (X := (unitInterval)))
theorem fact66 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.not_weaklyInfiniteDimensionalSpace_hilbertCube
theorem fact67 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → unitInterval)) :=
  propLogic45 _ _ _ _ fact65 fact56 fact66 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → unitInterval)))
theorem fact68 : RegularSpace unitInterval :=
  propLogic2 _ _ fact46 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (unitInterval)))
theorem fact69 : RegularSpace (ℕ → unitInterval) :=
  propLogic1 _ _ fact68 («conditional_rule.countable-power-regular» (X := (unitInterval)))
theorem fact70 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → unitInterval)) :=
  propLogic43 _ _ _ _ fact65 fact69 fact67 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (ℕ → unitInterval)))
theorem fact71 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → unitInterval)) :=
  propLogic6 _ _ fact70 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → unitInterval)))
theorem fact72 : ¬(TopologyByExample.AbelianHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_abelian
theorem fact73 : ¬(Subsingleton unitInterval) :=
  propLogic5 _ _ fact72 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (unitInterval)))
theorem fact74 : ¬(DiscreteTopology (ℕ → unitInterval)) :=
  propLogic7 _ _ fact73 («conditional_rule.countable-power-discrete» (X := (unitInterval)))
theorem fact75 : ¬(TopologyByExample.EmbeddableInRealLine (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_embeddableInRealLine
theorem fact76 : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_hasCountableDispersionSet
theorem fact77 : TopologyByExample.HomogeneousSpace (ℕ → unitInterval) :=
  propLogic2 _ _ fact52 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ → unitInterval)))
theorem fact78 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → unitInterval)) :=
  propLogic8 _ _ _ fact77 fact74 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → unitInterval)))
theorem fact79 : ¬(∃ o : LinearOrder (ℕ → unitInterval), @OrderTopology (ℕ → unitInterval) _ o.toPreorder) := TopologyByExample.CompactHausdorff.hilbertCube_not_linearlyOrderable
theorem fact80 : WeaklyLocallyCompactSpace (ℕ → unitInterval) :=
  propLogic12 _ _ fact47 («conditional_rule.countable-power-weakly-locally-compact» (X := (unitInterval)))
theorem fact81 : LocallyCompactSpace (ℕ → unitInterval) :=
  propLogic13 _ _ _ fact69 fact80 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (ℕ → unitInterval)))
theorem fact82 : LocallyConnectedSpace unitInterval :=
  propLogic2 _ _ fact62 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (unitInterval)))
theorem fact83 : LocallyConnectedSpace (ℕ → unitInterval) :=
  propLogic48 _ _ _ fact82 fact58 («conditional_rule.countable-power-locally-connected» (X := (unitInterval)))
theorem fact84 : T2Space unitInterval :=
  propLogic2 _ _ fact46 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
theorem fact85 : T2Space (ℕ → unitInterval) :=
  propLogic1 _ _ fact84 («conditional_rule.countable-power-t2» (X := (unitInterval)))
theorem fact86 : SigmaCompactSpace (ℕ → unitInterval) :=
  propLogic12 _ _ fact47 («conditional_rule.countable-power-sigma-compact» (X := (unitInterval)))
theorem fact87 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → unitInterval)) :=
  propLogic28 _ _ _ _ _ fact85 fact51 fact86 fact60 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (ℕ → unitInterval)))
theorem fact88 : TopologyByExample.ArcConnectedSpace unitInterval := TopologyByExample.arcConnectedSpace_unitInterval
theorem fact89 : TopologyByExample.PathPreconnectedSpace unitInterval :=
  propLogic2 _ _ fact88 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (unitInterval)))
theorem fact90 : TopologyByExample.PathPreconnectedSpace (ℕ → unitInterval) :=
  propLogic1 _ _ fact89 («conditional_rule.countable-power-path-connected» (X := (unitInterval)))
theorem fact91 : TopologyByExample.LocallyArcConnectedSpace unitInterval := TopologyByExample.locallyArcConnectedSpace_unitInterval
theorem fact92 : LocallyPathConnectedSpace unitInterval :=
  propLogic2 _ _ fact91 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (unitInterval)))
theorem fact93 : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous
theorem fact94 : ¬(DiscreteTopology unitInterval) :=
  propLogic5 _ _ fact93 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (unitInterval)))
theorem fact95 : ¬(TopologyByExample.TotallyPathDisconnectedSpace unitInterval) :=
  propLogic25 _ _ _ fact92 fact94 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (unitInterval)))
theorem fact96 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic4 _ _ fact95 («conditional_rule.countable-power-totally-path-disconnected» (X := (unitInterval)))
theorem fact97 : ¬(TopologyByExample.PunctiformSpace (ℕ → unitInterval)) :=
  propLogic6 _ _ fact96 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (ℕ → unitInterval)))
theorem fact98 : ¬(TopologyByExample.RigidSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_rigid
theorem fact99 : ¬(TopologyByExample.ScatteredSpace (ℕ → unitInterval)) :=
  propLogic7 _ _ fact73 («conditional_rule.countable-power-scattered» (X := (unitInterval)))
theorem fact100 : TopologicalSpace.SeparableSpace (ℕ → unitInterval) :=
  propLogic1 _ _ fact63 («conditional_rule.countable-power-separable» (X := (unitInterval)))
theorem fact101 : ¬(Subsingleton (ℕ → unitInterval)) :=
  propLogic5 _ _ fact74 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (ℕ → unitInterval)))
theorem fact102 : T1Space unitInterval :=
  propLogic0 _ _ fact84 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (unitInterval)))
theorem fact103 : T1Space (ℕ → unitInterval) :=
  propLogic1 _ _ fact102 («conditional_rule.countable-power-t1» (X := (unitInterval)))
theorem fact104 : ¬(TopologyByExample.PunctiformSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_punctiform
theorem fact105 : ¬(TotallyDisconnectedSpace unitInterval) :=
  propLogic5 _ _ fact104 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (unitInterval)))
theorem fact106 : ¬(TotallyDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic4 _ _ fact105 («conditional_rule.countable-power-totally-disconnected» (X := (unitInterval)))
theorem fact107 : ¬(TotallySeparatedSpace unitInterval) :=
  propLogic5 _ _ fact105 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (unitInterval)))
theorem fact108 : ¬(TotallySeparatedSpace (ℕ → unitInterval)) :=
  propLogic4 _ _ fact107 («conditional_rule.countable-power-totally-separated» (X := (unitInterval)))
theorem fact109 : T0Space unitInterval :=
  propLogic0 _ _ fact102 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (unitInterval)))
theorem fact110 : ¬(ZeroDimensionalSpace unitInterval) :=
  propLogic32 _ _ _ fact109 fact107 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (unitInterval)))
theorem fact111 : ¬(ZeroDimensionalSpace (ℕ → unitInterval)) :=
  propLogic4 _ _ fact110 («conditional_rule.countable-power-zero-dimensional» (X := (unitInterval)))
theorem fact112 : CompactSpace (OnePoint (ℕ)) :=
  propLogic49 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
theorem fact113 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact114 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic2 _ _ fact113 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact115 : T2Space ℕ :=
  propLogic2 _ _ fact114 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact116 : WeaklyLocallyCompactSpace ℕ :=
  propLogic2 _ _ fact113 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
theorem fact117 : T2Space (OnePoint (ℕ)) :=
  propLogic50 _ _ _ fact115 fact116 («conditional_rule.one-point-compactification-t2» (X := (ℕ)))
theorem fact118 : TopologyByExample.HereditarilyParacompactSpace ℕ :=
  propLogic0 _ _ fact114 (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (ℕ)))
theorem fact119 : TopologyByExample.HereditarilyParacompactSpace (OnePoint (ℕ)) :=
  propLogic51 _ _ _ _ fact115 fact116 fact118 («conditional_rule.one-point-compactification-hereditarily-paracompact» (X := (ℕ)))
theorem fact120 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic2 _ _ fact113 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact121 : TopologyByExample.ScatteredSpace (OnePoint (ℕ)) :=
  propLogic52 _ _ fact120 («conditional_rule.one-point-compactification-scattered» (X := (ℕ)))
theorem fact122 : TopologyByExample.EberleinCompactSpace (OnePoint (ℕ)) :=
  propLogic53 _ _ _ _ _ fact112 fact117 fact119 fact121 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-scattered-implies-eberlein-compact» (X := (OnePoint (ℕ))))
theorem fact123 : Countable ℕ :=
  have h198 : Countable ℕ := inferInstance
  let : Countable ℕ := h198
  (by
    let X := ℕ
    let h_countable := h198
    exact (inferInstance))
theorem fact124 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic2 _ _ fact123 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact125 : ∀ S : Set (Set ℕ), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact124 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (ℕ)))
theorem fact126 : ∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic52 _ _ fact125 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (ℕ)))
theorem fact127 : TopologicalSpace.MetrizableSpace (OnePoint (ℕ)) :=
  propLogic20 _ _ _ fact122 fact126 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (OnePoint (ℕ))) (h2 := h2))
theorem fact128 : WeaklyLocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic2 _ _ fact112 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint (ℕ))))
theorem fact129 : TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint (ℕ)) :=
  propLogic13 _ _ _ fact127 fact128 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (OnePoint (ℕ))))
theorem fact130 : Countable (OnePoint (ℕ)) :=
  propLogic52 _ _ fact123 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
theorem fact131 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact132 : TopologyByExample.CountableDimensionalSpace ℕ :=
  propLogic0 _ _ fact131 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ)))
theorem fact133 : TopologyByExample.CountableDimensionalSpace (OnePoint (ℕ)) :=
  propLogic54 _ _ fact132 («conditional_rule.one-point-compactification-countable-dimensional» (X := (ℕ)))
theorem fact134 : TopologyByExample.DimAtMostOneSpace ℕ :=
  propLogic0 _ _ fact131 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ)))
theorem fact135 : TopologyByExample.DimAtMostOneSpace (OnePoint (ℕ)) :=
  propLogic55 _ _ _ _ fact115 fact116 fact134 («conditional_rule.one-point-compactification-dim-at-most-one» (X := (ℕ)))
theorem fact136 : ¬(Finite ℕ) :=
  have h219 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h219
  (by
    let X := ℕ
    let h_infinite := h219
    exact (Infinite.not_finite))
theorem fact137 : ¬(CompactSpace ℕ) :=
  propLogic3 _ _ _ fact113 fact136 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact138 : ¬(DiscreteTopology (OnePoint (ℕ))) :=
  propLogic38 _ _ fact137 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
theorem fact139 : TopologyByExample.FiniteDimensionalSpace ℕ :=
  propLogic2 _ _ fact134 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ)))
theorem fact140 : TopologyByExample.FiniteDimensionalSpace (OnePoint (ℕ)) :=
  propLogic55 _ _ _ _ fact115 fact116 fact139 («conditional_rule.one-point-compactification-finite-dimensional» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact141 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h228 : (((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℕ
      exact («conditional_rule.one-point-compactification-countable-discrete-linearly-orderable» (X := X) : ((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder)))
    have h227 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := propLogic56 (Countable ℕ) (DiscreteTopology ℕ) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) fact123 fact113 h228
    exact h227
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact142 : FirstCountableTopology (OnePoint (ℕ)) := by
  first
  | infer_instance
  |
    have h229 : (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) → (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology (OnePoint (ℕ))) := by
      clear * -
      let X : Type _ := OnePoint (ℕ)
      intro h1 h2
      first
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology (OnePoint (ℕ)))
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology (OnePoint (ℕ)))
    have h226 : FirstCountableTopology (OnePoint (ℕ)) := propLogic57 (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology (OnePoint (ℕ))) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) fact141 fact126 h229
    exact h226
theorem fact143 : TopologyByExample.HasCountableDispersionSet ℕ :=
  propLogic2 _ _ fact123 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (ℕ)))
theorem fact144 : TopologyByExample.HasCountableDispersionSet (OnePoint (ℕ)) :=
  propLogic58 _ _ _ _ _ _ _ _ fact143 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem fact145 : ¬(TopologyByExample.NowhereLocallyCompactSpace (OnePoint (ℕ))) :=
  propLogic59 _ _ _ _ _ _ _ _ («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem fact146 : TopologyByExample.HasIsolatedPoint (OnePoint (ℕ)) :=
  propLogic60 _ _ _ fact121 fact145 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-nowhere-locally-compact» (X := (OnePoint (ℕ))) (h2 := h2))
theorem fact147 : RegularSpace (OnePoint (ℕ)) :=
  propLogic61 _ _ _ _ fact115 fact116 («conditional_rule.one-point-compactification-regular-iff» (X := (ℕ)))
theorem fact148 : LocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic13 _ _ _ fact147 fact128 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (OnePoint (ℕ))))
theorem fact149 : T1Space ℕ :=
  propLogic0 _ _ fact115 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact150 : T1Space (OnePoint (ℕ)) :=
  propLogic52 _ _ fact149 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
theorem fact151 : TotallyDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic39 _ _ _ fact121 fact150 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (ℕ))))
theorem fact152 : ¬(LocallyConnectedSpace (OnePoint (ℕ))) :=
  propLogic62 _ _ _ fact151 fact138 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (OnePoint (ℕ))))
theorem fact153 : NormalSpace (OnePoint (ℕ)) :=
  propLogic61 _ _ _ _ fact115 fact116 («conditional_rule.one-point-compactification-normal» (X := (ℕ)))
theorem fact154 : TopologyByExample.PunctiformSpace (OnePoint (ℕ)) :=
  propLogic0 _ _ fact151 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (OnePoint (ℕ))))
theorem fact155 : ¬(TopologyByExample.RigidSpace (OnePoint (ℕ))) :=
  propLogic63 _ _ _ _ fact121 fact150 fact138 (fun _ _ _ ↦ «conditional_rule.scattered-t1-rigid-implies-discrete» (X := (OnePoint (ℕ))))
theorem fact156 : SecondCountableTopology (OnePoint (ℕ)) :=
  propLogic39 _ _ _ fact130 fact142 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (OnePoint (ℕ))))
theorem fact157 : TopologicalSpace.SeparableSpace (OnePoint (ℕ)) :=
  propLogic52 _ _ fact124 («conditional_rule.one-point-compactification-separable» (X := (ℕ)))
theorem fact158 : SigmaCompactSpace (OnePoint (ℕ)) :=
  propLogic2 _ _ fact112 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (OnePoint (ℕ))))
theorem fact159 : ¬(Subsingleton (OnePoint (ℕ))) :=
  propLogic5 _ _ fact138 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (OnePoint (ℕ))))
theorem fact160 : T0Space ℕ :=
  propLogic2 _ _ fact120 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact161 : T0Space (OnePoint (ℕ)) :=
  propLogic52 _ _ fact160 («conditional_rule.one-point-compactification-t0» (X := (ℕ)))
theorem fact162 : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic39 _ _ _ fact130 fact150 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (OnePoint (ℕ))))
theorem fact163 : SecondCountableTopology ℕ :=
  propLogic21 _ _ _ fact114 fact124 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact164 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h276 : (DiscreteTopology ℕ) → (Countable ℕ) → (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) := by
      clear * -
      let X : Type _ := ℕ
      intro h1 h2
      let : DiscreteTopology ℕ := h1
      let : Countable ℕ := h2
      exact («conditional_rule.discrete-countable-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder)
    have h275 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := propLogic20 (Countable ℕ) (DiscreteTopology ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) fact113 fact123 h276
    exact h275
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact165 : CompletelyNormalSpace ℕ := by
  first
  | infer_instance
  |
    have h277 : (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) → (CompletelyNormalSpace ℕ) := by
      clear * -
      let X : Type _ := ℕ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℕ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℕ)
    have h274 : CompletelyNormalSpace ℕ := propLogic0 (CompletelyNormalSpace ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) fact164 h277
    exact h274
theorem fact166 : TopologyByExample.WeaklyInfiniteDimensionalSpace ℕ :=
  propLogic19 _ _ _ _ fact163 fact165 fact132 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ)))
theorem fact167 : TopologyByExample.WeaklyInfiniteDimensionalSpace (OnePoint (ℕ)) :=
  propLogic64 _ _ _ _ fact115 fact116 fact166 («conditional_rule.one-point-compactification-weakly-infinite-dimensional» (X := (ℕ)))
theorem fact168 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RationalTangentDisc := TopologyByExample.RationalTangentDisc.isCompletelyMetrizableSpace
theorem fact169 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic33 _ _ _ fact50 fact168 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact170 : BaireSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic0 _ _ fact169 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))))
theorem fact171 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.RationalTangentDisc.not_weaklyLocallyCompactSpace
theorem fact172 : ¬(CompactSpace TopologyByExample.RationalTangentDisc) :=
  propLogic6 _ _ fact171 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact173 : ¬(CompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h287 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h288 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic65 _ _ _ fact172 («conditional_rule.product-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact174 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RationalTangentDisc := inferInstance
theorem fact175 : PreconnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact174 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact176 : PreconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic33 _ _ _ fact59 fact175 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact177 : ¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h295 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h296 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic66 _ _ _ fact67 («conditional_rule.product-countable-dimensional-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact178 : ¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h299 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h300 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic66 _ _ _ fact71 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact179 : ¬(DiscreteTopology ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h303 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic67 _ _ fact74 («conditional_rule.product-discrete-first-factor» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact180 : ¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h306 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h307 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic66 _ _ _ fact70 («conditional_rule.product-finite-dimensional-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact181 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_fixedPointProperty
theorem fact182 : ¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  propLogic68 _ _ _ fact181 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact183 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  propLogic69 _ _ _ fact78 («conditional_rule.product-has-isolated-point» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact184 : ¬(LocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_locallyCompact
theorem fact185 : ¬(LocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h314 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h315 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic68 _ _ _ fact184 («conditional_rule.product-locally-compact-factors» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact186 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RationalTangentDisc := TopologyByExample.RationalTangentDisc.locallyArcConnectedSpace
theorem fact187 : LocallyPathConnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact186 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact188 : LocallyConnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact187 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact189 : LocallyConnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic33 _ _ _ fact83 fact188 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact190 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_nowhereLocallyCompact
theorem fact191 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  propLogic70 _ _ _ fact87 fact190 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact192 : TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic33 _ _ _ fact90 fact174 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact193 : ¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h328 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h329 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic66 _ _ _ fact97 («conditional_rule.product-punctiform-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact194 : ¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h332 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h333 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic66 _ _ _ fact98 («conditional_rule.product-rigid-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact195 : ¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h336 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h337 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic69 _ _ _ fact99 («conditional_rule.product-scattered» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact196 : TopologicalSpace.MetrizableSpace TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact168 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact197 : SigmaCompactSpace TopologyByExample.RationalTangentDisc := inferInstance
theorem fact198 : LindelofSpace TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact197 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact199 : TopologicalSpace.SeparableSpace TopologyByExample.RationalTangentDisc :=
  propLogic20 _ _ _ fact196 fact198 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact200 : SecondCountableTopology TopologyByExample.RationalTangentDisc :=
  propLogic21 _ _ _ fact196 fact199 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact201 : SecondCountableTopology ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic33 _ _ _ fact65 fact200 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact202 : TopologicalSpace.SeparableSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic33 _ _ _ fact100 fact199 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact203 : SigmaCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic33 _ _ _ fact86 fact197 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact204 : ¬(Subsingleton ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  propLogic5 _ _ fact179 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))))
theorem fact205 : T2Space TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact196 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact206 : T1Space TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact205 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact207 : T1Space ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic33 _ _ _ fact103 fact206 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact208 : T2Space ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic33 _ _ _ fact85 fact205 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact209 : ¬(TotallyDisconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h364 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h365 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic69 _ _ _ fact106 («conditional_rule.product-totally-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact210 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h368 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h369 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic69 _ _ _ fact96 («conditional_rule.product-totally-path-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact211 : ¬(TotallySeparatedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h372 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h373 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic69 _ _ _ fact108 («conditional_rule.product-totally-separated» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact212 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h376 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h377 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic66 _ _ _ fact66 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact213 : ¬(ZeroDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h380 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h381 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic69 _ _ _ fact111 («conditional_rule.product-zero-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact214 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact215 : ¬(CompactSpace (ℕ → ℝ)) :=
  propLogic71 _ _ fact214 («conditional_rule.countable-power-compact» (X := (ℝ)))
theorem fact216 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → ℝ)) := TopologyByExample.HomeoGroups.realPower_not_compactOpenHomeoGroup
theorem fact217 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact218 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℝ) :=
  propLogic52 _ _ fact217 («conditional_rule.countable-power-completely-metrizable» (X := (ℝ)))
theorem fact219 : TopologicalSpace.MetrizableSpace ℝ :=
  propLogic2 _ _ fact217 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (ℝ)))
theorem fact220 : TopologicalSpace.MetrizableSpace (ℕ → ℝ) :=
  propLogic52 _ _ fact219 («conditional_rule.countable-power-metrizable» (X := (ℝ)))
theorem fact221 : PerfectlyNormalSpace (ℕ → ℝ) :=
  propLogic2 _ _ fact220 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → ℝ)))
theorem fact222 : CompletelyNormalSpace (ℕ → ℝ) :=
  propLogic0 _ _ fact221 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → ℝ)))
theorem fact223 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℝ) := TopologyByExample.PolishSpaces.realPower_countableDenseHomogeneous
theorem fact224 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact225 : SigmaCompactSpace ℝ :=
  propLogic0 _ _ fact224 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact226 : LindelofSpace ℝ :=
  propLogic0 _ _ fact225 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (ℝ)))
theorem fact227 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic20 _ _ _ fact219 fact226 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (ℝ)))
theorem fact228 : SecondCountableTopology ℝ :=
  propLogic21 _ _ _ fact219 fact227 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (ℝ)))
theorem fact229 : SecondCountableTopology (ℕ → ℝ) :=
  propLogic52 _ _ fact228 («conditional_rule.countable-power-second-countable» (X := (ℝ)))
theorem fact230 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℝ)) := TopologyByExample.PolishSpaces.not_weaklyInfiniteDimensionalSpace_realPower
theorem fact231 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → ℝ)) :=
  propLogic45 _ _ _ _ fact229 fact222 fact230 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → ℝ)))
theorem fact232 : TopologyByExample.RealcompactSpace ℝ := inferInstance
theorem fact233 : CompletelyRegularSpace ℝ :=
  propLogic0 _ _ fact232 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (ℝ)))
theorem fact234 : RegularSpace ℝ :=
  propLogic2 _ _ fact233 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℝ)))
theorem fact235 : RegularSpace (ℕ → ℝ) :=
  propLogic52 _ _ fact234 («conditional_rule.countable-power-regular» (X := (ℝ)))
theorem fact236 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → ℝ)) :=
  propLogic43 _ _ _ _ fact229 fact235 fact231 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (ℕ → ℝ)))
theorem fact237 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → ℝ)) :=
  propLogic6 _ _ fact236 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → ℝ)))
theorem fact238 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
theorem fact239 : ¬(Subsingleton ℝ) :=
  have _h419 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic5 _ _ fact238 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact240 : ¬(DiscreteTopology (ℕ → ℝ)) :=
  propLogic7 _ _ fact239 («conditional_rule.countable-power-discrete» (X := (ℝ)))
theorem fact241 : ¬(TopologyByExample.EmbeddableInRealLine (ℕ → ℝ)) := TopologyByExample.PolishSpaces.realPower_not_embeddableInRealLine
theorem fact242 : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → ℝ)) := TopologyByExample.PolishSpaces.realPower_not_hasCountableDispersionSet
theorem fact243 : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℝ) := TopologyByExample.PolishSpaces.realPower_nowhereLocallyCompact
theorem fact244 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → ℝ)) :=
  propLogic72 _ _ fact243 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ → ℝ)))
theorem fact245 : ¬(WeaklyLocallyCompactSpace (ℕ → ℝ)) :=
  propLogic73 _ _ fact214 («conditional_rule.countable-power-weakly-locally-compact» (X := (ℝ)))
theorem fact246 : ¬(LocallyCompactSpace (ℕ → ℝ)) :=
  propLogic6 _ _ fact245 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℕ → ℝ)))
theorem fact247 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact248 : LocallyConnectedSpace ℝ :=
  propLogic0 _ _ fact247 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact249 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact250 : PreconnectedSpace ℝ :=
  propLogic0 _ _ fact249 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact251 : LocallyConnectedSpace (ℕ → ℝ) :=
  propLogic74 _ _ _ fact248 fact250 («conditional_rule.countable-power-locally-connected» (X := (ℝ)))
theorem fact252 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ) :=
  propLogic32 _ _ _ fact249 fact239 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (ℝ)))
theorem fact253 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → ℝ)) :=
  propLogic71 _ _ fact252 («conditional_rule.countable-power-totally-path-disconnected» (X := (ℝ)))
theorem fact254 : ¬(TopologyByExample.PunctiformSpace (ℕ → ℝ)) :=
  propLogic6 _ _ fact253 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (ℕ → ℝ)))
theorem fact255 : ¬(TopologyByExample.RigidSpace (ℕ → ℝ)) :=
  propLogic5 _ _ fact216 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (ℕ → ℝ)))
theorem fact256 : ¬(TopologyByExample.ScatteredSpace (ℕ → ℝ)) :=
  propLogic7 _ _ fact239 («conditional_rule.countable-power-scattered» (X := (ℝ)))
theorem fact257 : TopologicalSpace.SeparableSpace (ℕ → ℝ) :=
  propLogic52 _ _ fact227 («conditional_rule.countable-power-separable» (X := (ℝ)))
theorem fact258 : ¬(SigmaCompactSpace (ℕ → ℝ)) :=
  propLogic73 _ _ fact214 («conditional_rule.countable-power-sigma-compact» (X := (ℝ)))
theorem fact259 : ¬(TopologyByExample.PunctiformSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_punctiform
theorem fact260 : ¬(TotallyDisconnectedSpace ℝ) :=
  propLogic5 _ _ fact259 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℝ)))
theorem fact261 : ¬(TotallyDisconnectedSpace (ℕ → ℝ)) :=
  propLogic71 _ _ fact260 («conditional_rule.countable-power-totally-disconnected» (X := (ℝ)))
theorem fact262 : ¬(TotallySeparatedSpace ℝ) :=
  propLogic5 _ _ fact260 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℝ)))
theorem fact263 : ¬(TotallySeparatedSpace (ℕ → ℝ)) :=
  propLogic71 _ _ fact262 («conditional_rule.countable-power-totally-separated» (X := (ℝ)))
theorem fact264 : ¬(IndiscreteTopology ℝ) :=
  propLogic5 _ _ fact214 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact265 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic29 _ _ _ fact250 fact264 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact266 : ¬(ZeroDimensionalSpace (ℕ → ℝ)) :=
  propLogic71 _ _ fact265 («conditional_rule.countable-power-zero-dimensional» (X := (ℝ)))
theorem fact267 : CompactSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.compactSpace
theorem fact268 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.isCompletelyMetrizableSpace
theorem fact269 : TopologicalSpace.MetrizableSpace TopologyByExample.RigidDendrite :=
  propLogic2 _ _ fact268 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RigidDendrite)))
theorem fact270 : PerfectlyNormalSpace TopologyByExample.RigidDendrite :=
  propLogic2 _ _ fact269 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RigidDendrite)))
theorem fact271 : CompletelyNormalSpace TopologyByExample.RigidDendrite :=
  propLogic0 _ _ fact270 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RigidDendrite)))
theorem fact272 : TopologyByExample.FixedPointProperty TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.fixedPointProperty
theorem fact273 : PreconnectedSpace TopologyByExample.RigidDendrite :=
  propLogic0 _ _ fact272 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.RigidDendrite)))
theorem fact274 : T2Space TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.t2Space
theorem fact275 : SecondCountableTopology TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.secondCountableTopology
theorem fact276 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite) := TopologyByExample.RigidDendrite.not_embeddableInRealLine
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact277 : ¬(∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) := by
  have h472 : (SecondCountableTopology TopologyByExample.RigidDendrite) → (∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidDendrite
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.RigidDendrite := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite)
  have h471 : ¬(∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite) (∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) (SecondCountableTopology TopologyByExample.RigidDendrite) fact275 fact276 h472
  exact h471
theorem fact278 : ¬(Countable TopologyByExample.RigidDendrite) :=
  propLogic27 _ _ _ _ fact267 fact274 fact277 (fun _ _ _ ↦ «conditional_rule.mazurkiewicz-sierpinski-countable-compact-t2-linearly-orderable» (X := (TopologyByExample.RigidDendrite)))
theorem fact279 : TopologicalSpace.SeparableSpace TopologyByExample.RigidDendrite :=
  propLogic2 _ _ fact275 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.RigidDendrite)))
theorem fact280 : T1Space TopologyByExample.RigidDendrite :=
  propLogic0 _ _ fact274 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RigidDendrite)))
theorem fact281 : TopologyByExample.RigidSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.rigidSpace
theorem fact282 : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidDendrite :=
  propLogic0 _ _ fact281 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (TopologyByExample.RigidDendrite)))
theorem fact283 : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RigidDendrite :=
  propLogic2 _ _ fact282 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.RigidDendrite)))
theorem fact284 : ¬(ZeroDimensionalSpace TopologyByExample.RigidDendrite) :=
  propLogic75 _ _ _ _ fact275 fact280 fact276 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.RigidDendrite)))
theorem fact285 : ¬(DiscreteTopology TopologyByExample.RigidDendrite) :=
  propLogic6 _ _ fact284 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.RigidDendrite)))
theorem fact286 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic76 _ _ _ _ _ fact279 fact280 fact283 fact285 (fun _ _ _ _ ↦ «conditional_rule.separable-t1-cdh-torsion-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
theorem fact287 : SigmaCompactSpace TopologyByExample.RigidDendrite :=
  propLogic2 _ _ fact267 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RigidDendrite)))
theorem fact288 : RegularSpace TopologyByExample.RigidDendrite :=
  propLogic2 _ _ fact269 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RigidDendrite)))
theorem fact289 : TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.hasCountableDispersionSet
theorem fact290 : TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidDendrite :=
  propLogic47 _ _ _ _ _ fact287 fact288 fact280 fact289 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.RigidDendrite)))
theorem fact291 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidDendrite :=
  propLogic2 _ _ fact290 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.RigidDendrite)))
theorem fact292 : TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidDendrite :=
  propLogic22 _ _ _ _ fact291 fact275 fact288 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.RigidDendrite)))
theorem fact293 : WeaklyLocallyCompactSpace TopologyByExample.RigidDendrite :=
  propLogic2 _ _ fact267 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RigidDendrite)))
theorem fact294 : LocallyCompactSpace TopologyByExample.RigidDendrite :=
  propLogic13 _ _ _ fact288 fact293 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.RigidDendrite)))
theorem fact295 : LocallyConnectedSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.locallyConnectedSpace
theorem fact296 : LocallyPathConnectedSpace TopologyByExample.RigidDendrite :=
  propLogic39 _ _ _ fact268 fact295 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.RigidDendrite)))
theorem fact297 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidDendrite) :=
  propLogic77 _ _ _ _ _ fact287 fact288 fact280 fact284 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-punctiform-implies-zero-dimensional» (X := (TopologyByExample.RigidDendrite)))
theorem fact298 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidDendrite) :=
  propLogic8 _ _ _ fact275 fact278 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.RigidDendrite)))
theorem fact299 : ¬(TotallyDisconnectedSpace TopologyByExample.RigidDendrite) :=
  propLogic78 _ _ _ _ fact274 fact293 fact284 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.RigidDendrite)))
theorem fact300 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidDendrite) :=
  propLogic25 _ _ _ fact296 fact285 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
theorem fact301 : ¬(TotallySeparatedSpace TopologyByExample.RigidDendrite) :=
  propLogic5 _ _ fact299 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RigidDendrite)))
theorem fact302 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidDendrite :=
  propLogic19 _ _ _ _ fact275 fact271 fact292 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RigidDendrite)))
theorem fact303 : ¬(CompactSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic65 _ _ _ fact137 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact304 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact305 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic0 _ _ fact304 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem fact306 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic1 _ _ fact305 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
theorem fact307 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogic0 _ _ fact113 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
theorem fact308 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic79 _ _ _ fact306 fact307 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact309 : ¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  have _h528 : Nonempty (ℕ → Bool) := inferInstance
  have h530 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h530
  have _h529 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h530
    exact (inferInstance))
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact310 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  have _h534 : Nonempty (ℕ → Bool) := inferInstance
  have h536 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h536
  have _h535 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h536
    exact (inferInstance))
  propLogic80 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact311 : ¬(ContractibleSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic6 _ _ fact310 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → Bool) ⊕ (ℕ))))
theorem fact312 : Finite Bool :=
  have h544 : Finite Bool := inferInstance
  let : Finite Bool := h544
  (by
    let X := Bool
    let h_finite := h544
    exact (inferInstance))
theorem fact313 : CompactSpace Bool :=
  propLogic0 _ _ fact312 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact314 : CompactSpace (ℕ → Bool) :=
  propLogic1 _ _ fact313 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact315 : ZeroDimensionalSpace Bool :=
  propLogic2 _ _ fact304 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact316 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic1 _ _ fact315 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact317 : SecondCountableTopology Bool :=
  propLogic2 _ _ fact312 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Bool)))
theorem fact318 : SecondCountableTopology (ℕ → Bool) :=
  propLogic1 _ _ fact317 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact319 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic2 _ _ fact304 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact320 : T2Space Bool :=
  propLogic2 _ _ fact319 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact321 : T1Space Bool :=
  propLogic0 _ _ fact320 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact322 : T1Space (ℕ → Bool) :=
  propLogic1 _ _ fact321 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact323 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact324 : TopologyByExample.BihomogeneousSpace Bool :=
  propLogic2 _ _ fact323 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Bool)))
theorem fact325 : TopologyByExample.HomogeneousSpace Bool :=
  propLogic2 _ _ fact324 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Bool)))
theorem fact326 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic2 _ _ fact325 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
theorem fact327 : ¬(Subsingleton Bool) :=
  have h572 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h572
  (by
    let X := Bool
    let h_nontrivial := h572
    exact (not_subsingleton X))
theorem fact328 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic7 _ _ fact327 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact329 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic8 _ _ _ fact326 fact328 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
theorem fact330 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) :=
  have _h575 : Nonempty (ℕ → Bool) := inferInstance
  propLogic9 _ _ _ _ _ _ fact314 fact316 fact318 fact322 fact329 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (ℕ → Bool)) (h5 := h5))
theorem fact331 : TopologyByExample.CountableDenseHomogeneousSpace ℕ :=
  propLogic0 _ _ fact113 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (ℕ)))
theorem fact332 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic33 _ _ _ fact330 fact331 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact333 : ¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic69 _ _ _ fact328 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact334 : ¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic5 _ _ fact309 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → Bool) ⊕ (ℕ))))
theorem fact335 : TopologyByExample.AdmitsTopologicalGroupStructure ℕ := TopologyByExample.PolishSpaces.nat_admitsTopologicalGroupStructure
theorem fact336 : TopologyByExample.HasIsolatedPoint ℕ :=
  propLogic81 _ _ _ fact120 fact335 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (ℕ)) (h2 := h2))
theorem fact337 : TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic82 _ _ _ fact336 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact338 : RegularSpace Bool :=
  propLogic2 _ _ fact319 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Bool)))
theorem fact339 : RegularSpace (ℕ → Bool) :=
  propLogic1 _ _ fact338 («conditional_rule.countable-power-regular» (X := (Bool)))
theorem fact340 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic12 _ _ fact313 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
theorem fact341 : LocallyCompactSpace (ℕ → Bool) :=
  propLogic13 _ _ _ fact339 fact340 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (ℕ → Bool)))
theorem fact342 : LocallyConnectedSpace ℕ :=
  propLogic2 _ _ fact113 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact343 : LocallyCompactSpace ℕ :=
  propLogic57 _ _ _ fact342 fact131 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (ℕ)))
theorem fact344 : LocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic79 _ _ _ fact341 fact343 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact345 : ¬(PreconnectedSpace Bool) :=
  propLogic3 _ _ _ fact304 fact327 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact346 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic14 _ _ _ fact345 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
theorem fact347 : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic69 _ _ _ fact346 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact348 : T2Space (ℕ → Bool) :=
  propLogic1 _ _ fact320 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact349 : BaireSpace (ℕ → Bool) :=
  propLogic0 _ _ fact306 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → Bool)))
theorem fact350 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic12 _ _ fact313 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
theorem fact351 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
theorem fact352 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → Bool)) :=
  propLogic15 _ _ _ _ _ fact348 fact349 fact350 fact351 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-groupable» (X := (ℕ → Bool)))
theorem fact353 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic69 _ _ _ fact352 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact354 : SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic79 _ _ _ fact318 fact163 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact355 : TopologicalSpace.SeparableSpace Bool :=
  propLogic2 _ _ fact317 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact356 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic1 _ _ fact355 («conditional_rule.countable-power-separable» (X := (Bool)))
theorem fact357 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic79 _ _ _ fact356 fact124 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact358 : SigmaCompactSpace ℕ :=
  propLogic2 _ _ fact123 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ)))
theorem fact359 : SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic79 _ _ _ fact350 fact358 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact360 : T1Space ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic79 _ _ _ fact322 fact149 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact361 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact362 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic0 _ _ fact304 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact363 : TotallyDisconnectedSpace Bool :=
  propLogic16 _ _ _ _ fact313 fact361 fact362 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact364 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic1 _ _ fact363 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
theorem fact365 : ZeroDimensionalSpace ℕ :=
  propLogic2 _ _ fact113 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact366 : TotallySeparatedSpace ℕ :=
  propLogic57 _ _ _ fact365 fact160 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem fact367 : TotallyDisconnectedSpace ℕ :=
  propLogic0 _ _ fact366 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem fact368 : TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic79 _ _ _ fact364 fact367 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact369 : ¬(CompactSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic83 _ _ _ fact137 («conditional_rule.sum-compact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact370 : TopologicalSpace.IsCompletelyMetrizableSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic84 _ _ _ fact129 fact307 («conditional_rule.sum-completely-metrizable» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact371 : TopologyByExample.CountableDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic84 _ _ _ fact133 fact132 («conditional_rule.sum-countable-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact372 : TopologyByExample.DimAtMostOneSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic84 _ _ _ fact135 fact134 («conditional_rule.sum-dim-at-most-one» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact373 : ¬(DiscreteTopology ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic85 _ _ _ fact138 («conditional_rule.sum-discrete» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact374 : TopologyByExample.FiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic84 _ _ _ fact140 fact139 («conditional_rule.sum-finite-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact375 : TopologyByExample.HasCountableDispersionSet ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic84 _ _ _ fact144 fact143 («conditional_rule.sum-has-countable-dispersion-set» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact376 : TopologyByExample.HasIsolatedPoint ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic86 _ _ _ fact336 («conditional_rule.sum-has-isolated-point-clauses» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact377 : LocallyCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic84 _ _ _ fact148 fact343 («conditional_rule.sum-locally-compact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact378 : ¬(LocallyConnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic85 _ _ _ fact152 («conditional_rule.sum-locally-connected» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact379 : ¬(TopologyByExample.NowhereLocallyCompactSpace ℕ) :=
  propLogic34 _ _ fact336 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ)))
theorem fact380 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic83 _ _ _ fact379 («conditional_rule.sum-nowhere-locally-compact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact381 : TopologyByExample.PunctiformSpace ℕ :=
  propLogic0 _ _ fact367 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℕ)))
theorem fact382 : TopologyByExample.PunctiformSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic84 _ _ _ fact154 fact381 («conditional_rule.sum-punctiform» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact383 : TopologyByExample.ScatteredSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic84 _ _ _ fact121 fact120 («conditional_rule.sum-scattered» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact384 : SecondCountableTopology ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic84 _ _ _ fact156 fact163 («conditional_rule.sum-second-countable» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact385 : TopologicalSpace.SeparableSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic84 _ _ _ fact157 fact124 («conditional_rule.sum-separable» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact386 : SigmaCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic84 _ _ _ fact158 fact358 («conditional_rule.sum-sigma-compact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact387 : TotallyDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic84 _ _ _ fact151 fact367 («conditional_rule.sum-totally-disconnected» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact388 : TopologyByExample.TotallyPathDisconnectedSpace ℕ :=
  propLogic39 _ _ _ fact123 fact149 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (ℕ)))
theorem fact389 : TopologyByExample.TotallyPathDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic84 _ _ _ fact162 fact388 («conditional_rule.sum-totally-path-disconnected» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact390 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic84 _ _ _ fact167 fact166 («conditional_rule.sum-weakly-infinite-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact391 : CountablyCompactSpace unitInterval :=
  propLogic2 _ _ fact47 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (unitInterval)))
theorem fact392 : BaireSpace unitInterval :=
  propLogic13 _ _ _ fact391 fact68 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (unitInterval)))
theorem fact393 : ∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder := TopologyByExample.CompactHausdorff.unitInterval_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact394 : CompletelyNormalSpace unitInterval := by
  first
  | infer_instance
  |
    have h695 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (CompletelyNormalSpace unitInterval) := by
      clear * -
      let X : Type _ := unitInterval
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace unitInterval)
    have h694 : CompletelyNormalSpace unitInterval := propLogic0 (CompletelyNormalSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) fact393 h695
    exact h694
theorem fact395 : ContractibleSpace unitInterval := TopologyByExample.PolishSpaces.unitInterval_contractible
theorem fact396 : TopologyByExample.EmbeddableInRealLine unitInterval := TopologyByExample.PolishSpaces.unitInterval_embeddableInRealLine
theorem fact397 : TopologyByExample.CountableDimensionalSpace unitInterval :=
  propLogic0 _ _ fact396 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (unitInterval)))
theorem fact398 : TopologyByExample.DimAtMostOneSpace unitInterval := TopologyByExample.PolishSpaces.unitInterval_dimAtMostOne
theorem fact399 : TopologyByExample.FiniteDimensionalSpace unitInterval :=
  propLogic2 _ _ fact398 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (unitInterval)))
theorem fact400 : TopologyByExample.HasCountableDispersionSet unitInterval :=
  propLogic2 _ _ fact396 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (unitInterval)))
theorem fact401 : ¬(TopologyByExample.HasIsolatedPoint unitInterval) :=
  propLogic27 _ _ _ _ fact58 fact102 fact73 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (unitInterval)))
theorem fact402 : LocallyCompactSpace unitInterval :=
  propLogic20 _ _ _ fact62 fact47 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (unitInterval)))
theorem fact403 : SigmaCompactSpace unitInterval :=
  propLogic2 _ _ fact47 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (unitInterval)))
theorem fact404 : ¬(TopologyByExample.NowhereLocallyCompactSpace unitInterval) :=
  propLogic28 _ _ _ _ _ fact84 fact392 fact403 fact395 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (unitInterval)))
theorem fact405 : ¬(TopologyByExample.RigidSpace unitInterval) :=
  propLogic5 _ _ fact72 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (unitInterval)))
theorem fact406 : ¬(TopologyByExample.ScatteredSpace unitInterval) :=
  propLogic24 _ _ _ fact91 fact94 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (unitInterval)))
theorem fact407 : TopologyByExample.WeaklyInfiniteDimensionalSpace unitInterval :=
  propLogic19 _ _ _ _ fact64 fact394 fact397 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (unitInterval)))
end TopologyByExample.Slices.PolishSpaces.Witnesses.Shared01
