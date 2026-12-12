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
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.RationalTangentDisc
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealProjectivePlane
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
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
import TopologyByExample.Theorems.KappaDowker.Basic
import TopologyByExample.Theorems.KappaDowker.Cardinals
import TopologyByExample.Theorems.KappaDowker.Normal
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.ManifoldArcs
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
public import TopologyByExample.Theorems.PolishSpacesSphereRP2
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
public import TopologyByExample.Theorems.UniqueSequentialLimits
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
theorem fact0 : TopologyByExample.ArcConnectedSpace TopologyByExample.CombSpace := TopologyByExample.CombSpace.arcConnectedSpace
theorem fact1 : CompactSpace TopologyByExample.CombSpace := TopologyByExample.CombSpace.instCompactSpace
theorem fact2 : CountablyCompactSpace TopologyByExample.CombSpace :=
  propLogic6 _ _ fact1 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CombSpace)))
theorem fact3 : TopologicalSpace.MetrizableSpace TopologyByExample.CombSpace := TopologyByExample.CombSpace.metrizableSpace
theorem fact4 : RegularSpace TopologyByExample.CombSpace :=
  propLogic6 _ _ fact3 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CombSpace)))
theorem fact5 : BaireSpace TopologyByExample.CombSpace :=
  propLogic21 _ _ _ fact2 fact4 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.CombSpace)))
theorem fact6 : WeaklyLocallyCompactSpace TopologyByExample.CombSpace :=
  propLogic6 _ _ fact1 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CombSpace)))
theorem fact7 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CombSpace :=
  propLogic21 _ _ _ fact3 fact6 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.CombSpace)))
theorem fact8 : TopologyByExample.FixedPointProperty TopologyByExample.CombSpace := TopologyByExample.PolishSpaces.combSpace_fixedPointProperty
theorem fact9 : PreconnectedSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact8 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.CombSpace)))
theorem fact10 : ContractibleSpace TopologyByExample.CombSpace := TopologyByExample.PolishSpaces.combSpace_contractible
theorem fact11 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.CombSpace :=
  propLogic6 _ _ fact3 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.CombSpace)))
theorem fact12 : SecondCountableTopology TopologyByExample.CombSpace :=
  propLogic23 _ _ _ fact2 fact11 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.CombSpace)))
theorem fact13 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.CombSpace) := TopologyByExample.PolishSpaces.combSpace_not_homogeneous
theorem fact14 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.CombSpace) :=
  propLogic47 _ _ _ fact9 fact13 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.CombSpace)))
theorem fact15 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.CombSpace) :=
  propLogic39 _ _ _ fact12 fact14 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (TopologyByExample.CombSpace)))
theorem fact16 : SigmaCompactSpace TopologyByExample.CombSpace :=
  propLogic6 _ _ fact1 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CombSpace)))
theorem fact17 : T2Space TopologyByExample.CombSpace :=
  propLogic6 _ _ fact3 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CombSpace)))
theorem fact18 : T1Space TopologyByExample.CombSpace :=
  propLogic0 _ _ fact17 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CombSpace)))
theorem fact19 : TopologyByExample.HasCountableDispersionSet TopologyByExample.CombSpace := TopologyByExample.PolishSpaces.combSpace_hasCountableDispersionSet
theorem fact20 : TopologyByExample.DimAtMostOneSpace TopologyByExample.CombSpace :=
  propLogic72 _ _ _ _ _ fact16 fact4 fact18 fact19 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.CombSpace)))
theorem fact21 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.CombSpace :=
  propLogic6 _ _ fact20 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.CombSpace)))
theorem fact22 : TopologyByExample.CountableDimensionalSpace TopologyByExample.CombSpace :=
  propLogic37 _ _ _ _ fact21 fact12 fact4 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.CombSpace)))
theorem fact23 : PerfectlyNormalSpace TopologyByExample.CombSpace :=
  propLogic6 _ _ fact3 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CombSpace)))
theorem fact24 : TopologyByExample.CountablyParacompactSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact23 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.CombSpace)))
theorem fact25 : ¬(LocallyConnectedSpace TopologyByExample.CombSpace) := TopologyByExample.CombSpace.not_locallyConnectedSpace
theorem fact26 : ¬(DiscreteTopology TopologyByExample.CombSpace) :=
  propLogic5 _ _ fact25 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.CombSpace)))
theorem fact27 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CombSpace) := TopologyByExample.PolishSpaces.combSpace_not_embeddableInRealLine
theorem fact28 : ¬(Subsingleton TopologyByExample.CombSpace) :=
  propLogic4 _ _ fact26 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.CombSpace)))
theorem fact29 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CombSpace) :=
  propLogic42 _ _ _ _ fact9 fact18 fact28 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.CombSpace)))
theorem fact30 : ¬(LocallyPathConnectedSpace TopologyByExample.CombSpace) :=
  propLogic4 _ _ fact25 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CombSpace)))
theorem fact31 : ¬(IndiscreteTopology TopologyByExample.CombSpace) :=
  propLogic5 _ _ fact30 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.CombSpace)))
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
  have h47 : ¬(∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) := propLogic75 (PreconnectedSpace TopologyByExample.CombSpace) (∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.CombSpace) fact9 fact25 h48
  exact h47
theorem fact33 : LocallyCompactSpace TopologyByExample.CombSpace :=
  propLogic21 _ _ _ fact4 fact6 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.CombSpace)))
theorem fact34 : NormalSpace TopologyByExample.CombSpace :=
  propLogic23 _ _ _ fact1 fact17 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.CombSpace)))
theorem fact35 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CombSpace) :=
  propLogic38 _ _ _ _ _ fact17 fact5 fact16 fact10 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (TopologyByExample.CombSpace)))
theorem fact36 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CombSpace :=
  propLogic6 _ _ fact0 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.CombSpace)))
theorem fact37 : ¬(TotallyDisconnectedSpace TopologyByExample.CombSpace) :=
  propLogic73 _ _ _ fact9 fact26 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CombSpace)))
theorem fact38 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.CombSpace) :=
  propLogic10 _ _ _ fact1 fact37 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (TopologyByExample.CombSpace)))
theorem fact39 : ¬(TopologyByExample.RigidSpace TopologyByExample.CombSpace) := TopologyByExample.PolishSpaces.combSpace_not_rigid
theorem fact40 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CombSpace) :=
  propLogic40 _ _ _ fact18 fact37 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.CombSpace)))
theorem fact41 : TopologicalSpace.SeparableSpace TopologyByExample.CombSpace :=
  propLogic6 _ _ fact12 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CombSpace)))
theorem fact42 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CombSpace) :=
  propLogic47 _ _ _ fact36 fact28 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.CombSpace)))
theorem fact43 : ¬(TotallySeparatedSpace TopologyByExample.CombSpace) :=
  propLogic4 _ _ fact37 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CombSpace)))
theorem fact44 : ¬(ZeroDimensionalSpace TopologyByExample.CombSpace) :=
  propLogic73 _ _ _ fact9 fact31 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CombSpace)))
theorem fact45 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CompactCubes := TopologyByExample.CompactCubes.isCompletelyMetrizableSpace
theorem fact46 : BaireSpace TopologyByExample.CompactCubes :=
  propLogic0 _ _ fact45 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.CompactCubes)))
theorem fact47 : CompactSpace TopologyByExample.CompactCubes := TopologyByExample.CompactCubes.compactSpace
theorem fact48 : TopologicalSpace.MetrizableSpace TopologyByExample.CompactCubes :=
  propLogic6 _ _ fact45 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.CompactCubes)))
theorem fact49 : PerfectlyNormalSpace TopologyByExample.CompactCubes :=
  propLogic6 _ _ fact48 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CompactCubes)))
theorem fact50 : CompletelyNormalSpace TopologyByExample.CompactCubes :=
  propLogic0 _ _ fact49 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CompactCubes)))
theorem fact51 : ¬(PreconnectedSpace TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_preconnectedSpace
theorem fact52 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CompactCubes) :=
  propLogic4 _ _ fact51 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CompactCubes)))
theorem fact53 : ¬(ContractibleSpace TopologyByExample.CompactCubes) :=
  propLogic5 _ _ fact52 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.CompactCubes)))
theorem fact54 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.CompactCubes) := TopologyByExample.PolishSpaces.compactCubes_not_countableDenseHomogeneous
theorem fact55 : TopologyByExample.CountableDimensionalSpace TopologyByExample.CompactCubes := TopologyByExample.CompactCubes.countableDimensionalSpace
theorem fact56 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.CompactCubes) := TopologyByExample.PolishSpaces.compactCubes_not_finiteDimensional
theorem fact57 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.CompactCubes) :=
  propLogic5 _ _ fact56 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.CompactCubes)))
theorem fact58 : ¬(LocallyConnectedSpace TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_locallyConnectedSpace
theorem fact59 : ¬(DiscreteTopology TopologyByExample.CompactCubes) :=
  propLogic5 _ _ fact58 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.CompactCubes)))
theorem fact60 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_embeddableInRealLine
theorem fact61 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.CompactCubes) :=
  propLogic4 _ _ fact51 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.CompactCubes)))
theorem fact62 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_hasCountableDispersionSet
theorem fact63 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_hasIsolatedPoint
theorem fact64 : SecondCountableTopology TopologyByExample.CompactCubes := TopologyByExample.CompactCubes.secondCountableTopology
theorem fact65 : LindelofSpace TopologyByExample.CompactCubes :=
  propLogic0 _ _ fact64 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.CompactCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact66 : ¬(∃ o : LinearOrder TopologyByExample.CompactCubes, @OrderTopology TopologyByExample.CompactCubes _ o.toPreorder) := by
  have h92 : (SecondCountableTopology TopologyByExample.CompactCubes) → (∃ o : LinearOrder TopologyByExample.CompactCubes, @OrderTopology TopologyByExample.CompactCubes _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes) := by
    clear * -
    let X : Type _ := TopologyByExample.CompactCubes
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.CompactCubes := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes)
  have h91 : ¬(∃ o : LinearOrder TopologyByExample.CompactCubes, @OrderTopology TopologyByExample.CompactCubes _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes) (∃ o : LinearOrder TopologyByExample.CompactCubes, @OrderTopology TopologyByExample.CompactCubes _ o.toPreorder) (SecondCountableTopology TopologyByExample.CompactCubes) fact64 fact60 h92
  exact h91
