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
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.ErdosStars
public import TopologyByExample.Spaces.HilbertCube
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.RSWPol
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealPower
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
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
public import TopologyByExample.Theorems.CompleteProperties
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
public import TopologyByExample.Theorems.Door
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
public import TopologyByExample.Theorems.HasClosedPoint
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
public import TopologyByExample.Theorems.PolishSpacesKeller
public import TopologyByExample.Theorems.PolishSpacesProperties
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
  propLogic84 _ _ _ _ _ _ fact7 fact10 fact8 fact11 fact12 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact14 : SigmaCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 _ _ fact0 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact15 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact16 : T1Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic2 _ _ fact15 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact17 : TopologyByExample.HasCountableDispersionSet TopologyByExample.SineInsertionConstruction.Space := TopologyByExample.OpenProblemSpaceProperties.arclessDecomposableContinuum_hasCountableDispersionSet
theorem fact18 : TopologyByExample.DimAtMostOneSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic85 _ _ _ _ _ fact14 fact3 fact16 fact17 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact19 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 _ _ fact18 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact20 : TopologyByExample.CountableDimensionalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic80 _ _ _ _ fact19 fact9 fact3 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact21 : ¬(DiscreteTopology TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic6 _ _ fact12 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact22 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.PolishSpaces.sineInsertion_not_embeddableInRealLine
theorem fact23 : ¬(Subsingleton TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic5 _ _ fact5 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact24 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic33 _ _ _ _ fact8 fact16 fact23 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact25 : T2Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 _ _ fact2 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact26 : ¬(TotallyDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic37 _ _ _ fact8 fact21 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact27 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic20 _ _ _ fact0 fact26 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact28 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic86 _ _ _ _ _ _ _ _ fact25 fact3 fact9 fact4 fact17 fact27 fact12 (fun _ _ _ _ _ _ h7 ↦ «conditional_rule.homogeneous-baire-cds-not-punctiform-implies-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (h7 := h7))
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
  have h41 : ¬(∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) := propLogic32 (PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space) (∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) fact8 fact12 h42
  exact h41
theorem fact30 : NormalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic8 _ _ _ fact0 fact25 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition31 : Nonempty TopologyByExample.SineInsertionConstruction.Space := by
  have h46 : Nonempty TopologyByExample.SineInsertionConstruction.Space := inferInstance
  exact h46
theorem fact32 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.SineInsertionConstruction.Space) :=
  have _h47 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition31
  propLogic25 _ _ fact6 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact33 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic35 _ _ _ fact8 fact28 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact34 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic87 _ _ _ fact16 fact26 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact35 : ¬(TotallySeparatedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic5 _ _ fact26 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact36 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic31 _ _ _ fact30 fact19 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact37 : ¬(ZeroDimensionalSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic88 _ _ _ _ fact9 fact16 fact22 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact38 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact39 : Finite Bool :=
  have h61 : Finite Bool := inferInstance
  let : Finite Bool := h61
  (by
    let X := Bool
    let h_finite := h61
    exact (inferInstance))
theorem fact40 : AlexandrovDiscrete Bool :=
  propLogic2 _ _ fact39 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Bool)))
theorem fact41 : TopologyByExample.BihomogeneousSpace Bool :=
  propLogic4 _ _ fact38 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Bool)))
theorem fact42 : CompactSpace Bool :=
  propLogic2 _ _ fact39 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact43 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact44 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic2 _ _ fact43 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem fact45 : CompletelyRegularSpace Bool :=
  propLogic4 _ _ fact38 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (Bool)))
theorem fact46 : ¬(Subsingleton Bool) :=
  have h74 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h74
  (by
    let X := Bool
    let h_nontrivial := h74
    exact (not_subsingleton X))
theorem fact47 : ¬(PreconnectedSpace Bool) :=
  propLogic0 _ _ _ fact43 fact46 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact48 : ¬(TopologyByExample.PathPreconnectedSpace Bool) :=
  propLogic5 _ _ fact47 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Bool)))
theorem fact49 : ¬(ContractibleSpace Bool) :=
  propLogic6 _ _ fact48 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (Bool)))
theorem fact50 : Countable Bool :=
  propLogic2 _ _ fact39 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Bool)))
theorem fact51 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic2 _ _ fact43 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact52 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact53 : TopologyByExample.CountableDimensionalSpace Bool :=
  propLogic2 _ _ fact52 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (Bool)))
theorem fact54 : TopologyByExample.DimAtMostOneSpace Bool :=
  propLogic2 _ _ fact52 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (Bool)))
theorem fact55 : TopologyByExample.DoorSpace Bool :=
  propLogic4 _ _ fact43 (fun _ ↦ «conditional_rule.discrete-implies-door» (X := (Bool)))
theorem fact56 : TopologyByExample.FiniteDimensionalSpace Bool :=
  propLogic4 _ _ fact54 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Bool)))
theorem fact57 : ¬(TopologyByExample.FixedPointProperty Bool) :=
  propLogic20 _ _ _ fact38 fact46 (fun _ _ ↦ «conditional_rule.admits-topological-group-structure-fixed-point-property-implies-subsingleton» (X := (Bool)))
theorem fact58 : TopologyByExample.FullyT4Space Bool :=
  propLogic4 _ _ fact43 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition59 : Nonempty Bool := by
  have h98 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h98
  have h97 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h98
    exact (inferInstance))
  exact h97
theorem fact60 : TopologyByExample.HasClosedPoint Bool :=
  have _h99 : Nonempty Bool := condition59
  propLogic4 _ _ fact55 (fun _ ↦ «conditional_rule.door-implies-has-closed-point» (X := (Bool)))
theorem fact61 : TopologyByExample.HasCofiniteTopology Bool :=
  propLogic28 _ _ _ fact43 fact39 (fun _ _ ↦ «conditional_rule.discrete-finite-implies-has-cofinite-topology» (X := (Bool)))
theorem fact62 : TopologyByExample.HasCountableDispersionSet Bool :=
  propLogic4 _ _ fact52 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (Bool)))
theorem fact63 : TopologyByExample.ScatteredSpace Bool :=
  propLogic4 _ _ fact43 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact64 : TopologyByExample.HasIsolatedPoint Bool :=
  propLogic38 _ _ _ fact63 fact38 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (Bool)) (h2 := h2))
theorem fact65 : ¬(TopologyByExample.HomeomorphismFixedPointProperty Bool) :=
  propLogic20 _ _ _ fact43 fact46 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Bool)))
theorem fact66 : TopologyByExample.HomogeneousSpace Bool :=
  propLogic4 _ _ fact41 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact67 : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h114 : (DiscreteTopology Bool) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) := by
      clear * -
      let X : Type _ := Bool
      intro h1
      let : DiscreteTopology Bool := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder)
    have h113 : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder := propLogic4 (DiscreteTopology Bool) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) fact43 h114
    exact h113
theorem fact68 : LocallyCompactSpace Bool :=
  propLogic4 _ _ fact40 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Bool)))
theorem fact69 : LocallyConnectedSpace Bool :=
  propLogic4 _ _ fact43 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (Bool)))
theorem fact70 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic4 _ _ fact43 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact71 : NormalSpace Bool :=
  propLogic4 _ _ fact58 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (Bool)))
theorem fact72 : WeaklyLocallyCompactSpace Bool :=
  propLogic4 _ _ fact43 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (Bool)))
theorem fact73 : ¬(TopologyByExample.NowhereLocallyCompactSpace Bool) :=
  have _h126 : Nonempty Bool := condition59
  propLogic25 _ _ fact72 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (Bool)))
theorem fact74 : TotallyDisconnectedSpace Bool :=
  propLogic26 _ _ _ _ fact42 fact52 fact51 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact75 : TopologyByExample.PunctiformSpace Bool :=
  propLogic2 _ _ fact74 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (Bool)))
theorem fact76 : RegularSpace Bool :=
  propLogic4 _ _ fact45 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Bool)))
theorem fact77 : ¬(TopologyByExample.RigidSpace Bool) :=
  propLogic89 _ _ _ fact65 fact38 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-not-admits-group» (X := (Bool)) (h2 := h2))
theorem fact78 : SecondCountableTopology Bool :=
  propLogic4 _ _ fact52 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact79 : TopologicalSpace.SeparableSpace Bool :=
  propLogic4 _ _ fact78 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact80 : SigmaCompactSpace Bool :=
  propLogic4 _ _ fact42 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Bool)))
theorem fact81 : TopologyByExample.StronglyTwoHomogeneousSpace Bool :=
  propLogic4 _ _ fact43 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (Bool)))
theorem fact82 : T1Space Bool :=
  propLogic4 _ _ fact61 (fun _ ↦ «conditional_rule.has-cofinite-topology-implies-t1» (X := (Bool)))
