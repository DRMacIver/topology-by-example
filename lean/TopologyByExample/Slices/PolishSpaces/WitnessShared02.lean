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
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CombSpace
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.DisjointCubes
public import TopologyByExample.Spaces.HilbertCube
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.RSWPol
public import TopologyByExample.Spaces.RationalTangentDisc
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealPower
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.UnitInterval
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
public import TopologyByExample.Theorems.CombBroomArcs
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
import TopologyByExample.Theorems.FullNormality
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
public import TopologyByExample.Theorems.TangentDiscArcs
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
theorem fact0 : TopologyByExample.ArcConnectedSpace TopologyByExample.CombSpace := TopologyByExample.CombSpace.arcConnectedSpace
theorem fact1 : CompactSpace TopologyByExample.CombSpace := TopologyByExample.CombSpace.instCompactSpace
theorem fact2 : CountablyCompactSpace TopologyByExample.CombSpace :=
  propLogic4 _ _ fact1 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CombSpace)))
theorem fact3 : TopologicalSpace.MetrizableSpace TopologyByExample.CombSpace := TopologyByExample.CombSpace.metrizableSpace
theorem fact4 : RegularSpace TopologyByExample.CombSpace :=
  propLogic4 _ _ fact3 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CombSpace)))
theorem fact5 : BaireSpace TopologyByExample.CombSpace :=
  propLogic9 _ _ _ fact2 fact4 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.CombSpace)))
theorem fact6 : WeaklyLocallyCompactSpace TopologyByExample.CombSpace :=
  propLogic4 _ _ fact1 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CombSpace)))
theorem fact7 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CombSpace :=
  propLogic9 _ _ _ fact3 fact6 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.CombSpace)))
theorem fact8 : PerfectlyNormalSpace TopologyByExample.CombSpace :=
  propLogic4 _ _ fact3 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CombSpace)))
theorem fact9 : CompletelyNormalSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact8 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CombSpace)))
theorem fact10 : TopologyByExample.FixedPointProperty TopologyByExample.CombSpace := TopologyByExample.PolishSpaces.combSpace_fixedPointProperty
theorem fact11 : PreconnectedSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact10 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.CombSpace)))
theorem fact12 : ContractibleSpace TopologyByExample.CombSpace := TopologyByExample.PolishSpaces.combSpace_contractible
theorem fact13 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.CombSpace :=
  propLogic4 _ _ fact3 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.CombSpace)))
theorem fact14 : SecondCountableTopology TopologyByExample.CombSpace :=
  propLogic28 _ _ _ fact2 fact13 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.CombSpace)))
theorem fact15 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.CombSpace) := TopologyByExample.PolishSpaces.combSpace_not_homogeneous
theorem fact16 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.CombSpace) :=
  propLogic72 _ _ _ fact11 fact15 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.CombSpace)))
theorem fact17 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.CombSpace) :=
  propLogic90 _ _ _ fact14 fact16 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (TopologyByExample.CombSpace)))
theorem fact18 : SigmaCompactSpace TopologyByExample.CombSpace :=
  propLogic4 _ _ fact1 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CombSpace)))
theorem fact19 : T2Space TopologyByExample.CombSpace :=
  propLogic4 _ _ fact3 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CombSpace)))
theorem fact20 : T1Space TopologyByExample.CombSpace :=
  propLogic2 _ _ fact19 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CombSpace)))
theorem fact21 : TopologyByExample.HasCountableDispersionSet TopologyByExample.CombSpace := TopologyByExample.PolishSpaces.combSpace_hasCountableDispersionSet
theorem fact22 : TopologyByExample.DimAtMostOneSpace TopologyByExample.CombSpace :=
  propLogic86 _ _ _ _ _ fact18 fact4 fact20 fact21 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.CombSpace)))
theorem fact23 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.CombSpace :=
  propLogic4 _ _ fact22 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.CombSpace)))
theorem fact24 : TopologyByExample.CountableDimensionalSpace TopologyByExample.CombSpace :=
  propLogic22 _ _ _ _ fact23 fact14 fact4 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.CombSpace)))
theorem fact25 : ¬(LocallyConnectedSpace TopologyByExample.CombSpace) := TopologyByExample.CombSpace.not_locallyConnectedSpace
theorem fact26 : ¬(DiscreteTopology TopologyByExample.CombSpace) :=
  propLogic6 _ _ fact25 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.CombSpace)))
theorem fact27 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CombSpace) := TopologyByExample.PolishSpaces.combSpace_not_embeddableInRealLine
theorem fact28 : ¬(Subsingleton TopologyByExample.CombSpace) :=
  propLogic5 _ _ fact26 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.CombSpace)))
theorem fact29 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CombSpace) :=
  propLogic23 _ _ _ _ fact11 fact20 fact28 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.CombSpace)))
theorem fact30 : ¬(LocallyPathConnectedSpace TopologyByExample.CombSpace) :=
  propLogic5 _ _ fact25 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CombSpace)))
theorem fact31 : ¬(IndiscreteTopology TopologyByExample.CombSpace) :=
  propLogic6 _ _ fact30 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.CombSpace)))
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
  have h47 : ¬(∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) := propLogic41 (PreconnectedSpace TopologyByExample.CombSpace) (∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.CombSpace) fact11 fact25 h48
  exact h47
theorem fact33 : LocallyCompactSpace TopologyByExample.CombSpace :=
  propLogic9 _ _ _ fact4 fact6 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.CombSpace)))
theorem fact34 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CombSpace) :=
  propLogic42 _ _ _ _ _ fact19 fact5 fact18 fact12 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (TopologyByExample.CombSpace)))
theorem fact35 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CombSpace :=
  propLogic4 _ _ fact0 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.CombSpace)))
theorem fact36 : ¬(TotallyDisconnectedSpace TopologyByExample.CombSpace) :=
  propLogic25 _ _ _ fact11 fact26 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CombSpace)))
theorem fact37 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.CombSpace) :=
  propLogic43 _ _ _ fact1 fact36 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (TopologyByExample.CombSpace)))
theorem fact38 : ¬(TopologyByExample.RigidSpace TopologyByExample.CombSpace) := TopologyByExample.PolishSpaces.combSpace_not_rigid
theorem fact39 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CombSpace) :=
  propLogic30 _ _ _ fact20 fact36 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.CombSpace)))
theorem fact40 : TopologicalSpace.SeparableSpace TopologyByExample.CombSpace :=
  propLogic4 _ _ fact14 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CombSpace)))
theorem fact41 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CombSpace) :=
  propLogic72 _ _ _ fact35 fact28 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.CombSpace)))
theorem fact42 : ¬(TotallySeparatedSpace TopologyByExample.CombSpace) :=
  propLogic5 _ _ fact36 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CombSpace)))
theorem fact43 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.CombSpace :=
  propLogic19 _ _ _ _ fact14 fact9 fact24 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.CombSpace)))
theorem fact44 : ¬(ZeroDimensionalSpace TopologyByExample.CombSpace) :=
  propLogic25 _ _ _ fact11 fact31 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CombSpace)))
theorem fact45 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
theorem fact46 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
theorem fact47 : WeaklyLocallyCompactSpace unitInterval :=
  propLogic4 _ _ fact46 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (unitInterval)))