theorem fact67 : RegularSpace TopologyByExample.CompactCubes :=
  propLogic6 _ _ fact48 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CompactCubes)))
theorem fact68 : WeaklyLocallyCompactSpace TopologyByExample.CompactCubes :=
  propLogic6 _ _ fact47 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CompactCubes)))
theorem fact69 : LocallyCompactSpace TopologyByExample.CompactCubes :=
  propLogic21 _ _ _ fact67 fact68 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.CompactCubes)))
theorem fact70 : T2Space TopologyByExample.CompactCubes := TopologyByExample.CompactCubes.t2Space
theorem fact71 : SigmaCompactSpace TopologyByExample.CompactCubes :=
  propLogic6 _ _ fact47 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CompactCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition72 : Nonempty TopologyByExample.CompactCubes := by
  have h103 : Nonempty TopologyByExample.CompactCubes := inferInstance
  exact h103
theorem fact73 : ¬(Subsingleton TopologyByExample.CompactCubes) :=
  have _h104 : Nonempty TopologyByExample.CompactCubes := condition72
  propLogic4 _ _ fact63 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.CompactCubes)))
theorem fact74 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CompactCubes) :=
  propLogic76 _ _ _ _ _ fact70 fact46 fact71 fact73 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (TopologyByExample.CompactCubes)))
theorem fact75 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_punctiformSpace
theorem fact76 : ¬(TopologyByExample.RigidSpace TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_rigidSpace
theorem fact77 : T1Space TopologyByExample.CompactCubes :=
  propLogic0 _ _ fact70 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CompactCubes)))
theorem fact78 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CompactCubes) := TopologyByExample.PolishSpaces.compactCubes_not_totallyPathDisconnected
theorem fact79 : ¬(TotallyDisconnectedSpace TopologyByExample.CompactCubes) :=
  propLogic5 _ _ fact78 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.CompactCubes)))
theorem fact80 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CompactCubes) :=
  propLogic40 _ _ _ fact77 fact79 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.CompactCubes)))
theorem fact81 : TopologicalSpace.SeparableSpace TopologyByExample.CompactCubes :=
  propLogic6 _ _ fact64 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CompactCubes)))
theorem fact82 : ¬(TotallySeparatedSpace TopologyByExample.CompactCubes) :=
  propLogic4 _ _ fact79 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CompactCubes)))
theorem fact83 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.CompactCubes :=
  propLogic20 _ _ _ _ fact64 fact50 fact55 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.CompactCubes)))
theorem fact84 : ¬(ZeroDimensionalSpace TopologyByExample.CompactCubes) :=
  propLogic43 _ _ _ fact65 fact57 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.CompactCubes)))
theorem fact85 : ¬(LocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_locallyCompact
theorem fact86 : ¬(AlexandrovDiscrete TopologyByExample.MetricFan) :=
  propLogic5 _ _ fact85 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.MetricFan)))
theorem fact87 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.MetricFan := TopologyByExample.MetricFan.instAlmostDiscreteSpace
theorem fact88 : Countable TopologyByExample.MetricFan := inferInstance
theorem fact89 : Cardinal.mk TopologyByExample.MetricFan < Cardinal.continuum :=
  propLogic0 _ _ fact88 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.MetricFan)))
theorem fact90 : ¬(WeaklyLocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.MetricFan.not_weaklyLocallyCompactSpace
theorem fact91 : ¬(CompactSpace TopologyByExample.MetricFan) :=
  propLogic5 _ _ fact90 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.MetricFan)))
theorem fact92 : TopologyByExample.ScatteredSpace TopologyByExample.MetricFan :=
  propLogic6 _ _ fact87 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.MetricFan)))
theorem fact93 : TopologicalSpace.MetrizableSpace TopologyByExample.MetricFan := inferInstance
theorem fact94 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.MetricFan :=
  propLogic33 _ _ _ fact92 fact93 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-completely-metrizable» (X := (TopologyByExample.MetricFan)))
theorem fact95 : CompletelyNormalSpace TopologyByExample.MetricFan :=
  propLogic6 _ _ fact87 (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (TopologyByExample.MetricFan)))
theorem fact96 : ZeroDimensionalSpace TopologyByExample.MetricFan :=
  propLogic31 _ _ _ fact92 fact93 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.MetricFan)))
theorem fact97 : ¬(IndiscreteTopology TopologyByExample.MetricFan) :=
  propLogic4 _ _ fact91 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.MetricFan)))
theorem fact98 : ¬(PreconnectedSpace TopologyByExample.MetricFan) :=
  propLogic108 _ _ _ fact96 fact97 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.MetricFan)))
theorem fact99 : TopologyByExample.CountableDimensionalSpace TopologyByExample.MetricFan :=
  propLogic6 _ _ fact88 (fun _ ↦ «conditional_rule.countable-implies-countable-dimensional» (X := (TopologyByExample.MetricFan)))
theorem fact100 : PerfectlyNormalSpace TopologyByExample.MetricFan :=
  propLogic6 _ _ fact93 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.MetricFan)))
theorem fact101 : TopologyByExample.CountablyParacompactSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact100 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.MetricFan)))
theorem fact102 : NormalSpace TopologyByExample.MetricFan :=
  propLogic6 _ _ fact95 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.MetricFan)))
theorem fact103 : TopologyByExample.DimAtMostOneSpace TopologyByExample.MetricFan :=
  propLogic27 _ _ _ fact102 fact89 (fun _ h2 ↦ «conditional_rule.normal-less-than-continuum-implies-dim-at-most-one» (X := (TopologyByExample.MetricFan)) (h2 := h2))
theorem fact104 : ¬(DiscreteTopology TopologyByExample.MetricFan) :=
  propLogic5 _ _ fact90 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.MetricFan)))
theorem fact105 : FirstCountableTopology TopologyByExample.MetricFan :=
  propLogic0 _ _ fact93 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.MetricFan)))
theorem fact106 : SecondCountableTopology TopologyByExample.MetricFan :=
  propLogic35 _ _ _ fact88 fact105 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.MetricFan)))
theorem fact107 : T2Space TopologyByExample.MetricFan :=
  propLogic6 _ _ fact93 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.MetricFan)))
theorem fact108 : T1Space TopologyByExample.MetricFan :=
  propLogic0 _ _ fact107 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MetricFan)))
theorem fact109 : TopologyByExample.EmbeddableInRealLine TopologyByExample.MetricFan :=
  propLogic61 _ _ _ _ fact96 fact106 fact108 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.MetricFan)))
theorem fact110 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.MetricFan :=
  propLogic6 _ _ fact103 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.MetricFan)))
theorem fact111 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.MetricFan) :=
  propLogic4 _ _ fact98 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.MetricFan)))
theorem fact112 : TopologyByExample.HasCountableDispersionSet TopologyByExample.MetricFan :=
  propLogic6 _ _ fact88 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.MetricFan)))
theorem fact113 : TopologyByExample.HasIsolatedPoint TopologyByExample.MetricFan := TopologyByExample.PolishSpaces.metricFan_hasIsolatedPoint
theorem fact114 : LindelofSpace TopologyByExample.MetricFan :=
  propLogic6 _ _ fact88 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact115 : ∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h170 : (ZeroDimensionalSpace TopologyByExample.MetricFan) → (SecondCountableTopology TopologyByExample.MetricFan) → (T1Space TopologyByExample.MetricFan) → (∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder) := by
      clear * -
      let X : Type _ := TopologyByExample.MetricFan
      intro h1 h2 h3
      let : ZeroDimensionalSpace TopologyByExample.MetricFan := h1
      let : SecondCountableTopology TopologyByExample.MetricFan := h2
      let : T1Space TopologyByExample.MetricFan := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder)
    have h169 : ∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder := propLogic61 (∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder) (SecondCountableTopology TopologyByExample.MetricFan) (T1Space TopologyByExample.MetricFan) (ZeroDimensionalSpace TopologyByExample.MetricFan) fact96 fact106 fact108 h170
    exact h169
theorem fact116 : ¬(LocallyConnectedSpace TopologyByExample.MetricFan) :=
  propLogic32 _ _ _ fact96 fact86 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (TopologyByExample.MetricFan)))
theorem fact117 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_nowhereLocallyCompact
theorem fact118 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.MetricFan) :=
  propLogic4 _ _ fact98 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.MetricFan)))
theorem fact119 : TotallyDisconnectedSpace TopologyByExample.MetricFan :=
  propLogic35 _ _ _ fact92 fact108 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.MetricFan)))
theorem fact120 : TopologyByExample.PunctiformSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact119 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (TopologyByExample.MetricFan)))
theorem fact121 : RegularSpace TopologyByExample.MetricFan :=
  propLogic6 _ _ fact93 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.MetricFan)))
theorem fact122 : ¬(TopologyByExample.RigidSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_rigid
theorem fact123 : TopologicalSpace.SeparableSpace TopologyByExample.MetricFan :=
  propLogic6 _ _ fact88 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.MetricFan)))
theorem fact124 : SigmaCompactSpace TopologyByExample.MetricFan :=
  propLogic6 _ _ fact88 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.MetricFan)))
theorem fact125 : ¬(Subsingleton TopologyByExample.MetricFan) :=
  propLogic4 _ _ fact104 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.MetricFan)))
theorem fact126 : T0Space TopologyByExample.MetricFan :=
  propLogic6 _ _ fact92 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.MetricFan)))
theorem fact127 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MetricFan :=
  propLogic35 _ _ _ fact88 fact108 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.MetricFan)))
theorem fact128 : TotallySeparatedSpace TopologyByExample.MetricFan :=
  propLogic27 _ _ _ fact96 fact126 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.MetricFan)))
theorem fact129 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.MetricFan :=
  propLogic20 _ _ _ _ fact106 fact95 fact99 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.MetricFan)))
theorem fact130 : CompactSpace (OnePoint (ℕ)) :=
  propLogic52 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