theorem fact83 : T2Space Bool :=
  propLogic4 _ _ fact70 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact84 : TopologyByExample.TotallyPathDisconnectedSpace Bool :=
  propLogic4 _ _ fact74 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Bool)))
theorem fact85 : TotallySeparatedSpace Bool :=
  propLogic29 _ _ _ fact81 fact47 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (Bool)) (h2 := h2))
theorem fact86 : TopologyByExample.WeaklyInfiniteDimensionalSpace Bool :=
  propLogic31 _ _ _ fact71 fact56 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (Bool)))
theorem fact87 : ZeroDimensionalSpace Bool :=
  propLogic4 _ _ fact43 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact88 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.FiniteErdosStar.Space := TopologyByExample.FiniteErdosStar.isCompletelyMetrizableSpace
theorem fact89 : BaireSpace TopologyByExample.FiniteErdosStar.Space :=
  propLogic2 _ _ fact88 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.FiniteErdosStar.Space)))
theorem fact90 : TopologyByExample.HasDispersionPoint TopologyByExample.FiniteErdosStar.Space := TopologyByExample.FiniteErdosStar.hasDispersionPoint
theorem fact91 : TopologyByExample.BiconnectedSpace TopologyByExample.FiniteErdosStar.Space :=
  propLogic2 _ _ fact90 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.FiniteErdosStar.Space)))
theorem fact92 : TopologicalSpace.MetrizableSpace TopologyByExample.FiniteErdosStar.Space :=
  propLogic4 _ _ fact88 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.FiniteErdosStar.Space)))
theorem fact93 : ParacompactSpace TopologyByExample.FiniteErdosStar.Space :=
  propLogic4 _ _ fact92 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.FiniteErdosStar.Space)))
theorem fact94 : T2Space TopologyByExample.FiniteErdosStar.Space :=
  propLogic4 _ _ fact92 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.FiniteErdosStar.Space)))
theorem fact95 : NormalSpace TopologyByExample.FiniteErdosStar.Space :=
  propLogic9 _ _ _ fact93 fact94 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.FiniteErdosStar.Space)))
theorem fact96 : TopologyByExample.DieudonneCompleteSpace TopologyByExample.FiniteErdosStar.Space :=
  propLogic4 _ _ fact88 (fun _ ↦ «conditional_rule.completely-metrizable-implies-dieudonne-complete» (X := (TopologyByExample.FiniteErdosStar.Space)))
theorem fact97 : CompletelyRegularSpace TopologyByExample.FiniteErdosStar.Space :=
  propLogic2 _ _ fact96 (fun _ ↦ «conditional_rule.dieudonne-complete-implies-completely-regular» (X := (TopologyByExample.FiniteErdosStar.Space)))
theorem fact98 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.FiniteErdosStar.Space) := TopologyByExample.FiniteErdosStar.not_dimAtMostOne
theorem fact99 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.FiniteErdosStar.Space) :=
  propLogic5 _ _ fact98 (fun _ ↦ «conditional_rule.ultraconnected-implies-dim-at-most-one» (X := (TopologyByExample.FiniteErdosStar.Space)))
theorem fact100 : ¬(IndiscreteTopology TopologyByExample.FiniteErdosStar.Space) :=
  propLogic6 _ _ fact99 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (TopologyByExample.FiniteErdosStar.Space)))
theorem fact101 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.FiniteErdosStar.Space) :=
  propLogic35 _ _ _ fact97 fact100 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.FiniteErdosStar.Space)))
theorem fact102 : ¬(CompactSpace TopologyByExample.FiniteErdosStar.Space) :=
  propLogic90 _ _ _ _ fact95 fact91 fact101 (fun _ _ _ ↦ «conditional_rule.compact-normal-biconnected-implies-strongly-connected» (X := (TopologyByExample.FiniteErdosStar.Space)))
theorem fact103 : TopologyByExample.FixedPointProperty TopologyByExample.FiniteErdosStar.Space := TopologyByExample.FiniteErdosStar.fixedPointProperty
theorem fact104 : PreconnectedSpace TopologyByExample.FiniteErdosStar.Space :=
  propLogic2 _ _ fact103 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.FiniteErdosStar.Space)))
theorem fact105 : TopologicalSpace.SeparableSpace TopologyByExample.FiniteErdosStar.Space := TopologyByExample.FiniteErdosStar.separableSpace
theorem fact106 : SecondCountableTopology TopologyByExample.FiniteErdosStar.Space :=
  propLogic8 _ _ _ fact92 fact105 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.FiniteErdosStar.Space)))
theorem fact107 : T1Space TopologyByExample.FiniteErdosStar.Space :=
  propLogic2 _ _ fact94 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FiniteErdosStar.Space)))
theorem fact108 : ¬(Subsingleton TopologyByExample.FiniteErdosStar.Space) :=
  propLogic5 _ _ fact100 (fun _ ↦ «conditional_rule.subsingleton-implies-indiscrete» (X := (TopologyByExample.FiniteErdosStar.Space)))
theorem fact109 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.FiniteErdosStar.Space) :=
  propLogic60 _ _ _ _ fact90 fact107 fact108 (fun _ _ _ ↦ «conditional_rule.homogeneous-has-dispersion-point-t1-implies-subsingleton» (X := (TopologyByExample.FiniteErdosStar.Space)))
theorem fact110 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.FiniteErdosStar.Space) :=
  propLogic91 _ _ _ _ _ fact104 fact106 fact89 fact109 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (TopologyByExample.FiniteErdosStar.Space)))
theorem fact111 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.FiniteErdosStar.Space := TopologyByExample.FiniteErdosStar.finiteDimensional
theorem fact112 : RegularSpace TopologyByExample.FiniteErdosStar.Space :=
  propLogic4 _ _ fact92 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.FiniteErdosStar.Space)))
theorem fact113 : TopologyByExample.CountableDimensionalSpace TopologyByExample.FiniteErdosStar.Space :=
  propLogic80 _ _ _ _ fact111 fact106 fact112 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.FiniteErdosStar.Space)))
theorem fact114 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.FiniteErdosStar.Space) :=
  propLogic5 _ _ fact98 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (TopologyByExample.FiniteErdosStar.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact115 : ¬(∃ o : LinearOrder TopologyByExample.FiniteErdosStar.Space, @OrderTopology TopologyByExample.FiniteErdosStar.Space _ o.toPreorder) := by
  have h200 : (PreconnectedSpace TopologyByExample.FiniteErdosStar.Space) → (∃ o : LinearOrder TopologyByExample.FiniteErdosStar.Space, @OrderTopology TopologyByExample.FiniteErdosStar.Space _ o.toPreorder) → (TopologicalSpace.SeparableSpace TopologyByExample.FiniteErdosStar.Space) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.FiniteErdosStar.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.FiniteErdosStar.Space
    intro h1 h2 h3
    let : PreconnectedSpace TopologyByExample.FiniteErdosStar.Space := h1
    let : TopologicalSpace.SeparableSpace TopologyByExample.FiniteErdosStar.Space := h3
    first
    | exact («conditional_rule.connected-linearly-orderable-separable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.FiniteErdosStar.Space)
    | exact («conditional_rule.connected-linearly-orderable-separable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.FiniteErdosStar.Space)
  have h197 : ¬(∃ o : LinearOrder TopologyByExample.FiniteErdosStar.Space, @OrderTopology TopologyByExample.FiniteErdosStar.Space _ o.toPreorder) := propLogic92 (PreconnectedSpace TopologyByExample.FiniteErdosStar.Space) (TopologyByExample.EmbeddableInRealLine TopologyByExample.FiniteErdosStar.Space) (∃ o : LinearOrder TopologyByExample.FiniteErdosStar.Space, @OrderTopology TopologyByExample.FiniteErdosStar.Space _ o.toPreorder) (TopologicalSpace.SeparableSpace TopologyByExample.FiniteErdosStar.Space) fact104 fact105 fact114 h200
  exact h197
theorem fact116 : ¬(DiscreteTopology TopologyByExample.FiniteErdosStar.Space) :=
  propLogic6 _ _ fact115 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.FiniteErdosStar.Space)))
theorem fact117 : TopologyByExample.HasCountableDispersionSet TopologyByExample.FiniteErdosStar.Space :=
  propLogic2 _ _ fact90 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.FiniteErdosStar.Space)))
theorem fact118 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.FiniteErdosStar.Space) :=
  propLogic33 _ _ _ _ fact104 fact107 fact108 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.FiniteErdosStar.Space)))
theorem fact119 : ¬(WeaklyLocallyCompactSpace TopologyByExample.FiniteErdosStar.Space) :=
  propLogic93 _ _ _ _ fact94 fact91 fact108 (fun _ _ _ ↦ «conditional_rule.weakly-locally-compact-t2-biconnected-implies-subsingleton» (X := (TopologyByExample.FiniteErdosStar.Space)))
theorem fact120 : ¬(LocallyCompactSpace TopologyByExample.FiniteErdosStar.Space) :=
  propLogic6 _ _ fact119 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.FiniteErdosStar.Space)))
