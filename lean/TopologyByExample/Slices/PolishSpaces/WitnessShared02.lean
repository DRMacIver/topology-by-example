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
public import TopologyByExample.Theorems.ArcPathTools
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
  propLogic2 _ _ fact1 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CombSpace)))
theorem fact3 : TopologicalSpace.MetrizableSpace TopologyByExample.CombSpace := TopologyByExample.CombSpace.metrizableSpace
theorem fact4 : RegularSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact3 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CombSpace)))
theorem fact5 : BaireSpace TopologyByExample.CombSpace :=
  propLogic17 _ _ _ fact2 fact4 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.CombSpace)))
theorem fact6 : WeaklyLocallyCompactSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact1 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CombSpace)))
theorem fact7 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CombSpace :=
  propLogic17 _ _ _ fact3 fact6 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.CombSpace)))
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
  propLogic45 _ _ _ fact2 fact13 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.CombSpace)))
theorem fact15 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.CombSpace) := TopologyByExample.PolishSpaces.combSpace_not_homogeneous
theorem fact16 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.CombSpace) :=
  propLogic19 _ _ _ fact11 fact15 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.CombSpace)))
theorem fact17 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.CombSpace) :=
  propLogic90 _ _ _ fact14 fact16 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (TopologyByExample.CombSpace)))
theorem fact18 : SigmaCompactSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact1 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CombSpace)))
theorem fact19 : T2Space TopologyByExample.CombSpace :=
  propLogic2 _ _ fact3 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CombSpace)))
theorem fact20 : T1Space TopologyByExample.CombSpace :=
  propLogic0 _ _ fact19 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CombSpace)))
theorem fact21 : TopologyByExample.HasCountableDispersionSet TopologyByExample.CombSpace := TopologyByExample.PolishSpaces.combSpace_hasCountableDispersionSet
theorem fact22 : TopologyByExample.DimAtMostOneSpace TopologyByExample.CombSpace :=
  propLogic54 _ _ _ _ _ fact18 fact4 fact20 fact21 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.CombSpace)))
theorem fact23 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact22 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.CombSpace)))
theorem fact24 : TopologyByExample.CountableDimensionalSpace TopologyByExample.CombSpace :=
  propLogic7 _ _ _ _ fact23 fact14 fact4 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.CombSpace)))
theorem fact25 : ¬(LocallyConnectedSpace TopologyByExample.CombSpace) := TopologyByExample.CombSpace.not_locallyConnectedSpace
theorem fact26 : ¬(DiscreteTopology TopologyByExample.CombSpace) :=
  propLogic1 _ _ fact25 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.CombSpace)))
theorem fact27 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CombSpace) := TopologyByExample.PolishSpaces.combSpace_not_embeddableInRealLine
theorem fact28 : ¬(Subsingleton TopologyByExample.CombSpace) :=
  propLogic3 _ _ fact26 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.CombSpace)))
theorem fact29 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CombSpace) :=
  propLogic9 _ _ _ _ fact11 fact20 fact28 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.CombSpace)))
theorem fact30 : ¬(LocallyPathConnectedSpace TopologyByExample.CombSpace) :=
  propLogic3 _ _ fact25 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CombSpace)))
theorem fact31 : ¬(IndiscreteTopology TopologyByExample.CombSpace) :=
  propLogic1 _ _ fact30 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.CombSpace)))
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
  have h47 : ¬(∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) := propLogic47 (PreconnectedSpace TopologyByExample.CombSpace) (∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.CombSpace) fact11 fact25 h48
  exact h47
theorem fact33 : LocallyCompactSpace TopologyByExample.CombSpace :=
  propLogic17 _ _ _ fact4 fact6 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.CombSpace)))
theorem fact34 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CombSpace) :=
  propLogic42 _ _ _ _ _ fact19 fact5 fact18 fact12 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (TopologyByExample.CombSpace)))
theorem fact35 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.CombSpace)))
theorem fact36 : ¬(TotallyDisconnectedSpace TopologyByExample.CombSpace) :=
  propLogic11 _ _ _ fact11 fact26 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CombSpace)))
theorem fact37 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.CombSpace) :=
  propLogic20 _ _ _ fact1 fact36 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (TopologyByExample.CombSpace)))
theorem fact38 : ¬(TopologyByExample.RigidSpace TopologyByExample.CombSpace) := TopologyByExample.PolishSpaces.combSpace_not_rigid
theorem fact39 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CombSpace) :=
  propLogic48 _ _ _ fact20 fact36 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.CombSpace)))
theorem fact40 : TopologicalSpace.SeparableSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact14 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CombSpace)))
theorem fact41 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CombSpace) :=
  propLogic19 _ _ _ fact35 fact28 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.CombSpace)))
theorem fact42 : ¬(TotallySeparatedSpace TopologyByExample.CombSpace) :=
  propLogic3 _ _ fact36 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CombSpace)))
theorem fact43 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.CombSpace :=
  propLogic16 _ _ _ _ fact14 fact9 fact24 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.CombSpace)))
theorem fact44 : ¬(ZeroDimensionalSpace TopologyByExample.CombSpace) :=
  propLogic11 _ _ _ fact11 fact31 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CombSpace)))
theorem fact45 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
theorem fact46 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
theorem fact47 : WeaklyLocallyCompactSpace unitInterval :=
  propLogic2 _ _ fact46 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (unitInterval)))
theorem fact48 : TopologicalSpace.IsCompletelyMetrizableSpace unitInterval :=
  propLogic17 _ _ _ fact45 fact47 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (unitInterval)))
theorem fact49 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → unitInterval) :=
  propLogic22 _ _ fact48 («conditional_rule.countable-power-completely-metrizable» (X := (unitInterval)))
theorem fact50 : BaireSpace (ℕ → unitInterval) :=
  propLogic0 _ _ fact49 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → unitInterval)))
theorem fact51 : TopologyByExample.BihomogeneousSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_bihomogeneous
theorem fact52 : CompactSpace (ℕ → unitInterval) :=
  propLogic22 _ _ fact46 («conditional_rule.countable-power-compact» (X := (unitInterval)))
theorem fact53 : TopologicalSpace.MetrizableSpace (ℕ → unitInterval) :=
  propLogic22 _ _ fact45 («conditional_rule.countable-power-metrizable» (X := (unitInterval)))
theorem fact54 : PerfectlyNormalSpace (ℕ → unitInterval) :=
  propLogic2 _ _ fact53 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → unitInterval)))
theorem fact55 : CompletelyNormalSpace (ℕ → unitInterval) :=
  propLogic0 _ _ fact54 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → unitInterval)))