theorem fact131 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact132 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic6 _ _ fact131 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact133 : T2Space ℕ :=
  propLogic6 _ _ fact132 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact134 : WeaklyLocallyCompactSpace ℕ :=
  propLogic6 _ _ fact131 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
theorem fact135 : RegularSpace (OnePoint (ℕ)) :=
  propLogic49 _ _ _ _ fact133 fact134 («conditional_rule.one-point-compactification-regular-iff» (X := (ℕ)))
theorem fact136 : T2Space (OnePoint (ℕ)) :=
  propLogic50 _ _ _ fact133 fact134 («conditional_rule.one-point-compactification-t2» (X := (ℕ)))
theorem fact137 : Countable ℕ :=
  have h213 : Countable ℕ := inferInstance
  let : Countable ℕ := h213
  (by
    let X := ℕ
    let h_countable := h213
    exact (inferInstance))
theorem fact138 : TopologyByExample.EmbeddableInRealLine (OnePoint (ℕ)) :=
  propLogic51 _ _ _ _ _ _ _ _ fact131 fact137 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem fact139 : SecondCountableTopology (OnePoint (ℕ)) :=
  propLogic6 _ _ fact138 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (OnePoint (ℕ))))
theorem fact140 : TopologicalSpace.MetrizableSpace (OnePoint (ℕ)) :=
  propLogic37 _ _ _ _ fact135 fact136 fact139 (fun _ _ _ ↦ «conditional_rule.regular-t2-second-countable-implies-metrizable» (X := (OnePoint (ℕ))))
theorem fact141 : WeaklyLocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic6 _ _ fact130 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint (ℕ))))
theorem fact142 : TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint (ℕ)) :=
  propLogic21 _ _ _ fact140 fact141 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (OnePoint (ℕ))))
theorem fact143 : TopologyByExample.KCSpace ℕ :=
  propLogic0 _ _ fact133 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ)))
theorem fact144 : LocallyConnectedSpace ℕ :=
  propLogic6 _ _ fact131 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact145 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact146 : LocallyCompactSpace ℕ :=
  propLogic27 _ _ _ fact144 fact145 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (ℕ)))
theorem fact147 : TopologyByExample.CoreCompactSpace ℕ :=
  propLogic0 _ _ fact146 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (ℕ)))
theorem fact148 : TopologyByExample.CoreCompactSpace (OnePoint (ℕ)) :=
  propLogic63 _ _ _ _ fact143 fact147 («conditional_rule.one-point-compactification-core-compact» (X := (ℕ)))
theorem fact149 : Countable (OnePoint (ℕ)) :=
  propLogic60 _ _ fact137 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
theorem fact150 : TopologyByExample.CountableDimensionalSpace ℕ :=
  propLogic6 _ _ fact137 (fun _ ↦ «conditional_rule.countable-implies-countable-dimensional» (X := (ℕ)))
theorem fact151 : TopologyByExample.CountableDimensionalSpace (OnePoint (ℕ)) :=
  propLogic54 _ _ fact150 («conditional_rule.one-point-compactification-countable-dimensional» (X := (ℕ)))
theorem fact152 : TopologyByExample.DimAtMostOneSpace ℕ :=
  propLogic0 _ _ fact145 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ)))
theorem fact153 : TopologyByExample.DimAtMostOneSpace (OnePoint (ℕ)) :=
  propLogic55 _ _ _ _ fact133 fact134 fact152 («conditional_rule.one-point-compactification-dim-at-most-one» (X := (ℕ)))
theorem fact154 : ¬(Finite ℕ) :=
  have h243 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h243
  (by
    let X := ℕ
    let h_infinite := h243
    exact (Infinite.not_finite))
theorem fact155 : ¬(CompactSpace ℕ) :=
  propLogic2 _ _ _ fact131 fact154 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact156 : ¬(DiscreteTopology (OnePoint (ℕ))) :=
  propLogic12 _ _ fact155 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
theorem fact157 : TopologyByExample.FiniteDimensionalSpace ℕ :=
  propLogic6 _ _ fact152 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ)))
theorem fact158 : TopologyByExample.FiniteDimensionalSpace (OnePoint (ℕ)) :=
  propLogic55 _ _ _ _ fact133 fact134 fact157 («conditional_rule.one-point-compactification-finite-dimensional» (X := (ℕ)))
theorem fact159 : TopologyByExample.HasCountableDispersionSet ℕ :=
  propLogic6 _ _ fact137 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (ℕ)))
theorem fact160 : TopologyByExample.HasCountableDispersionSet (OnePoint (ℕ)) :=
  propLogic57 _ _ _ _ _ _ _ _ fact159 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem fact161 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic6 _ _ fact131 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact162 : TopologyByExample.ScatteredSpace (OnePoint (ℕ)) :=
  propLogic60 _ _ fact161 («conditional_rule.one-point-compactification-scattered» (X := (ℕ)))
theorem fact163 : ¬(TopologyByExample.NowhereLocallyCompactSpace (OnePoint (ℕ))) :=
  propLogic109 _ _ _ _ _ _ _ _ («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem fact164 : TopologyByExample.HasIsolatedPoint (OnePoint (ℕ)) :=
  propLogic110 _ _ _ fact162 fact163 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-nowhere-locally-compact» (X := (OnePoint (ℕ))) (h2 := h2))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact165 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h263 : (((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℕ
      exact («conditional_rule.one-point-compactification-countable-discrete-linearly-orderable» (X := X) : ((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder)))
    have h262 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := propLogic111 (Countable ℕ) (DiscreteTopology ℕ) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) fact137 fact131 h263
    exact h262
theorem fact166 : TopologyByExample.SoberSpace (OnePoint (ℕ)) :=
  propLogic62 _ _ _ _ _ _ _ _ _ _ fact133 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℕ)))
theorem fact167 : LocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic27 _ _ _ fact166 fact148 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (OnePoint (ℕ))))
theorem fact168 : T1Space ℕ :=
  propLogic0 _ _ fact133 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact169 : T1Space (OnePoint (ℕ)) :=
  propLogic60 _ _ fact168 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
theorem fact170 : TotallyDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic35 _ _ _ fact162 fact169 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (ℕ))))
theorem fact171 : ¬(LocallyConnectedSpace (OnePoint (ℕ))) :=
  propLogic32 _ _ _ fact170 fact156 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (OnePoint (ℕ))))
theorem fact172 : NormalSpace (OnePoint (ℕ)) :=
  propLogic49 _ _ _ _ fact133 fact134 («conditional_rule.one-point-compactification-normal» (X := (ℕ)))
theorem fact173 : TopologyByExample.PunctiformSpace (OnePoint (ℕ)) :=
  propLogic0 _ _ fact170 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (OnePoint (ℕ))))
theorem fact174 : ¬(TopologyByExample.RigidSpace (OnePoint (ℕ))) :=
  propLogic112 _ _ _ _ fact162 fact169 fact156 (fun _ _ _ ↦ «conditional_rule.scattered-t1-rigid-implies-discrete» (X := (OnePoint (ℕ))))
theorem fact175 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic6 _ _ fact137 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact176 : TopologicalSpace.SeparableSpace (OnePoint (ℕ)) :=
  propLogic60 _ _ fact175 («conditional_rule.one-point-compactification-separable» (X := (ℕ)))
theorem fact177 : SigmaCompactSpace (OnePoint (ℕ)) :=
  propLogic6 _ _ fact130 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (OnePoint (ℕ))))
theorem fact178 : T0Space ℕ :=
  propLogic6 _ _ fact161 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact179 : T0Space (OnePoint (ℕ)) :=
  propLogic60 _ _ fact178 («conditional_rule.one-point-compactification-t0» (X := (ℕ)))
theorem fact180 : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic35 _ _ _ fact149 fact169 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (OnePoint (ℕ))))
theorem fact181 : ZeroDimensionalSpace ℕ :=
  propLogic6 _ _ fact131 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact182 : ZeroDimensionalSpace (OnePoint (ℕ)) :=
  propLogic59 _ _ _ fact181 fact134 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (ℕ)))
theorem fact183 : TotallySeparatedSpace (OnePoint (ℕ)) :=
  propLogic27 _ _ _ fact182 fact179 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (OnePoint (ℕ))))
theorem fact184 : TopologyByExample.FullyT4Space ℕ :=
  propLogic6 _ _ fact131 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (ℕ)))
theorem fact185 : NormalSpace ℕ :=
  propLogic6 _ _ fact184 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (ℕ)))
theorem fact186 : TopologyByExample.WeaklyInfiniteDimensionalSpace ℕ :=
  propLogic31 _ _ _ fact185 fact157 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (ℕ)))
theorem fact187 : TopologyByExample.WeaklyInfiniteDimensionalSpace (OnePoint (ℕ)) :=
  propLogic64 _ _ _ _ fact133 fact134 fact186 («conditional_rule.one-point-compactification-weakly-infinite-dimensional» (X := (ℕ)))
theorem fact188 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition189 : Nonempty ℝ := by
  have h309 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h309
theorem fact190 : ¬(CompactSpace (ℝ × ℝ)) :=
  have _h310 : Nonempty ℝ := condition189
  have _h311 : Nonempty ℝ := condition189
  propLogic71 _ _ fact188 («conditional_rule.product-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact191 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact192 : TopologicalSpace.IsCompletelyMetrizableSpace (ℝ × ℝ) :=
  propLogic95 _ _ fact191 fact191 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact193 : TopologyByExample.CountableDenseHomogeneousSpace (ℝ × ℝ) := TopologyByExample.PolishSpaces.plane_countableDenseHomogeneous
theorem fact194 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact195 : TopologyByExample.CountableDimensionalSpace ℝ :=
  propLogic0 _ _ fact194 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℝ)))
theorem fact196 : TopologyByExample.CountableDimensionalSpace (ℝ × ℝ) :=
  propLogic95 _ _ fact195 fact195 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℝ)) (Y := (ℝ)))