theorem fact121 : ¬(LocallyConnectedSpace TopologyByExample.FiniteErdosStar.Space) :=
  propLogic20 _ _ _ fact91 fact101 (fun _ _ ↦ «conditional_rule.biconnected-locally-connected-implies-strongly-connected» (X := (TopologyByExample.FiniteErdosStar.Space)))
theorem fact122 : TopologyByExample.PunctiformSpace TopologyByExample.FiniteErdosStar.Space :=
  propLogic14 _ _ _ fact94 fact91 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-punctiform» (X := (TopologyByExample.FiniteErdosStar.Space)))
theorem fact123 : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.FiniteErdosStar.Space :=
  propLogic67 _ _ _ _ _ fact104 fact94 fact122 fact108 (fun _ _ _ h4 ↦ «conditional_rule.connected-t2-punctiform-not-nlc-implies-subsingleton» (X := (TopologyByExample.FiniteErdosStar.Space)) (h4 := h4))
theorem fact124 : ¬(TopologyByExample.RigidSpace TopologyByExample.FiniteErdosStar.Space) := TopologyByExample.FiniteErdosStar.not_rigid
theorem fact125 : ¬(ZeroDimensionalSpace TopologyByExample.FiniteErdosStar.Space) :=
  propLogic37 _ _ _ fact104 fact100 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.FiniteErdosStar.Space)))
theorem fact126 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.FiniteErdosStar.Space) :=
  propLogic32 _ _ _ fact92 fact125 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.FiniteErdosStar.Space)))
theorem fact127 : ¬(SigmaCompactSpace TopologyByExample.FiniteErdosStar.Space) :=
  propLogic94 _ _ _ _ _ fact112 fact107 fact122 fact125 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-punctiform-implies-zero-dimensional» (X := (TopologyByExample.FiniteErdosStar.Space)))
theorem fact128 : ¬(TotallyDisconnectedSpace TopologyByExample.FiniteErdosStar.Space) :=
  propLogic37 _ _ _ fact104 fact116 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.FiniteErdosStar.Space)))
theorem fact129 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.FiniteErdosStar.Space :=
  propLogic28 _ _ _ fact91 fact94 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (TopologyByExample.FiniteErdosStar.Space)))
theorem fact130 : ¬(TotallySeparatedSpace TopologyByExample.FiniteErdosStar.Space) :=
  propLogic5 _ _ fact128 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.FiniteErdosStar.Space)))
theorem fact131 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.FiniteErdosStar.Space :=
  propLogic31 _ _ _ fact95 fact111 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.FiniteErdosStar.Space)))
theorem fact132 : TopologyByExample.BihomogeneousSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_bihomogeneous
theorem fact133 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
theorem fact134 : CompactSpace (ℕ → unitInterval) :=
  propLogic3 _ _ fact133 («conditional_rule.countable-power-compact» (X := (unitInterval)))
theorem fact135 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
theorem fact136 : WeaklyLocallyCompactSpace unitInterval :=
  propLogic4 _ _ fact133 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (unitInterval)))
theorem fact137 : TopologicalSpace.IsCompletelyMetrizableSpace unitInterval :=
  propLogic9 _ _ _ fact135 fact136 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (unitInterval)))
theorem fact138 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → unitInterval) :=
  propLogic3 _ _ fact137 («conditional_rule.countable-power-completely-metrizable» (X := (unitInterval)))
theorem fact139 : TopologyByExample.FixedPointProperty unitInterval := TopologyByExample.PolishSpaces.unitInterval_fixedPointProperty
theorem fact140 : PreconnectedSpace unitInterval :=
  propLogic2 _ _ fact139 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (unitInterval)))
theorem fact141 : PreconnectedSpace (ℕ → unitInterval) :=
  propLogic3 _ _ fact140 («conditional_rule.countable-power-connected» (X := (unitInterval)))
theorem fact142 : ContractibleSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_contractible
theorem fact143 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_countableDenseHomogeneous
theorem fact144 : T2Space unitInterval :=
  propLogic4 _ _ fact135 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
theorem fact145 : TopologyByExample.LocallyArcConnectedSpace unitInterval := TopologyByExample.locallyArcConnectedSpace_unitInterval
theorem fact146 : LocallyPathConnectedSpace unitInterval :=
  propLogic4 _ _ fact145 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (unitInterval)))
theorem fact147 : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous
theorem fact148 : ¬(DiscreteTopology unitInterval) :=
  propLogic5 _ _ fact147 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (unitInterval)))
theorem fact149 : ¬(TopologyByExample.TotallyPathDisconnectedSpace unitInterval) :=
  propLogic12 _ _ _ fact146 fact148 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (unitInterval)))
theorem fact150 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → unitInterval)) :=
  propLogic70 _ _ _ _ _ fact144 fact149 («conditional_rule.countable-power-closed-arc-dimension» (X := (unitInterval)))
theorem fact151 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → unitInterval)) :=
  propLogic71 _ _ _ _ _ fact144 fact149 («conditional_rule.countable-power-closed-arc-dimension» (X := (unitInterval)))
theorem fact152 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → unitInterval)) :=
  propLogic6 _ _ fact151 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → unitInterval)))
theorem fact153 : ¬(TopologyByExample.AbelianHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_abelian
theorem fact154 : ¬(Subsingleton unitInterval) :=
  propLogic5 _ _ fact153 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (unitInterval)))
theorem fact155 : ¬(DiscreteTopology (ℕ → unitInterval)) :=
  propLogic10 _ _ fact154 («conditional_rule.countable-power-discrete» (X := (unitInterval)))
theorem fact156 : ¬(TopologyByExample.EmbeddableInRealLine (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_embeddableInRealLine
theorem fact157 : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_hasCountableDispersionSet
theorem fact158 : TopologyByExample.HomogeneousSpace (ℕ → unitInterval) :=
  propLogic4 _ _ fact132 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ → unitInterval)))
theorem fact159 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → unitInterval)) :=
  propLogic22 _ _ _ fact158 fact155 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → unitInterval)))
theorem fact160 : ¬(∃ o : LinearOrder (ℕ → unitInterval), @OrderTopology (ℕ → unitInterval) _ o.toPreorder) := TopologyByExample.CompactHausdorff.hilbertCube_not_linearlyOrderable
theorem fact161 : TopologyByExample.CWComplexSpace unitInterval := TopologyByExample.CWManifolds.unitInterval_cwComplexSpace
theorem fact162 : LocallyCompactSpace unitInterval :=
  propLogic31 _ _ _ fact161 fact133 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (unitInterval)))
theorem fact163 : LocallyCompactSpace (ℕ → unitInterval) :=
  propLogic23 _ _ _ fact162 fact133 («conditional_rule.countable-power-locally-compact» (X := (unitInterval)))
theorem fact164 : LocallyConnectedSpace unitInterval :=
  propLogic4 _ _ fact161 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (unitInterval)))
theorem fact165 : LocallyConnectedSpace (ℕ → unitInterval) :=
  propLogic23 _ _ _ fact164 fact140 («conditional_rule.countable-power-locally-connected» (X := (unitInterval)))
theorem fact166 : WeaklyLocallyCompactSpace (ℕ → unitInterval) :=
  propLogic24 _ _ fact133 («conditional_rule.countable-power-weakly-locally-compact» (X := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition167 : Nonempty (ℕ → unitInterval) := by
  have h275 : Nonempty (ℕ → unitInterval) := inferInstance
  exact h275
theorem fact168 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → unitInterval)) :=
  have _h276 : Nonempty (ℕ → unitInterval) := condition167
  propLogic25 _ _ fact166 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (ℕ → unitInterval)))
theorem fact169 : TopologyByExample.ArcConnectedSpace unitInterval := TopologyByExample.arcConnectedSpace_unitInterval
theorem fact170 : TopologyByExample.PathPreconnectedSpace unitInterval :=
  propLogic4 _ _ fact169 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (unitInterval)))
theorem fact171 : TopologyByExample.PathPreconnectedSpace (ℕ → unitInterval) :=
  propLogic3 _ _ fact170 («conditional_rule.countable-power-path-connected» (X := (unitInterval)))
theorem fact172 : ¬(TopologyByExample.PunctiformSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_punctiform
theorem fact173 : ¬(TopologyByExample.PunctiformSpace (ℕ → unitInterval)) :=
  propLogic7 _ _ fact172 («conditional_rule.countable-power-punctiform-reflection» (X := (unitInterval)))
theorem fact174 : ¬(TopologyByExample.RigidSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_rigid
theorem fact175 : ¬(TopologyByExample.ScatteredSpace (ℕ → unitInterval)) :=
  propLogic10 _ _ fact154 («conditional_rule.countable-power-scattered» (X := (unitInterval)))
theorem fact176 : TopologyByExample.EmbeddableInRealLine unitInterval := TopologyByExample.PolishSpaces.unitInterval_embeddableInRealLine
theorem fact177 : SecondCountableTopology unitInterval :=
  propLogic4 _ _ fact176 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (unitInterval)))