theorem fact56 : TopologyByExample.FixedPointProperty unitInterval := TopologyByExample.PolishSpaces.unitInterval_fixedPointProperty
theorem fact57 : PreconnectedSpace unitInterval :=
  propLogic0 _ _ fact56 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (unitInterval)))
theorem fact58 : PreconnectedSpace (ℕ → unitInterval) :=
  propLogic22 _ _ fact57 («conditional_rule.countable-power-connected» (X := (unitInterval)))
theorem fact59 : ContractibleSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_contractible
theorem fact60 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_countableDenseHomogeneous
theorem fact61 : TopologyByExample.EmbeddableInRealLine unitInterval := TopologyByExample.PolishSpaces.unitInterval_embeddableInRealLine
theorem fact62 : SecondCountableTopology unitInterval :=
  propLogic2 _ _ fact61 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (unitInterval)))
theorem fact63 : SecondCountableTopology (ℕ → unitInterval) :=
  propLogic22 _ _ fact62 («conditional_rule.countable-power-second-countable» (X := (unitInterval)))
theorem fact64 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.not_weaklyInfiniteDimensionalSpace_hilbertCube
theorem fact65 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → unitInterval)) :=
  propLogic39 _ _ _ _ fact63 fact55 fact64 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → unitInterval)))
theorem fact66 : RegularSpace unitInterval :=
  propLogic2 _ _ fact45 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (unitInterval)))
theorem fact67 : RegularSpace (ℕ → unitInterval) :=
  propLogic22 _ _ fact66 («conditional_rule.countable-power-regular» (X := (unitInterval)))
theorem fact68 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → unitInterval)) :=
  propLogic40 _ _ _ _ fact63 fact67 fact65 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (ℕ → unitInterval)))
theorem fact69 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → unitInterval)) :=
  propLogic1 _ _ fact68 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → unitInterval)))
theorem fact70 : ¬(TopologyByExample.AbelianHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_abelian
theorem fact71 : ¬(Subsingleton unitInterval) :=
  propLogic3 _ _ fact70 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (unitInterval)))
theorem fact72 : ¬(DiscreteTopology (ℕ → unitInterval)) :=
  propLogic29 _ _ fact71 («conditional_rule.countable-power-discrete» (X := (unitInterval)))
theorem fact73 : ¬(TopologyByExample.EmbeddableInRealLine (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_embeddableInRealLine
theorem fact74 : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_hasCountableDispersionSet
theorem fact75 : TopologyByExample.HomogeneousSpace (ℕ → unitInterval) :=
  propLogic2 _ _ fact51 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ → unitInterval)))
theorem fact76 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → unitInterval)) :=
  propLogic31 _ _ _ fact75 fact72 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → unitInterval)))
theorem fact77 : ¬(∃ o : LinearOrder (ℕ → unitInterval), @OrderTopology (ℕ → unitInterval) _ o.toPreorder) := TopologyByExample.CompactHausdorff.hilbertCube_not_linearlyOrderable
theorem fact78 : WeaklyLocallyCompactSpace (ℕ → unitInterval) :=
  propLogic24 _ _ fact46 («conditional_rule.countable-power-weakly-locally-compact» (X := (unitInterval)))
theorem fact79 : LocallyCompactSpace (ℕ → unitInterval) :=
  propLogic17 _ _ _ fact67 fact78 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (ℕ → unitInterval)))
theorem fact80 : TopologyByExample.CWComplexSpace unitInterval := TopologyByExample.CWManifolds.unitInterval_cwComplexSpace
theorem fact81 : LocallyConnectedSpace unitInterval :=
  propLogic2 _ _ fact80 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (unitInterval)))
theorem fact82 : LocallyConnectedSpace (ℕ → unitInterval) :=
  propLogic41 _ _ _ fact81 fact57 («conditional_rule.countable-power-locally-connected» (X := (unitInterval)))
theorem fact83 : T2Space unitInterval :=
  propLogic2 _ _ fact45 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
theorem fact84 : T2Space (ℕ → unitInterval) :=
  propLogic22 _ _ fact83 («conditional_rule.countable-power-t2» (X := (unitInterval)))
theorem fact85 : SigmaCompactSpace (ℕ → unitInterval) :=
  propLogic24 _ _ fact46 («conditional_rule.countable-power-sigma-compact» (X := (unitInterval)))
theorem fact86 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → unitInterval)) :=
  propLogic42 _ _ _ _ _ fact84 fact50 fact85 fact59 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (ℕ → unitInterval)))
theorem fact87 : TopologyByExample.ArcConnectedSpace unitInterval := TopologyByExample.arcConnectedSpace_unitInterval
theorem fact88 : TopologyByExample.PathPreconnectedSpace unitInterval :=
  propLogic2 _ _ fact87 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (unitInterval)))
theorem fact89 : TopologyByExample.PathPreconnectedSpace (ℕ → unitInterval) :=
  propLogic22 _ _ fact88 («conditional_rule.countable-power-path-connected» (X := (unitInterval)))
theorem fact90 : TopologyByExample.LocallyArcConnectedSpace unitInterval := TopologyByExample.locallyArcConnectedSpace_unitInterval
theorem fact91 : LocallyPathConnectedSpace unitInterval :=
  propLogic2 _ _ fact90 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (unitInterval)))
theorem fact92 : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous
theorem fact93 : ¬(DiscreteTopology unitInterval) :=
  propLogic3 _ _ fact92 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (unitInterval)))
theorem fact94 : ¬(TopologyByExample.TotallyPathDisconnectedSpace unitInterval) :=
  propLogic5 _ _ _ fact91 fact93 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (unitInterval)))
theorem fact95 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic43 _ _ fact94 («conditional_rule.countable-power-totally-path-disconnected» (X := (unitInterval)))
theorem fact96 : ¬(TopologyByExample.PunctiformSpace (ℕ → unitInterval)) :=
  propLogic1 _ _ fact95 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (ℕ → unitInterval)))
theorem fact97 : ¬(TopologyByExample.RigidSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_rigid
theorem fact98 : ¬(TopologyByExample.ScatteredSpace (ℕ → unitInterval)) :=
  propLogic29 _ _ fact71 («conditional_rule.countable-power-scattered» (X := (unitInterval)))
theorem fact99 : TopologicalSpace.SeparableSpace unitInterval :=
  propLogic44 _ _ fact92 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (unitInterval)) (h1 := h1))
theorem fact100 : TopologicalSpace.SeparableSpace (ℕ → unitInterval) :=
  propLogic22 _ _ fact99 («conditional_rule.countable-power-separable» (X := (unitInterval)))
theorem fact101 : ¬(Subsingleton (ℕ → unitInterval)) :=
  propLogic3 _ _ fact72 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (ℕ → unitInterval)))