theorem fact48 : TopologicalSpace.IsCompletelyMetrizableSpace unitInterval :=
  propLogic9 _ _ _ fact45 fact47 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (unitInterval)))
theorem fact49 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → unitInterval) :=
  propLogic3 _ _ fact48 («conditional_rule.countable-power-completely-metrizable» (X := (unitInterval)))
theorem fact50 : BaireSpace (ℕ → unitInterval) :=
  propLogic2 _ _ fact49 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → unitInterval)))
theorem fact51 : TopologyByExample.BihomogeneousSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_bihomogeneous
theorem fact52 : CompactSpace (ℕ → unitInterval) :=
  propLogic3 _ _ fact46 («conditional_rule.countable-power-compact» (X := (unitInterval)))
theorem fact53 : TopologicalSpace.MetrizableSpace (ℕ → unitInterval) :=
  propLogic3 _ _ fact45 («conditional_rule.countable-power-metrizable» (X := (unitInterval)))
theorem fact54 : PerfectlyNormalSpace (ℕ → unitInterval) :=
  propLogic4 _ _ fact53 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → unitInterval)))
theorem fact55 : CompletelyNormalSpace (ℕ → unitInterval) :=
  propLogic2 _ _ fact54 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → unitInterval)))
theorem fact56 : TopologyByExample.FixedPointProperty unitInterval := TopologyByExample.PolishSpaces.unitInterval_fixedPointProperty
theorem fact57 : PreconnectedSpace unitInterval :=
  propLogic2 _ _ fact56 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (unitInterval)))
theorem fact58 : PreconnectedSpace (ℕ → unitInterval) :=
  propLogic3 _ _ fact57 («conditional_rule.countable-power-connected» (X := (unitInterval)))
theorem fact59 : ContractibleSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_contractible
theorem fact60 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_countableDenseHomogeneous
theorem fact61 : TopologyByExample.EmbeddableInRealLine unitInterval := TopologyByExample.PolishSpaces.unitInterval_embeddableInRealLine
theorem fact62 : SecondCountableTopology unitInterval :=
  propLogic4 _ _ fact61 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (unitInterval)))
theorem fact63 : SecondCountableTopology (ℕ → unitInterval) :=
  propLogic3 _ _ fact62 («conditional_rule.countable-power-second-countable» (X := (unitInterval)))
theorem fact64 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.not_weaklyInfiniteDimensionalSpace_hilbertCube
theorem fact65 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → unitInterval)) :=
  propLogic91 _ _ _ _ fact63 fact55 fact64 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → unitInterval)))
theorem fact66 : RegularSpace unitInterval :=
  propLogic4 _ _ fact45 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (unitInterval)))
theorem fact67 : RegularSpace (ℕ → unitInterval) :=
  propLogic3 _ _ fact66 («conditional_rule.countable-power-regular» (X := (unitInterval)))
theorem fact68 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → unitInterval)) :=
  propLogic37 _ _ _ _ fact63 fact67 fact65 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (ℕ → unitInterval)))
theorem fact69 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → unitInterval)) :=
  propLogic6 _ _ fact68 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → unitInterval)))
theorem fact70 : ¬(TopologyByExample.AbelianHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_abelian
theorem fact71 : ¬(Subsingleton unitInterval) :=
  propLogic5 _ _ fact70 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (unitInterval)))
theorem fact72 : ¬(DiscreteTopology (ℕ → unitInterval)) :=
  propLogic10 _ _ fact71 («conditional_rule.countable-power-discrete» (X := (unitInterval)))
theorem fact73 : ¬(TopologyByExample.EmbeddableInRealLine (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_embeddableInRealLine
theorem fact74 : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_hasCountableDispersionSet
theorem fact75 : TopologyByExample.HomogeneousSpace (ℕ → unitInterval) :=
  propLogic4 _ _ fact51 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ → unitInterval)))
theorem fact76 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → unitInterval)) :=
  propLogic40 _ _ _ fact75 fact72 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → unitInterval)))
theorem fact77 : ¬(∃ o : LinearOrder (ℕ → unitInterval), @OrderTopology (ℕ → unitInterval) _ o.toPreorder) := TopologyByExample.CompactHausdorff.hilbertCube_not_linearlyOrderable
theorem fact78 : WeaklyLocallyCompactSpace (ℕ → unitInterval) :=
  propLogic53 _ _ fact46 («conditional_rule.countable-power-weakly-locally-compact» (X := (unitInterval)))
theorem fact79 : LocallyCompactSpace (ℕ → unitInterval) :=
  propLogic9 _ _ _ fact67 fact78 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (ℕ → unitInterval)))
theorem fact80 : TopologyByExample.CWComplexSpace unitInterval := TopologyByExample.CWManifolds.unitInterval_cwComplexSpace
theorem fact81 : LocallyConnectedSpace unitInterval :=
  propLogic4 _ _ fact80 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (unitInterval)))
theorem fact82 : LocallyConnectedSpace (ℕ → unitInterval) :=
  propLogic92 _ _ _ fact81 fact57 («conditional_rule.countable-power-locally-connected» (X := (unitInterval)))
theorem fact83 : T2Space unitInterval :=
  propLogic4 _ _ fact45 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
theorem fact84 : T2Space (ℕ → unitInterval) :=
  propLogic3 _ _ fact83 («conditional_rule.countable-power-t2» (X := (unitInterval)))
theorem fact85 : SigmaCompactSpace (ℕ → unitInterval) :=
  propLogic53 _ _ fact46 («conditional_rule.countable-power-sigma-compact» (X := (unitInterval)))
theorem fact86 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → unitInterval)) :=
  propLogic42 _ _ _ _ _ fact84 fact50 fact85 fact59 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (ℕ → unitInterval)))
theorem fact87 : TopologyByExample.ArcConnectedSpace unitInterval := TopologyByExample.arcConnectedSpace_unitInterval
theorem fact88 : TopologyByExample.PathPreconnectedSpace unitInterval :=
  propLogic4 _ _ fact87 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (unitInterval)))
theorem fact89 : TopologyByExample.PathPreconnectedSpace (ℕ → unitInterval) :=
  propLogic3 _ _ fact88 («conditional_rule.countable-power-path-connected» (X := (unitInterval)))
theorem fact90 : TopologyByExample.LocallyArcConnectedSpace unitInterval := TopologyByExample.locallyArcConnectedSpace_unitInterval
theorem fact91 : LocallyPathConnectedSpace unitInterval :=
  propLogic4 _ _ fact90 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (unitInterval)))
theorem fact92 : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous
theorem fact93 : ¬(DiscreteTopology unitInterval) :=
  propLogic5 _ _ fact92 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (unitInterval)))
theorem fact94 : ¬(TopologyByExample.TotallyPathDisconnectedSpace unitInterval) :=
  propLogic12 _ _ _ fact91 fact93 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (unitInterval)))
theorem fact95 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic1 _ _ fact94 («conditional_rule.countable-power-totally-path-disconnected» (X := (unitInterval)))
theorem fact96 : ¬(TopologyByExample.PunctiformSpace (ℕ → unitInterval)) :=
  propLogic6 _ _ fact95 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (ℕ → unitInterval)))