theorem fact197 : ¬(TopologyByExample.DimAtMostOneSpace (ℝ × ℝ)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_plane
theorem fact198 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact199 : PreconnectedSpace ℝ :=
  propLogic0 _ _ fact198 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact200 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
theorem fact201 : ¬(Subsingleton ℝ) :=
  have _h324 : Nonempty ℝ := condition189
  propLogic4 _ _ fact200 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact202 : ¬(DiscreteTopology ℝ) :=
  propLogic75 _ _ _ fact199 fact201 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact203 : ¬(DiscreteTopology (ℝ × ℝ)) :=
  have _h327 : Nonempty ℝ := condition189
  propLogic12 _ _ fact202 («conditional_rule.product-discrete-first-factor» (X := (ℝ)) (Y := (ℝ)))
theorem fact204 : ¬(TopologyByExample.EmbeddableInRealLine (ℝ × ℝ)) := TopologyByExample.PolishSpaces.plane_not_embeddableInRealLine
theorem fact205 : TopologyByExample.FiniteDimensionalSpace (ℝ × ℝ) := TopologyByExample.PolishSpaces.plane_finiteDimensional
theorem fact206 : ¬(TopologyByExample.HasCountableDispersionSet (ℝ × ℝ)) := TopologyByExample.PolishSpaces.plane_not_hasCountableDispersionSet
theorem fact207 : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem fact208 : TopologyByExample.BihomogeneousSpace ℝ :=
  propLogic6 _ _ fact207 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ)))
theorem fact209 : TopologyByExample.HomogeneousSpace ℝ :=
  propLogic6 _ _ fact208 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ)))
theorem fact210 : ¬(TopologyByExample.HasIsolatedPoint ℝ) :=
  propLogic8 _ _ _ fact209 fact202 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℝ)))
theorem fact211 : ¬(TopologyByExample.HasIsolatedPoint (ℝ × ℝ)) :=
  propLogic71 _ _ fact210 («conditional_rule.product-has-isolated-point» (X := (ℝ)) (Y := (ℝ)))
theorem fact212 : LocallyCompactSpace ℝ :=
  propLogic35 _ _ _ fact199 fact194 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (ℝ)))
theorem fact213 : LocallyCompactSpace (ℝ × ℝ) :=
  propLogic95 _ _ fact212 fact212 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact214 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact215 : LocallyConnectedSpace ℝ :=
  propLogic0 _ _ fact214 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact216 : LocallyConnectedSpace (ℝ × ℝ) :=
  propLogic95 _ _ fact215 fact215 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact217 : TopologyByExample.RealcompactSpace ℝ := inferInstance
theorem fact218 : CompletelyRegularSpace ℝ :=
  propLogic0 _ _ fact217 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (ℝ)))
theorem fact219 : RegularSpace ℝ :=
  propLogic6 _ _ fact218 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℝ)))
theorem fact220 : RegularSpace (ℝ × ℝ) :=
  propLogic95 _ _ fact219 fact219 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact221 : SecondCountableTopology ℝ :=
  propLogic6 _ _ fact194 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact222 : TopologyByExample.SigmaLocallyFiniteBase ℝ :=
  propLogic6 _ _ fact221 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (ℝ)))
theorem fact223 : TopologyByExample.SigmaLocallyFiniteBase (ℝ × ℝ) :=
  propLogic95 _ _ fact222 fact222 (fun _ _ ↦ «conditional_rule.product-sigma-locally-finite-base.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact224 : NormalSpace (ℝ × ℝ) :=
  propLogic21 _ _ _ fact220 fact223 (fun _ _ ↦ «conditional_rule.regular-sigma-locally-finite-base-implies-normal» (X := (ℝ × ℝ)))
theorem fact225 : ¬(TopologyByExample.NowhereLocallyCompactSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_nowhereLocallyCompact
theorem fact226 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ × ℝ)) :=
  propLogic69 _ _ fact225 fact225 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℝ)) (Y := (ℝ)))
theorem fact227 : ¬(TopologyByExample.PunctiformSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_punctiform
theorem fact228 : ¬(TopologyByExample.PunctiformSpace (ℝ × ℝ)) :=
  have _h362 : Nonempty ℝ := condition189
  have _h363 : Nonempty ℝ := condition189
  propLogic96 _ _ fact227 («conditional_rule.product-punctiform-reflects» (X := (ℝ)) (Y := (ℝ)))
theorem fact229 : ¬(TopologyByExample.RigidSpace ℝ) :=
  propLogic102 _ _ _ fact194 fact227 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (ℝ)) (h2 := h2))
theorem fact230 : ¬(TopologyByExample.RigidSpace (ℝ × ℝ)) :=
  have _h368 : Nonempty ℝ := condition189
  have _h369 : Nonempty ℝ := condition189
  propLogic96 _ _ fact229 («conditional_rule.product-rigid-reflects» (X := (ℝ)) (Y := (ℝ)))
theorem fact231 : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem fact232 : ¬(TopologyByExample.ScatteredSpace ℝ) :=
  propLogic10 _ _ _ fact231 fact201 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (ℝ)))
theorem fact233 : ¬(TopologyByExample.ScatteredSpace (ℝ × ℝ)) :=
  have _h374 : Nonempty ℝ := condition189
  have _h375 : Nonempty ℝ := condition189
  propLogic71 _ _ fact232 («conditional_rule.product-scattered» (X := (ℝ)) (Y := (ℝ)))
theorem fact234 : SecondCountableTopology (ℝ × ℝ) :=
  propLogic95 _ _ fact221 fact221 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact235 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic6 _ _ fact221 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (ℝ)))
theorem fact236 : TopologicalSpace.SeparableSpace (ℝ × ℝ) :=
  propLogic95 _ _ fact235 fact235 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℝ)) (Y := (ℝ)))
theorem fact237 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact238 : SigmaCompactSpace ℝ :=
  propLogic0 _ _ fact237 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact239 : SigmaCompactSpace (ℝ × ℝ) :=
  propLogic95 _ _ fact238 fact238 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact240 : ¬(TotallyDisconnectedSpace ℝ) :=
  propLogic4 _ _ fact227 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℝ)))
theorem fact241 : ¬(TotallyDisconnectedSpace (ℝ × ℝ)) :=
  have _h390 : Nonempty ℝ := condition189
  have _h391 : Nonempty ℝ := condition189
  propLogic71 _ _ fact240 («conditional_rule.product-totally-disconnected» (X := (ℝ)) (Y := (ℝ)))
theorem fact242 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ) :=
  propLogic47 _ _ _ fact198 fact201 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (ℝ)))
theorem fact243 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × ℝ)) :=
  have _h396 : Nonempty ℝ := condition189
  have _h397 : Nonempty ℝ := condition189
  propLogic71 _ _ fact242 («conditional_rule.product-totally-path-disconnected» (X := (ℝ)) (Y := (ℝ)))
theorem fact244 : ¬(TotallySeparatedSpace ℝ) :=
  propLogic4 _ _ fact240 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℝ)))
theorem fact245 : ¬(TotallySeparatedSpace (ℝ × ℝ)) :=
  have _h402 : Nonempty ℝ := condition189
  have _h403 : Nonempty ℝ := condition189
  propLogic71 _ _ fact244 («conditional_rule.product-totally-separated» (X := (ℝ)) (Y := (ℝ)))
theorem fact246 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ × ℝ) :=
  propLogic31 _ _ _ fact224 fact205 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (ℝ × ℝ)))
theorem fact247 : ¬(IndiscreteTopology ℝ) :=
  propLogic4 _ _ fact188 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact248 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic73 _ _ _ fact199 fact247 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact249 : ¬(ZeroDimensionalSpace (ℝ × ℝ)) :=
  have _h412 : Nonempty ℝ := condition189
  have _h413 : Nonempty ℝ := condition189
  propLogic71 _ _ fact248 («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (ℝ)))
theorem fact250 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact251 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic0 _ _ fact250 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem fact252 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic1 _ _ fact251 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
theorem fact253 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic33 _ _ _ fact252 fact7 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact254 : TopologyByExample.EmbeddableInRealLine (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_embeddableInRealLine
theorem fact255 : TopologyByExample.CountableDimensionalSpace (ℕ → Bool) :=
  propLogic0 _ _ fact254 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ → Bool)))
theorem fact256 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic33 _ _ _ fact255 fact22 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact257 : Finite Bool :=
  have h430 : Finite Bool := inferInstance
  let : Finite Bool := h430
  (by
    let X := Bool
    let h_finite := h430
    exact (inferInstance))
theorem fact258 : CompactSpace Bool :=
  propLogic0 _ _ fact257 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact259 : CompactSpace (ℕ → Bool) :=
  propLogic1 _ _ fact258 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact260 : ZeroDimensionalSpace Bool :=
  propLogic6 _ _ fact250 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact261 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic1 _ _ fact260 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact262 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic113 _ _ _ _ _ _ _ _ fact259 fact261 fact1 fact20 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact263 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic114 _ _ _ _ _ _ _ _ fact259 fact261 fact1 fact21 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact264 : BaireSpace (ℕ → Bool) :=
  propLogic0 _ _ fact252 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → Bool)))
theorem fact265 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic6 _ _ fact250 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact266 : T2Space Bool :=
  propLogic6 _ _ fact265 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact267 : T1Space Bool :=
  propLogic0 _ _ fact266 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact268 : T1Space (ℕ → Bool) :=
  propLogic1 _ _ fact267 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact269 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact270 : TopologyByExample.BihomogeneousSpace Bool :=
  propLogic6 _ _ fact269 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Bool)))
theorem fact271 : TopologyByExample.HomogeneousSpace Bool :=
  propLogic6 _ _ fact270 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Bool)))
theorem fact272 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic6 _ _ fact271 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
theorem fact273 : ¬(Subsingleton Bool) :=
  have h460 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h460
  (by
    let X := Bool
    let h_nontrivial := h460
    exact (not_subsingleton X))
theorem fact274 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic7 _ _ fact273 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact275 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic8 _ _ _ fact272 fact274 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition276 : Nonempty (ℕ → Bool) := by
  have h463 : Nonempty (ℕ → Bool) := inferInstance
  exact h463
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition277 : Nonempty TopologyByExample.CombSpace := by
  have h465 : Nonempty TopologyByExample.CombSpace := inferInstance
  exact h465