theorem fact102 : T1Space unitInterval :=
  propLogic0 _ _ fact83 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (unitInterval)))
theorem fact103 : T1Space (ℕ → unitInterval) :=
  propLogic22 _ _ fact102 («conditional_rule.countable-power-t1» (X := (unitInterval)))
theorem fact104 : ¬(TopologyByExample.PunctiformSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_punctiform
theorem fact105 : ¬(TotallyDisconnectedSpace unitInterval) :=
  propLogic3 _ _ fact104 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (unitInterval)))
theorem fact106 : ¬(TotallyDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic43 _ _ fact105 («conditional_rule.countable-power-totally-disconnected» (X := (unitInterval)))
theorem fact107 : ¬(TotallySeparatedSpace unitInterval) :=
  propLogic3 _ _ fact105 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (unitInterval)))
theorem fact108 : ¬(TotallySeparatedSpace (ℕ → unitInterval)) :=
  propLogic43 _ _ fact107 («conditional_rule.countable-power-totally-separated» (X := (unitInterval)))
theorem fact109 : T0Space unitInterval :=
  propLogic0 _ _ fact102 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (unitInterval)))
theorem fact110 : ¬(ZeroDimensionalSpace unitInterval) :=
  propLogic19 _ _ _ fact109 fact107 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (unitInterval)))
theorem fact111 : ¬(ZeroDimensionalSpace (ℕ → unitInterval)) :=
  propLogic43 _ _ fact110 («conditional_rule.countable-power-zero-dimensional» (X := (unitInterval)))
theorem fact112 : ¬(LocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_locallyCompact
theorem fact113 : ¬(AlexandrovDiscrete TopologyByExample.MetricFan) :=
  propLogic1 _ _ fact112 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.MetricFan)))
theorem fact114 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.MetricFan := TopologyByExample.MetricFan.instAlmostDiscreteSpace
theorem fact115 : ¬(WeaklyLocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.MetricFan.not_weaklyLocallyCompactSpace
theorem fact116 : ¬(CompactSpace TopologyByExample.MetricFan) :=
  propLogic1 _ _ fact115 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.MetricFan)))
theorem fact117 : TopologyByExample.ScatteredSpace TopologyByExample.MetricFan :=
  propLogic2 _ _ fact114 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.MetricFan)))
theorem fact118 : TopologicalSpace.MetrizableSpace TopologyByExample.MetricFan := inferInstance
theorem fact119 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.MetricFan :=
  propLogic23 _ _ _ fact117 fact118 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-completely-metrizable» (X := (TopologyByExample.MetricFan)))
theorem fact120 : CompletelyNormalSpace TopologyByExample.MetricFan :=
  propLogic2 _ _ fact114 (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (TopologyByExample.MetricFan)))
theorem fact121 : Countable TopologyByExample.MetricFan := inferInstance
theorem fact122 : ZeroDimensionalSpace TopologyByExample.MetricFan :=
  propLogic27 _ _ _ fact117 fact118 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.MetricFan)))
theorem fact123 : TopologyByExample.CountableDimensionalSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact122 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (TopologyByExample.MetricFan)))
theorem fact124 : LindelofSpace TopologyByExample.MetricFan :=
  propLogic2 _ _ fact121 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.MetricFan)))
theorem fact125 : TopologyByExample.DimAtMostOneSpace TopologyByExample.MetricFan :=
  propLogic17 _ _ _ fact124 fact122 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.MetricFan)))
theorem fact126 : ¬(DiscreteTopology TopologyByExample.MetricFan) :=
  propLogic1 _ _ fact115 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.MetricFan)))
theorem fact127 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.MetricFan :=
  propLogic2 _ _ fact125 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.MetricFan)))
theorem fact128 : FirstCountableTopology TopologyByExample.MetricFan :=
  propLogic0 _ _ fact118 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.MetricFan)))
theorem fact129 : TopologyByExample.HasCountableDispersionSet TopologyByExample.MetricFan :=
  propLogic2 _ _ fact121 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.MetricFan)))
theorem fact130 : TopologyByExample.HasIsolatedPoint TopologyByExample.MetricFan := TopologyByExample.PolishSpaces.metricFan_hasIsolatedPoint
theorem fact131 : ¬(LocallyConnectedSpace TopologyByExample.MetricFan) :=
  propLogic73 _ _ _ fact122 fact113 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (TopologyByExample.MetricFan)))
theorem fact132 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_nowhereLocallyCompact
theorem fact133 : RegularSpace TopologyByExample.MetricFan :=
  propLogic2 _ _ fact118 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.MetricFan)))
theorem fact134 : ¬(TopologyByExample.RigidSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_rigid
theorem fact135 : SecondCountableTopology TopologyByExample.MetricFan :=
  propLogic15 _ _ _ fact121 fact128 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.MetricFan)))
theorem fact136 : TopologicalSpace.SeparableSpace TopologyByExample.MetricFan :=
  propLogic2 _ _ fact121 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.MetricFan)))
theorem fact137 : SigmaCompactSpace TopologyByExample.MetricFan :=
  propLogic2 _ _ fact121 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.MetricFan)))
theorem fact138 : ¬(Subsingleton TopologyByExample.MetricFan) :=
  propLogic3 _ _ fact126 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.MetricFan)))
theorem fact139 : T2Space TopologyByExample.MetricFan :=
  propLogic2 _ _ fact118 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.MetricFan)))
theorem fact140 : T1Space TopologyByExample.MetricFan :=
  propLogic0 _ _ fact139 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MetricFan)))
theorem fact141 : TotallyDisconnectedSpace TopologyByExample.MetricFan :=
  propLogic15 _ _ _ fact117 fact140 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.MetricFan)))
theorem fact142 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MetricFan :=
  propLogic15 _ _ _ fact121 fact140 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.MetricFan)))
theorem fact143 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.MetricFan :=
  propLogic16 _ _ _ _ fact135 fact120 fact123 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.MetricFan)))
theorem fact144 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.isCompletelyMetrizableSpace
theorem fact145 : BaireSpace TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact144 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact146 : ¬(CompactSpace TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_compactSpace
theorem fact147 : TopologicalSpace.MetrizableSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact144 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact148 : PerfectlyNormalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact147 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact149 : CompletelyNormalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact148 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact150 : ContractibleSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.contractibleSpace
theorem fact151 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact150 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact152 : PreconnectedSpace TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact151 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact153 : SecondCountableTopology TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.secondCountableTopology
theorem fact154 : LindelofSpace TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact153 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact155 : LocallyCompactSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.locallyCompactSpace
theorem fact156 : WeaklyLocallyCompactSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact155 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact157 : SigmaCompactSpace TopologyByExample.OpenRigidDendrite :=
  propLogic45 _ _ _ fact154 fact156 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact158 : RegularSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact147 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact159 : T2Space TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.t2Space
theorem fact160 : T1Space TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact159 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact161 : TopologyByExample.HasCountableDispersionSet TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.hasCountableDispersionSet
theorem fact162 : TopologyByExample.DimAtMostOneSpace TopologyByExample.OpenRigidDendrite :=
  propLogic54 _ _ _ _ _ fact157 fact158 fact160 fact161 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact163 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact162 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact164 : TopologyByExample.CountableDimensionalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic7 _ _ _ _ fact163 fact153 fact158 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.OpenRigidDendrite)))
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
  have h246 : ¬(∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) := propLogic31 (TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) (∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) (SecondCountableTopology TopologyByExample.OpenRigidDendrite) fact153 fact165 h247
  exact h246