theorem fact97 : ¬(TopologyByExample.RigidSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_rigid
theorem fact98 : ¬(TopologyByExample.ScatteredSpace (ℕ → unitInterval)) :=
  propLogic10 _ _ fact71 («conditional_rule.countable-power-scattered» (X := (unitInterval)))
theorem fact99 : TopologicalSpace.SeparableSpace unitInterval :=
  propLogic36 _ _ fact92 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (unitInterval)) (h1 := h1))
theorem fact100 : TopologicalSpace.SeparableSpace (ℕ → unitInterval) :=
  propLogic3 _ _ fact99 («conditional_rule.countable-power-separable» (X := (unitInterval)))
theorem fact101 : ¬(Subsingleton (ℕ → unitInterval)) :=
  propLogic5 _ _ fact72 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (ℕ → unitInterval)))
theorem fact102 : T1Space unitInterval :=
  propLogic2 _ _ fact83 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (unitInterval)))
theorem fact103 : T1Space (ℕ → unitInterval) :=
  propLogic3 _ _ fact102 («conditional_rule.countable-power-t1» (X := (unitInterval)))
theorem fact104 : ¬(TopologyByExample.PunctiformSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_punctiform
theorem fact105 : ¬(TotallyDisconnectedSpace unitInterval) :=
  propLogic5 _ _ fact104 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (unitInterval)))
theorem fact106 : ¬(TotallyDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic1 _ _ fact105 («conditional_rule.countable-power-totally-disconnected» (X := (unitInterval)))
theorem fact107 : ¬(TotallySeparatedSpace unitInterval) :=
  propLogic5 _ _ fact105 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (unitInterval)))
theorem fact108 : ¬(TotallySeparatedSpace (ℕ → unitInterval)) :=
  propLogic1 _ _ fact107 («conditional_rule.countable-power-totally-separated» (X := (unitInterval)))
theorem fact109 : T0Space unitInterval :=
  propLogic2 _ _ fact102 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (unitInterval)))
theorem fact110 : ¬(ZeroDimensionalSpace unitInterval) :=
  propLogic72 _ _ _ fact109 fact107 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (unitInterval)))
theorem fact111 : ¬(ZeroDimensionalSpace (ℕ → unitInterval)) :=
  propLogic1 _ _ fact110 («conditional_rule.countable-power-zero-dimensional» (X := (unitInterval)))
theorem fact112 : ¬(LocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_locallyCompact
theorem fact113 : ¬(AlexandrovDiscrete TopologyByExample.MetricFan) :=
  propLogic6 _ _ fact112 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.MetricFan)))
theorem fact114 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.MetricFan := TopologyByExample.MetricFan.instAlmostDiscreteSpace
theorem fact115 : ¬(WeaklyLocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.MetricFan.not_weaklyLocallyCompactSpace
theorem fact116 : ¬(CompactSpace TopologyByExample.MetricFan) :=
  propLogic6 _ _ fact115 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.MetricFan)))
theorem fact117 : TopologyByExample.ScatteredSpace TopologyByExample.MetricFan :=
  propLogic4 _ _ fact114 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.MetricFan)))
theorem fact118 : TopologicalSpace.MetrizableSpace TopologyByExample.MetricFan := inferInstance
theorem fact119 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.MetricFan :=
  propLogic32 _ _ _ fact117 fact118 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-completely-metrizable» (X := (TopologyByExample.MetricFan)))
theorem fact120 : CompletelyNormalSpace TopologyByExample.MetricFan :=
  propLogic4 _ _ fact114 (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (TopologyByExample.MetricFan)))
theorem fact121 : Countable TopologyByExample.MetricFan := inferInstance
theorem fact122 : ZeroDimensionalSpace TopologyByExample.MetricFan :=
  propLogic33 _ _ _ fact117 fact118 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.MetricFan)))
theorem fact123 : TopologyByExample.CountableDimensionalSpace TopologyByExample.MetricFan :=
  propLogic2 _ _ fact122 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (TopologyByExample.MetricFan)))
theorem fact124 : LindelofSpace TopologyByExample.MetricFan :=
  propLogic4 _ _ fact121 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.MetricFan)))
theorem fact125 : TopologyByExample.DimAtMostOneSpace TopologyByExample.MetricFan :=
  propLogic9 _ _ _ fact124 fact122 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.MetricFan)))
theorem fact126 : ¬(DiscreteTopology TopologyByExample.MetricFan) :=
  propLogic6 _ _ fact115 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.MetricFan)))
theorem fact127 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.MetricFan :=
  propLogic4 _ _ fact125 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.MetricFan)))
theorem fact128 : FirstCountableTopology TopologyByExample.MetricFan :=
  propLogic2 _ _ fact118 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.MetricFan)))
theorem fact129 : TopologyByExample.HasCountableDispersionSet TopologyByExample.MetricFan :=
  propLogic4 _ _ fact121 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.MetricFan)))
theorem fact130 : TopologyByExample.HasIsolatedPoint TopologyByExample.MetricFan := TopologyByExample.PolishSpaces.metricFan_hasIsolatedPoint
theorem fact131 : ¬(LocallyConnectedSpace TopologyByExample.MetricFan) :=
  propLogic69 _ _ _ fact122 fact113 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (TopologyByExample.MetricFan)))
theorem fact132 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_nowhereLocallyCompact
theorem fact133 : RegularSpace TopologyByExample.MetricFan :=
  propLogic4 _ _ fact118 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.MetricFan)))
theorem fact134 : ¬(TopologyByExample.RigidSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_rigid
theorem fact135 : SecondCountableTopology TopologyByExample.MetricFan :=
  propLogic18 _ _ _ fact121 fact128 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.MetricFan)))
theorem fact136 : TopologicalSpace.SeparableSpace TopologyByExample.MetricFan :=
  propLogic4 _ _ fact121 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.MetricFan)))
theorem fact137 : SigmaCompactSpace TopologyByExample.MetricFan :=
  propLogic4 _ _ fact121 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.MetricFan)))
theorem fact138 : ¬(Subsingleton TopologyByExample.MetricFan) :=
  propLogic5 _ _ fact126 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.MetricFan)))
theorem fact139 : T2Space TopologyByExample.MetricFan :=
  propLogic4 _ _ fact118 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.MetricFan)))
theorem fact140 : T1Space TopologyByExample.MetricFan :=
  propLogic2 _ _ fact139 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MetricFan)))
theorem fact141 : TotallyDisconnectedSpace TopologyByExample.MetricFan :=
  propLogic18 _ _ _ fact117 fact140 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.MetricFan)))
theorem fact142 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MetricFan :=
  propLogic18 _ _ _ fact121 fact140 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.MetricFan)))
theorem fact143 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.MetricFan :=
  propLogic19 _ _ _ _ fact135 fact120 fact123 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.MetricFan)))