theorem fact178 : SecondCountableTopology (ℕ → unitInterval) :=
  propLogic3 _ _ fact177 («conditional_rule.countable-power-second-countable» (X := (unitInterval)))
theorem fact179 : TopologicalSpace.SeparableSpace unitInterval :=
  propLogic73 _ _ fact147 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (unitInterval)) (h1 := h1))
theorem fact180 : TopologicalSpace.SeparableSpace (ℕ → unitInterval) :=
  propLogic3 _ _ fact179 («conditional_rule.countable-power-separable» (X := (unitInterval)))
theorem fact181 : SigmaCompactSpace (ℕ → unitInterval) :=
  propLogic24 _ _ fact133 («conditional_rule.countable-power-sigma-compact» (X := (unitInterval)))
theorem fact182 : ¬(Subsingleton (ℕ → unitInterval)) :=
  propLogic5 _ _ fact155 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (ℕ → unitInterval)))
theorem fact183 : T2Space (ℕ → unitInterval) :=
  propLogic3 _ _ fact144 («conditional_rule.countable-power-t2» (X := (unitInterval)))
theorem fact184 : ¬(TotallyDisconnectedSpace unitInterval) :=
  propLogic5 _ _ fact172 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (unitInterval)))
theorem fact185 : ¬(TotallyDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic1 _ _ fact184 («conditional_rule.countable-power-totally-disconnected» (X := (unitInterval)))
theorem fact186 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic1 _ _ fact149 («conditional_rule.countable-power-totally-path-disconnected» (X := (unitInterval)))
theorem fact187 : ¬(TotallySeparatedSpace unitInterval) :=
  propLogic5 _ _ fact184 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (unitInterval)))
theorem fact188 : ¬(TotallySeparatedSpace (ℕ → unitInterval)) :=
  propLogic1 _ _ fact187 («conditional_rule.countable-power-totally-separated» (X := (unitInterval)))
theorem fact189 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.not_weaklyInfiniteDimensionalSpace_hilbertCube
theorem fact190 : T1Space unitInterval :=
  propLogic2 _ _ fact144 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (unitInterval)))
theorem fact191 : T0Space unitInterval :=
  propLogic2 _ _ fact190 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (unitInterval)))
theorem fact192 : ¬(ZeroDimensionalSpace unitInterval) :=
  propLogic35 _ _ _ fact191 fact187 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (unitInterval)))
theorem fact193 : ¬(ZeroDimensionalSpace (ℕ → unitInterval)) :=
  propLogic1 _ _ fact192 («conditional_rule.countable-power-zero-dimensional» (X := (unitInterval)))
theorem fact194 : CompactSpace (OnePoint ℕ) :=
  propLogic39 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
theorem fact195 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact196 : Countable ℕ :=
  have h325 : Countable ℕ := inferInstance
  let : Countable ℕ := h325
  (by
    let X := ℕ
    let h_countable := h325
    exact (inferInstance))
theorem fact197 : TopologyByExample.EmbeddableInRealLine (OnePoint ℕ) :=
  propLogic40 _ _ _ _ _ _ _ _ fact195 fact196 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem fact198 : TopologicalSpace.MetrizableSpace (OnePoint ℕ) :=
  propLogic4 _ _ fact197 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-metrizable» (X := (OnePoint ℕ)))
theorem fact199 : WeaklyLocallyCompactSpace (OnePoint ℕ) :=
  propLogic4 _ _ fact194 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint ℕ)))
theorem fact200 : TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint ℕ) :=
  propLogic9 _ _ _ fact198 fact199 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (OnePoint ℕ)))
theorem fact201 : Countable (OnePoint ℕ) :=
  propLogic42 _ _ fact196 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
theorem fact202 : TopologyByExample.CountableDimensionalSpace ℕ :=
  propLogic4 _ _ fact196 (fun _ ↦ «conditional_rule.countable-implies-countable-dimensional» (X := (ℕ)))
theorem fact203 : TopologyByExample.CountableDimensionalSpace (OnePoint ℕ) :=
  propLogic43 _ _ fact202 («conditional_rule.one-point-compactification-countable-dimensional» (X := (ℕ)))
theorem fact204 : ¬(Finite ℕ) :=
  have h340 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h340
  (by
    let X := ℕ
    let h_infinite := h340
    exact (Infinite.not_finite))
theorem fact205 : ¬(CompactSpace ℕ) :=
  propLogic0 _ _ _ fact195 fact204 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact206 : ¬(DiscreteTopology (OnePoint ℕ)) :=
  propLogic7 _ _ fact205 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
theorem fact207 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact208 : TopologyByExample.DimAtMostOneSpace ℕ :=
  propLogic2 _ _ fact207 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ)))
theorem fact209 : TopologyByExample.FiniteDimensionalSpace ℕ :=
  propLogic4 _ _ fact208 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ)))
theorem fact210 : TopologyByExample.FiniteDimensionalSpace (OnePoint ℕ) :=
  propLogic2 _ _ fact209 (fun _ ↦ «conditional_rule.one-point-compactification-finite-dimensional» (X := (ℕ)))
theorem fact211 : TopologyByExample.HasCountableDispersionSet ℕ :=
  propLogic4 _ _ fact196 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (ℕ)))
theorem fact212 : TopologyByExample.HasCountableDispersionSet (OnePoint ℕ) :=
  propLogic46 _ _ _ _ _ _ _ _ fact211 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem fact213 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic4 _ _ fact195 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact214 : TopologyByExample.ScatteredSpace (OnePoint ℕ) :=
  propLogic42 _ _ fact213 («conditional_rule.one-point-compactification-scattered» (X := (ℕ)))
theorem fact215 : ¬(TopologyByExample.NowhereLocallyCompactSpace (OnePoint ℕ)) :=
  propLogic47 _ _ _ _ _ _ _ _ («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem fact216 : TopologyByExample.HasIsolatedPoint (OnePoint ℕ) :=
  propLogic48 _ _ _ fact214 fact215 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-nowhere-locally-compact» (X := (OnePoint ℕ)) (h2 := h2))
theorem fact217 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic4 _ _ fact195 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact218 : T2Space ℕ :=
  propLogic4 _ _ fact217 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact219 : T1Space ℕ :=
  propLogic2 _ _ fact218 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact220 : T1Space (OnePoint ℕ) :=
  propLogic42 _ _ fact219 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
theorem fact221 : TotallyDisconnectedSpace (OnePoint ℕ) :=
  propLogic28 _ _ _ fact214 fact220 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint ℕ)))
theorem fact222 : ¬(LocallyConnectedSpace (OnePoint ℕ)) :=
  propLogic50 _ _ _ fact221 fact206 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (OnePoint ℕ)))
theorem fact223 : WeaklyLocallyCompactSpace ℕ :=
  propLogic4 _ _ fact195 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
theorem fact224 : NormalSpace (OnePoint ℕ) :=
  propLogic51 _ _ _ _ fact218 fact223 («conditional_rule.one-point-compactification-normal» (X := (ℕ)))
theorem fact225 : TopologyByExample.PunctiformSpace (OnePoint ℕ) :=
  propLogic2 _ _ fact221 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (OnePoint ℕ)))
theorem fact226 : SecondCountableTopology (OnePoint ℕ) :=
  propLogic4 _ _ fact197 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (OnePoint ℕ)))
theorem fact227 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic4 _ _ fact196 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact228 : TopologicalSpace.SeparableSpace (OnePoint ℕ) :=
  propLogic42 _ _ fact227 («conditional_rule.one-point-compactification-separable» (X := (ℕ)))
theorem fact229 : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint ℕ) :=
  propLogic28 _ _ _ fact201 fact220 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (OnePoint ℕ)))