theorem fact167 : ¬(DiscreteTopology TopologyByExample.OpenRigidDendrite) :=
  propLogic1 _ _ fact166 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact168 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition169 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h251 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h251
theorem fact170 : ¬(Subsingleton TopologyByExample.OpenRigidDendrite) :=
  have _h252 : Nonempty TopologyByExample.OpenRigidDendrite := condition169
  propLogic3 _ _ fact168 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact171 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.OpenRigidDendrite) :=
  propLogic9 _ _ _ _ fact152 fact160 fact170 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact172 : LocallyConnectedSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.locallyConnectedSpace
theorem fact173 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic42 _ _ _ _ _ fact159 fact145 fact157 fact150 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact174 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic19 _ _ _ fact151 fact170 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact175 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic1 _ _ fact174 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact176 : TopologyByExample.RigidSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.rigidSpace
theorem fact177 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic91 _ _ _ _ fact160 fact176 fact170 (fun _ _ _ ↦ «conditional_rule.scattered-t1-rigid-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact178 : TopologicalSpace.SeparableSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact153 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact179 : ¬(TotallyDisconnectedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic1 _ _ fact174 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact180 : ¬(TotallySeparatedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic3 _ _ fact179 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact181 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic16 _ _ _ _ fact153 fact149 fact164 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact182 : ¬(ZeroDimensionalSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic49 _ _ _ _ fact153 fact160 fact165 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact183 : CompactSpace TopologyByExample.PolCompactum := TopologyByExample.polCompactum_compact
theorem fact184 : TopologicalSpace.MetrizableSpace TopologyByExample.PolCompactum := TopologyByExample.polCompactum_metrizable
theorem fact185 : WeaklyLocallyCompactSpace TopologyByExample.PolCompactum :=
  propLogic2 _ _ fact183 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PolCompactum)))
theorem fact186 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PolCompactum :=
  propLogic17 _ _ _ fact184 fact185 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.PolCompactum)))
theorem fact187 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.PolCompactum) := TopologyByExample.polCompactum_not_countableDenseHomogeneous
theorem fact188 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.PolCompactum) := TopologyByExample.polCompactum_not_countableDimensional
theorem fact189 : TopologicalSpace.SeparableSpace TopologyByExample.PolCompactum :=
  propLogic44 _ _ fact187 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.PolCompactum)) (h1 := h1))
theorem fact190 : SecondCountableTopology TopologyByExample.PolCompactum :=
  propLogic45 _ _ _ fact184 fact189 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.PolCompactum)))
theorem fact191 : RegularSpace TopologyByExample.PolCompactum :=
  propLogic2 _ _ fact184 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PolCompactum)))
theorem fact192 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.PolCompactum) :=
  propLogic40 _ _ _ _ fact190 fact191 fact188 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.PolCompactum)))
theorem fact193 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.PolCompactum) :=
  propLogic1 _ _ fact192 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.PolCompactum)))
theorem fact194 : SigmaCompactSpace TopologyByExample.PolCompactum :=
  propLogic2 _ _ fact183 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.PolCompactum)))
theorem fact195 : T2Space TopologyByExample.PolCompactum :=
  propLogic2 _ _ fact184 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.PolCompactum)))
theorem fact196 : T1Space TopologyByExample.PolCompactum :=
  propLogic0 _ _ fact195 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.PolCompactum)))
theorem fact197 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.PolCompactum) :=
  propLogic92 _ _ _ _ _ fact194 fact191 fact196 fact193 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.PolCompactum)))
theorem fact198 : TopologyByExample.HasIsolatedPoint TopologyByExample.PolCompactum := TopologyByExample.polCompactum_hasIsolatedPoint
theorem fact199 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.PolCompactum := TopologyByExample.polCompactum_weaklyInfiniteDimensional
theorem fact200 : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem fact201 : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem fact202 : TopologyByExample.BihomogeneousSpace ℝ :=
  propLogic2 _ _ fact200 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ)))
theorem fact203 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact204 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact205 : ∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder := TopologyByExample.PolishSpaces.realLine_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact206 : CompletelyNormalSpace ℝ := by
  first
  | infer_instance
  |
    have h298 : (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (CompletelyNormalSpace ℝ) := by
      clear * -
      let X : Type _ := ℝ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℝ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℝ)
    have h297 : CompletelyNormalSpace ℝ := propLogic0 (CompletelyNormalSpace ℝ) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) fact205 h298
    exact h297
theorem fact207 : TopologyByExample.RealcompactSpace ℝ := inferInstance
theorem fact208 : CompletelyRegularSpace ℝ :=
  propLogic0 _ _ fact207 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (ℝ)))
theorem fact209 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact210 : PreconnectedSpace ℝ :=
  propLogic0 _ _ fact209 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact211 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact212 : TopologyByExample.CountableDimensionalSpace ℝ :=
  propLogic0 _ _ fact211 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℝ)))
theorem fact213 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact214 : TopologyByExample.DimAtMostOneSpace ℝ :=
  propLogic0 _ _ fact211 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℝ)))
theorem fact215 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition216 : Nonempty ℝ := by
  have h309 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h309
theorem fact217 : ¬(Subsingleton ℝ) :=
  have _h310 : Nonempty ℝ := condition216
  propLogic3 _ _ fact215 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact218 : ¬(DiscreteTopology ℝ) :=
  propLogic47 _ _ _ fact210 fact217 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact219 : TopologyByExample.FiniteDimensionalSpace ℝ :=
  propLogic2 _ _ fact214 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℝ)))
theorem fact220 : TopologyByExample.HasCountableDispersionSet ℝ :=
  propLogic2 _ _ fact211 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℝ)))
theorem fact221 : TopologyByExample.HomogeneousSpace ℝ :=
  propLogic2 _ _ fact202 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ)))
theorem fact222 : ¬(TopologyByExample.HasIsolatedPoint ℝ) :=
  propLogic31 _ _ _ fact221 fact218 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℝ)))