theorem fact144 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.isCompletelyMetrizableSpace
theorem fact145 : BaireSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact144 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact146 : ¬(CompactSpace TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_compactSpace
theorem fact147 : TopologicalSpace.MetrizableSpace TopologyByExample.OpenRigidDendrite :=
  propLogic4 _ _ fact144 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact148 : PerfectlyNormalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic4 _ _ fact147 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact149 : CompletelyNormalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact148 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact150 : ContractibleSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.contractibleSpace
theorem fact151 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenRigidDendrite :=
  propLogic4 _ _ fact150 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact152 : PreconnectedSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact151 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact153 : SecondCountableTopology TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.secondCountableTopology
theorem fact154 : LindelofSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact153 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact155 : LocallyCompactSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.locallyCompactSpace
theorem fact156 : WeaklyLocallyCompactSpace TopologyByExample.OpenRigidDendrite :=
  propLogic4 _ _ fact155 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact157 : SigmaCompactSpace TopologyByExample.OpenRigidDendrite :=
  propLogic28 _ _ _ fact154 fact156 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact158 : RegularSpace TopologyByExample.OpenRigidDendrite :=
  propLogic4 _ _ fact147 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact159 : T2Space TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.t2Space
theorem fact160 : T1Space TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact159 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact161 : TopologyByExample.HasCountableDispersionSet TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.hasCountableDispersionSet
theorem fact162 : TopologyByExample.DimAtMostOneSpace TopologyByExample.OpenRigidDendrite :=
  propLogic86 _ _ _ _ _ fact157 fact158 fact160 fact161 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact163 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic4 _ _ fact162 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact164 : TopologyByExample.CountableDimensionalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic22 _ _ _ _ fact163 fact153 fact158 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact165 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_embeddableInRealLine
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact166 : ¬(∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) := by
  have h247 : (SecondCountableTopology TopologyByExample.OpenRigidDendrite) → (∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenRigidDendrite
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.OpenRigidDendrite := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite)
  have h246 : ¬(∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) := propLogic40 (TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) (∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) (SecondCountableTopology TopologyByExample.OpenRigidDendrite) fact153 fact165 h247
  exact h246
theorem fact167 : ¬(DiscreteTopology TopologyByExample.OpenRigidDendrite) :=
  propLogic6 _ _ fact166 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact168 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition169 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h251 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h251
theorem fact170 : ¬(Subsingleton TopologyByExample.OpenRigidDendrite) :=
  have _h252 : Nonempty TopologyByExample.OpenRigidDendrite := condition169
  propLogic5 _ _ fact168 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact171 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.OpenRigidDendrite) :=
  propLogic23 _ _ _ _ fact152 fact160 fact170 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact172 : LocallyConnectedSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.locallyConnectedSpace
theorem fact173 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic42 _ _ _ _ _ fact159 fact145 fact157 fact150 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact174 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic72 _ _ _ fact151 fact170 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact175 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic6 _ _ fact174 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact176 : TopologyByExample.RigidSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.rigidSpace
theorem fact177 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic93 _ _ _ _ fact160 fact176 fact170 (fun _ _ _ ↦ «conditional_rule.scattered-t1-rigid-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact178 : TopologicalSpace.SeparableSpace TopologyByExample.OpenRigidDendrite :=
  propLogic4 _ _ fact153 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact179 : ¬(TotallyDisconnectedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic6 _ _ fact174 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact180 : ¬(TotallySeparatedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic5 _ _ fact179 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact181 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic19 _ _ _ _ fact153 fact149 fact164 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact182 : ¬(ZeroDimensionalSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic44 _ _ _ _ fact153 fact160 fact165 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact183 : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem fact184 : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem fact185 : TopologyByExample.BihomogeneousSpace ℝ :=
  propLogic4 _ _ fact183 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ)))
theorem fact186 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact187 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact188 : ∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder := TopologyByExample.PolishSpaces.realLine_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact189 : CompletelyNormalSpace ℝ := by
  first
  | infer_instance
  |
    have h276 : (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (CompletelyNormalSpace ℝ) := by
      clear * -
      let X : Type _ := ℝ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℝ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℝ)
    have h275 : CompletelyNormalSpace ℝ := propLogic2 (CompletelyNormalSpace ℝ) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) fact188 h276
    exact h275
theorem fact190 : TopologyByExample.RealcompactSpace ℝ := inferInstance
theorem fact191 : CompletelyRegularSpace ℝ :=
  propLogic2 _ _ fact190 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (ℝ)))
theorem fact192 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact193 : PreconnectedSpace ℝ :=
  propLogic2 _ _ fact192 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact194 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact195 : TopologyByExample.CountableDimensionalSpace ℝ :=
  propLogic2 _ _ fact194 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℝ)))
theorem fact196 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact197 : TopologyByExample.DimAtMostOneSpace ℝ :=
  propLogic2 _ _ fact194 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℝ)))
theorem fact198 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition199 : Nonempty ℝ := by
  have h287 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h287
theorem fact200 : ¬(Subsingleton ℝ) :=
  have _h288 : Nonempty ℝ := condition199
  propLogic5 _ _ fact198 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact201 : ¬(DiscreteTopology ℝ) :=
  propLogic41 _ _ _ fact193 fact200 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact202 : TopologyByExample.FiniteDimensionalSpace ℝ :=
  propLogic4 _ _ fact197 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℝ)))
theorem fact203 : TopologyByExample.HasCountableDispersionSet ℝ :=
  propLogic4 _ _ fact194 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℝ)))
theorem fact204 : TopologyByExample.HomogeneousSpace ℝ :=
  propLogic4 _ _ fact185 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ)))
theorem fact205 : ¬(TopologyByExample.HasIsolatedPoint ℝ) :=
  propLogic40 _ _ _ fact204 fact201 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℝ)))
theorem fact206 : ¬(IndiscreteTopology ℝ) :=
  propLogic5 _ _ fact186 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact207 : LocallyCompactSpace ℝ :=
  propLogic18 _ _ _ fact193 fact194 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (ℝ)))
theorem fact208 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact209 : LocallyConnectedSpace ℝ :=
  propLogic2 _ _ fact208 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact210 : TopologicalSpace.MetrizableSpace ℝ :=
  propLogic4 _ _ fact187 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (ℝ)))
theorem fact211 : ¬(TopologyByExample.NowhereLocallyCompactSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_nowhereLocallyCompact
theorem fact212 : ¬(TopologyByExample.PunctiformSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_punctiform
theorem fact213 : RegularSpace ℝ :=
  propLogic4 _ _ fact191 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℝ)))
theorem fact214 : ¬(TopologyByExample.RigidSpace ℝ) :=
  propLogic79 _ _ _ fact194 fact212 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (ℝ)) (h2 := h2))
theorem fact215 : ¬(TopologyByExample.ScatteredSpace ℝ) :=
  propLogic43 _ _ _ fact184 fact200 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (ℝ)))
theorem fact216 : SecondCountableTopology ℝ :=
  propLogic4 _ _ fact194 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact217 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic4 _ _ fact216 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (ℝ)))
theorem fact218 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact219 : SigmaCompactSpace ℝ :=
  propLogic2 _ _ fact218 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact220 : T2Space ℝ :=
  propLogic4 _ _ fact196 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact221 : T1Space ℝ :=
  propLogic2 _ _ fact220 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact222 : ¬(TotallyDisconnectedSpace ℝ) :=
  propLogic5 _ _ fact212 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℝ)))