theorem fact278 : ¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h464 : Nonempty (ℕ → Bool) := condition276
  have _h466 : Nonempty TopologyByExample.CombSpace := condition277
  propLogic115 _ _ _ _ _ _ _ _ _ _ _ _ _ fact264 fact268 fact275 fact37 («conditional_rule.product-cds-polish-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact279 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  propLogic66 _ _ _ fact275 («conditional_rule.product-has-isolated-point» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact280 : AlexandrovDiscrete Bool :=
  propLogic0 _ _ fact257 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Bool)))
theorem fact281 : LocallyCompactSpace Bool :=
  propLogic6 _ _ fact280 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Bool)))
theorem fact282 : LocallyCompactSpace (ℕ → Bool) :=
  propLogic13 _ _ _ fact281 fact258 («conditional_rule.countable-power-locally-compact» (X := (Bool)))
theorem fact283 : LocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic33 _ _ _ fact282 fact33 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact284 : RegularSpace Bool :=
  propLogic6 _ _ fact265 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Bool)))
theorem fact285 : RegularSpace (ℕ → Bool) :=
  propLogic1 _ _ fact284 («conditional_rule.countable-power-regular» (X := (Bool)))
theorem fact286 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact287 : SecondCountableTopology Bool :=
  propLogic6 _ _ fact286 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact288 : SecondCountableTopology (ℕ → Bool) :=
  propLogic1 _ _ fact287 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact289 : NormalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic101 _ _ _ _ _ _ _ _ _ _ _ fact259 fact285 fact288 fact34 fact24 («conditional_rule.product-normal-compact-regular-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact290 : SecondCountableTopology ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic33 _ _ _ fact288 fact12 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact291 : TopologicalSpace.SeparableSpace Bool :=
  propLogic6 _ _ fact287 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact292 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic1 _ _ fact291 («conditional_rule.countable-power-separable» (X := (Bool)))
theorem fact293 : TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic33 _ _ _ fact292 fact41 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact294 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic15 _ _ fact258 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
theorem fact295 : SigmaCompactSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic33 _ _ _ fact294 fact16 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact296 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic31 _ _ _ fact289 fact263 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))))
theorem fact297 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
theorem fact298 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
theorem fact299 : WeaklyLocallyCompactSpace unitInterval :=
  propLogic6 _ _ fact298 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (unitInterval)))
theorem fact300 : TopologicalSpace.IsCompletelyMetrizableSpace unitInterval :=
  propLogic21 _ _ _ fact297 fact299 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (unitInterval)))
theorem fact301 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → unitInterval) :=
  propLogic1 _ _ fact300 («conditional_rule.countable-power-completely-metrizable» (X := (unitInterval)))
theorem fact302 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RationalTangentDisc := TopologyByExample.RationalTangentDisc.isCompletelyMetrizableSpace
theorem fact303 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic33 _ _ _ fact301 fact302 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact304 : BaireSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic0 _ _ fact303 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))))
theorem fact305 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.RationalTangentDisc.not_weaklyLocallyCompactSpace
theorem fact306 : ¬(CompactSpace TopologyByExample.RationalTangentDisc) :=
  propLogic5 _ _ fact305 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition307 : Nonempty (ℕ → unitInterval) := by
  have h515 : Nonempty (ℕ → unitInterval) := inferInstance
  exact h515
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition308 : Nonempty TopologyByExample.RationalTangentDisc := by
  have h517 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  exact h517
theorem fact309 : ¬(CompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h516 : Nonempty (ℕ → unitInterval) := condition307
  have _h518 : Nonempty TopologyByExample.RationalTangentDisc := condition308
  propLogic65 _ _ _ fact306 («conditional_rule.product-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact310 : TopologyByExample.FixedPointProperty unitInterval := TopologyByExample.PolishSpaces.unitInterval_fixedPointProperty
theorem fact311 : PreconnectedSpace unitInterval :=
  propLogic0 _ _ fact310 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (unitInterval)))
theorem fact312 : PreconnectedSpace (ℕ → unitInterval) :=
  propLogic1 _ _ fact311 («conditional_rule.countable-power-connected» (X := (unitInterval)))
theorem fact313 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RationalTangentDisc := inferInstance
theorem fact314 : PreconnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact313 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact315 : PreconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic33 _ _ _ fact312 fact314 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact316 : TopologyByExample.EmbeddableInRealLine unitInterval := TopologyByExample.PolishSpaces.unitInterval_embeddableInRealLine
theorem fact317 : SecondCountableTopology unitInterval :=
  propLogic6 _ _ fact316 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (unitInterval)))
theorem fact318 : SecondCountableTopology (ℕ → unitInterval) :=
  propLogic1 _ _ fact317 («conditional_rule.countable-power-second-countable» (X := (unitInterval)))
theorem fact319 : TopologicalSpace.MetrizableSpace (ℕ → unitInterval) :=
  propLogic1 _ _ fact297 («conditional_rule.countable-power-metrizable» (X := (unitInterval)))
theorem fact320 : PerfectlyNormalSpace (ℕ → unitInterval) :=
  propLogic6 _ _ fact319 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → unitInterval)))
theorem fact321 : CompletelyNormalSpace (ℕ → unitInterval) :=
  propLogic0 _ _ fact320 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → unitInterval)))
theorem fact322 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.not_weaklyInfiniteDimensionalSpace_hilbertCube
theorem fact323 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → unitInterval)) :=
  propLogic22 _ _ _ _ fact318 fact321 fact322 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → unitInterval)))
theorem fact324 : ¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h541 : Nonempty (ℕ → unitInterval) := condition307
  have _h542 : Nonempty TopologyByExample.RationalTangentDisc := condition308
  propLogic91 _ _ _ fact323 («conditional_rule.product-countable-dimensional-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact325 : CompactSpace (ℕ → unitInterval) :=
  propLogic1 _ _ fact298 («conditional_rule.countable-power-compact» (X := (unitInterval)))
theorem fact326 : T2Space unitInterval :=
  propLogic6 _ _ fact297 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
theorem fact327 : T2Space (ℕ → unitInterval) :=
  propLogic1 _ _ fact326 («conditional_rule.countable-power-t2» (X := (unitInterval)))
theorem fact328 : NormalSpace (ℕ → unitInterval) :=
  propLogic23 _ _ _ fact325 fact327 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (ℕ → unitInterval)))
theorem fact329 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → unitInterval)) :=
  propLogic2 _ _ _ fact328 fact322 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (ℕ → unitInterval)))
theorem fact330 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → unitInterval)) :=
  propLogic5 _ _ fact329 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → unitInterval)))
theorem fact331 : ¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h557 : Nonempty (ℕ → unitInterval) := condition307
  have _h558 : Nonempty TopologyByExample.RationalTangentDisc := condition308
  propLogic91 _ _ _ fact330 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact332 : ¬(TopologyByExample.AbelianHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_abelian
theorem fact333 : ¬(Subsingleton unitInterval) :=
  propLogic4 _ _ fact332 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (unitInterval)))
theorem fact334 : ¬(DiscreteTopology (ℕ → unitInterval)) :=
  propLogic7 _ _ fact333 («conditional_rule.countable-power-discrete» (X := (unitInterval)))
theorem fact335 : ¬(DiscreteTopology ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h565 : Nonempty TopologyByExample.RationalTangentDisc := condition308
  propLogic88 _ _ fact334 («conditional_rule.product-discrete-first-factor» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact336 : TopologyByExample.LocallyArcConnectedSpace unitInterval := TopologyByExample.locallyArcConnectedSpace_unitInterval
theorem fact337 : LocallyPathConnectedSpace unitInterval :=
  propLogic6 _ _ fact336 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (unitInterval)))
theorem fact338 : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous
theorem fact339 : ¬(DiscreteTopology unitInterval) :=
  propLogic4 _ _ fact338 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (unitInterval)))
theorem fact340 : ¬(TopologyByExample.TotallyPathDisconnectedSpace unitInterval) :=
  propLogic28 _ _ _ fact337 fact339 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (unitInterval)))
theorem fact341 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic3 _ _ fact340 («conditional_rule.countable-power-totally-path-disconnected» (X := (unitInterval)))
theorem fact342 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RationalTangentDisc := TopologyByExample.RationalTangentDisc.locallyArcConnectedSpace
theorem fact343 : LocallyPathConnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic6 _ _ fact342 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact344 : ¬(DiscreteTopology TopologyByExample.RationalTangentDisc) :=
  propLogic5 _ _ fact305 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact345 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RationalTangentDisc) :=
  propLogic28 _ _ _ fact343 fact344 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact346 : ¬(TopologyByExample.EmbeddableInRealLine ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h582 : Nonempty (ℕ → unitInterval) := condition307
  have _h583 : Nonempty TopologyByExample.RationalTangentDisc := condition308
  propLogic116 _ _ _ fact341 fact345 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact347 : ¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h586 : Nonempty (ℕ → unitInterval) := condition307
  have _h587 : Nonempty TopologyByExample.RationalTangentDisc := condition308
  propLogic91 _ _ _ fact329 («conditional_rule.product-finite-dimensional-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact348 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_fixedPointProperty
theorem fact349 : ¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  propLogic99 _ _ _ fact348 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact350 : TopologyByExample.BihomogeneousSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_bihomogeneous
theorem fact351 : TopologyByExample.HomogeneousSpace (ℕ → unitInterval) :=
  propLogic6 _ _ fact350 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ → unitInterval)))
theorem fact352 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → unitInterval)) :=
  propLogic8 _ _ _ fact351 fact334 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → unitInterval)))
theorem fact353 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  propLogic66 _ _ _ fact352 («conditional_rule.product-has-isolated-point» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact354 : ¬(LocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_locallyCompact
theorem fact355 : ¬(LocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h598 : Nonempty (ℕ → unitInterval) := condition307
  have _h599 : Nonempty TopologyByExample.RationalTangentDisc := condition308
  propLogic99 _ _ _ fact354 («conditional_rule.product-locally-compact-factors» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact356 : TopologyByExample.CWComplexSpace unitInterval := TopologyByExample.CWManifolds.unitInterval_cwComplexSpace
theorem fact357 : LocallyConnectedSpace unitInterval :=
  propLogic6 _ _ fact356 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (unitInterval)))
theorem fact358 : LocallyConnectedSpace (ℕ → unitInterval) :=
  propLogic13 _ _ _ fact357 fact311 («conditional_rule.countable-power-locally-connected» (X := (unitInterval)))
theorem fact359 : LocallyConnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact343 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact360 : LocallyConnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic33 _ _ _ fact358 fact359 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact361 : BaireSpace (ℕ → unitInterval) :=
  propLogic0 _ _ fact301 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → unitInterval)))