theorem fact223 : ¬(IndiscreteTopology ℝ) :=
  propLogic3 _ _ fact203 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact224 : LocallyCompactSpace ℝ :=
  propLogic15 _ _ _ fact210 fact211 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (ℝ)))
theorem fact225 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact226 : LocallyConnectedSpace ℝ :=
  propLogic0 _ _ fact225 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact227 : TopologicalSpace.MetrizableSpace ℝ :=
  propLogic2 _ _ fact204 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (ℝ)))
theorem fact228 : ¬(TopologyByExample.NowhereLocallyCompactSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_nowhereLocallyCompact
theorem fact229 : ¬(TopologyByExample.PunctiformSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_punctiform
theorem fact230 : RegularSpace ℝ :=
  propLogic2 _ _ fact208 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℝ)))
theorem fact231 : ¬(TopologyByExample.RigidSpace ℝ) :=
  propLogic93 _ _ _ fact211 fact229 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (ℝ)) (h2 := h2))
theorem fact232 : ¬(TopologyByExample.ScatteredSpace ℝ) :=
  propLogic20 _ _ _ fact201 fact217 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (ℝ)))
theorem fact233 : SecondCountableTopology ℝ :=
  propLogic2 _ _ fact211 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact234 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic2 _ _ fact233 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (ℝ)))
theorem fact235 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact236 : SigmaCompactSpace ℝ :=
  propLogic0 _ _ fact235 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact237 : T2Space ℝ :=
  propLogic2 _ _ fact213 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact238 : T1Space ℝ :=
  propLogic0 _ _ fact237 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact239 : ¬(TotallyDisconnectedSpace ℝ) :=
  propLogic3 _ _ fact229 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℝ)))
theorem fact240 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ) :=
  propLogic19 _ _ _ fact209 fact217 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (ℝ)))
theorem fact241 : ¬(TotallySeparatedSpace ℝ) :=
  propLogic3 _ _ fact239 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℝ)))
theorem fact242 : TopologyByExample.WeaklyInfiniteDimensionalSpace ℝ :=
  propLogic16 _ _ _ _ fact233 fact206 fact212 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℝ)))
theorem fact243 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic11 _ _ _ fact210 fact223 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact244 : ¬(CompactSpace (ℕ → ℝ)) :=
  propLogic94 _ _ fact203 («conditional_rule.countable-power-compact» (X := (ℝ)))
theorem fact245 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → ℝ)) := TopologyByExample.HomeoGroups.realPower_not_compactOpenHomeoGroup
theorem fact246 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℝ) :=
  propLogic72 _ _ fact204 («conditional_rule.countable-power-completely-metrizable» (X := (ℝ)))
theorem fact247 : TopologicalSpace.MetrizableSpace (ℕ → ℝ) :=
  propLogic72 _ _ fact227 («conditional_rule.countable-power-metrizable» (X := (ℝ)))
theorem fact248 : PerfectlyNormalSpace (ℕ → ℝ) :=
  propLogic2 _ _ fact247 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → ℝ)))
theorem fact249 : CompletelyNormalSpace (ℕ → ℝ) :=
  propLogic0 _ _ fact248 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → ℝ)))
theorem fact250 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℝ) := TopologyByExample.PolishSpaces.realPower_countableDenseHomogeneous
theorem fact251 : SecondCountableTopology (ℕ → ℝ) :=
  propLogic72 _ _ fact233 («conditional_rule.countable-power-second-countable» (X := (ℝ)))
theorem fact252 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℝ)) := TopologyByExample.PolishSpaces.not_weaklyInfiniteDimensionalSpace_realPower
theorem fact253 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → ℝ)) :=
  propLogic39 _ _ _ _ fact251 fact249 fact252 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → ℝ)))
theorem fact254 : RegularSpace (ℕ → ℝ) :=
  propLogic72 _ _ fact230 («conditional_rule.countable-power-regular» (X := (ℝ)))
theorem fact255 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → ℝ)) :=
  propLogic40 _ _ _ _ fact251 fact254 fact253 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (ℕ → ℝ)))
theorem fact256 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → ℝ)) :=
  propLogic1 _ _ fact255 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → ℝ)))
theorem fact257 : ¬(DiscreteTopology (ℕ → ℝ)) :=
  propLogic29 _ _ fact217 («conditional_rule.countable-power-discrete» (X := (ℝ)))
theorem fact258 : ¬(TopologyByExample.EmbeddableInRealLine (ℕ → ℝ)) := TopologyByExample.PolishSpaces.realPower_not_embeddableInRealLine
theorem fact259 : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → ℝ)) := TopologyByExample.PolishSpaces.realPower_not_hasCountableDispersionSet
theorem fact260 : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℝ) := TopologyByExample.PolishSpaces.realPower_nowhereLocallyCompact
theorem fact261 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → ℝ)) :=
  propLogic81 _ _ fact260 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ → ℝ)))
theorem fact262 : ¬(WeaklyLocallyCompactSpace (ℕ → ℝ)) :=
  propLogic82 _ _ fact203 («conditional_rule.countable-power-weakly-locally-compact» (X := (ℝ)))
theorem fact263 : ¬(LocallyCompactSpace (ℕ → ℝ)) :=
  propLogic1 _ _ fact262 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℕ → ℝ)))
theorem fact264 : LocallyConnectedSpace (ℕ → ℝ) :=
  propLogic95 _ _ _ fact226 fact210 («conditional_rule.countable-power-locally-connected» (X := (ℝ)))
theorem fact265 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → ℝ)) :=
  propLogic94 _ _ fact240 («conditional_rule.countable-power-totally-path-disconnected» (X := (ℝ)))
theorem fact266 : ¬(TopologyByExample.PunctiformSpace (ℕ → ℝ)) :=
  propLogic1 _ _ fact265 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (ℕ → ℝ)))
theorem fact267 : ¬(TopologyByExample.RigidSpace (ℕ → ℝ)) :=
  propLogic3 _ _ fact245 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (ℕ → ℝ)))
theorem fact268 : ¬(TopologyByExample.ScatteredSpace (ℕ → ℝ)) :=
  propLogic29 _ _ fact217 («conditional_rule.countable-power-scattered» (X := (ℝ)))
theorem fact269 : TopologicalSpace.SeparableSpace (ℕ → ℝ) :=
  propLogic72 _ _ fact234 («conditional_rule.countable-power-separable» (X := (ℝ)))
theorem fact270 : ¬(SigmaCompactSpace (ℕ → ℝ)) :=
  propLogic82 _ _ fact203 («conditional_rule.countable-power-sigma-compact» (X := (ℝ)))