theorem fact223 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ) :=
  propLogic72 _ _ _ fact192 fact200 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (ℝ)))
theorem fact224 : ¬(TotallySeparatedSpace ℝ) :=
  propLogic5 _ _ fact222 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℝ)))
theorem fact225 : TopologyByExample.WeaklyInfiniteDimensionalSpace ℝ :=
  propLogic19 _ _ _ _ fact216 fact189 fact195 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℝ)))
theorem fact226 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic25 _ _ _ fact193 fact206 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact227 : ¬(CompactSpace (ℕ → ℝ)) :=
  propLogic94 _ _ fact186 («conditional_rule.countable-power-compact» (X := (ℝ)))
theorem fact228 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → ℝ)) := TopologyByExample.HomeoGroups.realPower_not_compactOpenHomeoGroup
theorem fact229 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℝ) :=
  propLogic68 _ _ fact187 («conditional_rule.countable-power-completely-metrizable» (X := (ℝ)))
theorem fact230 : TopologicalSpace.MetrizableSpace (ℕ → ℝ) :=
  propLogic68 _ _ fact210 («conditional_rule.countable-power-metrizable» (X := (ℝ)))
theorem fact231 : PerfectlyNormalSpace (ℕ → ℝ) :=
  propLogic4 _ _ fact230 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → ℝ)))
theorem fact232 : CompletelyNormalSpace (ℕ → ℝ) :=
  propLogic2 _ _ fact231 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → ℝ)))
theorem fact233 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℝ) := TopologyByExample.PolishSpaces.realPower_countableDenseHomogeneous
theorem fact234 : SecondCountableTopology (ℕ → ℝ) :=
  propLogic68 _ _ fact216 («conditional_rule.countable-power-second-countable» (X := (ℝ)))
theorem fact235 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℝ)) := TopologyByExample.PolishSpaces.not_weaklyInfiniteDimensionalSpace_realPower
theorem fact236 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → ℝ)) :=
  propLogic91 _ _ _ _ fact234 fact232 fact235 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → ℝ)))
theorem fact237 : RegularSpace (ℕ → ℝ) :=
  propLogic68 _ _ fact213 («conditional_rule.countable-power-regular» (X := (ℝ)))
theorem fact238 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → ℝ)) :=
  propLogic37 _ _ _ _ fact234 fact237 fact236 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (ℕ → ℝ)))
theorem fact239 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → ℝ)) :=
  propLogic6 _ _ fact238 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → ℝ)))
theorem fact240 : ¬(DiscreteTopology (ℕ → ℝ)) :=
  propLogic10 _ _ fact200 («conditional_rule.countable-power-discrete» (X := (ℝ)))
theorem fact241 : ¬(TopologyByExample.EmbeddableInRealLine (ℕ → ℝ)) := TopologyByExample.PolishSpaces.realPower_not_embeddableInRealLine
theorem fact242 : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → ℝ)) := TopologyByExample.PolishSpaces.realPower_not_hasCountableDispersionSet
theorem fact243 : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℝ) := TopologyByExample.PolishSpaces.realPower_nowhereLocallyCompact
theorem fact244 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → ℝ)) :=
  propLogic15 _ _ fact243 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ → ℝ)))
theorem fact245 : ¬(WeaklyLocallyCompactSpace (ℕ → ℝ)) :=
  propLogic16 _ _ fact186 («conditional_rule.countable-power-weakly-locally-compact» (X := (ℝ)))
theorem fact246 : ¬(LocallyCompactSpace (ℕ → ℝ)) :=
  propLogic6 _ _ fact245 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℕ → ℝ)))
theorem fact247 : LocallyConnectedSpace (ℕ → ℝ) :=
  propLogic95 _ _ _ fact209 fact193 («conditional_rule.countable-power-locally-connected» (X := (ℝ)))
theorem fact248 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → ℝ)) :=
  propLogic94 _ _ fact223 («conditional_rule.countable-power-totally-path-disconnected» (X := (ℝ)))
theorem fact249 : ¬(TopologyByExample.PunctiformSpace (ℕ → ℝ)) :=
  propLogic6 _ _ fact248 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (ℕ → ℝ)))
theorem fact250 : ¬(TopologyByExample.RigidSpace (ℕ → ℝ)) :=
  propLogic5 _ _ fact228 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (ℕ → ℝ)))
theorem fact251 : ¬(TopologyByExample.ScatteredSpace (ℕ → ℝ)) :=
  propLogic10 _ _ fact200 («conditional_rule.countable-power-scattered» (X := (ℝ)))
theorem fact252 : TopologicalSpace.SeparableSpace (ℕ → ℝ) :=
  propLogic68 _ _ fact217 («conditional_rule.countable-power-separable» (X := (ℝ)))
theorem fact253 : ¬(SigmaCompactSpace (ℕ → ℝ)) :=
  propLogic16 _ _ fact186 («conditional_rule.countable-power-sigma-compact» (X := (ℝ)))
theorem fact254 : ¬(TotallyDisconnectedSpace (ℕ → ℝ)) :=
  propLogic94 _ _ fact222 («conditional_rule.countable-power-totally-disconnected» (X := (ℝ)))
theorem fact255 : ¬(TotallySeparatedSpace (ℕ → ℝ)) :=
  propLogic94 _ _ fact224 («conditional_rule.countable-power-totally-separated» (X := (ℝ)))
theorem fact256 : ¬(ZeroDimensionalSpace (ℕ → ℝ)) :=
  propLogic94 _ _ fact226 («conditional_rule.countable-power-zero-dimensional» (X := (ℝ)))
theorem fact257 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RSWSpace := TopologyByExample.rswSpace_completelyMetrizable
theorem fact258 : TopologicalSpace.MetrizableSpace TopologyByExample.RSWSpace :=
  propLogic4 _ _ fact257 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RSWSpace)))
theorem fact259 : PerfectlyNormalSpace TopologyByExample.RSWSpace :=
  propLogic4 _ _ fact258 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RSWSpace)))
theorem fact260 : CompletelyNormalSpace TopologyByExample.RSWSpace :=
  propLogic2 _ _ fact259 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RSWSpace)))
theorem fact261 : TopologicalSpace.SeparableSpace TopologyByExample.RSWSpace := TopologyByExample.rswSpace_separable
theorem fact262 : SecondCountableTopology TopologyByExample.RSWSpace :=
  propLogic28 _ _ _ fact258 fact261 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RSWSpace)))
theorem fact263 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RSWSpace) := TopologyByExample.rswSpace_not_weaklyInfiniteDimensional
theorem fact264 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RSWSpace) :=
  propLogic91 _ _ _ _ fact262 fact260 fact263 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RSWSpace)))
theorem fact265 : RegularSpace TopologyByExample.RSWSpace :=
  propLogic4 _ _ fact258 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RSWSpace)))
theorem fact266 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RSWSpace) :=
  propLogic37 _ _ _ _ fact262 fact265 fact264 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.RSWSpace)))
theorem fact267 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RSWSpace) :=
  propLogic6 _ _ fact266 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.RSWSpace)))