theorem fact230 : TopologyByExample.RigidSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.rigidSpace
theorem fact231 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact230 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact232 : ¬(CompactSpace TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_compactSpace
theorem fact233 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.isCompletelyMetrizableSpace
theorem fact234 : ContractibleSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.contractibleSpace
theorem fact235 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenRigidDendrite :=
  propLogic4 _ _ fact234 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact236 : PreconnectedSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact235 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact237 : SecondCountableTopology TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.secondCountableTopology
theorem fact238 : LindelofSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact237 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact239 : LocallyCompactSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.locallyCompactSpace
theorem fact240 : WeaklyLocallyCompactSpace TopologyByExample.OpenRigidDendrite :=
  propLogic4 _ _ fact239 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact241 : SigmaCompactSpace TopologyByExample.OpenRigidDendrite :=
  propLogic8 _ _ _ fact238 fact240 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact242 : TopologicalSpace.MetrizableSpace TopologyByExample.OpenRigidDendrite :=
  propLogic4 _ _ fact233 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact243 : RegularSpace TopologyByExample.OpenRigidDendrite :=
  propLogic4 _ _ fact242 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact244 : T2Space TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.t2Space
theorem fact245 : T1Space TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact244 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact246 : TopologyByExample.HasCountableDispersionSet TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.hasCountableDispersionSet
theorem fact247 : TopologyByExample.DimAtMostOneSpace TopologyByExample.OpenRigidDendrite :=
  propLogic85 _ _ _ _ _ fact241 fact243 fact245 fact246 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact248 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic4 _ _ fact247 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact249 : TopologyByExample.CountableDimensionalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic80 _ _ _ _ fact248 fact237 fact243 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact250 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_embeddableInRealLine
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact251 : ¬(∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) := by
  have h413 : (SecondCountableTopology TopologyByExample.OpenRigidDendrite) → (∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenRigidDendrite
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.OpenRigidDendrite := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite)
  have h412 : ¬(∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) := propLogic22 (TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) (∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) (SecondCountableTopology TopologyByExample.OpenRigidDendrite) fact237 fact250 h413
  exact h412
theorem fact252 : ¬(DiscreteTopology TopologyByExample.OpenRigidDendrite) :=
  propLogic6 _ _ fact251 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact253 : ¬(Finite TopologyByExample.OpenRigidDendrite) :=
  propLogic5 _ _ fact232 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact254 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition255 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h419 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h419
theorem fact256 : ¬(Subsingleton TopologyByExample.OpenRigidDendrite) :=
  have _h420 : Nonempty TopologyByExample.OpenRigidDendrite := condition255
  propLogic5 _ _ fact254 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact257 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.OpenRigidDendrite) :=
  propLogic33 _ _ _ _ fact236 fact245 fact256 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact258 : LocallyConnectedSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.locallyConnectedSpace
theorem fact259 : ParacompactSpace TopologyByExample.OpenRigidDendrite :=
  propLogic4 _ _ fact242 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact260 : NormalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic9 _ _ _ fact259 fact244 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact261 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.OpenRigidDendrite) :=
  have _h428 : Nonempty TopologyByExample.OpenRigidDendrite := condition255
  propLogic25 _ _ fact240 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact262 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic35 _ _ _ fact235 fact256 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact263 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic6 _ _ fact262 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact264 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic95 _ _ _ _ fact245 fact231 fact253 (fun _ _ _ ↦ «conditional_rule.scattered-t1-abelian-homeo-implies-finite» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact265 : TopologicalSpace.SeparableSpace TopologyByExample.OpenRigidDendrite :=
  propLogic4 _ _ fact237 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact266 : ¬(TotallyDisconnectedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic6 _ _ fact262 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact267 : ¬(TotallySeparatedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic5 _ _ fact266 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact268 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic31 _ _ _ fact260 fact248 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact269 : ¬(ZeroDimensionalSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic88 _ _ _ _ fact237 fact245 fact250 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact270 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact271 : TopologicalSpace.IsCompletelyMetrizableSpace (ℝ × ℝ) :=
  propLogic96 _ _ fact270 fact270 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact272 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact273 : TopologyByExample.CountableDimensionalSpace ℝ :=
  propLogic2 _ _ fact272 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℝ)))
theorem fact274 : TopologyByExample.CountableDimensionalSpace (ℝ × ℝ) :=
  propLogic96 _ _ fact273 fact273 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℝ)) (Y := (ℝ)))
theorem fact275 : ¬(TopologyByExample.DimAtMostOneSpace (ℝ × ℝ)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_plane
theorem fact276 : TopologyByExample.FiniteDimensionalSpace (ℝ × ℝ) := TopologyByExample.PolishSpaces.plane_finiteDimensional
theorem fact277 : ¬(TopologyByExample.HasCountableDispersionSet (ℝ × ℝ)) := TopologyByExample.PolishSpaces.plane_not_hasCountableDispersionSet
theorem fact278 : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem fact279 : TopologyByExample.BihomogeneousSpace ℝ :=
  propLogic4 _ _ fact278 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ)))
theorem fact280 : TopologyByExample.HomogeneousSpace ℝ :=
  propLogic4 _ _ fact279 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ)))
theorem fact281 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact282 : PreconnectedSpace ℝ :=
  propLogic2 _ _ fact281 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact283 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition284 : Nonempty ℝ := by
  have h462 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h462
theorem fact285 : ¬(Subsingleton ℝ) :=
  have _h463 : Nonempty ℝ := condition284
  propLogic5 _ _ fact283 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact286 : ¬(DiscreteTopology ℝ) :=
  propLogic32 _ _ _ fact282 fact285 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact287 : ¬(TopologyByExample.HasIsolatedPoint ℝ) :=
  propLogic22 _ _ _ fact280 fact286 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℝ)))
theorem fact288 : ¬(TopologyByExample.HasIsolatedPoint (ℝ × ℝ)) :=
  propLogic74 _ _ fact287 («conditional_rule.product-has-isolated-point» (X := (ℝ)) (Y := (ℝ)))
theorem fact289 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact290 : LocallyConnectedSpace ℝ :=
  propLogic2 _ _ fact289 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact291 : LocallyConnectedSpace (ℝ × ℝ) :=
  propLogic96 _ _ fact290 fact290 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact292 : CompletelyRegularSpace ℝ :=
  propLogic4 _ _ fact278 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℝ)))
theorem fact293 : RegularSpace ℝ :=
  propLogic4 _ _ fact292 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℝ)))
theorem fact294 : RegularSpace (ℝ × ℝ) :=
  propLogic96 _ _ fact293 fact293 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact295 : SecondCountableTopology ℝ :=
  propLogic4 _ _ fact272 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact296 : TopologyByExample.SigmaLocallyFiniteBase ℝ :=
  propLogic4 _ _ fact295 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (ℝ)))
theorem fact297 : TopologyByExample.SigmaLocallyFiniteBase (ℝ × ℝ) :=
  propLogic96 _ _ fact296 fact296 (fun _ _ ↦ «conditional_rule.product-sigma-locally-finite-base.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact298 : NormalSpace (ℝ × ℝ) :=
  propLogic9 _ _ _ fact294 fact297 (fun _ _ ↦ «conditional_rule.regular-sigma-locally-finite-base-implies-normal» (X := (ℝ × ℝ)))
theorem fact299 : SecondCountableTopology (ℝ × ℝ) :=
  propLogic96 _ _ fact295 fact295 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact300 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic4 _ _ fact295 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (ℝ)))
theorem fact301 : TopologicalSpace.SeparableSpace (ℝ × ℝ) :=
  propLogic96 _ _ fact300 fact300 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℝ)) (Y := (ℝ)))
theorem fact302 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact303 : SigmaCompactSpace ℝ :=
  propLogic2 _ _ fact302 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact304 : SigmaCompactSpace (ℝ × ℝ) :=
  propLogic96 _ _ fact303 fact303 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact305 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ × ℝ) :=
  propLogic31 _ _ _ fact298 fact276 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (ℝ × ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition306 : Nonempty (ℕ → Bool) := by
  have h499 : Nonempty (ℕ → Bool) := inferInstance
  exact h499
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition307 : Nonempty ℕ := by
  have h502 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h502
  have h501 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h502
    exact (inferInstance))
  exact h501
theorem fact308 : ¬(CompactSpace ((ℕ → Bool) × (ℕ))) :=
  have _h500 : Nonempty (ℕ → Bool) := condition306
  have _h503 : Nonempty ℕ := condition307
  propLogic69 _ _ _ fact205 («conditional_rule.product-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact309 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic3 _ _ fact44 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
theorem fact310 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogic2 _ _ fact195 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
theorem fact311 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic56 _ _ _ fact309 fact310 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact312 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact313 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h513 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * -
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h512 : CompletelyNormalSpace (ℕ → Bool) := propLogic2 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact312 h513
    exact h512
theorem fact314 : CompletelyNormalSpace ((ℕ → Bool) × (ℕ)) :=
  have _h514 : Nonempty ℕ := condition307
  propLogic97 _ _ _ fact195 fact313 («conditional_rule.product-with-discrete-second-factor-completely-normal» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact315 : TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → Bool) := TopologyByExample.HomeoGroups.cantor_slh
theorem fact316 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) :=
  propLogic8 _ _ _ fact309 fact315 (fun _ _ ↦ «conditional_rule.completely-metrizable-strongly-locally-homogeneous-implies-cdh» (X := (ℕ → Bool)))
theorem fact317 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic98 _ _ _ _ _ fact316 fact195 («conditional_rule.product-discrete-cdh» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact318 : TopologyByExample.EmbeddableInRealLine (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_embeddableInRealLine
theorem fact319 : TopologyByExample.CountableDimensionalSpace (ℕ → Bool) :=
  propLogic2 _ _ fact318 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ → Bool)))