theorem fact271 : ¬(TotallyDisconnectedSpace (ℕ → ℝ)) :=
  propLogic94 _ _ fact239 («conditional_rule.countable-power-totally-disconnected» (X := (ℝ)))
theorem fact272 : ¬(TotallySeparatedSpace (ℕ → ℝ)) :=
  propLogic94 _ _ fact241 («conditional_rule.countable-power-totally-separated» (X := (ℝ)))
theorem fact273 : ¬(ZeroDimensionalSpace (ℕ → ℝ)) :=
  propLogic94 _ _ fact243 («conditional_rule.countable-power-zero-dimensional» (X := (ℝ)))
theorem fact274 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact275 : ¬(Finite ℕ) :=
  have h407 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h407
  (by
    let X := ℕ
    let h_infinite := h407
    exact (Infinite.not_finite))
theorem fact276 : ¬(CompactSpace ℕ) :=
  propLogic8 _ _ _ fact274 fact275 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact277 : ¬(CompactSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic21 _ _ _ fact276 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact278 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact279 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic0 _ _ fact278 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem fact280 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic22 _ _ fact279 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
theorem fact281 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogic0 _ _ fact274 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
theorem fact282 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic56 _ _ _ fact280 fact281 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition283 : Nonempty (ℕ → Bool) := by
  have h420 : Nonempty (ℕ → Bool) := inferInstance
  exact h420
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition284 : Nonempty ℕ := by
  have h423 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h423
  have h422 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h423
    exact (inferInstance))
  exact h422
theorem fact285 : ¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  have _h421 : Nonempty (ℕ → Bool) := condition283
  have _h424 : Nonempty ℕ := condition284
  propLogic96 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact286 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  have _h428 : Nonempty (ℕ → Bool) := condition283
  have _h429 : Nonempty ℕ := condition284
  propLogic96 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact287 : ¬(ContractibleSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic1 _ _ fact286 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → Bool) ⊕ (ℕ))))
theorem fact288 : Finite Bool :=
  have h437 : Finite Bool := inferInstance
  let : Finite Bool := h437
  (by
    let X := Bool
    let h_finite := h437
    exact (inferInstance))
theorem fact289 : CompactSpace Bool :=
  propLogic0 _ _ fact288 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact290 : CompactSpace (ℕ → Bool) :=
  propLogic22 _ _ fact289 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact291 : ZeroDimensionalSpace Bool :=
  propLogic2 _ _ fact278 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact292 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic22 _ _ fact291 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact293 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact294 : SecondCountableTopology Bool :=
  propLogic2 _ _ fact293 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact295 : SecondCountableTopology (ℕ → Bool) :=
  propLogic22 _ _ fact294 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact296 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic2 _ _ fact278 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact297 : T2Space Bool :=
  propLogic2 _ _ fact296 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact298 : T1Space Bool :=
  propLogic0 _ _ fact297 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact299 : T1Space (ℕ → Bool) :=
  propLogic22 _ _ fact298 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact300 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact301 : TopologyByExample.BihomogeneousSpace Bool :=
  propLogic2 _ _ fact300 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Bool)))
theorem fact302 : TopologyByExample.HomogeneousSpace Bool :=
  propLogic2 _ _ fact301 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Bool)))
theorem fact303 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic2 _ _ fact302 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
theorem fact304 : ¬(Subsingleton Bool) :=
  have h465 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h465
  (by
    let X := Bool
    let h_nontrivial := h465
    exact (not_subsingleton X))
theorem fact305 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic29 _ _ fact304 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact306 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic31 _ _ _ fact303 fact305 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
theorem fact307 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) :=
  have _h468 : Nonempty (ℕ → Bool) := condition283
  propLogic83 _ _ _ _ _ _ fact290 fact292 fact295 fact299 fact306 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (ℕ → Bool)) (h5 := h5))
theorem fact308 : TopologyByExample.CountableDenseHomogeneousSpace ℕ :=
  propLogic0 _ _ fact274 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (ℕ)))
theorem fact309 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic23 _ _ _ fact307 fact308 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact310 : ¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic32 _ _ _ fact305 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact311 : ¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic3 _ _ fact285 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → Bool) ⊕ (ℕ))))
theorem fact312 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic2 _ _ fact274 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact313 : TopologyByExample.AdmitsTopologicalGroupStructure ℕ := TopologyByExample.PolishSpaces.nat_admitsTopologicalGroupStructure
theorem fact314 : TopologyByExample.HasIsolatedPoint ℕ :=
  propLogic58 _ _ _ fact312 fact313 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (ℕ)) (h2 := h2))
theorem fact315 : TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic59 _ _ _ fact314 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact316 : RegularSpace Bool :=
  propLogic2 _ _ fact296 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Bool)))
theorem fact317 : RegularSpace (ℕ → Bool) :=
  propLogic22 _ _ fact316 («conditional_rule.countable-power-regular» (X := (Bool)))
theorem fact318 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic24 _ _ fact289 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
theorem fact319 : LocallyCompactSpace (ℕ → Bool) :=
  propLogic17 _ _ _ fact317 fact318 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (ℕ → Bool)))
theorem fact320 : LocallyConnectedSpace ℕ :=
  propLogic2 _ _ fact274 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact321 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact322 : LocallyCompactSpace ℕ :=
  propLogic13 _ _ _ fact320 fact321 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (ℕ)))
theorem fact323 : LocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic56 _ _ _ fact319 fact322 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact324 : ¬(PreconnectedSpace Bool) :=
  propLogic8 _ _ _ fact278 fact304 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact325 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic33 _ _ _ fact324 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
theorem fact326 : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic32 _ _ _ fact325 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact327 : T2Space (ℕ → Bool) :=
  propLogic22 _ _ fact297 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact328 : BaireSpace (ℕ → Bool) :=
  propLogic0 _ _ fact280 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → Bool)))
theorem fact329 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic24 _ _ fact289 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
theorem fact330 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
theorem fact331 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → Bool)) :=
  propLogic34 _ _ _ _ _ fact327 fact328 fact329 fact330 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-groupable» (X := (ℕ → Bool)))
theorem fact332 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic32 _ _ _ fact331 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact333 : SecondCountableTopology ℕ :=
  propLogic2 _ _ fact321 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact334 : SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic56 _ _ _ fact295 fact333 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact335 : TopologicalSpace.SeparableSpace Bool :=
  propLogic2 _ _ fact294 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact336 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic22 _ _ fact335 («conditional_rule.countable-power-separable» (X := (Bool)))
theorem fact337 : Countable ℕ :=
  have h524 : Countable ℕ := inferInstance
  let : Countable ℕ := h524
  (by
    let X := ℕ
    let h_countable := h524
    exact (inferInstance))