theorem fact268 : TotallySeparatedSpace TopologyByExample.RSWSpace := TopologyByExample.rswSpace_totallySeparated
theorem fact269 : TotallyDisconnectedSpace TopologyByExample.RSWSpace :=
  propLogic2 _ _ fact268 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RSWSpace)))
theorem fact270 : TopologyByExample.PunctiformSpace TopologyByExample.RSWSpace :=
  propLogic2 _ _ fact269 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (TopologyByExample.RSWSpace)))
theorem fact271 : T2Space TopologyByExample.RSWSpace :=
  propLogic2 _ _ fact268 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.RSWSpace)))
theorem fact272 : T1Space TopologyByExample.RSWSpace :=
  propLogic2 _ _ fact271 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RSWSpace)))
theorem fact273 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RSWSpace :=
  propLogic4 _ _ fact269 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.RSWSpace)))
theorem fact274 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact275 : Finite Bool :=
  have h411 : Finite Bool := inferInstance
  let : Finite Bool := h411
  (by
    let X := Bool
    let h_finite := h411
    exact (inferInstance))
theorem fact276 : CompactSpace Bool :=
  propLogic2 _ _ fact275 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact277 : CompactSpace (ℕ → Bool) :=
  propLogic3 _ _ fact276 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact278 : CompactSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic61 _ _ _ fact274 fact277 («conditional_rule.sum-compact» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact279 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem fact280 : WeaklyLocallyCompactSpace Circle :=
  propLogic4 _ _ fact274 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Circle)))
theorem fact281 : TopologicalSpace.IsCompletelyMetrizableSpace Circle :=
  propLogic9 _ _ _ fact279 fact280 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (Circle)))
theorem fact282 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact283 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic2 _ _ fact282 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem fact284 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic3 _ _ fact283 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
theorem fact285 : TopologicalSpace.IsCompletelyMetrizableSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic61 _ _ _ fact281 fact284 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact286 : TopologyByExample.CountableDenseHomogeneousSpace Circle := TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous
theorem fact287 : ZeroDimensionalSpace Bool :=
  propLogic4 _ _ fact282 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact288 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic3 _ _ fact287 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact289 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact290 : SecondCountableTopology Bool :=
  propLogic4 _ _ fact289 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact291 : SecondCountableTopology (ℕ → Bool) :=
  propLogic3 _ _ fact290 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact292 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic4 _ _ fact282 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact293 : T2Space Bool :=
  propLogic4 _ _ fact292 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact294 : T1Space Bool :=
  propLogic2 _ _ fact293 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact295 : T1Space (ℕ → Bool) :=
  propLogic3 _ _ fact294 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact296 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact297 : TopologyByExample.BihomogeneousSpace Bool :=
  propLogic4 _ _ fact296 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Bool)))
theorem fact298 : TopologyByExample.HomogeneousSpace Bool :=
  propLogic4 _ _ fact297 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Bool)))
theorem fact299 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic4 _ _ fact298 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
theorem fact300 : ¬(Subsingleton Bool) :=
  have h453 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h453
  (by
    let X := Bool
    let h_nontrivial := h453
    exact (not_subsingleton X))
theorem fact301 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic10 _ _ fact300 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact302 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic40 _ _ _ fact299 fact301 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition303 : Nonempty (ℕ → Bool) := by
  have h456 : Nonempty (ℕ → Bool) := inferInstance
  exact h456
theorem fact304 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) :=
  have _h457 : Nonempty (ℕ → Bool) := condition303
  propLogic49 _ _ _ _ _ _ fact277 fact288 fact291 fact295 fact302 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (ℕ → Bool)) (h5 := h5))
theorem fact305 : TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic9 _ _ _ fact286 fact304 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact306 : TopologyByExample.DimAtMostOneSpace Circle := TopologyByExample.CWManifolds.circle_dimAtMostOne
theorem fact307 : TopologyByExample.FiniteDimensionalSpace Circle :=
  propLogic4 _ _ fact306 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Circle)))
theorem fact308 : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
theorem fact309 : TopologicalSpace.SeparableSpace Circle :=
  propLogic33 _ _ _ fact308 fact274 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (Circle)))
theorem fact310 : SecondCountableTopology Circle :=
  propLogic28 _ _ _ fact279 fact309 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (Circle)))
theorem fact311 : RegularSpace Circle :=
  propLogic4 _ _ fact279 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Circle)))
theorem fact312 : TopologyByExample.CountableDimensionalSpace Circle :=
  propLogic22 _ _ _ _ fact307 fact310 fact311 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (Circle)))
theorem fact313 : TopologyByExample.EmbeddableInRealLine (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_embeddableInRealLine
theorem fact314 : TopologyByExample.CountableDimensionalSpace (ℕ → Bool) :=
  propLogic2 _ _ fact313 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ → Bool)))
theorem fact315 : TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic61 _ _ _ fact312 fact314 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact316 : TopologyByExample.DimAtMostOneSpace (ℕ → Bool) :=
  propLogic2 _ _ fact313 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ → Bool)))
theorem fact317 : TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic61 _ _ _ fact306 fact316 («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact318 : ¬(DiscreteTopology ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic56 _ _ _ fact301 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact319 : ¬(TopologyByExample.EmbeddableInRealLine Circle) := TopologyByExample.PolishSpaces.circle_not_embeddableInRealLine
theorem fact320 : ¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic65 _ _ _ fact319 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact321 : TopologyByExample.FiniteDimensionalSpace (ℕ → Bool) :=
  propLogic4 _ _ fact316 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → Bool)))
theorem fact322 : TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic61 _ _ _ fact307 fact321 («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact323 : TopologyByExample.HasCountableDispersionSet Circle := TopologyByExample.PolishSpaces.circle_hasCountableDispersionSet
theorem fact324 : TopologyByExample.HasCountableDispersionSet (ℕ → Bool) :=
  propLogic4 _ _ fact313 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℕ → Bool)))
theorem fact325 : TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic61 _ _ _ fact323 fact324 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact326 : TopologyByExample.AdmitsTopologicalGroupStructure Circle := TopologyByExample.PolishSpaces.circle_admitsTopologicalGroupStructure
theorem fact327 : TopologyByExample.BihomogeneousSpace Circle :=
  propLogic4 _ _ fact326 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Circle)))
theorem fact328 : TopologyByExample.HomogeneousSpace Circle :=
  propLogic4 _ _ fact327 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Circle)))
theorem fact329 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
theorem fact330 : ¬(DiscreteTopology Circle) :=
  propLogic6 _ _ fact329 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (Circle)))
theorem fact331 : ¬(TopologyByExample.HasIsolatedPoint Circle) :=
  propLogic40 _ _ _ fact328 fact330 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (Circle)))
theorem fact332 : ¬(TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic96 _ _ _ fact331 fact302 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact333 : ¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ → Bool)), @OrderTopology ((Circle) ⊕ (ℕ → Bool)) _ o.toPreorder) :=
  propLogic97 _ _ _ _ _ fact274 fact277 fact329 («conditional_rule.sum-linearly-orderable-compact» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact334 : LocallyCompactSpace Circle :=
  propLogic33 _ _ _ fact308 fact274 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (Circle)))
theorem fact335 : RegularSpace Bool :=
  propLogic4 _ _ fact292 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Bool)))