theorem fact362 : SigmaCompactSpace (ℕ → unitInterval) :=
  propLogic15 _ _ fact298 («conditional_rule.countable-power-sigma-compact» (X := (unitInterval)))
theorem fact363 : ContractibleSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_contractible
theorem fact364 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → unitInterval)) :=
  propLogic38 _ _ _ _ _ fact327 fact361 fact362 fact363 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (ℕ → unitInterval)))
theorem fact365 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_nowhereLocallyCompact
theorem fact366 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  propLogic90 _ _ _ fact364 fact365 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact367 : TopologyByExample.ArcConnectedSpace unitInterval := TopologyByExample.arcConnectedSpace_unitInterval
theorem fact368 : TopologyByExample.PathPreconnectedSpace unitInterval :=
  propLogic6 _ _ fact367 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (unitInterval)))
theorem fact369 : TopologyByExample.PathPreconnectedSpace (ℕ → unitInterval) :=
  propLogic1 _ _ fact368 («conditional_rule.countable-power-path-connected» (X := (unitInterval)))
theorem fact370 : TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic33 _ _ _ fact369 fact313 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact371 : ¬(TopologyByExample.PunctiformSpace (ℕ → unitInterval)) :=
  propLogic5 _ _ fact341 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (ℕ → unitInterval)))
theorem fact372 : ¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h626 : Nonempty (ℕ → unitInterval) := condition307
  have _h627 : Nonempty TopologyByExample.RationalTangentDisc := condition308
  propLogic91 _ _ _ fact371 («conditional_rule.product-punctiform-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact373 : ¬(TopologyByExample.RigidSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_rigid
theorem fact374 : ¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h630 : Nonempty (ℕ → unitInterval) := condition307
  have _h631 : Nonempty TopologyByExample.RationalTangentDisc := condition308
  propLogic91 _ _ _ fact373 («conditional_rule.product-rigid-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact375 : ¬(TopologyByExample.ScatteredSpace (ℕ → unitInterval)) :=
  propLogic7 _ _ fact333 («conditional_rule.countable-power-scattered» (X := (unitInterval)))
theorem fact376 : ¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h636 : Nonempty (ℕ → unitInterval) := condition307
  have _h637 : Nonempty TopologyByExample.RationalTangentDisc := condition308
  propLogic66 _ _ _ fact375 («conditional_rule.product-scattered» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact377 : TopologicalSpace.MetrizableSpace TopologyByExample.RationalTangentDisc :=
  propLogic6 _ _ fact302 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact378 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_countableDenseHomogeneous
theorem fact379 : TopologicalSpace.SeparableSpace TopologyByExample.RationalTangentDisc :=
  propLogic44 _ _ fact378 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.RationalTangentDisc)) (h1 := h1))
theorem fact380 : SecondCountableTopology TopologyByExample.RationalTangentDisc :=
  propLogic23 _ _ _ fact377 fact379 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact381 : SecondCountableTopology ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic33 _ _ _ fact318 fact380 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact382 : TopologicalSpace.SeparableSpace unitInterval :=
  propLogic44 _ _ fact338 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (unitInterval)) (h1 := h1))
theorem fact383 : TopologicalSpace.SeparableSpace (ℕ → unitInterval) :=
  propLogic1 _ _ fact382 («conditional_rule.countable-power-separable» (X := (unitInterval)))
theorem fact384 : TopologicalSpace.SeparableSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic33 _ _ _ fact383 fact379 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact385 : SigmaCompactSpace TopologyByExample.RationalTangentDisc := inferInstance
theorem fact386 : SigmaCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic33 _ _ _ fact362 fact385 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact387 : ¬(Subsingleton ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  propLogic4 _ _ fact335 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))))
theorem fact388 : T1Space unitInterval :=
  propLogic0 _ _ fact326 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (unitInterval)))
theorem fact389 : T1Space (ℕ → unitInterval) :=
  propLogic1 _ _ fact388 («conditional_rule.countable-power-t1» (X := (unitInterval)))
theorem fact390 : T2Space TopologyByExample.RationalTangentDisc :=
  propLogic6 _ _ fact377 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact391 : T1Space TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact390 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact392 : T1Space ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic33 _ _ _ fact389 fact391 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact393 : T2Space ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic33 _ _ _ fact327 fact390 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact394 : ¬(TopologyByExample.PunctiformSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_punctiform
theorem fact395 : ¬(TotallyDisconnectedSpace unitInterval) :=
  propLogic4 _ _ fact394 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (unitInterval)))
theorem fact396 : ¬(TotallyDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic3 _ _ fact395 («conditional_rule.countable-power-totally-disconnected» (X := (unitInterval)))
theorem fact397 : ¬(TotallyDisconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h674 : Nonempty (ℕ → unitInterval) := condition307
  have _h675 : Nonempty TopologyByExample.RationalTangentDisc := condition308
  propLogic66 _ _ _ fact396 («conditional_rule.product-totally-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact398 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h678 : Nonempty (ℕ → unitInterval) := condition307
  have _h679 : Nonempty TopologyByExample.RationalTangentDisc := condition308
  propLogic66 _ _ _ fact341 («conditional_rule.product-totally-path-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact399 : ¬(TotallySeparatedSpace unitInterval) :=
  propLogic4 _ _ fact395 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (unitInterval)))
theorem fact400 : ¬(TotallySeparatedSpace (ℕ → unitInterval)) :=
  propLogic3 _ _ fact399 («conditional_rule.countable-power-totally-separated» (X := (unitInterval)))
theorem fact401 : ¬(TotallySeparatedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h686 : Nonempty (ℕ → unitInterval) := condition307
  have _h687 : Nonempty TopologyByExample.RationalTangentDisc := condition308
  propLogic66 _ _ _ fact400 («conditional_rule.product-totally-separated» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact402 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h690 : Nonempty (ℕ → unitInterval) := condition307
  have _h691 : Nonempty TopologyByExample.RationalTangentDisc := condition308
  propLogic91 _ _ _ fact322 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact403 : ¬(WeaklyLocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h694 : Nonempty (ℕ → unitInterval) := condition307
  have _h695 : Nonempty TopologyByExample.RationalTangentDisc := condition308
  propLogic65 _ _ _ fact305 («conditional_rule.product-weakly-locally-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact404 : T0Space unitInterval :=
  propLogic0 _ _ fact388 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (unitInterval)))
theorem fact405 : ¬(ZeroDimensionalSpace unitInterval) :=
  propLogic47 _ _ _ fact404 fact399 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (unitInterval)))
theorem fact406 : ¬(ZeroDimensionalSpace (ℕ → unitInterval)) :=
  propLogic3 _ _ fact405 («conditional_rule.countable-power-zero-dimensional» (X := (unitInterval)))
theorem fact407 : ¬(ZeroDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h704 : Nonempty (ℕ → unitInterval) := condition307
  have _h705 : Nonempty TopologyByExample.RationalTangentDisc := condition308
  propLogic66 _ _ _ fact406 («conditional_rule.product-zero-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact408 : TopologyByExample.BihomogeneousSpace TopologyByExample.RealProjectivePlane := TopologyByExample.PolishSpaces.realProjectivePlane_bihomogeneous
theorem fact409 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RealProjectivePlane) := TopologyByExample.HomeoGroups.realProjectivePlane_not_torsion
theorem fact410 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RealProjectivePlane) :=
  propLogic2 _ _ _ fact408 fact409 (fun _ _ ↦ «conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact411 : ¬(TopologyByExample.AsphericalSpace TopologyByExample.RealProjectivePlane) := TopologyByExample.CWManifolds.realProjectivePlane_not_aspherical
theorem fact412 : CompactSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.compactSpace
theorem fact413 : CountablyCompactSpace TopologyByExample.RealProjectivePlane :=
  propLogic6 _ _ fact412 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact414 : TopologicalSpace.MetrizableSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.metrizableSpace
theorem fact415 : RegularSpace TopologyByExample.RealProjectivePlane :=
  propLogic6 _ _ fact414 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact416 : BaireSpace TopologyByExample.RealProjectivePlane :=
  propLogic21 _ _ _ fact413 fact415 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact417 : WeaklyLocallyCompactSpace TopologyByExample.RealProjectivePlane :=
  propLogic6 _ _ fact412 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact418 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RealProjectivePlane :=
  propLogic21 _ _ _ fact414 fact417 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact419 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.pathPreconnectedSpace
theorem fact420 : PreconnectedSpace TopologyByExample.RealProjectivePlane :=
  propLogic0 _ _ fact419 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact421 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.RealProjectivePlane := TopologyByExample.PolishSpaces.realProjectivePlane_finiteDimensional
theorem fact422 : TopologyByExample.CWComplexSpace TopologyByExample.RealProjectivePlane := TopologyByExample.CWManifolds.realProjectivePlane_cwComplexSpace
theorem fact423 : TopologicalSpace.SeparableSpace TopologyByExample.RealProjectivePlane :=
  propLogic31 _ _ _ fact422 fact412 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact424 : SecondCountableTopology TopologyByExample.RealProjectivePlane :=
  propLogic23 _ _ _ fact414 fact423 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact425 : TopologyByExample.CountableDimensionalSpace TopologyByExample.RealProjectivePlane :=
  propLogic37 _ _ _ _ fact421 fact424 fact415 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact426 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RealProjectivePlane) := TopologyByExample.PolishSpaces.realProjectivePlane_not_dimAtMostOne
theorem fact427 : ¬(∃ o : LinearOrder TopologyByExample.RealProjectivePlane, @OrderTopology TopologyByExample.RealProjectivePlane _ o.toPreorder) := TopologyByExample.CompactHausdorff.realProjectivePlane_not_linearlyOrderable
theorem fact428 : ¬(DiscreteTopology TopologyByExample.RealProjectivePlane) :=
  propLogic5 _ _ fact427 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact429 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RealProjectivePlane) := TopologyByExample.PolishSpaces.realProjectivePlane_not_hasCountableDispersionSet
theorem fact430 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RealProjectivePlane) :=
  propLogic5 _ _ fact429 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact431 : TopologyByExample.FixedPointProperty TopologyByExample.RealProjectivePlane := TopologyByExample.PolishSpaces.realProjectivePlane_fixedPointProperty