theorem fact338 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic2 _ _ fact337 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact339 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic56 _ _ _ fact336 fact338 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact340 : SigmaCompactSpace ℕ :=
  propLogic2 _ _ fact337 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ)))
theorem fact341 : SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic56 _ _ _ fact329 fact340 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact342 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic2 _ _ fact274 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact343 : T2Space ℕ :=
  propLogic2 _ _ fact342 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact344 : T1Space ℕ :=
  propLogic0 _ _ fact343 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact345 : T1Space ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic56 _ _ _ fact299 fact344 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact346 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic0 _ _ fact278 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact347 : TotallyDisconnectedSpace Bool :=
  propLogic38 _ _ _ _ fact289 fact293 fact346 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact348 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic22 _ _ fact347 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
theorem fact349 : ZeroDimensionalSpace ℕ :=
  propLogic2 _ _ fact274 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact350 : T0Space ℕ :=
  propLogic2 _ _ fact312 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact351 : TotallySeparatedSpace ℕ :=
  propLogic13 _ _ _ fact349 fact350 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem fact352 : TotallyDisconnectedSpace ℕ :=
  propLogic0 _ _ fact351 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem fact353 : TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic56 _ _ _ fact348 fact352 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact354 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact355 : CompactSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic65 _ _ _ fact354 fact290 («conditional_rule.sum-compact» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact356 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem fact357 : WeaklyLocallyCompactSpace Circle :=
  propLogic2 _ _ fact354 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Circle)))
theorem fact358 : TopologicalSpace.IsCompletelyMetrizableSpace Circle :=
  propLogic17 _ _ _ fact356 fact357 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (Circle)))
theorem fact359 : TopologicalSpace.IsCompletelyMetrizableSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic65 _ _ _ fact358 fact280 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact360 : TopologyByExample.CountableDenseHomogeneousSpace Circle := TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous
theorem fact361 : TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic17 _ _ _ fact360 fact307 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact362 : TopologyByExample.DimAtMostOneSpace Circle := TopologyByExample.CWManifolds.circle_dimAtMostOne
theorem fact363 : TopologyByExample.FiniteDimensionalSpace Circle :=
  propLogic2 _ _ fact362 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Circle)))
theorem fact364 : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
theorem fact365 : TopologicalSpace.SeparableSpace Circle :=
  propLogic27 _ _ _ fact364 fact354 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (Circle)))
theorem fact366 : SecondCountableTopology Circle :=
  propLogic45 _ _ _ fact356 fact365 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (Circle)))
theorem fact367 : RegularSpace Circle :=
  propLogic2 _ _ fact356 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Circle)))
theorem fact368 : TopologyByExample.CountableDimensionalSpace Circle :=
  propLogic7 _ _ _ _ fact363 fact366 fact367 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (Circle)))
theorem fact369 : TopologyByExample.EmbeddableInRealLine (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_embeddableInRealLine
theorem fact370 : TopologyByExample.CountableDimensionalSpace (ℕ → Bool) :=
  propLogic0 _ _ fact369 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ → Bool)))
theorem fact371 : TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic65 _ _ _ fact368 fact370 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact372 : TopologyByExample.DimAtMostOneSpace (ℕ → Bool) :=
  propLogic0 _ _ fact369 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ → Bool)))
theorem fact373 : TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic65 _ _ _ fact362 fact372 («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact374 : ¬(DiscreteTopology ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic60 _ _ _ fact305 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact375 : ¬(TopologyByExample.EmbeddableInRealLine Circle) := TopologyByExample.PolishSpaces.circle_not_embeddableInRealLine
theorem fact376 : ¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic69 _ _ _ fact375 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact377 : TopologyByExample.FiniteDimensionalSpace (ℕ → Bool) :=
  propLogic2 _ _ fact372 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → Bool)))
theorem fact378 : TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic65 _ _ _ fact363 fact377 («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact379 : TopologyByExample.HasCountableDispersionSet Circle := TopologyByExample.PolishSpaces.circle_hasCountableDispersionSet
theorem fact380 : TopologyByExample.HasCountableDispersionSet (ℕ → Bool) :=
  propLogic2 _ _ fact369 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℕ → Bool)))
theorem fact381 : TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic65 _ _ _ fact379 fact380 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact382 : TopologyByExample.AdmitsTopologicalGroupStructure Circle := TopologyByExample.PolishSpaces.circle_admitsTopologicalGroupStructure
theorem fact383 : TopologyByExample.BihomogeneousSpace Circle :=
  propLogic2 _ _ fact382 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Circle)))
theorem fact384 : TopologyByExample.HomogeneousSpace Circle :=
  propLogic2 _ _ fact383 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Circle)))
theorem fact385 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
theorem fact386 : ¬(DiscreteTopology Circle) :=
  propLogic1 _ _ fact385 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (Circle)))
theorem fact387 : ¬(TopologyByExample.HasIsolatedPoint Circle) :=
  propLogic31 _ _ _ fact384 fact386 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (Circle)))
theorem fact388 : ¬(TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic97 _ _ _ fact387 fact306 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact389 : ¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ → Bool)), @OrderTopology ((Circle) ⊕ (ℕ → Bool)) _ o.toPreorder) :=
  propLogic98 _ _ _ _ _ fact354 fact290 fact385 («conditional_rule.sum-linearly-orderable-compact» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact390 : LocallyCompactSpace Circle :=
  propLogic27 _ _ _ fact364 fact354 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (Circle)))
theorem fact391 : LocallyCompactSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic65 _ _ _ fact390 fact319 («conditional_rule.sum-locally-compact» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact392 : ¬(LocallyConnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic60 _ _ _ fact325 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact393 : ¬(TopologyByExample.PunctiformSpace Circle) := TopologyByExample.PolishSpaces.circle_not_punctiform
theorem fact394 : ¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic69 _ _ _ fact393 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact395 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic29 _ _ fact304 («conditional_rule.countable-power-scattered» (X := (Bool)))
theorem fact396 : ¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic60 _ _ _ fact395 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact397 : SecondCountableTopology ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic65 _ _ _ fact366 fact295 («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact398 : TopologicalSpace.SeparableSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic65 _ _ _ fact365 fact336 («conditional_rule.sum-separable» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact399 : SigmaCompactSpace Circle :=
  propLogic2 _ _ fact354 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Circle)))
theorem fact400 : SigmaCompactSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic65 _ _ _ fact399 fact329 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact401 : T2Space Circle :=
  propLogic2 _ _ fact356 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem fact402 : T1Space Circle :=
  propLogic0 _ _ fact401 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
theorem fact403 : T1Space ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic65 _ _ _ fact402 fact299 («conditional_rule.sum-t1» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact404 : ¬(TotallyDisconnectedSpace Circle) :=
  propLogic3 _ _ fact393 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (Circle)))