theorem fact336 : RegularSpace (ℕ → Bool) :=
  propLogic3 _ _ fact335 («conditional_rule.countable-power-regular» (X := (Bool)))
theorem fact337 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic53 _ _ fact276 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
theorem fact338 : LocallyCompactSpace (ℕ → Bool) :=
  propLogic9 _ _ _ fact336 fact337 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (ℕ → Bool)))
theorem fact339 : LocallyCompactSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic61 _ _ _ fact334 fact338 («conditional_rule.sum-locally-compact» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact340 : ¬(PreconnectedSpace Bool) :=
  propLogic0 _ _ _ fact282 fact300 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact341 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic17 _ _ _ fact340 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
theorem fact342 : ¬(LocallyConnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic56 _ _ _ fact341 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact343 : ¬(TopologyByExample.PunctiformSpace Circle) := TopologyByExample.PolishSpaces.circle_not_punctiform
theorem fact344 : ¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic65 _ _ _ fact343 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact345 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic10 _ _ fact300 («conditional_rule.countable-power-scattered» (X := (Bool)))
theorem fact346 : ¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic56 _ _ _ fact345 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact347 : SecondCountableTopology ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic61 _ _ _ fact310 fact291 («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact348 : TopologicalSpace.SeparableSpace Bool :=
  propLogic4 _ _ fact290 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact349 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic3 _ _ fact348 («conditional_rule.countable-power-separable» (X := (Bool)))
theorem fact350 : TopologicalSpace.SeparableSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic61 _ _ _ fact309 fact349 («conditional_rule.sum-separable» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact351 : SigmaCompactSpace Circle :=
  propLogic4 _ _ fact274 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Circle)))
theorem fact352 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic53 _ _ fact276 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
theorem fact353 : SigmaCompactSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic61 _ _ _ fact351 fact352 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact354 : T2Space Circle :=
  propLogic4 _ _ fact279 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem fact355 : T1Space Circle :=
  propLogic2 _ _ fact354 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
theorem fact356 : T1Space ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic61 _ _ _ fact355 fact295 («conditional_rule.sum-t1» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact357 : ¬(TotallyDisconnectedSpace Circle) :=
  propLogic5 _ _ fact343 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (Circle)))
theorem fact358 : ¬(TotallyDisconnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic65 _ _ _ fact357 («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact359 : ¬(TopologyByExample.FiniteFundamentalGroupSpace Circle) := TopologyByExample.CWManifolds.circle_not_finiteFundamentalGroup
theorem fact360 : ¬(TopologyByExample.TotallyPathDisconnectedSpace Circle) :=
  propLogic5 _ _ fact359 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-finite-fundamental-group» (X := (Circle)))
theorem fact361 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic65 _ _ _ fact360 («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact362 : ¬(TotallySeparatedSpace Circle) :=
  propLogic5 _ _ fact357 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Circle)))
theorem fact363 : ¬(TotallySeparatedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic65 _ _ _ fact362 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact364 : PerfectlyNormalSpace Circle :=
  propLogic4 _ _ fact279 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (Circle)))
theorem fact365 : CompletelyNormalSpace Circle :=
  propLogic2 _ _ fact364 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Circle)))
theorem fact366 : TopologyByExample.WeaklyInfiniteDimensionalSpace Circle :=
  propLogic19 _ _ _ _ fact310 fact365 fact312 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (Circle)))
theorem fact367 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact368 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h567 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * -
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h566 : CompletelyNormalSpace (ℕ → Bool) := propLogic2 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact367 h567
    exact h566
theorem fact369 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → Bool) :=
  propLogic19 _ _ _ _ fact291 fact368 fact314 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → Bool)))
theorem fact370 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic61 _ _ _ fact366 fact369 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact371 : ¬(ZeroDimensionalSpace Circle) :=
  propLogic45 _ _ _ _ _ fact274 fact354 fact279 fact329 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (Circle)))
theorem fact372 : ¬(ZeroDimensionalSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic65 _ _ _ fact371 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact373 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.isCompletelyMetrizableSpace
theorem fact374 : TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic47 _ _ _ fact373 fact283 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact375 : SecondCountableTopology TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.secondCountableTopology
theorem fact376 : TopologicalSpace.SeparableSpace TopologyByExample.DisjointCubes :=
  propLogic4 _ _ fact375 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.DisjointCubes)))
theorem fact377 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_hasIsolatedPoint
theorem fact378 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DisjointCubes) := TopologyByExample.PolishSpaces.disjointCubes_not_countableDenseHomogeneous
theorem fact379 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) :=
  propLogic98 _ _ _ _ _ _ _ _ _ _ fact376 fact348 fact377 fact282 fact378 («conditional_rule.sum-crowded-discrete-symmetry» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact380 : TopologyByExample.CountableDimensionalSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.countableDimensionalSpace
theorem fact381 : TopologyByExample.CountableDimensionalSpace Bool :=
  propLogic2 _ _ fact289 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (Bool)))
theorem fact382 : TopologyByExample.CountableDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic47 _ _ _ fact380 fact381 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact383 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.DisjointCubes) := TopologyByExample.PolishSpaces.disjointCubes_not_finiteDimensional
theorem fact384 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.DisjointCubes) :=
  propLogic6 _ _ fact383 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.DisjointCubes)))
theorem fact385 : ¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) :=
  propLogic50 _ _ _ fact384 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact386 : ¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) :=
  propLogic50 _ _ _ fact383 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact387 : TopologyByExample.ScatteredSpace Bool :=
  propLogic4 _ _ fact282 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact388 : TopologyByExample.HasIsolatedPoint Bool :=
  propLogic51 _ _ _ fact387 fact296 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (Bool)) (h2 := h2))
theorem fact389 : TopologyByExample.HasIsolatedPoint ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic52 _ _ _ fact388 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact390 : LocallyCompactSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.locallyCompactSpace
theorem fact391 : AlexandrovDiscrete Bool :=
  propLogic2 _ _ fact275 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Bool)))
theorem fact392 : LocallyCompactSpace Bool :=
  propLogic4 _ _ fact391 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Bool)))
theorem fact393 : LocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic47 _ _ _ fact390 fact392 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact394 : LocallyConnectedSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.locallyConnectedSpace
theorem fact395 : LocallyConnectedSpace Bool :=
  propLogic4 _ _ fact282 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (Bool)))
theorem fact396 : LocallyConnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic47 _ _ _ fact394 fact395 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact397 : T2Space TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.t2Space
theorem fact398 : BaireSpace TopologyByExample.DisjointCubes :=
  propLogic2 _ _ fact373 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.DisjointCubes)))
theorem fact399 : LindelofSpace TopologyByExample.DisjointCubes :=
  propLogic2 _ _ fact375 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.DisjointCubes)))
theorem fact400 : WeaklyLocallyCompactSpace TopologyByExample.DisjointCubes :=
  propLogic4 _ _ fact390 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.DisjointCubes)))
theorem fact401 : SigmaCompactSpace TopologyByExample.DisjointCubes :=
  propLogic28 _ _ _ fact399 fact400 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.DisjointCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition402 : Nonempty TopologyByExample.DisjointCubes := by
  have h617 : Nonempty TopologyByExample.DisjointCubes := inferInstance
  exact h617