theorem fact432 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.locallyArcConnectedSpace
theorem fact433 : LocallyCompactSpace TopologyByExample.RealProjectivePlane :=
  propLogic31 _ _ _ fact422 fact412 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact434 : T2Space TopologyByExample.RealProjectivePlane :=
  propLogic6 _ _ fact414 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact435 : NormalSpace TopologyByExample.RealProjectivePlane :=
  propLogic23 _ _ _ fact412 fact434 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact436 : SigmaCompactSpace TopologyByExample.RealProjectivePlane :=
  propLogic6 _ _ fact412 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact437 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RealProjectivePlane) :=
  propLogic38 _ _ _ _ _ fact434 fact416 fact436 fact431 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-fixed-point-property» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact438 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RealProjectivePlane) :=
  propLogic4 _ _ fact411 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-aspherical» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact439 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RealProjectivePlane) :=
  propLogic5 _ _ fact438 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact440 : ¬(TopologyByExample.RigidSpace TopologyByExample.RealProjectivePlane) :=
  propLogic4 _ _ fact410 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact441 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RealProjectivePlane) :=
  propLogic43 _ _ _ fact432 fact428 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact442 : ¬(TotallyDisconnectedSpace TopologyByExample.RealProjectivePlane) :=
  propLogic4 _ _ fact429 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact443 : ¬(TotallySeparatedSpace TopologyByExample.RealProjectivePlane) :=
  propLogic4 _ _ fact442 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact444 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RealProjectivePlane :=
  propLogic31 _ _ _ fact435 fact421 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact445 : ¬(ZeroDimensionalSpace TopologyByExample.RealProjectivePlane) :=
  propLogic82 _ _ _ _ _ fact412 fact434 fact414 fact427 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact446 : ¬(CompactSpace (ℕ → ℕ)) :=
  propLogic3 _ _ fact155 («conditional_rule.countable-power-compact» (X := (ℕ)))
theorem fact447 : ¬(CompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic66 _ _ _ fact446 («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact448 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogic0 _ _ fact131 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
theorem fact449 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℕ) :=
  propLogic1 _ _ fact448 («conditional_rule.countable-power-completely-metrizable» (X := (ℕ)))
theorem fact450 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) :=
  propLogic94 _ _ _ fact449 fact45 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact451 : TopologicalSpace.SeparableSpace (ℕ → ℕ) :=
  propLogic1 _ _ fact175 («conditional_rule.countable-power-separable» (X := (ℕ)))
theorem fact452 : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℕ) :=
  propLogic77 _ _ _ _ fact155 («conditional_rule.countable-power-polish-clauses» (X := (ℕ)))
theorem fact453 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic117 _ _ _ _ _ _ _ _ _ _ fact451 fact81 fact452 fact69 fact54 («conditional_rule.sum-nlc-lc-symmetry» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact454 : ZeroDimensionalSpace (ℕ → ℕ) :=
  propLogic1 _ _ fact181 («conditional_rule.countable-power-zero-dimensional» (X := (ℕ)))
theorem fact455 : TopologyByExample.CountableDimensionalSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact454 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (ℕ → ℕ)))
theorem fact456 : TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) :=
  propLogic94 _ _ _ fact455 fact55 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact457 : ¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic65 _ _ _ fact57 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact458 : ¬(Subsingleton ℕ) :=
  propLogic4 _ _ fact154 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem fact459 : ¬(DiscreteTopology (ℕ → ℕ)) :=
  propLogic7 _ _ fact458 («conditional_rule.countable-power-discrete» (X := (ℕ)))
theorem fact460 : ¬(DiscreteTopology ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic66 _ _ _ fact459 («conditional_rule.sum-discrete» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact461 : ¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic65 _ _ _ fact60 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact462 : ¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic65 _ _ _ fact56 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact463 : ¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic65 _ _ _ fact62 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact464 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → ℕ)) :=
  propLogic79 _ _ fact452 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ → ℕ)))
theorem fact465 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic90 _ _ _ fact464 fact63 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact466 : ¬(LocallyCompactSpace (ℕ → ℕ)) :=
  propLogic14 _ _ _ fact155 («conditional_rule.countable-power-locally-compact» (X := (ℕ)))
theorem fact467 : ¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic66 _ _ _ fact466 («conditional_rule.sum-locally-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact468 : ¬(PreconnectedSpace ℕ) :=
  propLogic2 _ _ _ fact131 fact458 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
theorem fact469 : ¬(LocallyConnectedSpace (ℕ → ℕ)) :=
  propLogic14 _ _ _ fact468 («conditional_rule.countable-power-locally-connected» (X := (ℕ)))
theorem fact470 : ¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic66 _ _ _ fact469 («conditional_rule.sum-locally-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact471 : ¬(TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic65 _ _ _ fact75 («conditional_rule.sum-punctiform» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact472 : ¬(TopologyByExample.ScatteredSpace (ℕ → ℕ)) :=
  propLogic7 _ _ fact458 («conditional_rule.countable-power-scattered» (X := (ℕ)))
theorem fact473 : ¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic66 _ _ _ fact472 («conditional_rule.sum-scattered» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact474 : SecondCountableTopology ℕ :=
  propLogic6 _ _ fact145 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact475 : SecondCountableTopology (ℕ → ℕ) :=
  propLogic1 _ _ fact474 («conditional_rule.countable-power-second-countable» (X := (ℕ)))
theorem fact476 : SecondCountableTopology ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) :=
  propLogic94 _ _ _ fact475 fact64 («conditional_rule.sum-second-countable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact477 : TopologicalSpace.SeparableSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) :=
  propLogic94 _ _ _ fact451 fact81 («conditional_rule.sum-separable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact478 : ¬(SigmaCompactSpace (ℕ → ℕ)) :=
  propLogic80 _ _ fact155 («conditional_rule.countable-power-sigma-compact» (X := (ℕ)))
theorem fact479 : ¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic66 _ _ _ fact478 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact480 : ¬(TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic65 _ _ _ fact79 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact481 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic65 _ _ _ fact78 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact482 : ¬(TotallySeparatedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic65 _ _ _ fact82 («conditional_rule.sum-totally-separated» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact483 : TopologicalSpace.MetrizableSpace (ℕ → ℕ) :=
  propLogic1 _ _ fact132 («conditional_rule.countable-power-metrizable» (X := (ℕ)))
theorem fact484 : PerfectlyNormalSpace (ℕ → ℕ) :=
  propLogic6 _ _ fact483 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → ℕ)))
theorem fact485 : CompletelyNormalSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact484 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → ℕ)))
theorem fact486 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℕ) :=
  propLogic20 _ _ _ _ fact475 fact485 fact455 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → ℕ)))
theorem fact487 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) :=
  propLogic94 _ _ _ fact486 fact83 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact488 : ¬(ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic65 _ _ _ fact84 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact489 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact490 : CompactSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic53 _ _ _ fact489 fact259 («conditional_rule.sum-compact» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact491 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem fact492 : WeaklyLocallyCompactSpace Circle :=
  propLogic6 _ _ fact489 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Circle)))
theorem fact493 : TopologicalSpace.IsCompletelyMetrizableSpace Circle :=
  propLogic21 _ _ _ fact491 fact492 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (Circle)))
theorem fact494 : TopologicalSpace.IsCompletelyMetrizableSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic53 _ _ _ fact493 fact252 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact495 : TopologyByExample.CountableDenseHomogeneousSpace Circle := TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous
theorem fact496 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) :=
  have _h853 : Nonempty (ℕ → Bool) := condition276
  propLogic9 _ _ _ _ _ _ fact259 fact261 fact288 fact268 fact275 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (ℕ → Bool)) (h5 := h5))
theorem fact497 : TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic21 _ _ _ fact495 fact496 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact498 : TopologyByExample.DimAtMostOneSpace Circle := TopologyByExample.CWManifolds.circle_dimAtMostOne
theorem fact499 : TopologyByExample.FiniteDimensionalSpace Circle :=
  propLogic6 _ _ fact498 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Circle)))
theorem fact500 : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
theorem fact501 : TopologicalSpace.SeparableSpace Circle :=
  propLogic31 _ _ _ fact500 fact489 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (Circle)))
theorem fact502 : SecondCountableTopology Circle :=
  propLogic23 _ _ _ fact491 fact501 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (Circle)))
theorem fact503 : RegularSpace Circle :=
  propLogic6 _ _ fact491 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Circle)))
theorem fact504 : TopologyByExample.CountableDimensionalSpace Circle :=
  propLogic37 _ _ _ _ fact499 fact502 fact503 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (Circle)))
theorem fact505 : TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic53 _ _ _ fact504 fact255 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact506 : TopologyByExample.DimAtMostOneSpace (ℕ → Bool) :=
  propLogic0 _ _ fact254 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ → Bool)))
theorem fact507 : TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic53 _ _ _ fact498 fact506 («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact508 : ¬(DiscreteTopology ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic48 _ _ _ fact274 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact509 : ¬(TopologyByExample.EmbeddableInRealLine Circle) := TopologyByExample.PolishSpaces.circle_not_embeddableInRealLine
theorem fact510 : ¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic56 _ _ _ fact509 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact511 : TopologyByExample.FiniteDimensionalSpace (ℕ → Bool) :=
  propLogic6 _ _ fact506 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → Bool)))
theorem fact512 : TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic53 _ _ _ fact499 fact511 («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact513 : TopologyByExample.HasCountableDispersionSet Circle := TopologyByExample.PolishSpaces.circle_hasCountableDispersionSet
theorem fact514 : TopologyByExample.HasCountableDispersionSet (ℕ → Bool) :=
  propLogic6 _ _ fact254 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℕ → Bool)))