theorem fact320 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic56 _ _ _ fact319 fact202 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact321 : CompactSpace (ℕ → Bool) :=
  propLogic3 _ _ fact42 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact322 : LindelofSpace ℕ :=
  propLogic4 _ _ fact196 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (ℕ)))
theorem fact323 : LindelofSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic99 _ _ _ _ _ fact321 fact322 («conditional_rule.product-lindelof-compact-factor» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact324 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic3 _ _ fact87 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact325 : ZeroDimensionalSpace ℕ :=
  propLogic4 _ _ fact195 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact326 : ZeroDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic56 _ _ _ fact324 fact325 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact327 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic9 _ _ _ fact323 fact326 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := ((ℕ → Bool) × (ℕ))))
theorem fact328 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic10 _ _ fact46 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact329 : ¬(DiscreteTopology ((ℕ → Bool) × (ℕ))) :=
  have _h541 : Nonempty ℕ := condition307
  propLogic52 _ _ fact328 («conditional_rule.product-discrete-first-factor» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact330 : SecondCountableTopology (ℕ → Bool) :=
  propLogic3 _ _ fact78 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact331 : SecondCountableTopology ℕ :=
  propLogic4 _ _ fact207 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact332 : SecondCountableTopology ((ℕ → Bool) × (ℕ)) :=
  propLogic56 _ _ _ fact330 fact331 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact333 : T1Space (ℕ → Bool) :=
  propLogic3 _ _ fact82 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact334 : T1Space ((ℕ → Bool) × (ℕ)) :=
  propLogic56 _ _ _ fact333 fact219 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact335 : TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) × (ℕ)) :=
  propLogic11 _ _ _ _ fact326 fact332 fact334 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := ((ℕ → Bool) × (ℕ))))
theorem fact336 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic4 _ _ fact327 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := ((ℕ → Bool) × (ℕ))))
theorem fact337 : TopologyByExample.HasCountableDispersionSet (ℕ → Bool) :=
  propLogic4 _ _ fact318 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℕ → Bool)))
theorem fact338 : T0Space ℕ :=
  propLogic4 _ _ fact213 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact339 : TotallySeparatedSpace ℕ :=
  propLogic14 _ _ _ fact325 fact338 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem fact340 : TotallyDisconnectedSpace ℕ :=
  propLogic2 _ _ fact339 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem fact341 : TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) × (ℕ)) :=
  have _h566 : Nonempty (ℕ → Bool) := condition306
  have _h567 : Nonempty ℕ := condition307
  propLogic100 _ _ _ _ _ _ _ _ _ _ _ _ _ fact337 fact196 fact340 («conditional_rule.product-cds-polish-clauses» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact342 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic4 _ _ fact66 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
theorem fact343 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic22 _ _ _ fact342 fact328 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
theorem fact344 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (ℕ))) :=
  propLogic59 _ _ _ fact343 («conditional_rule.product-has-isolated-point» (X := (ℕ → Bool)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact345 : ∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h576 : (ZeroDimensionalSpace ((ℕ → Bool) × (ℕ))) → (SecondCountableTopology ((ℕ → Bool) × (ℕ))) → (T1Space ((ℕ → Bool) × (ℕ))) → (∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder) := by
      clear * -
      let X : Type _ := (ℕ → Bool) × (ℕ)
      intro h1 h2 h3
      let : ZeroDimensionalSpace ((ℕ → Bool) × (ℕ)) := h1
      let : SecondCountableTopology ((ℕ → Bool) × (ℕ)) := h2
      let : T1Space ((ℕ → Bool) × (ℕ)) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder)
    have h575 : ∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder := propLogic11 (∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder) (SecondCountableTopology ((ℕ → Bool) × (ℕ))) (T1Space ((ℕ → Bool) × (ℕ))) (ZeroDimensionalSpace ((ℕ → Bool) × (ℕ))) fact326 fact332 fact334 h576
    exact h575
theorem fact346 : LocallyCompactSpace (ℕ → Bool) :=
  propLogic23 _ _ _ fact68 fact42 («conditional_rule.countable-power-locally-compact» (X := (Bool)))
theorem fact347 : LocallyConnectedSpace ℕ :=
  propLogic4 _ _ fact195 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact348 : LocallyCompactSpace ℕ :=
  propLogic14 _ _ _ fact347 fact207 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (ℕ)))
theorem fact349 : LocallyCompactSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic56 _ _ _ fact346 fact348 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact350 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic17 _ _ _ fact47 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
theorem fact351 : ¬(LocallyConnectedSpace ((ℕ → Bool) × (ℕ))) :=
  have _h588 : Nonempty (ℕ → Bool) := condition306
  have _h589 : Nonempty ℕ := condition307
  propLogic59 _ _ _ fact350 («conditional_rule.product-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact352 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic24 _ _ fact42 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
theorem fact353 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → Bool)) :=
  have _h595 : Nonempty (ℕ → Bool) := condition306
  propLogic25 _ _ fact352 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (ℕ → Bool)))
theorem fact354 : ¬(TopologyByExample.NowhereLocallyCompactSpace ℕ) :=
  have _h598 : Nonempty ℕ := condition307
  propLogic25 _ _ fact223 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (ℕ)))
theorem fact355 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (ℕ))) :=
  propLogic72 _ _ _ fact353 fact354 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact356 : ¬(TopologyByExample.RigidSpace (ℕ → Bool)) :=
  propLogic27 _ _ _ _ _ fact324 fact309 fact330 fact328 (fun _ _ _ _ ↦ «conditional_rule.zero-dim-polish-rigid-implies-discrete» (X := (ℕ → Bool)))
theorem fact357 : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (ℕ))) :=
  have _h604 : Nonempty (ℕ → Bool) := condition306
  have _h605 : Nonempty ℕ := condition307
  propLogic64 _ _ _ fact356 («conditional_rule.product-rigid-reflects» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact358 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic10 _ _ fact46 («conditional_rule.countable-power-scattered» (X := (Bool)))
theorem fact359 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (ℕ))) :=
  have _h610 : Nonempty (ℕ → Bool) := condition306
  have _h611 : Nonempty ℕ := condition307
  propLogic59 _ _ _ fact358 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact360 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic3 _ _ fact79 («conditional_rule.countable-power-separable» (X := (Bool)))
theorem fact361 : TopologicalSpace.SeparableSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic56 _ _ _ fact360 fact227 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact362 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic24 _ _ fact42 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
theorem fact363 : SigmaCompactSpace ℕ :=
  propLogic4 _ _ fact196 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ)))
theorem fact364 : SigmaCompactSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic56 _ _ _ fact362 fact363 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact365 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic3 _ _ fact74 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
theorem fact366 : TotallyDisconnectedSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic56 _ _ _ fact365 fact340 (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact367 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool) :=
  propLogic3 _ _ fact84 («conditional_rule.countable-power-totally-path-disconnected» (X := (Bool)))
theorem fact368 : ExtremallyDisconnected ℕ :=
  propLogic4 _ _ fact195 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (ℕ)))
theorem fact369 : TopologyByExample.SequentiallyDiscreteSpace ℕ :=
  propLogic8 _ _ _ fact368 fact218 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (ℕ)))
theorem fact370 : TopologyByExample.TotallyPathDisconnectedSpace ℕ :=
  propLogic4 _ _ fact369 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (ℕ)))
theorem fact371 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic56 _ _ _ fact367 fact370 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact372 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic19 _ _ _ _ fact332 fact314 fact320 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (ℕ))))
theorem fact373 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → ℝ) := TopologyByExample.PolishSpaces.realPower_admitsTopologicalGroupStructure
theorem fact374 : TopologyByExample.BihomogeneousSpace (ℕ → ℝ) :=
  propLogic4 _ _ fact373 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ → ℝ)))
theorem fact375 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact376 : ¬(CompactSpace (ℕ → ℝ)) :=
  propLogic45 _ _ fact375 («conditional_rule.countable-power-compact» (X := (ℝ)))
theorem fact377 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → ℝ)) := TopologyByExample.HomeoGroups.realPower_not_compactOpenHomeoGroup
theorem fact378 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℝ) :=
  propLogic42 _ _ fact270 («conditional_rule.countable-power-completely-metrizable» (X := (ℝ)))
theorem fact379 : PreconnectedSpace (ℕ → ℝ) :=
  propLogic42 _ _ fact282 («conditional_rule.countable-power-connected» (X := (ℝ)))
theorem fact380 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℝ) := TopologyByExample.PolishSpaces.realPower_countableDenseHomogeneous
theorem fact381 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact382 : T2Space ℝ :=
  propLogic4 _ _ fact381 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact383 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ) :=
  propLogic35 _ _ _ fact281 fact285 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (ℝ)))
theorem fact384 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → ℝ)) :=
  propLogic70 _ _ _ _ _ fact382 fact383 («conditional_rule.countable-power-closed-arc-dimension» (X := (ℝ)))