theorem fact403 : ¬(Subsingleton TopologyByExample.DisjointCubes) :=
  have _h618 : Nonempty TopologyByExample.DisjointCubes := condition402
  propLogic5 _ _ fact377 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.DisjointCubes)))
theorem fact404 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.DisjointCubes) :=
  propLogic29 _ _ _ _ _ fact397 fact398 fact401 fact403 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (TopologyByExample.DisjointCubes)))
theorem fact405 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) :=
  propLogic50 _ _ _ fact404 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact406 : SecondCountableTopology ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic47 _ _ _ fact375 fact290 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact407 : TopologicalSpace.SeparableSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic47 _ _ _ fact376 fact348 («conditional_rule.sum-separable» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact408 : TopologicalSpace.MetrizableSpace TopologyByExample.DisjointCubes :=
  propLogic4 _ _ fact373 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.DisjointCubes)))
theorem fact409 : PerfectlyNormalSpace TopologyByExample.DisjointCubes :=
  propLogic4 _ _ fact408 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.DisjointCubes)))
theorem fact410 : CompletelyNormalSpace TopologyByExample.DisjointCubes :=
  propLogic2 _ _ fact409 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.DisjointCubes)))
theorem fact411 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.DisjointCubes :=
  propLogic19 _ _ _ _ fact375 fact410 fact380 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.DisjointCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact412 : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h638 : (DiscreteTopology Bool) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) := by
      clear * -
      let X : Type _ := Bool
      intro h1
      let : DiscreteTopology Bool := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder)
    have h637 : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder := propLogic4 (DiscreteTopology Bool) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) fact282 h638
    exact h637
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact413 : CompletelyNormalSpace Bool := by
  first
  | infer_instance
  |
    have h639 : (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) → (CompletelyNormalSpace Bool) := by
      clear * -
      let X : Type _ := Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace Bool)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace Bool)
    have h636 : CompletelyNormalSpace Bool := propLogic2 (CompletelyNormalSpace Bool) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) fact412 h639
    exact h636
theorem fact414 : TopologyByExample.WeaklyInfiniteDimensionalSpace Bool :=
  propLogic19 _ _ _ _ fact290 fact413 fact381 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (Bool)))
theorem fact415 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic47 _ _ _ fact411 fact414 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact416 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.RationalTangentDisc.not_weaklyLocallyCompactSpace
theorem fact417 : ¬(CompactSpace TopologyByExample.RationalTangentDisc) :=
  propLogic6 _ _ fact416 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact418 : ¬(CompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) :=
  propLogic46 _ _ _ fact417 («conditional_rule.sum-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact419 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RationalTangentDisc := TopologyByExample.RationalTangentDisc.isCompletelyMetrizableSpace
theorem fact420 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) :=
  propLogic47 _ _ _ fact49 fact419 («conditional_rule.sum-completely-metrizable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact421 : TopologicalSpace.MetrizableSpace TopologyByExample.RationalTangentDisc :=
  propLogic4 _ _ fact419 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact422 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_countableDenseHomogeneous
theorem fact423 : TopologicalSpace.SeparableSpace TopologyByExample.RationalTangentDisc :=
  propLogic36 _ _ fact422 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.RationalTangentDisc)) (h1 := h1))
theorem fact424 : SecondCountableTopology TopologyByExample.RationalTangentDisc :=
  propLogic28 _ _ _ fact421 fact423 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact425 : SecondCountableTopology ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) :=
  propLogic47 _ _ _ fact63 fact424 («conditional_rule.sum-second-countable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact426 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RationalTangentDisc := inferInstance
theorem fact427 : PreconnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact426 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact428 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_homogeneous
theorem fact429 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.RationalTangentDisc) :=
  propLogic72 _ _ _ fact427 fact428 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact430 : ¬(TopologyByExample.OpenOrbitsSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) :=
  propLogic46 _ _ _ fact429 («conditional_rule.sum-open-orbits» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact431 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) :=
  propLogic90 _ _ _ fact425 fact430 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))))
theorem fact432 : ¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) :=
  propLogic50 _ _ _ fact65 («conditional_rule.sum-countable-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact433 : ¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) :=
  propLogic50 _ _ _ fact69 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact434 : ¬(DiscreteTopology ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) :=
  propLogic50 _ _ _ fact72 («conditional_rule.sum-discrete» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact435 : ¬(TopologyByExample.EmbeddableInRealLine ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) :=
  propLogic50 _ _ _ fact73 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact436 : ¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) :=
  propLogic50 _ _ _ fact68 («conditional_rule.sum-finite-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact437 : ¬(TopologyByExample.HasCountableDispersionSet ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) :=
  propLogic50 _ _ _ fact74 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact438 : T2Space TopologyByExample.RationalTangentDisc :=
  propLogic4 _ _ fact421 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact439 : T1Space TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact438 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact440 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition441 : Nonempty TopologyByExample.RationalTangentDisc := by
  have h683 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  exact h683
theorem fact442 : ¬(Subsingleton TopologyByExample.RationalTangentDisc) :=
  have _h684 : Nonempty TopologyByExample.RationalTangentDisc := condition441
  propLogic5 _ _ fact440 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact443 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RationalTangentDisc) :=
  propLogic23 _ _ _ _ fact427 fact439 fact442 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact444 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) :=
  propLogic84 _ _ _ fact76 fact443 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact445 : ¬(LocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_locallyCompact
theorem fact446 : ¬(LocallyCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) :=
  propLogic46 _ _ _ fact445 («conditional_rule.sum-locally-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact447 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RationalTangentDisc := TopologyByExample.RationalTangentDisc.locallyArcConnectedSpace
theorem fact448 : LocallyPathConnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic4 _ _ fact447 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact449 : LocallyConnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact448 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact450 : LocallyConnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) :=
  propLogic47 _ _ _ fact82 fact449 («conditional_rule.sum-locally-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact451 : ¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) :=
  propLogic50 _ _ _ fact96 («conditional_rule.sum-punctiform» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact452 : ¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) :=
  propLogic50 _ _ _ fact98 («conditional_rule.sum-scattered» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact453 : TopologicalSpace.SeparableSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) :=
  propLogic47 _ _ _ fact100 fact423 («conditional_rule.sum-separable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact454 : SigmaCompactSpace TopologyByExample.RationalTangentDisc := inferInstance
theorem fact455 : SigmaCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) :=
  propLogic47 _ _ _ fact85 fact454 («conditional_rule.sum-sigma-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact456 : ¬(TotallyDisconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) :=
  propLogic50 _ _ _ fact106 («conditional_rule.sum-totally-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact457 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) :=
  propLogic50 _ _ _ fact95 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact458 : ¬(TotallySeparatedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) :=
  propLogic50 _ _ _ fact108 («conditional_rule.sum-totally-separated» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact459 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) :=
  propLogic50 _ _ _ fact64 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact460 : ¬(ZeroDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) :=
  propLogic50 _ _ _ fact111 («conditional_rule.sum-zero-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
end TopologyByExample.Slices.PolishSpaces.Witnesses.Shared02