theorem fact405 : ¬(TotallyDisconnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic69 _ _ _ fact404 («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact406 : TopologyByExample.LocallyArcConnectedSpace Circle := TopologyByExample.locallyArcConnectedSpace_circle
theorem fact407 : LocallyPathConnectedSpace Circle :=
  propLogic2 _ _ fact406 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Circle)))
theorem fact408 : ¬(TopologyByExample.TotallyPathDisconnectedSpace Circle) :=
  propLogic5 _ _ _ fact407 fact386 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (Circle)))
theorem fact409 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic69 _ _ _ fact408 («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact410 : ¬(TotallySeparatedSpace Circle) :=
  propLogic3 _ _ fact404 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Circle)))
theorem fact411 : ¬(TotallySeparatedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic69 _ _ _ fact410 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact412 : PerfectlyNormalSpace Circle :=
  propLogic2 _ _ fact356 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (Circle)))
theorem fact413 : CompletelyNormalSpace Circle :=
  propLogic0 _ _ fact412 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Circle)))
theorem fact414 : TopologyByExample.WeaklyInfiniteDimensionalSpace Circle :=
  propLogic16 _ _ _ _ fact366 fact413 fact368 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (Circle)))
theorem fact415 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact416 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h656 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * -
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h655 : CompletelyNormalSpace (ℕ → Bool) := propLogic0 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact415 h656
    exact h655
theorem fact417 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → Bool) :=
  propLogic16 _ _ _ _ fact295 fact416 fact370 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → Bool)))
theorem fact418 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic65 _ _ _ fact414 fact417 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact419 : ¬(ZeroDimensionalSpace Circle) :=
  propLogic85 _ _ _ _ _ fact354 fact401 fact356 fact385 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (Circle)))
theorem fact420 : ¬(ZeroDimensionalSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic69 _ _ _ fact419 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact421 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.RationalTangentDisc.not_weaklyLocallyCompactSpace
theorem fact422 : ¬(CompactSpace TopologyByExample.RationalTangentDisc) :=
  propLogic1 _ _ fact421 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact423 : ¬(CompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) :=
  propLogic21 _ _ _ fact422 («conditional_rule.sum-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact424 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RationalTangentDisc := TopologyByExample.RationalTangentDisc.isCompletelyMetrizableSpace
theorem fact425 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) :=
  propLogic56 _ _ _ fact49 fact424 («conditional_rule.sum-completely-metrizable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact426 : TopologicalSpace.MetrizableSpace TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact424 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact427 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_countableDenseHomogeneous
theorem fact428 : TopologicalSpace.SeparableSpace TopologyByExample.RationalTangentDisc :=
  propLogic44 _ _ fact427 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.RationalTangentDisc)) (h1 := h1))
theorem fact429 : SecondCountableTopology TopologyByExample.RationalTangentDisc :=
  propLogic45 _ _ _ fact426 fact428 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact430 : SecondCountableTopology ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) :=
  propLogic56 _ _ _ fact63 fact429 («conditional_rule.sum-second-countable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact431 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RationalTangentDisc := inferInstance
theorem fact432 : PreconnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact431 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact433 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_homogeneous
theorem fact434 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.RationalTangentDisc) :=
  propLogic19 _ _ _ fact432 fact433 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact435 : ¬(TopologyByExample.OpenOrbitsSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) :=
  propLogic21 _ _ _ fact434 («conditional_rule.sum-open-orbits» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact436 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) :=
  propLogic90 _ _ _ fact430 fact435 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))))
theorem fact437 : ¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) :=
  propLogic32 _ _ _ fact65 («conditional_rule.sum-countable-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact438 : ¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) :=
  propLogic32 _ _ _ fact69 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact439 : ¬(DiscreteTopology ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) :=
  propLogic32 _ _ _ fact72 («conditional_rule.sum-discrete» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact440 : ¬(TopologyByExample.EmbeddableInRealLine ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) :=
  propLogic32 _ _ _ fact73 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact441 : ¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) :=
  propLogic32 _ _ _ fact68 («conditional_rule.sum-finite-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact442 : ¬(TopologyByExample.HasCountableDispersionSet ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) :=
  propLogic32 _ _ _ fact74 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact443 : T2Space TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact426 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact444 : T1Space TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact443 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact445 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition446 : Nonempty TopologyByExample.RationalTangentDisc := by
  have h704 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  exact h704
theorem fact447 : ¬(Subsingleton TopologyByExample.RationalTangentDisc) :=
  have _h705 : Nonempty TopologyByExample.RationalTangentDisc := condition446
  propLogic3 _ _ fact445 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact448 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RationalTangentDisc) :=
  propLogic9 _ _ _ _ fact432 fact444 fact447 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact449 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) :=
  propLogic35 _ _ _ fact76 fact448 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact450 : ¬(LocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_locallyCompact
theorem fact451 : ¬(LocallyCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) :=
  propLogic21 _ _ _ fact450 («conditional_rule.sum-locally-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact452 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RationalTangentDisc := TopologyByExample.RationalTangentDisc.locallyArcConnectedSpace
theorem fact453 : LocallyPathConnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact452 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact454 : LocallyConnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact453 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact455 : LocallyConnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) :=
  propLogic56 _ _ _ fact82 fact454 («conditional_rule.sum-locally-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact456 : ¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) :=
  propLogic32 _ _ _ fact96 («conditional_rule.sum-punctiform» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact457 : ¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) :=
  propLogic32 _ _ _ fact98 («conditional_rule.sum-scattered» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact458 : TopologicalSpace.SeparableSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) :=
  propLogic56 _ _ _ fact100 fact428 («conditional_rule.sum-separable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact459 : SigmaCompactSpace TopologyByExample.RationalTangentDisc := inferInstance
theorem fact460 : SigmaCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) :=
  propLogic56 _ _ _ fact85 fact459 («conditional_rule.sum-sigma-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact461 : ¬(TotallyDisconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) :=
  propLogic32 _ _ _ fact106 («conditional_rule.sum-totally-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact462 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) :=
  propLogic32 _ _ _ fact95 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact463 : ¬(TotallySeparatedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) :=
  propLogic32 _ _ _ fact108 («conditional_rule.sum-totally-separated» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact464 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) :=
  propLogic32 _ _ _ fact64 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact465 : ¬(ZeroDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) :=
  propLogic32 _ _ _ fact111 («conditional_rule.sum-zero-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
end TopologyByExample.Slices.PolishSpaces.Witnesses.Shared02