theorem fact385 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → ℝ)) :=
  propLogic71 _ _ _ _ _ fact382 fact383 («conditional_rule.countable-power-closed-arc-dimension» (X := (ℝ)))
theorem fact386 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → ℝ)) :=
  propLogic6 _ _ fact385 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → ℝ)))
theorem fact387 : ¬(DiscreteTopology (ℕ → ℝ)) :=
  propLogic10 _ _ fact285 («conditional_rule.countable-power-discrete» (X := (ℝ)))
theorem fact388 : ¬(TopologyByExample.EmbeddableInRealLine (ℕ → ℝ)) := TopologyByExample.PolishSpaces.realPower_not_embeddableInRealLine
theorem fact389 : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → ℝ)) := TopologyByExample.PolishSpaces.realPower_not_hasCountableDispersionSet
theorem fact390 : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℝ) := TopologyByExample.PolishSpaces.realPower_nowhereLocallyCompact
theorem fact391 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → ℝ)) :=
  propLogic16 _ _ fact390 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ → ℝ)))
theorem fact392 : TopologyByExample.HomogeneousSpace (ℕ → ℝ) :=
  propLogic2 _ _ fact280 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (ℝ)))
theorem fact393 : ¬(LocallyCompactSpace (ℕ → ℝ)) :=
  propLogic101 _ _ _ fact375 («conditional_rule.countable-power-locally-compact» (X := (ℝ)))
theorem fact394 : LocallyConnectedSpace (ℕ → ℝ) :=
  propLogic102 _ _ _ fact290 fact282 («conditional_rule.countable-power-locally-connected» (X := (ℝ)))
theorem fact395 : ¬(TopologyByExample.PunctiformSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_punctiform
theorem fact396 : ¬(TopologyByExample.PunctiformSpace (ℕ → ℝ)) :=
  propLogic52 _ _ fact395 («conditional_rule.countable-power-punctiform-reflection» (X := (ℝ)))
theorem fact397 : ¬(TopologyByExample.RigidSpace (ℕ → ℝ)) :=
  propLogic5 _ _ fact377 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (ℕ → ℝ)))
theorem fact398 : ¬(TopologyByExample.ScatteredSpace (ℕ → ℝ)) :=
  propLogic10 _ _ fact285 («conditional_rule.countable-power-scattered» (X := (ℝ)))
theorem fact399 : SecondCountableTopology (ℕ → ℝ) :=
  propLogic42 _ _ fact295 («conditional_rule.countable-power-second-countable» (X := (ℝ)))
theorem fact400 : TopologicalSpace.SeparableSpace (ℕ → ℝ) :=
  propLogic42 _ _ fact300 («conditional_rule.countable-power-separable» (X := (ℝ)))
theorem fact401 : ¬(SigmaCompactSpace (ℕ → ℝ)) :=
  propLogic18 _ _ fact375 («conditional_rule.countable-power-sigma-compact» (X := (ℝ)))
theorem fact402 : ¬(Subsingleton (ℕ → ℝ)) :=
  propLogic5 _ _ fact377 (fun _ ↦ «conditional_rule.subsingleton-implies-compact-open-homeo-group» (X := (ℕ → ℝ)))
theorem fact403 : ¬(TotallyDisconnectedSpace ℝ) :=
  propLogic5 _ _ fact395 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℝ)))
theorem fact404 : ¬(TotallyDisconnectedSpace (ℕ → ℝ)) :=
  propLogic45 _ _ fact403 («conditional_rule.countable-power-totally-disconnected» (X := (ℝ)))
theorem fact405 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → ℝ)) :=
  propLogic45 _ _ fact383 («conditional_rule.countable-power-totally-path-disconnected» (X := (ℝ)))
theorem fact406 : ¬(TotallySeparatedSpace ℝ) :=
  propLogic5 _ _ fact403 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℝ)))
theorem fact407 : ¬(TotallySeparatedSpace (ℕ → ℝ)) :=
  propLogic45 _ _ fact406 («conditional_rule.countable-power-totally-separated» (X := (ℝ)))
theorem fact408 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℝ)) := TopologyByExample.PolishSpaces.not_weaklyInfiniteDimensionalSpace_realPower
theorem fact409 : ¬(IndiscreteTopology ℝ) :=
  propLogic5 _ _ fact375 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact410 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic37 _ _ _ fact282 fact409 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact411 : ¬(ZeroDimensionalSpace (ℕ → ℝ)) :=
  propLogic45 _ _ fact410 («conditional_rule.countable-power-zero-dimensional» (X := (ℝ)))
theorem fact412 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RSWSpace := TopologyByExample.rswSpace_completelyMetrizable
theorem fact413 : TopologicalSpace.MetrizableSpace TopologyByExample.RSWSpace :=
  propLogic4 _ _ fact412 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RSWSpace)))
theorem fact414 : PerfectlyNormalSpace TopologyByExample.RSWSpace :=
  propLogic4 _ _ fact413 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RSWSpace)))
theorem fact415 : CompletelyNormalSpace TopologyByExample.RSWSpace :=
  propLogic2 _ _ fact414 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RSWSpace)))
theorem fact416 : TopologicalSpace.SeparableSpace TopologyByExample.RSWSpace := TopologyByExample.rswSpace_separable
theorem fact417 : SecondCountableTopology TopologyByExample.RSWSpace :=
  propLogic8 _ _ _ fact413 fact416 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RSWSpace)))
theorem fact418 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RSWSpace) := TopologyByExample.rswSpace_not_weaklyInfiniteDimensional
theorem fact419 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RSWSpace) :=
  propLogic62 _ _ _ _ fact417 fact415 fact418 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RSWSpace)))
theorem fact420 : ParacompactSpace TopologyByExample.RSWSpace :=
  propLogic4 _ _ fact413 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.RSWSpace)))
theorem fact421 : TotallySeparatedSpace TopologyByExample.RSWSpace := TopologyByExample.rswSpace_totallySeparated
theorem fact422 : T2Space TopologyByExample.RSWSpace :=
  propLogic2 _ _ fact421 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.RSWSpace)))
theorem fact423 : NormalSpace TopologyByExample.RSWSpace :=
  propLogic9 _ _ _ fact420 fact422 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.RSWSpace)))
theorem fact424 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RSWSpace) :=
  propLogic0 _ _ _ fact423 fact418 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RSWSpace)))
theorem fact425 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RSWSpace) :=
  propLogic6 _ _ fact424 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.RSWSpace)))
theorem fact426 : TotallyDisconnectedSpace TopologyByExample.RSWSpace :=
  propLogic2 _ _ fact421 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RSWSpace)))
theorem fact427 : TopologyByExample.HasCountableDispersionSet TopologyByExample.RSWSpace :=
  propLogic2 _ _ fact426 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RSWSpace)))
theorem fact428 : TopologyByExample.HasIsolatedPoint TopologyByExample.RSWSpace := TopologyByExample.rswSpace_hasIsolatedPoint
theorem fact429 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RSWSpace) :=
  propLogic57 _ _ fact428 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (TopologyByExample.RSWSpace)))
theorem fact430 : TopologyByExample.PunctiformSpace TopologyByExample.RSWSpace :=
  propLogic2 _ _ fact426 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (TopologyByExample.RSWSpace)))
theorem fact431 : ¬(TopologyByExample.RigidSpace TopologyByExample.RSWSpace) := TopologyByExample.rswSpace_not_rigid
theorem fact432 : T1Space TopologyByExample.RSWSpace :=
  propLogic2 _ _ fact422 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RSWSpace)))
theorem fact433 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RSWSpace :=
  propLogic4 _ _ fact426 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.RSWSpace)))
theorem fact434 : CompactSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic103 _ _ _ fact321 fact42 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact435 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic103 _ _ _ fact309 fact44 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact436 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic56 _ _ _ fact316 fact51 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact437 : TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic104 _ _ _ fact64 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact438 : LocallyCompactSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic103 _ _ _ fact346 fact68 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact439 : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic59 _ _ _ fact350 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact440 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic103 _ _ _ fact360 fact79 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact441 : SigmaCompactSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic103 _ _ _ fact362 fact80 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact442 : ¬(CompactSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic83 _ _ _ fact205 («conditional_rule.sum-compact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact443 : TopologyByExample.EmbeddableInRealLine (OnePoint (ℕ)) :=
  propLogic40 _ _ _ _ _ _ _ _ fact195 fact196 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem fact444 : TopologicalSpace.MetrizableSpace (OnePoint (ℕ)) :=
  propLogic4 _ _ fact443 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-metrizable» (X := (OnePoint (ℕ))))
theorem fact445 : CompactSpace (OnePoint (ℕ)) :=
  propLogic39 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
theorem fact446 : WeaklyLocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic4 _ _ fact445 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint (ℕ))))
theorem fact447 : TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint (ℕ)) :=
  propLogic9 _ _ _ fact444 fact446 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (OnePoint (ℕ))))