theorem fact515 : TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic53 _ _ _ fact513 fact514 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact516 : TopologyByExample.AdmitsTopologicalGroupStructure Circle := TopologyByExample.PolishSpaces.circle_admitsTopologicalGroupStructure
theorem fact517 : TopologyByExample.BihomogeneousSpace Circle :=
  propLogic6 _ _ fact516 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Circle)))
theorem fact518 : TopologyByExample.HomogeneousSpace Circle :=
  propLogic6 _ _ fact517 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Circle)))
theorem fact519 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
theorem fact520 : ¬(DiscreteTopology Circle) :=
  propLogic5 _ _ fact519 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (Circle)))
theorem fact521 : ¬(TopologyByExample.HasIsolatedPoint Circle) :=
  propLogic8 _ _ _ fact518 fact520 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (Circle)))
theorem fact522 : ¬(TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic67 _ _ _ fact521 fact275 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact523 : ¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ → Bool)), @OrderTopology ((Circle) ⊕ (ℕ → Bool)) _ o.toPreorder) :=
  propLogic118 _ _ _ _ _ fact489 fact259 fact519 («conditional_rule.sum-linearly-orderable-compact» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact524 : LocallyCompactSpace Circle :=
  propLogic31 _ _ _ fact500 fact489 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (Circle)))
theorem fact525 : LocallyCompactSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic53 _ _ _ fact524 fact282 («conditional_rule.sum-locally-compact» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact526 : ¬(PreconnectedSpace Bool) :=
  propLogic2 _ _ _ fact250 fact273 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact527 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic14 _ _ _ fact526 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
theorem fact528 : ¬(LocallyConnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic48 _ _ _ fact527 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact529 : ¬(TopologyByExample.PunctiformSpace Circle) := TopologyByExample.PolishSpaces.circle_not_punctiform
theorem fact530 : ¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic56 _ _ _ fact529 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact531 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic7 _ _ fact273 («conditional_rule.countable-power-scattered» (X := (Bool)))
theorem fact532 : ¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic48 _ _ _ fact531 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact533 : SecondCountableTopology ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic53 _ _ _ fact502 fact288 («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact534 : TopologicalSpace.SeparableSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic53 _ _ _ fact501 fact292 («conditional_rule.sum-separable» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact535 : SigmaCompactSpace Circle :=
  propLogic6 _ _ fact489 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Circle)))
theorem fact536 : SigmaCompactSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic53 _ _ _ fact535 fact294 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact537 : T2Space Circle :=
  propLogic6 _ _ fact491 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem fact538 : T1Space Circle :=
  propLogic0 _ _ fact537 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
theorem fact539 : T1Space ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic53 _ _ _ fact538 fact268 («conditional_rule.sum-t1» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact540 : ¬(TotallyDisconnectedSpace Circle) :=
  propLogic4 _ _ fact529 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (Circle)))
theorem fact541 : ¬(TotallyDisconnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic56 _ _ _ fact540 («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact542 : TopologyByExample.EulerCharacteristicZeroSpace Circle := TopologyByExample.CWManifolds.circle_eulerCharacteristicZero
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition543 : Nonempty Circle := by
  have h932 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h932
theorem fact544 : ¬(TopologyByExample.TotallyPathDisconnectedSpace Circle) :=
  have _h933 : Nonempty Circle := condition543
  propLogic81 _ _ fact542 (fun _ ↦ «conditional_rule.nonempty-totally-path-disconnected-implies-not-euler-characteristic-zero» (X := (Circle)))
theorem fact545 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic56 _ _ _ fact544 («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact546 : ¬(TotallySeparatedSpace Circle) :=
  propLogic4 _ _ fact540 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Circle)))
theorem fact547 : ¬(TotallySeparatedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic56 _ _ _ fact546 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact548 : NormalSpace Circle :=
  propLogic23 _ _ _ fact489 fact537 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (Circle)))
theorem fact549 : TopologyByExample.WeaklyInfiniteDimensionalSpace Circle :=
  propLogic31 _ _ _ fact548 fact499 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (Circle)))
theorem fact550 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact551 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h947 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * -
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h946 : CompletelyNormalSpace (ℕ → Bool) := propLogic0 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact550 h947
    exact h946
theorem fact552 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → Bool) :=
  propLogic20 _ _ _ _ fact288 fact551 fact255 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → Bool)))
theorem fact553 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic53 _ _ _ fact549 fact552 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact554 : ¬(ZeroDimensionalSpace Circle) :=
  propLogic82 _ _ _ _ _ fact489 fact537 fact491 fact519 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (Circle)))
theorem fact555 : ¬(ZeroDimensionalSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic56 _ _ _ fact554 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact556 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.isCompletelyMetrizableSpace
theorem fact557 : TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic94 _ _ _ fact556 fact251 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact558 : SecondCountableTopology TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.secondCountableTopology
theorem fact559 : TopologicalSpace.SeparableSpace TopologyByExample.DisjointCubes :=
  propLogic6 _ _ fact558 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.DisjointCubes)))
theorem fact560 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_hasIsolatedPoint
theorem fact561 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DisjointCubes) := TopologyByExample.PolishSpaces.disjointCubes_not_countableDenseHomogeneous
theorem fact562 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) :=
  propLogic119 _ _ _ _ _ _ _ _ _ _ fact559 fact291 fact560 fact250 fact561 («conditional_rule.sum-crowded-discrete-symmetry» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact563 : TopologyByExample.CountableDimensionalSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.countableDimensionalSpace
theorem fact564 : TopologyByExample.CountableDimensionalSpace Bool :=
  propLogic0 _ _ fact286 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (Bool)))
theorem fact565 : TopologyByExample.CountableDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic94 _ _ _ fact563 fact564 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact566 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.DisjointCubes) := TopologyByExample.PolishSpaces.disjointCubes_not_finiteDimensional
theorem fact567 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.DisjointCubes) :=
  propLogic5 _ _ fact566 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.DisjointCubes)))
theorem fact568 : ¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) :=
  propLogic66 _ _ _ fact567 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact569 : ¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) :=
  propLogic66 _ _ _ fact566 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact570 : TopologyByExample.ScatteredSpace Bool :=
  propLogic6 _ _ fact250 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact571 : TopologyByExample.HasIsolatedPoint Bool :=
  propLogic29 _ _ _ fact570 fact269 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (Bool)) (h2 := h2))
theorem fact572 : TopologyByExample.HasIsolatedPoint ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic107 _ _ _ fact571 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact573 : LocallyCompactSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.locallyCompactSpace
theorem fact574 : LocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic94 _ _ _ fact573 fact281 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact575 : LocallyConnectedSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.locallyConnectedSpace
theorem fact576 : LocallyConnectedSpace Bool :=
  propLogic6 _ _ fact250 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (Bool)))
theorem fact577 : LocallyConnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic94 _ _ _ fact575 fact576 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact578 : T2Space TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.t2Space
theorem fact579 : BaireSpace TopologyByExample.DisjointCubes :=
  propLogic0 _ _ fact556 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.DisjointCubes)))
theorem fact580 : LindelofSpace TopologyByExample.DisjointCubes :=
  propLogic0 _ _ fact558 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.DisjointCubes)))
theorem fact581 : WeaklyLocallyCompactSpace TopologyByExample.DisjointCubes :=
  propLogic6 _ _ fact573 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.DisjointCubes)))
theorem fact582 : SigmaCompactSpace TopologyByExample.DisjointCubes :=
  propLogic23 _ _ _ fact580 fact581 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.DisjointCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition583 : Nonempty TopologyByExample.DisjointCubes := by
  have h993 : Nonempty TopologyByExample.DisjointCubes := inferInstance
  exact h993
theorem fact584 : ¬(Subsingleton TopologyByExample.DisjointCubes) :=
  have _h994 : Nonempty TopologyByExample.DisjointCubes := condition583
  propLogic4 _ _ fact560 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.DisjointCubes)))
theorem fact585 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.DisjointCubes) :=
  propLogic76 _ _ _ _ _ fact578 fact579 fact582 fact584 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (TopologyByExample.DisjointCubes)))
theorem fact586 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) :=
  propLogic66 _ _ _ fact585 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact587 : SecondCountableTopology ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic94 _ _ _ fact558 fact287 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact588 : TopologicalSpace.SeparableSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic94 _ _ _ fact559 fact291 («conditional_rule.sum-separable» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact589 : SigmaCompactSpace Bool :=
  propLogic6 _ _ fact258 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Bool)))
theorem fact590 : SigmaCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic94 _ _ _ fact582 fact589 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact591 : TopologicalSpace.MetrizableSpace TopologyByExample.DisjointCubes :=
  propLogic6 _ _ fact556 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.DisjointCubes)))
theorem fact592 : PerfectlyNormalSpace TopologyByExample.DisjointCubes :=
  propLogic6 _ _ fact591 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.DisjointCubes)))
theorem fact593 : CompletelyNormalSpace TopologyByExample.DisjointCubes :=
  propLogic0 _ _ fact592 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.DisjointCubes)))
theorem fact594 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.DisjointCubes :=
  propLogic20 _ _ _ _ fact558 fact593 fact563 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.DisjointCubes)))
theorem fact595 : TopologyByExample.FullyT4Space Bool :=
  propLogic6 _ _ fact250 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (Bool)))
theorem fact596 : NormalSpace Bool :=
  propLogic6 _ _ fact595 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (Bool)))
theorem fact597 : TopologyByExample.DimAtMostOneSpace Bool :=
  propLogic0 _ _ fact286 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (Bool)))
theorem fact598 : TopologyByExample.FiniteDimensionalSpace Bool :=
  propLogic6 _ _ fact597 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Bool)))
theorem fact599 : TopologyByExample.WeaklyInfiniteDimensionalSpace Bool :=
  propLogic31 _ _ _ fact596 fact598 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (Bool)))
theorem fact600 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic94 _ _ _ fact594 fact599 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
end TopologyByExample.Slices.PolishSpaces.Witnesses.Shared03