theorem fact448 : TopologicalSpace.IsCompletelyMetrizableSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic79 _ _ _ fact447 fact310 («conditional_rule.sum-completely-metrizable» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact449 : TopologyByExample.CountableDimensionalSpace (OnePoint (ℕ)) :=
  propLogic43 _ _ fact202 («conditional_rule.one-point-compactification-countable-dimensional» (X := (ℕ)))
theorem fact450 : TopologyByExample.CountableDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic79 _ _ _ fact449 fact202 («conditional_rule.sum-countable-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact451 : TopologyByExample.DimAtMostOneSpace (OnePoint (ℕ)) :=
  propLogic44 _ _ _ _ fact218 fact223 fact208 («conditional_rule.one-point-compactification-dim-at-most-one» (X := (ℕ)))
theorem fact452 : TopologyByExample.DimAtMostOneSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic79 _ _ _ fact451 fact208 («conditional_rule.sum-dim-at-most-one» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact453 : ¬(DiscreteTopology (OnePoint (ℕ))) :=
  propLogic7 _ _ fact205 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
theorem fact454 : ¬(DiscreteTopology ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic81 _ _ _ fact453 («conditional_rule.sum-discrete» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact455 : TopologyByExample.EmbeddableInRealLine ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic79 _ _ _ fact443 fact207 («conditional_rule.sum-embeddable-in-real-line» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact456 : TopologyByExample.FiniteDimensionalSpace (OnePoint (ℕ)) :=
  propLogic2 _ _ fact209 (fun _ ↦ «conditional_rule.one-point-compactification-finite-dimensional» (X := (ℕ)))
theorem fact457 : TopologyByExample.FiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic79 _ _ _ fact456 fact209 («conditional_rule.sum-finite-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact458 : TopologyByExample.HasCountableDispersionSet (OnePoint (ℕ)) :=
  propLogic46 _ _ _ _ _ _ _ _ fact211 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem fact459 : TopologyByExample.HasCountableDispersionSet ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic79 _ _ _ fact458 fact211 («conditional_rule.sum-has-countable-dispersion-set» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact460 : TopologyByExample.AdmitsTopologicalGroupStructure ℕ := TopologyByExample.PolishSpaces.nat_admitsTopologicalGroupStructure
theorem fact461 : TopologyByExample.HasIsolatedPoint ℕ :=
  propLogic38 _ _ _ fact213 fact460 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (ℕ)) (h2 := h2))
theorem fact462 : TopologyByExample.HasIsolatedPoint ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic105 _ _ _ fact461 («conditional_rule.sum-has-isolated-point-clauses» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact463 : ZeroDimensionalSpace (OnePoint (ℕ)) :=
  propLogic54 _ _ _ fact325 fact223 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (ℕ)))
theorem fact464 : ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic79 _ _ _ fact463 fact325 («conditional_rule.sum-zero-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact465 : SecondCountableTopology (OnePoint (ℕ)) :=
  propLogic4 _ _ fact443 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (OnePoint (ℕ))))
theorem fact466 : SecondCountableTopology ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic79 _ _ _ fact465 fact331 («conditional_rule.sum-second-countable» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact467 : T1Space (OnePoint (ℕ)) :=
  propLogic42 _ _ fact219 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
theorem fact468 : T1Space ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic79 _ _ _ fact467 fact219 («conditional_rule.sum-t1» (X := (OnePoint (ℕ))) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact469 : ∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h798 : (ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ))) → (SecondCountableTopology ((OnePoint (ℕ)) ⊕ (ℕ))) → (T1Space ((OnePoint (ℕ)) ⊕ (ℕ))) → (∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder) := by
      clear * -
      let X : Type _ := (OnePoint (ℕ)) ⊕ (ℕ)
      intro h1 h2 h3
      let : ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) := h1
      let : SecondCountableTopology ((OnePoint (ℕ)) ⊕ (ℕ)) := h2
      let : T1Space ((OnePoint (ℕ)) ⊕ (ℕ)) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder)
    have h785 : ∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder := propLogic11 (∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder) (SecondCountableTopology ((OnePoint (ℕ)) ⊕ (ℕ))) (T1Space ((OnePoint (ℕ)) ⊕ (ℕ))) (ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ))) fact464 fact466 fact468 h798
    exact h785
theorem fact470 : TopologyByExample.SoberSpace (OnePoint (ℕ)) :=
  propLogic49 _ _ _ _ _ _ _ _ _ _ fact218 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℕ)))
theorem fact471 : TopologyByExample.KCSpace ℕ :=
  propLogic2 _ _ fact218 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ)))
theorem fact472 : TopologyByExample.CoreCompactSpace ℕ :=
  propLogic2 _ _ fact348 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (ℕ)))
theorem fact473 : TopologyByExample.CoreCompactSpace (OnePoint (ℕ)) :=
  propLogic41 _ _ _ _ fact471 fact472 («conditional_rule.one-point-compactification-core-compact» (X := (ℕ)))
theorem fact474 : LocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic14 _ _ _ fact470 fact473 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (OnePoint (ℕ))))
theorem fact475 : LocallyCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic79 _ _ _ fact474 fact348 («conditional_rule.sum-locally-compact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact476 : TopologyByExample.ScatteredSpace (OnePoint (ℕ)) :=
  propLogic42 _ _ fact213 («conditional_rule.one-point-compactification-scattered» (X := (ℕ)))
theorem fact477 : TotallyDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic28 _ _ _ fact476 fact467 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (ℕ))))
theorem fact478 : ¬(LocallyConnectedSpace (OnePoint (ℕ))) :=
  propLogic50 _ _ _ fact477 fact453 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (OnePoint (ℕ))))
theorem fact479 : ¬(LocallyConnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic81 _ _ _ fact478 («conditional_rule.sum-locally-connected» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact480 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic83 _ _ _ fact354 («conditional_rule.sum-nowhere-locally-compact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact481 : TopologyByExample.PunctiformSpace (OnePoint (ℕ)) :=
  propLogic2 _ _ fact477 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (OnePoint (ℕ))))
theorem fact482 : TopologyByExample.PunctiformSpace ℕ :=
  propLogic2 _ _ fact340 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℕ)))
theorem fact483 : TopologyByExample.PunctiformSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic79 _ _ _ fact481 fact482 («conditional_rule.sum-punctiform» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact484 : TopologyByExample.ScatteredSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic79 _ _ _ fact476 fact213 («conditional_rule.sum-scattered» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact485 : TopologicalSpace.SeparableSpace (OnePoint (ℕ)) :=
  propLogic42 _ _ fact227 («conditional_rule.one-point-compactification-separable» (X := (ℕ)))
theorem fact486 : TopologicalSpace.SeparableSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic79 _ _ _ fact485 fact227 («conditional_rule.sum-separable» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact487 : SigmaCompactSpace (OnePoint (ℕ)) :=
  propLogic4 _ _ fact445 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (OnePoint (ℕ))))
theorem fact488 : SigmaCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic79 _ _ _ fact487 fact363 («conditional_rule.sum-sigma-compact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact489 : TotallyDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic79 _ _ _ fact477 fact340 («conditional_rule.sum-totally-disconnected» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact490 : Countable (OnePoint (ℕ)) :=
  propLogic42 _ _ fact196 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
theorem fact491 : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic28 _ _ _ fact490 fact467 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (OnePoint (ℕ))))
theorem fact492 : TopologyByExample.TotallyPathDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic79 _ _ _ fact491 fact370 («conditional_rule.sum-totally-path-disconnected» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact493 : T0Space (OnePoint (ℕ)) :=
  propLogic42 _ _ fact338 («conditional_rule.one-point-compactification-t0» (X := (ℕ)))
theorem fact494 : TotallySeparatedSpace (OnePoint (ℕ)) :=
  propLogic14 _ _ _ fact463 fact493 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (OnePoint (ℕ))))
theorem fact495 : TotallySeparatedSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic79 _ _ _ fact494 fact339 («conditional_rule.sum-totally-separated» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact496 : TopologyByExample.FullyT4Space ℕ :=
  propLogic4 _ _ fact195 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (ℕ)))
theorem fact497 : NormalSpace ℕ :=
  propLogic4 _ _ fact496 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (ℕ)))
theorem fact498 : TopologyByExample.WeaklyInfiniteDimensionalSpace ℕ :=
  propLogic31 _ _ _ fact497 fact209 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (ℕ)))
theorem fact499 : TopologyByExample.WeaklyInfiniteDimensionalSpace (OnePoint (ℕ)) :=
  propLogic55 _ _ _ _ fact218 fact223 fact498 («conditional_rule.one-point-compactification-weakly-infinite-dimensional» (X := (ℕ)))
theorem fact500 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic79 _ _ _ fact499 fact498 («conditional_rule.sum-weakly-infinite-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
end TopologyByExample.Slices.PolishSpaces.Witnesses.Shared01
