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
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CombSpace
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.DisjointCubes
public import TopologyByExample.Spaces.HilbertCube
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.PuncturedInterval
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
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
public import TopologyByExample.Theorems.CombBroomArcs
public import TopologyByExample.Theorems.CompactHausdorffBatch2Harvest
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
  propLogic8 _ _ _ fact2 fact4 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.CombSpace)))
theorem fact6 : WeaklyLocallyCompactSpace TopologyByExample.CombSpace :=
  propLogic4 _ _ fact1 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CombSpace)))
theorem fact7 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CombSpace :=
  propLogic8 _ _ _ fact3 fact6 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.CombSpace)))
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
  propLogic7 _ _ _ fact2 fact13 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.CombSpace)))
theorem fact15 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.CombSpace) := TopologyByExample.PolishSpaces.combSpace_not_homogeneous
theorem fact16 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.CombSpace) :=
  propLogic53 _ _ _ fact11 fact15 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.CombSpace)))
theorem fact17 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.CombSpace) :=
  propLogic78 _ _ _ fact14 fact16 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (TopologyByExample.CombSpace)))
theorem fact18 : SigmaCompactSpace TopologyByExample.CombSpace :=
  propLogic4 _ _ fact1 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CombSpace)))
theorem fact19 : T2Space TopologyByExample.CombSpace :=
  propLogic4 _ _ fact3 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CombSpace)))
theorem fact20 : T1Space TopologyByExample.CombSpace :=
  propLogic2 _ _ fact19 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CombSpace)))
theorem fact21 : TopologyByExample.HasCountableDispersionSet TopologyByExample.CombSpace := TopologyByExample.PolishSpaces.combSpace_hasCountableDispersionSet
theorem fact22 : TopologyByExample.DimAtMostOneSpace TopologyByExample.CombSpace :=
  propLogic58 _ _ _ _ _ fact18 fact4 fact20 fact21 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.CombSpace)))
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
  have h47 : ¬(∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) := propLogic37 (PreconnectedSpace TopologyByExample.CombSpace) (∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.CombSpace) fact11 fact25 h48
  exact h47
theorem fact33 : LocallyCompactSpace TopologyByExample.CombSpace :=
  propLogic8 _ _ _ fact4 fact6 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.CombSpace)))
theorem fact34 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CombSpace) :=
  propLogic38 _ _ _ _ _ fact19 fact5 fact18 fact12 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (TopologyByExample.CombSpace)))
theorem fact35 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CombSpace :=
  propLogic4 _ _ fact0 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.CombSpace)))
theorem fact36 : ¬(TotallyDisconnectedSpace TopologyByExample.CombSpace) :=
  propLogic25 _ _ _ fact11 fact26 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CombSpace)))
theorem fact37 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.CombSpace) :=
  propLogic39 _ _ _ fact1 fact36 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (TopologyByExample.CombSpace)))
theorem fact38 : ¬(TopologyByExample.RigidSpace TopologyByExample.CombSpace) := TopologyByExample.PolishSpaces.combSpace_not_rigid
theorem fact39 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CombSpace) :=
  propLogic29 _ _ _ fact20 fact36 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.CombSpace)))
theorem fact40 : TopologicalSpace.SeparableSpace TopologyByExample.CombSpace :=
  propLogic4 _ _ fact14 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CombSpace)))
theorem fact41 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CombSpace) :=
  propLogic53 _ _ _ fact35 fact28 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.CombSpace)))
theorem fact42 : ¬(TotallySeparatedSpace TopologyByExample.CombSpace) :=
  propLogic5 _ _ fact36 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CombSpace)))
theorem fact43 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.CombSpace :=
  propLogic19 _ _ _ _ fact14 fact9 fact24 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.CombSpace)))
theorem fact44 : ¬(ZeroDimensionalSpace TopologyByExample.CombSpace) :=
  propLogic25 _ _ _ fact11 fact31 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CombSpace)))
theorem fact45 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact46 : Finite Bool :=
  have h73 : Finite Bool := inferInstance
  let : Finite Bool := h73
  (by
    let X := Bool
    let h_finite := h73
    exact (inferInstance))
theorem fact47 : AlexandrovDiscrete Bool :=
  propLogic2 _ _ fact46 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Bool)))
theorem fact48 : TopologyByExample.BihomogeneousSpace Bool :=
  propLogic4 _ _ fact45 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Bool)))
theorem fact49 : CompactSpace Bool :=
  propLogic2 _ _ fact46 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact50 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact51 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic2 _ _ fact50 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact52 : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h84 : (DiscreteTopology Bool) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) := by
      clear * -
      let X : Type _ := Bool
      intro h1
      let : DiscreteTopology Bool := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder)
    have h83 : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder := propLogic4 (DiscreteTopology Bool) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) fact50 h84
    exact h83
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact53 : CompletelyNormalSpace Bool := by
  first
  | infer_instance
  |
    have h85 : (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) → (CompletelyNormalSpace Bool) := by
      clear * -
      let X : Type _ := Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace Bool)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace Bool)
    have h82 : CompletelyNormalSpace Bool := propLogic2 (CompletelyNormalSpace Bool) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) fact52 h85
    exact h82
theorem fact54 : ¬(Subsingleton Bool) :=
  have h88 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h88
  (by
    let X := Bool
    let h_nontrivial := h88
    exact (not_subsingleton X))
theorem fact55 : ¬(PreconnectedSpace Bool) :=
  propLogic0 _ _ _ fact50 fact54 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact56 : ¬(TopologyByExample.PathPreconnectedSpace Bool) :=
  propLogic5 _ _ fact55 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Bool)))
theorem fact57 : ¬(ContractibleSpace Bool) :=
  propLogic6 _ _ fact56 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (Bool)))
theorem fact58 : Countable Bool :=
  propLogic2 _ _ fact46 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Bool)))
theorem fact59 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic2 _ _ fact50 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact60 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact61 : TopologyByExample.CountableDimensionalSpace Bool :=
  propLogic2 _ _ fact60 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (Bool)))
theorem fact62 : TopologyByExample.DimAtMostOneSpace Bool :=
  propLogic2 _ _ fact60 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (Bool)))
theorem fact63 : TopologyByExample.FiniteDimensionalSpace Bool :=
  propLogic4 _ _ fact62 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Bool)))
theorem fact64 : ¬(TopologyByExample.FixedPointProperty Bool) :=
  propLogic39 _ _ _ fact45 fact54 (fun _ _ ↦ «conditional_rule.admits-topological-group-structure-fixed-point-property-implies-subsingleton» (X := (Bool)))
theorem fact65 : TopologyByExample.HasCountableDispersionSet Bool :=
  propLogic4 _ _ fact60 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (Bool)))
theorem fact66 : TopologyByExample.ScatteredSpace Bool :=
  propLogic4 _ _ fact50 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact67 : TopologyByExample.HasIsolatedPoint Bool :=
  propLogic45 _ _ _ fact66 fact45 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (Bool)) (h2 := h2))
theorem fact68 : ¬(TopologyByExample.HomeomorphismFixedPointProperty Bool) :=
  propLogic39 _ _ _ fact50 fact54 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Bool)))
theorem fact69 : TopologyByExample.HomogeneousSpace Bool :=
  propLogic4 _ _ fact48 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Bool)))
theorem fact70 : LocallyCompactSpace Bool :=
  propLogic4 _ _ fact47 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Bool)))
theorem fact71 : LocallyConnectedSpace Bool :=
  propLogic4 _ _ fact50 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (Bool)))
theorem fact72 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic4 _ _ fact50 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact73 : ¬(TopologyByExample.NowhereLocallyCompactSpace Bool) :=
  propLogic33 _ _ fact67 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (Bool)))
theorem fact74 : TotallyDisconnectedSpace Bool :=
  propLogic56 _ _ _ _ fact49 fact60 fact59 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact75 : TopologyByExample.PunctiformSpace Bool :=
  propLogic2 _ _ fact74 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (Bool)))
theorem fact76 : RegularSpace Bool :=
  propLogic4 _ _ fact72 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Bool)))
theorem fact77 : ¬(TopologyByExample.RigidSpace Bool) :=
  propLogic79 _ _ _ fact68 fact45 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-not-admits-group» (X := (Bool)) (h2 := h2))
theorem fact78 : SecondCountableTopology Bool :=
  propLogic4 _ _ fact60 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact79 : TopologicalSpace.SeparableSpace Bool :=
  propLogic4 _ _ fact78 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact80 : SigmaCompactSpace Bool :=
  propLogic4 _ _ fact49 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Bool)))
theorem fact81 : TopologyByExample.StronglyTwoHomogeneousSpace Bool :=
  propLogic4 _ _ fact50 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (Bool)))
theorem fact82 : T2Space Bool :=
  propLogic4 _ _ fact72 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact83 : T1Space Bool :=
  propLogic2 _ _ fact82 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact84 : TopologyByExample.TotallyPathDisconnectedSpace Bool :=
  propLogic4 _ _ fact74 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Bool)))
theorem fact85 : TotallySeparatedSpace Bool :=
  propLogic80 _ _ _ fact81 fact55 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (Bool)) (h2 := h2))
theorem fact86 : TopologyByExample.WeaklyInfiniteDimensionalSpace Bool :=
  propLogic19 _ _ _ _ fact78 fact53 fact61 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (Bool)))
theorem fact87 : ZeroDimensionalSpace Bool :=
  propLogic4 _ _ fact50 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact88 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
theorem fact89 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
theorem fact90 : WeaklyLocallyCompactSpace unitInterval :=
  propLogic4 _ _ fact89 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (unitInterval)))
theorem fact91 : TopologicalSpace.IsCompletelyMetrizableSpace unitInterval :=
  propLogic8 _ _ _ fact88 fact90 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (unitInterval)))
theorem fact92 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → unitInterval) :=
  propLogic3 _ _ fact91 («conditional_rule.countable-power-completely-metrizable» (X := (unitInterval)))
theorem fact93 : BaireSpace (ℕ → unitInterval) :=
  propLogic2 _ _ fact92 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → unitInterval)))
theorem fact94 : TopologyByExample.BihomogeneousSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_bihomogeneous
theorem fact95 : CompactSpace (ℕ → unitInterval) :=
  propLogic3 _ _ fact89 («conditional_rule.countable-power-compact» (X := (unitInterval)))
theorem fact96 : TopologicalSpace.MetrizableSpace (ℕ → unitInterval) :=
  propLogic3 _ _ fact88 («conditional_rule.countable-power-metrizable» (X := (unitInterval)))
theorem fact97 : PerfectlyNormalSpace (ℕ → unitInterval) :=
  propLogic4 _ _ fact96 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → unitInterval)))
theorem fact98 : CompletelyNormalSpace (ℕ → unitInterval) :=
  propLogic2 _ _ fact97 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → unitInterval)))
theorem fact99 : TopologyByExample.FixedPointProperty unitInterval := TopologyByExample.PolishSpaces.unitInterval_fixedPointProperty
theorem fact100 : PreconnectedSpace unitInterval :=
  propLogic2 _ _ fact99 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (unitInterval)))
theorem fact101 : PreconnectedSpace (ℕ → unitInterval) :=
  propLogic3 _ _ fact100 («conditional_rule.countable-power-connected» (X := (unitInterval)))
theorem fact102 : ContractibleSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_contractible
theorem fact103 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_countableDenseHomogeneous
theorem fact104 : TopologyByExample.EmbeddableInRealLine unitInterval := TopologyByExample.PolishSpaces.unitInterval_embeddableInRealLine
theorem fact105 : SecondCountableTopology unitInterval :=
  propLogic4 _ _ fact104 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (unitInterval)))
theorem fact106 : SecondCountableTopology (ℕ → unitInterval) :=
  propLogic3 _ _ fact105 («conditional_rule.countable-power-second-countable» (X := (unitInterval)))
theorem fact107 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.not_weaklyInfiniteDimensionalSpace_hilbertCube
theorem fact108 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → unitInterval)) :=
  propLogic42 _ _ _ _ fact106 fact98 fact107 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → unitInterval)))
theorem fact109 : RegularSpace unitInterval :=
  propLogic4 _ _ fact88 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (unitInterval)))
theorem fact110 : RegularSpace (ℕ → unitInterval) :=
  propLogic3 _ _ fact109 («conditional_rule.countable-power-regular» (X := (unitInterval)))
theorem fact111 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → unitInterval)) :=
  propLogic43 _ _ _ _ fact106 fact110 fact108 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (ℕ → unitInterval)))
theorem fact112 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → unitInterval)) :=
  propLogic6 _ _ fact111 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → unitInterval)))
theorem fact113 : ¬(TopologyByExample.AbelianHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_abelian
theorem fact114 : ¬(Subsingleton unitInterval) :=
  propLogic5 _ _ fact113 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (unitInterval)))
theorem fact115 : ¬(DiscreteTopology (ℕ → unitInterval)) :=
  propLogic9 _ _ fact114 («conditional_rule.countable-power-discrete» (X := (unitInterval)))
theorem fact116 : ¬(TopologyByExample.EmbeddableInRealLine (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_embeddableInRealLine
theorem fact117 : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_hasCountableDispersionSet
theorem fact118 : TopologyByExample.HomogeneousSpace (ℕ → unitInterval) :=
  propLogic4 _ _ fact94 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ → unitInterval)))
theorem fact119 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → unitInterval)) :=
  propLogic36 _ _ _ fact118 fact115 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → unitInterval)))
theorem fact120 : ¬(∃ o : LinearOrder (ℕ → unitInterval), @OrderTopology (ℕ → unitInterval) _ o.toPreorder) := TopologyByExample.CompactHausdorff.hilbertCube_not_linearlyOrderable
theorem fact121 : WeaklyLocallyCompactSpace (ℕ → unitInterval) :=
  propLogic47 _ _ fact89 («conditional_rule.countable-power-weakly-locally-compact» (X := (unitInterval)))
theorem fact122 : LocallyCompactSpace (ℕ → unitInterval) :=
  propLogic8 _ _ _ fact110 fact121 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (ℕ → unitInterval)))
theorem fact123 : TopologyByExample.CWComplexSpace unitInterval := TopologyByExample.CWManifolds.unitInterval_cwComplexSpace
theorem fact124 : LocallyConnectedSpace unitInterval :=
  propLogic4 _ _ fact123 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (unitInterval)))
theorem fact125 : LocallyConnectedSpace (ℕ → unitInterval) :=
  propLogic72 _ _ _ fact124 fact100 («conditional_rule.countable-power-locally-connected» (X := (unitInterval)))
theorem fact126 : T2Space unitInterval :=
  propLogic4 _ _ fact88 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
theorem fact127 : T2Space (ℕ → unitInterval) :=
  propLogic3 _ _ fact126 («conditional_rule.countable-power-t2» (X := (unitInterval)))
theorem fact128 : SigmaCompactSpace (ℕ → unitInterval) :=
  propLogic47 _ _ fact89 («conditional_rule.countable-power-sigma-compact» (X := (unitInterval)))
theorem fact129 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → unitInterval)) :=
  propLogic38 _ _ _ _ _ fact127 fact93 fact128 fact102 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (ℕ → unitInterval)))
theorem fact130 : TopologyByExample.ArcConnectedSpace unitInterval := TopologyByExample.arcConnectedSpace_unitInterval
theorem fact131 : TopologyByExample.PathPreconnectedSpace unitInterval :=
  propLogic4 _ _ fact130 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (unitInterval)))
theorem fact132 : TopologyByExample.PathPreconnectedSpace (ℕ → unitInterval) :=
  propLogic3 _ _ fact131 («conditional_rule.countable-power-path-connected» (X := (unitInterval)))
theorem fact133 : TopologyByExample.LocallyArcConnectedSpace unitInterval := TopologyByExample.locallyArcConnectedSpace_unitInterval
theorem fact134 : LocallyPathConnectedSpace unitInterval :=
  propLogic4 _ _ fact133 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (unitInterval)))
theorem fact135 : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous
theorem fact136 : ¬(DiscreteTopology unitInterval) :=
  propLogic5 _ _ fact135 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (unitInterval)))
theorem fact137 : ¬(TopologyByExample.TotallyPathDisconnectedSpace unitInterval) :=
  propLogic11 _ _ _ fact134 fact136 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (unitInterval)))
theorem fact138 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic1 _ _ fact137 («conditional_rule.countable-power-totally-path-disconnected» (X := (unitInterval)))
theorem fact139 : ¬(TopologyByExample.PunctiformSpace (ℕ → unitInterval)) :=
  propLogic6 _ _ fact138 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (ℕ → unitInterval)))
theorem fact140 : ¬(TopologyByExample.RigidSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_rigid
theorem fact141 : ¬(TopologyByExample.ScatteredSpace (ℕ → unitInterval)) :=
  propLogic9 _ _ fact114 («conditional_rule.countable-power-scattered» (X := (unitInterval)))
theorem fact142 : TopologicalSpace.SeparableSpace unitInterval :=
  propLogic54 _ _ fact135 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (unitInterval)) (h1 := h1))
theorem fact143 : TopologicalSpace.SeparableSpace (ℕ → unitInterval) :=
  propLogic3 _ _ fact142 («conditional_rule.countable-power-separable» (X := (unitInterval)))
theorem fact144 : ¬(Subsingleton (ℕ → unitInterval)) :=
  propLogic5 _ _ fact115 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (ℕ → unitInterval)))
theorem fact145 : T1Space unitInterval :=
  propLogic2 _ _ fact126 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (unitInterval)))
theorem fact146 : T1Space (ℕ → unitInterval) :=
  propLogic3 _ _ fact145 («conditional_rule.countable-power-t1» (X := (unitInterval)))
theorem fact147 : ¬(TopologyByExample.PunctiformSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_punctiform
theorem fact148 : ¬(TotallyDisconnectedSpace unitInterval) :=
  propLogic5 _ _ fact147 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (unitInterval)))
theorem fact149 : ¬(TotallyDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic1 _ _ fact148 («conditional_rule.countable-power-totally-disconnected» (X := (unitInterval)))
theorem fact150 : ¬(TotallySeparatedSpace unitInterval) :=
  propLogic5 _ _ fact148 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (unitInterval)))
theorem fact151 : ¬(TotallySeparatedSpace (ℕ → unitInterval)) :=
  propLogic1 _ _ fact150 («conditional_rule.countable-power-totally-separated» (X := (unitInterval)))
theorem fact152 : T0Space unitInterval :=
  propLogic2 _ _ fact145 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (unitInterval)))
theorem fact153 : ¬(ZeroDimensionalSpace unitInterval) :=
  propLogic53 _ _ _ fact152 fact150 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (unitInterval)))
theorem fact154 : ¬(ZeroDimensionalSpace (ℕ → unitInterval)) :=
  propLogic1 _ _ fact153 («conditional_rule.countable-power-zero-dimensional» (X := (unitInterval)))
theorem fact155 : ¬(LocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_locallyCompact
theorem fact156 : ¬(AlexandrovDiscrete TopologyByExample.MetricFan) :=
  propLogic6 _ _ fact155 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.MetricFan)))
theorem fact157 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.MetricFan := TopologyByExample.MetricFan.instAlmostDiscreteSpace
theorem fact158 : ¬(WeaklyLocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.MetricFan.not_weaklyLocallyCompactSpace
theorem fact159 : ¬(CompactSpace TopologyByExample.MetricFan) :=
  propLogic6 _ _ fact158 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.MetricFan)))
theorem fact160 : TopologyByExample.ScatteredSpace TopologyByExample.MetricFan :=
  propLogic4 _ _ fact157 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.MetricFan)))
theorem fact161 : TopologicalSpace.MetrizableSpace TopologyByExample.MetricFan := inferInstance
theorem fact162 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.MetricFan :=
  propLogic31 _ _ _ fact160 fact161 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-completely-metrizable» (X := (TopologyByExample.MetricFan)))
theorem fact163 : CompletelyNormalSpace TopologyByExample.MetricFan :=
  propLogic4 _ _ fact157 (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (TopologyByExample.MetricFan)))
theorem fact164 : Countable TopologyByExample.MetricFan := inferInstance
theorem fact165 : ZeroDimensionalSpace TopologyByExample.MetricFan :=
  propLogic32 _ _ _ fact160 fact161 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.MetricFan)))
theorem fact166 : TopologyByExample.CountableDimensionalSpace TopologyByExample.MetricFan :=
  propLogic2 _ _ fact165 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (TopologyByExample.MetricFan)))
theorem fact167 : LindelofSpace TopologyByExample.MetricFan :=
  propLogic4 _ _ fact164 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.MetricFan)))
theorem fact168 : TopologyByExample.DimAtMostOneSpace TopologyByExample.MetricFan :=
  propLogic8 _ _ _ fact167 fact165 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.MetricFan)))
theorem fact169 : ¬(DiscreteTopology TopologyByExample.MetricFan) :=
  propLogic6 _ _ fact158 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.MetricFan)))
theorem fact170 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.MetricFan :=
  propLogic4 _ _ fact168 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.MetricFan)))
theorem fact171 : FirstCountableTopology TopologyByExample.MetricFan :=
  propLogic2 _ _ fact161 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.MetricFan)))
theorem fact172 : TopologyByExample.HasCountableDispersionSet TopologyByExample.MetricFan :=
  propLogic4 _ _ fact164 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.MetricFan)))
theorem fact173 : TopologyByExample.HasIsolatedPoint TopologyByExample.MetricFan := TopologyByExample.PolishSpaces.metricFan_hasIsolatedPoint
theorem fact174 : ¬(LocallyConnectedSpace TopologyByExample.MetricFan) :=
  propLogic81 _ _ _ fact165 fact156 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (TopologyByExample.MetricFan)))
theorem fact175 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_nowhereLocallyCompact
theorem fact176 : RegularSpace TopologyByExample.MetricFan :=
  propLogic4 _ _ fact161 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.MetricFan)))
theorem fact177 : ¬(TopologyByExample.RigidSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_rigid
theorem fact178 : SecondCountableTopology TopologyByExample.MetricFan :=
  propLogic18 _ _ _ fact164 fact171 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.MetricFan)))
theorem fact179 : TopologicalSpace.SeparableSpace TopologyByExample.MetricFan :=
  propLogic4 _ _ fact164 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.MetricFan)))
theorem fact180 : SigmaCompactSpace TopologyByExample.MetricFan :=
  propLogic4 _ _ fact164 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.MetricFan)))
theorem fact181 : ¬(Subsingleton TopologyByExample.MetricFan) :=
  propLogic5 _ _ fact169 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.MetricFan)))
theorem fact182 : T2Space TopologyByExample.MetricFan :=
  propLogic4 _ _ fact161 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.MetricFan)))
theorem fact183 : T1Space TopologyByExample.MetricFan :=
  propLogic2 _ _ fact182 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MetricFan)))
theorem fact184 : TotallyDisconnectedSpace TopologyByExample.MetricFan :=
  propLogic18 _ _ _ fact160 fact183 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.MetricFan)))
theorem fact185 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MetricFan :=
  propLogic18 _ _ _ fact164 fact183 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.MetricFan)))
theorem fact186 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.MetricFan :=
  propLogic19 _ _ _ _ fact178 fact163 fact166 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.MetricFan)))
theorem fact187 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.isCompletelyMetrizableSpace
theorem fact188 : BaireSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact187 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact189 : ¬(CompactSpace TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_compactSpace
theorem fact190 : TopologicalSpace.MetrizableSpace TopologyByExample.OpenRigidDendrite :=
  propLogic4 _ _ fact187 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact191 : PerfectlyNormalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic4 _ _ fact190 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact192 : CompletelyNormalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact191 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact193 : ContractibleSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.contractibleSpace
theorem fact194 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenRigidDendrite :=
  propLogic4 _ _ fact193 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact195 : PreconnectedSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact194 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact196 : SecondCountableTopology TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.secondCountableTopology
theorem fact197 : LindelofSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact196 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact198 : LocallyCompactSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.locallyCompactSpace
theorem fact199 : WeaklyLocallyCompactSpace TopologyByExample.OpenRigidDendrite :=
  propLogic4 _ _ fact198 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact200 : SigmaCompactSpace TopologyByExample.OpenRigidDendrite :=
  propLogic7 _ _ _ fact197 fact199 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact201 : RegularSpace TopologyByExample.OpenRigidDendrite :=
  propLogic4 _ _ fact190 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact202 : T2Space TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.t2Space
theorem fact203 : T1Space TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact202 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact204 : TopologyByExample.HasCountableDispersionSet TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.hasCountableDispersionSet
theorem fact205 : TopologyByExample.DimAtMostOneSpace TopologyByExample.OpenRigidDendrite :=
  propLogic58 _ _ _ _ _ fact200 fact201 fact203 fact204 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact206 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic4 _ _ fact205 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact207 : TopologyByExample.CountableDimensionalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic22 _ _ _ _ fact206 fact196 fact201 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact208 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_embeddableInRealLine
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact209 : ¬(∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) := by
  have h328 : (SecondCountableTopology TopologyByExample.OpenRigidDendrite) → (∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenRigidDendrite
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.OpenRigidDendrite := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite)
  have h327 : ¬(∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) := propLogic36 (TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) (∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) (SecondCountableTopology TopologyByExample.OpenRigidDendrite) fact196 fact208 h328
  exact h327
theorem fact210 : ¬(DiscreteTopology TopologyByExample.OpenRigidDendrite) :=
  propLogic6 _ _ fact209 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact211 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition212 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h332 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h332
theorem fact213 : ¬(Subsingleton TopologyByExample.OpenRigidDendrite) :=
  have _h333 : Nonempty TopologyByExample.OpenRigidDendrite := condition212
  propLogic5 _ _ fact211 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact214 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.OpenRigidDendrite) :=
  propLogic23 _ _ _ _ fact195 fact203 fact213 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact215 : LocallyConnectedSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.locallyConnectedSpace
theorem fact216 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic38 _ _ _ _ _ fact202 fact188 fact200 fact193 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact217 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic53 _ _ _ fact194 fact213 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact218 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic6 _ _ fact217 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact219 : TopologyByExample.RigidSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.rigidSpace
theorem fact220 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic82 _ _ _ _ fact203 fact219 fact213 (fun _ _ _ ↦ «conditional_rule.scattered-t1-rigid-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact221 : TopologicalSpace.SeparableSpace TopologyByExample.OpenRigidDendrite :=
  propLogic4 _ _ fact196 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact222 : ¬(TotallyDisconnectedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic6 _ _ fact217 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact223 : ¬(TotallySeparatedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic5 _ _ fact222 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact224 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic19 _ _ _ _ fact196 fact192 fact207 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact225 : ¬(ZeroDimensionalSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic40 _ _ _ _ fact196 fact203 fact208 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact226 : TopologyByExample.AdmitsTopologicalGroupStructure (ℝ × ℝ) := TopologyByExample.PolishSpaces.plane_admitsTopologicalGroupStructure
theorem fact227 : TopologyByExample.BihomogeneousSpace (ℝ × ℝ) :=
  propLogic4 _ _ fact226 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ × ℝ)))
theorem fact228 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition229 : Nonempty ℝ := by
  have h357 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h357
theorem fact230 : ¬(CompactSpace (ℝ × ℝ)) :=
  have _h358 : Nonempty ℝ := condition229
  have _h359 : Nonempty ℝ := condition229
  propLogic52 _ _ fact228 («conditional_rule.product-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact231 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact232 : TopologicalSpace.IsCompletelyMetrizableSpace (ℝ × ℝ) :=
  propLogic50 _ _ fact231 fact231 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact233 : TopologicalSpace.MetrizableSpace ℝ :=
  propLogic4 _ _ fact231 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (ℝ)))
theorem fact234 : TopologicalSpace.MetrizableSpace (ℝ × ℝ) :=
  propLogic50 _ _ fact233 fact233 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact235 : PerfectlyNormalSpace (ℝ × ℝ) :=
  propLogic4 _ _ fact234 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℝ × ℝ)))
theorem fact236 : CompletelyNormalSpace (ℝ × ℝ) :=
  propLogic2 _ _ fact235 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℝ × ℝ)))
theorem fact237 : TopologyByExample.CountableDenseHomogeneousSpace (ℝ × ℝ) := TopologyByExample.PolishSpaces.plane_countableDenseHomogeneous
theorem fact238 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact239 : TopologyByExample.CountableDimensionalSpace ℝ :=
  propLogic2 _ _ fact238 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℝ)))
theorem fact240 : TopologyByExample.CountableDimensionalSpace (ℝ × ℝ) :=
  propLogic50 _ _ fact239 fact239 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℝ)) (Y := (ℝ)))
theorem fact241 : ¬(TopologyByExample.DimAtMostOneSpace (ℝ × ℝ)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_plane
theorem fact242 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact243 : PreconnectedSpace ℝ :=
  propLogic2 _ _ fact242 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact244 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
theorem fact245 : ¬(Subsingleton ℝ) :=
  have _h380 : Nonempty ℝ := condition229
  propLogic5 _ _ fact244 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact246 : ¬(DiscreteTopology ℝ) :=
  propLogic37 _ _ _ fact243 fact245 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact247 : ¬(DiscreteTopology (ℝ × ℝ)) :=
  have _h383 : Nonempty ℝ := condition229
  propLogic83 _ _ fact246 («conditional_rule.product-discrete-first-factor» (X := (ℝ)) (Y := (ℝ)))
theorem fact248 : ¬(TopologyByExample.EmbeddableInRealLine (ℝ × ℝ)) := TopologyByExample.PolishSpaces.plane_not_embeddableInRealLine
theorem fact249 : TopologyByExample.FiniteDimensionalSpace (ℝ × ℝ) := TopologyByExample.PolishSpaces.plane_finiteDimensional
theorem fact250 : ¬(TopologyByExample.HasCountableDispersionSet (ℝ × ℝ)) := TopologyByExample.PolishSpaces.plane_not_hasCountableDispersionSet
theorem fact251 : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem fact252 : TopologyByExample.BihomogeneousSpace ℝ :=
  propLogic4 _ _ fact251 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ)))
theorem fact253 : TopologyByExample.HomogeneousSpace ℝ :=
  propLogic4 _ _ fact252 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ)))
theorem fact254 : ¬(TopologyByExample.HasIsolatedPoint ℝ) :=
  propLogic36 _ _ _ fact253 fact246 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℝ)))
theorem fact255 : ¬(TopologyByExample.HasIsolatedPoint (ℝ × ℝ)) :=
  propLogic52 _ _ fact254 («conditional_rule.product-has-isolated-point» (X := (ℝ)) (Y := (ℝ)))
theorem fact256 : TopologyByExample.HomogeneousSpace (ℝ × ℝ) :=
  propLogic50 _ _ fact253 fact253 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (ℝ)) (Y := (ℝ)))
theorem fact257 : LocallyCompactSpace ℝ :=
  propLogic18 _ _ _ fact243 fact238 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (ℝ)))
theorem fact258 : LocallyCompactSpace (ℝ × ℝ) :=
  propLogic50 _ _ fact257 fact257 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact259 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact260 : LocallyConnectedSpace ℝ :=
  propLogic2 _ _ fact259 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact261 : LocallyConnectedSpace (ℝ × ℝ) :=
  propLogic50 _ _ fact260 fact260 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact262 : ¬(TopologyByExample.NowhereLocallyCompactSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_nowhereLocallyCompact
theorem fact263 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ × ℝ)) :=
  propLogic76 _ _ fact262 fact262 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℝ)) (Y := (ℝ)))
theorem fact264 : ¬(TopologyByExample.PunctiformSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_punctiform
theorem fact265 : ¬(TopologyByExample.PunctiformSpace (ℝ × ℝ)) :=
  have _h406 : Nonempty ℝ := condition229
  have _h407 : Nonempty ℝ := condition229
  propLogic51 _ _ fact264 («conditional_rule.product-punctiform-reflects» (X := (ℝ)) (Y := (ℝ)))
theorem fact266 : ¬(TopologyByExample.RigidSpace ℝ) :=
  propLogic73 _ _ _ fact238 fact264 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (ℝ)) (h2 := h2))
theorem fact267 : ¬(TopologyByExample.RigidSpace (ℝ × ℝ)) :=
  have _h412 : Nonempty ℝ := condition229
  have _h413 : Nonempty ℝ := condition229
  propLogic51 _ _ fact266 («conditional_rule.product-rigid-reflects» (X := (ℝ)) (Y := (ℝ)))
theorem fact268 : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem fact269 : ¬(TopologyByExample.ScatteredSpace ℝ) :=
  propLogic39 _ _ _ fact268 fact245 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (ℝ)))
theorem fact270 : ¬(TopologyByExample.ScatteredSpace (ℝ × ℝ)) :=
  have _h418 : Nonempty ℝ := condition229
  have _h419 : Nonempty ℝ := condition229
  propLogic52 _ _ fact269 («conditional_rule.product-scattered» (X := (ℝ)) (Y := (ℝ)))
theorem fact271 : SecondCountableTopology ℝ :=
  propLogic4 _ _ fact238 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact272 : SecondCountableTopology (ℝ × ℝ) :=
  propLogic50 _ _ fact271 fact271 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact273 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic4 _ _ fact271 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (ℝ)))
theorem fact274 : TopologicalSpace.SeparableSpace (ℝ × ℝ) :=
  propLogic50 _ _ fact273 fact273 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℝ)) (Y := (ℝ)))
theorem fact275 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact276 : SigmaCompactSpace ℝ :=
  propLogic2 _ _ fact275 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact277 : SigmaCompactSpace (ℝ × ℝ) :=
  propLogic50 _ _ fact276 fact276 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact278 : ¬(TotallyDisconnectedSpace ℝ) :=
  propLogic5 _ _ fact264 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℝ)))
theorem fact279 : ¬(TotallyDisconnectedSpace (ℝ × ℝ)) :=
  have _h436 : Nonempty ℝ := condition229
  have _h437 : Nonempty ℝ := condition229
  propLogic52 _ _ fact278 («conditional_rule.product-totally-disconnected» (X := (ℝ)) (Y := (ℝ)))
theorem fact280 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ) :=
  propLogic53 _ _ _ fact242 fact245 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (ℝ)))
theorem fact281 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × ℝ)) :=
  have _h442 : Nonempty ℝ := condition229
  have _h443 : Nonempty ℝ := condition229
  propLogic52 _ _ fact280 («conditional_rule.product-totally-path-disconnected» (X := (ℝ)) (Y := (ℝ)))
theorem fact282 : ¬(TotallySeparatedSpace ℝ) :=
  propLogic5 _ _ fact278 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℝ)))
theorem fact283 : ¬(TotallySeparatedSpace (ℝ × ℝ)) :=
  have _h448 : Nonempty ℝ := condition229
  have _h449 : Nonempty ℝ := condition229
  propLogic52 _ _ fact282 («conditional_rule.product-totally-separated» (X := (ℝ)) (Y := (ℝ)))
theorem fact284 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ × ℝ) :=
  propLogic19 _ _ _ _ fact272 fact236 fact240 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℝ × ℝ)))
theorem fact285 : ¬(IndiscreteTopology ℝ) :=
  propLogic5 _ _ fact228 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact286 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic25 _ _ _ fact243 fact285 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact287 : ¬(ZeroDimensionalSpace (ℝ × ℝ)) :=
  have _h458 : Nonempty ℝ := condition229
  have _h459 : Nonempty ℝ := condition229
  propLogic52 _ _ fact286 («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition288 : Nonempty (ℕ → Bool) := by
  have h462 : Nonempty (ℕ → Bool) := inferInstance
  exact h462
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition289 : Nonempty TopologyByExample.MetricFan := by
  have h464 : Nonempty TopologyByExample.MetricFan := inferInstance
  exact h464
theorem fact290 : ¬(CompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h463 : Nonempty (ℕ → Bool) := condition288
  have _h465 : Nonempty TopologyByExample.MetricFan := condition289
  propLogic49 _ _ _ fact159 («conditional_rule.product-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact291 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic3 _ _ fact51 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
theorem fact292 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic31 _ _ _ fact291 fact162 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact293 : TopologicalSpace.MetrizableSpace (ℕ → Bool) :=
  propLogic3 _ _ fact72 («conditional_rule.countable-power-metrizable» (X := (Bool)))
theorem fact294 : TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic31 _ _ _ fact293 fact161 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact295 : PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic4 _ _ fact294 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
theorem fact296 : CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic2 _ _ fact295 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
theorem fact297 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic47 _ _ fact49 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
theorem fact298 : SigmaCompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic31 _ _ _ fact297 fact180 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact299 : SecondCountableTopology (ℕ → Bool) :=
  propLogic3 _ _ fact78 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact300 : SecondCountableTopology ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic31 _ _ _ fact299 fact178 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact301 : T2Space (ℕ → Bool) :=
  propLogic3 _ _ fact82 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact302 : T2Space ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic31 _ _ _ fact301 fact182 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact303 : ¬(LocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h493 : Nonempty (ℕ → Bool) := condition288
  have _h494 : Nonempty TopologyByExample.MetricFan := condition289
  propLogic61 _ _ _ fact155 («conditional_rule.product-locally-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact304 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  propLogic84 _ _ _ _ _ fact298 fact300 fact302 fact303 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
theorem fact305 : TopologyByExample.EmbeddableInRealLine (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_embeddableInRealLine
theorem fact306 : TopologyByExample.CountableDimensionalSpace (ℕ → Bool) :=
  propLogic2 _ _ fact305 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ → Bool)))
theorem fact307 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic31 _ _ _ fact306 fact166 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact308 : CompactSpace (ℕ → Bool) :=
  propLogic3 _ _ fact49 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact309 : LindelofSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic67 _ _ _ _ _ fact308 fact167 («conditional_rule.product-lindelof-compact-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact310 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic3 _ _ fact87 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact311 : ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic31 _ _ _ fact310 fact165 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact312 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic8 _ _ _ fact309 fact311 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
theorem fact313 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic9 _ _ fact54 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact314 : ¬(DiscreteTopology ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h514 : Nonempty TopologyByExample.MetricFan := condition289
  propLogic60 _ _ fact313 («conditional_rule.product-discrete-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact315 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic4 _ _ fact312 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
theorem fact316 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic4 _ _ fact69 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
theorem fact317 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic36 _ _ _ fact316 fact313 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
theorem fact318 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  propLogic48 _ _ _ fact317 («conditional_rule.product-has-isolated-point» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact319 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic17 _ _ _ fact55 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
theorem fact320 : ¬(LocallyConnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h527 : Nonempty (ℕ → Bool) := condition288
  have _h528 : Nonempty TopologyByExample.MetricFan := condition289
  propLogic48 _ _ _ fact319 («conditional_rule.product-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact321 : BaireSpace (ℕ → Bool) :=
  propLogic2 _ _ fact291 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → Bool)))
theorem fact322 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
theorem fact323 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → Bool)) :=
  propLogic68 _ _ _ _ _ fact301 fact321 fact297 fact322 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-groupable» (X := (ℕ → Bool)))
theorem fact324 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  propLogic69 _ _ _ fact323 fact175 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact325 : ¬(TopologyByExample.RigidSpace (ℕ → Bool)) :=
  propLogic70 _ _ _ _ _ fact310 fact291 fact299 fact313 (fun _ _ _ _ ↦ «conditional_rule.zero-dim-polish-rigid-implies-discrete» (X := (ℕ → Bool)))
theorem fact326 : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h539 : Nonempty (ℕ → Bool) := condition288
  have _h540 : Nonempty TopologyByExample.MetricFan := condition289
  propLogic71 _ _ _ fact325 («conditional_rule.product-rigid-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact327 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic9 _ _ fact54 («conditional_rule.countable-power-scattered» (X := (Bool)))
theorem fact328 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h545 : Nonempty (ℕ → Bool) := condition288
  have _h546 : Nonempty TopologyByExample.MetricFan := condition289
  propLogic48 _ _ _ fact327 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact329 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic3 _ _ fact79 («conditional_rule.countable-power-separable» (X := (Bool)))
theorem fact330 : TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic31 _ _ _ fact329 fact179 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact331 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic3 _ _ fact74 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
theorem fact332 : TotallyDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic31 _ _ _ fact331 fact184 (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact333 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool) :=
  propLogic3 _ _ fact84 («conditional_rule.countable-power-totally-path-disconnected» (X := (Bool)))
theorem fact334 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic31 _ _ _ fact333 fact185 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact335 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic19 _ _ _ _ fact300 fact296 fact307 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
theorem fact336 : TopologicalSpace.IsCompletelyMetrizableSpace (ℝ ⊕ ℝ) :=
  propLogic75 _ _ fact231 fact231 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := (ℝ)))
theorem fact337 : TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ ℝ) := TopologyByExample.PolishSpaces.puncturedOpenInterval_countableDenseHomogeneous
theorem fact338 : TopologyByExample.CountableDimensionalSpace (ℝ ⊕ ℝ) :=
  propLogic75 _ _ fact239 fact239 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := (ℝ)))
theorem fact339 : TopologyByExample.DimAtMostOneSpace ℝ :=
  propLogic2 _ _ fact238 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℝ)))
theorem fact340 : TopologyByExample.DimAtMostOneSpace (ℝ ⊕ ℝ) :=
  propLogic75 _ _ fact339 fact339 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := (ℝ)))
theorem fact341 : TopologyByExample.EmbeddableInRealLine (ℝ ⊕ ℝ) :=
  propLogic75 _ _ fact238 fact238 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := (ℝ)))
theorem fact342 : TopologyByExample.FiniteDimensionalSpace ℝ :=
  propLogic4 _ _ fact339 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℝ)))
theorem fact343 : TopologyByExample.FiniteDimensionalSpace (ℝ ⊕ ℝ) :=
  propLogic75 _ _ fact342 fact342 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := (ℝ)))
theorem fact344 : TopologyByExample.HasCountableDispersionSet ℝ :=
  propLogic4 _ _ fact238 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℝ)))
theorem fact345 : TopologyByExample.HasCountableDispersionSet (ℝ ⊕ ℝ) :=
  propLogic75 _ _ fact344 fact344 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := (ℝ)))
theorem fact346 : ¬(TopologyByExample.HasIsolatedPoint (ℝ ⊕ ℝ)) :=
  propLogic76 _ _ fact254 fact254 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := (ℝ)))
theorem fact347 : LocallyConnectedSpace (ℝ ⊕ ℝ) :=
  propLogic75 _ _ fact260 fact260 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := (ℝ)))
theorem fact348 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ ⊕ ℝ)) :=
  propLogic52 _ _ fact262 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact349 : ¬(TopologyByExample.PunctiformSpace (ℝ ⊕ ℝ)) :=
  propLogic52 _ _ fact264 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := (ℝ)))
theorem fact350 : TopologicalSpace.SeparableSpace (ℝ ⊕ ℝ) :=
  propLogic75 _ _ fact273 fact273 («conditional_rule.sum-separable» (X := (ℝ)) (Y := (ℝ)))
theorem fact351 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact352 : T2Space ℝ :=
  propLogic4 _ _ fact351 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact353 : T1Space ℝ :=
  propLogic2 _ _ fact352 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact354 : T1Space (ℝ ⊕ ℝ) :=
  propLogic75 _ _ fact353 fact353 («conditional_rule.sum-t1» (X := (ℝ)) (Y := (ℝ)))
theorem fact355 : ¬(TotallyDisconnectedSpace (ℝ ⊕ ℝ)) :=
  propLogic52 _ _ fact278 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := (ℝ)))
theorem fact356 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ ⊕ ℝ)) :=
  propLogic52 _ _ fact280 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := (ℝ)))
theorem fact357 : ¬(TotallySeparatedSpace (ℝ ⊕ ℝ)) :=
  propLogic52 _ _ fact282 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (ℝ)))
theorem fact358 : ∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder := TopologyByExample.PolishSpaces.realLine_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact359 : CompletelyNormalSpace ℝ := by
  first
  | infer_instance
  |
    have h605 : (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (CompletelyNormalSpace ℝ) := by
      clear * -
      let X : Type _ := ℝ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℝ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℝ)
    have h604 : CompletelyNormalSpace ℝ := propLogic2 (CompletelyNormalSpace ℝ) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) fact358 h605
    exact h604
theorem fact360 : TopologyByExample.WeaklyInfiniteDimensionalSpace ℝ :=
  propLogic19 _ _ _ _ fact271 fact359 fact239 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℝ)))
theorem fact361 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ ⊕ ℝ) :=
  propLogic75 _ _ fact360 fact360 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := (ℝ)))
theorem fact362 : ¬(ZeroDimensionalSpace (ℝ ⊕ ℝ)) :=
  propLogic52 _ _ fact286 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := (ℝ)))
theorem fact363 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.isCompletelyMetrizableSpace
theorem fact364 : TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic44 _ _ _ fact363 fact51 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact365 : SecondCountableTopology TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.secondCountableTopology
theorem fact366 : TopologicalSpace.SeparableSpace TopologyByExample.DisjointCubes :=
  propLogic4 _ _ fact365 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.DisjointCubes)))
theorem fact367 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_hasIsolatedPoint
theorem fact368 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DisjointCubes) := TopologyByExample.PolishSpaces.disjointCubes_not_countableDenseHomogeneous
theorem fact369 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) :=
  propLogic85 _ _ _ _ _ _ _ _ _ _ fact366 fact79 fact367 fact50 fact368 («conditional_rule.sum-crowded-discrete-symmetry» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact370 : TopologyByExample.CountableDimensionalSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.countableDimensionalSpace
theorem fact371 : TopologyByExample.CountableDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic44 _ _ _ fact370 fact61 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact372 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.DisjointCubes) := TopologyByExample.PolishSpaces.disjointCubes_not_finiteDimensional
theorem fact373 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.DisjointCubes) :=
  propLogic6 _ _ fact372 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.DisjointCubes)))
theorem fact374 : ¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) :=
  propLogic48 _ _ _ fact373 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact375 : ¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) :=
  propLogic48 _ _ _ fact372 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact376 : TopologyByExample.HasIsolatedPoint ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic46 _ _ _ fact67 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact377 : LocallyCompactSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.locallyCompactSpace
theorem fact378 : LocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic44 _ _ _ fact377 fact70 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact379 : LocallyConnectedSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.locallyConnectedSpace
theorem fact380 : LocallyConnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic44 _ _ _ fact379 fact71 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact381 : T2Space TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.t2Space
theorem fact382 : BaireSpace TopologyByExample.DisjointCubes :=
  propLogic2 _ _ fact363 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.DisjointCubes)))
theorem fact383 : LindelofSpace TopologyByExample.DisjointCubes :=
  propLogic2 _ _ fact365 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.DisjointCubes)))
theorem fact384 : WeaklyLocallyCompactSpace TopologyByExample.DisjointCubes :=
  propLogic4 _ _ fact377 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.DisjointCubes)))
theorem fact385 : SigmaCompactSpace TopologyByExample.DisjointCubes :=
  propLogic7 _ _ _ fact383 fact384 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.DisjointCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition386 : Nonempty TopologyByExample.DisjointCubes := by
  have h641 : Nonempty TopologyByExample.DisjointCubes := inferInstance
  exact h641
theorem fact387 : ¬(Subsingleton TopologyByExample.DisjointCubes) :=
  have _h642 : Nonempty TopologyByExample.DisjointCubes := condition386
  propLogic5 _ _ fact367 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.DisjointCubes)))
theorem fact388 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.DisjointCubes) :=
  propLogic28 _ _ _ _ _ fact381 fact382 fact385 fact387 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (TopologyByExample.DisjointCubes)))
theorem fact389 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) :=
  propLogic48 _ _ _ fact388 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact390 : SecondCountableTopology ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic44 _ _ _ fact365 fact78 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact391 : TopologicalSpace.SeparableSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic44 _ _ _ fact366 fact79 («conditional_rule.sum-separable» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact392 : TopologicalSpace.MetrizableSpace TopologyByExample.DisjointCubes :=
  propLogic4 _ _ fact363 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.DisjointCubes)))
theorem fact393 : PerfectlyNormalSpace TopologyByExample.DisjointCubes :=
  propLogic4 _ _ fact392 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.DisjointCubes)))
theorem fact394 : CompletelyNormalSpace TopologyByExample.DisjointCubes :=
  propLogic2 _ _ fact393 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.DisjointCubes)))
theorem fact395 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.DisjointCubes :=
  propLogic19 _ _ _ _ fact365 fact394 fact370 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.DisjointCubes)))
theorem fact396 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic44 _ _ _ fact395 fact86 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact397 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact398 : ¬(Finite ℕ) :=
  have h664 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h664
  (by
    let X := ℕ
    let h_infinite := h664
    exact (Infinite.not_finite))
theorem fact399 : ¬(CompactSpace ℕ) :=
  propLogic0 _ _ _ fact397 fact398 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact400 : ¬(CompactSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic86 _ _ _ fact399 («conditional_rule.sum-compact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact401 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic4 _ _ fact397 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact402 : T2Space ℕ :=
  propLogic4 _ _ fact401 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact403 : WeaklyLocallyCompactSpace ℕ :=
  propLogic4 _ _ fact397 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
theorem fact404 : RegularSpace (OnePoint (ℕ)) :=
  propLogic87 _ _ _ _ fact402 fact403 («conditional_rule.one-point-compactification-regular-iff» (X := (ℕ)))
theorem fact405 : T2Space (OnePoint (ℕ)) :=
  propLogic88 _ _ _ fact402 fact403 («conditional_rule.one-point-compactification-t2» (X := (ℕ)))
theorem fact406 : Countable ℕ :=
  have h683 : Countable ℕ := inferInstance
  let : Countable ℕ := h683
  (by
    let X := ℕ
    let h_countable := h683
    exact (inferInstance))
theorem fact407 : TopologyByExample.EmbeddableInRealLine (OnePoint (ℕ)) :=
  propLogic89 _ _ _ _ _ _ _ _ fact397 fact406 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem fact408 : SecondCountableTopology (OnePoint (ℕ)) :=
  propLogic4 _ _ fact407 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (OnePoint (ℕ))))
theorem fact409 : TopologicalSpace.MetrizableSpace (OnePoint (ℕ)) :=
  propLogic22 _ _ _ _ fact404 fact405 fact408 (fun _ _ _ ↦ «conditional_rule.regular-t2-second-countable-implies-metrizable» (X := (OnePoint (ℕ))))
theorem fact410 : CompactSpace (OnePoint (ℕ)) :=
  propLogic90 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
theorem fact411 : WeaklyLocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic4 _ _ fact410 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint (ℕ))))
theorem fact412 : TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint (ℕ)) :=
  propLogic8 _ _ _ fact409 fact411 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (OnePoint (ℕ))))
theorem fact413 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogic2 _ _ fact397 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
theorem fact414 : TopologicalSpace.IsCompletelyMetrizableSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic91 _ _ _ fact412 fact413 («conditional_rule.sum-completely-metrizable» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact415 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact416 : TopologyByExample.CountableDimensionalSpace ℕ :=
  propLogic2 _ _ fact415 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ)))
theorem fact417 : TopologyByExample.CountableDimensionalSpace (OnePoint (ℕ)) :=
  propLogic92 _ _ fact416 («conditional_rule.one-point-compactification-countable-dimensional» (X := (ℕ)))
theorem fact418 : TopologyByExample.CountableDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic91 _ _ _ fact417 fact416 («conditional_rule.sum-countable-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact419 : TopologyByExample.DimAtMostOneSpace ℕ :=
  propLogic2 _ _ fact415 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ)))
theorem fact420 : TopologyByExample.DimAtMostOneSpace (OnePoint (ℕ)) :=
  propLogic93 _ _ _ _ fact402 fact403 fact419 («conditional_rule.one-point-compactification-dim-at-most-one» (X := (ℕ)))
theorem fact421 : TopologyByExample.DimAtMostOneSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic91 _ _ _ fact420 fact419 («conditional_rule.sum-dim-at-most-one» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact422 : ¬(DiscreteTopology (OnePoint (ℕ))) :=
  propLogic83 _ _ fact399 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
theorem fact423 : ¬(DiscreteTopology ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic94 _ _ _ fact422 («conditional_rule.sum-discrete» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact424 : TopologyByExample.EmbeddableInRealLine ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic91 _ _ _ fact407 fact415 («conditional_rule.sum-embeddable-in-real-line» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact425 : TopologyByExample.FiniteDimensionalSpace ℕ :=
  propLogic4 _ _ fact419 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ)))
theorem fact426 : TopologyByExample.FiniteDimensionalSpace (OnePoint (ℕ)) :=
  propLogic93 _ _ _ _ fact402 fact403 fact425 («conditional_rule.one-point-compactification-finite-dimensional» (X := (ℕ)))
theorem fact427 : TopologyByExample.FiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic91 _ _ _ fact426 fact425 («conditional_rule.sum-finite-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact428 : TopologyByExample.HasCountableDispersionSet ℕ :=
  propLogic4 _ _ fact406 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (ℕ)))
theorem fact429 : TopologyByExample.HasCountableDispersionSet (OnePoint (ℕ)) :=
  propLogic95 _ _ _ _ _ _ _ _ fact428 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem fact430 : TopologyByExample.HasCountableDispersionSet ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic91 _ _ _ fact429 fact428 («conditional_rule.sum-has-countable-dispersion-set» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact431 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic4 _ _ fact397 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact432 : TopologyByExample.AdmitsTopologicalGroupStructure ℕ := TopologyByExample.PolishSpaces.nat_admitsTopologicalGroupStructure
theorem fact433 : TopologyByExample.HasIsolatedPoint ℕ :=
  propLogic45 _ _ _ fact431 fact432 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (ℕ)) (h2 := h2))
theorem fact434 : TopologyByExample.HasIsolatedPoint ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic96 _ _ _ fact433 («conditional_rule.sum-has-isolated-point-clauses» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact435 : LocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic8 _ _ _ fact404 fact411 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (OnePoint (ℕ))))
theorem fact436 : LocallyConnectedSpace ℕ :=
  propLogic4 _ _ fact397 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact437 : LocallyCompactSpace ℕ :=
  propLogic13 _ _ _ fact436 fact415 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (ℕ)))
theorem fact438 : LocallyCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic91 _ _ _ fact435 fact437 («conditional_rule.sum-locally-compact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact439 : TopologyByExample.ScatteredSpace (OnePoint (ℕ)) :=
  propLogic97 _ _ fact431 («conditional_rule.one-point-compactification-scattered» (X := (ℕ)))
theorem fact440 : T1Space ℕ :=
  propLogic2 _ _ fact402 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact441 : T1Space (OnePoint (ℕ)) :=
  propLogic97 _ _ fact440 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
theorem fact442 : TotallyDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic18 _ _ _ fact439 fact441 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (ℕ))))
theorem fact443 : ¬(LocallyConnectedSpace (OnePoint (ℕ))) :=
  propLogic81 _ _ _ fact442 fact422 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (OnePoint (ℕ))))
theorem fact444 : ¬(LocallyConnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic94 _ _ _ fact443 («conditional_rule.sum-locally-connected» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact445 : TopologyByExample.PunctiformSpace (OnePoint (ℕ)) :=
  propLogic2 _ _ fact442 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (OnePoint (ℕ))))
theorem fact446 : ZeroDimensionalSpace ℕ :=
  propLogic4 _ _ fact397 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact447 : T0Space ℕ :=
  propLogic4 _ _ fact431 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact448 : TotallySeparatedSpace ℕ :=
  propLogic13 _ _ _ fact446 fact447 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem fact449 : TotallyDisconnectedSpace ℕ :=
  propLogic2 _ _ fact448 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem fact450 : TopologyByExample.PunctiformSpace ℕ :=
  propLogic2 _ _ fact449 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℕ)))
theorem fact451 : TopologyByExample.PunctiformSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic91 _ _ _ fact445 fact450 («conditional_rule.sum-punctiform» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact452 : TopologyByExample.ScatteredSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic91 _ _ _ fact439 fact431 («conditional_rule.sum-scattered» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact453 : SecondCountableTopology ℕ :=
  propLogic4 _ _ fact415 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact454 : SecondCountableTopology ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic91 _ _ _ fact408 fact453 («conditional_rule.sum-second-countable» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact455 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic4 _ _ fact406 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact456 : TopologicalSpace.SeparableSpace (OnePoint (ℕ)) :=
  propLogic97 _ _ fact455 («conditional_rule.one-point-compactification-separable» (X := (ℕ)))
theorem fact457 : TopologicalSpace.SeparableSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic91 _ _ _ fact456 fact455 («conditional_rule.sum-separable» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact458 : SigmaCompactSpace (OnePoint (ℕ)) :=
  propLogic4 _ _ fact410 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (OnePoint (ℕ))))
theorem fact459 : SigmaCompactSpace ℕ :=
  propLogic4 _ _ fact406 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ)))
theorem fact460 : SigmaCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic91 _ _ _ fact458 fact459 («conditional_rule.sum-sigma-compact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact461 : T1Space ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic91 _ _ _ fact441 fact440 («conditional_rule.sum-t1» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact462 : TotallyDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic91 _ _ _ fact442 fact449 («conditional_rule.sum-totally-disconnected» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact463 : Countable (OnePoint (ℕ)) :=
  propLogic97 _ _ fact406 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
theorem fact464 : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic18 _ _ _ fact463 fact441 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (OnePoint (ℕ))))
theorem fact465 : TopologyByExample.TotallyPathDisconnectedSpace ℕ :=
  propLogic18 _ _ _ fact406 fact440 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (ℕ)))
theorem fact466 : TopologyByExample.TotallyPathDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic91 _ _ _ fact464 fact465 («conditional_rule.sum-totally-path-disconnected» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact467 : ZeroDimensionalSpace (OnePoint (ℕ)) :=
  propLogic98 _ _ _ fact446 fact403 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (ℕ)))
theorem fact468 : T0Space (OnePoint (ℕ)) :=
  propLogic97 _ _ fact447 («conditional_rule.one-point-compactification-t0» (X := (ℕ)))
theorem fact469 : TotallySeparatedSpace (OnePoint (ℕ)) :=
  propLogic13 _ _ _ fact467 fact468 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (OnePoint (ℕ))))
theorem fact470 : TotallySeparatedSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic91 _ _ _ fact469 fact448 («conditional_rule.sum-totally-separated» (X := (OnePoint (ℕ))) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact471 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h808 : (DiscreteTopology ℕ) → (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) := by
      clear * -
      let X : Type _ := ℕ
      intro h1
      let : DiscreteTopology ℕ := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder)
    have h807 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := propLogic4 (DiscreteTopology ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) fact397 h808
    exact h807
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact472 : CompletelyNormalSpace ℕ := by
  first
  | infer_instance
  |
    have h809 : (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) → (CompletelyNormalSpace ℕ) := by
      clear * -
      let X : Type _ := ℕ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℕ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℕ)
    have h806 : CompletelyNormalSpace ℕ := propLogic2 (CompletelyNormalSpace ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) fact471 h809
    exact h806
theorem fact473 : TopologyByExample.WeaklyInfiniteDimensionalSpace ℕ :=
  propLogic19 _ _ _ _ fact453 fact472 fact416 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ)))
theorem fact474 : TopologyByExample.WeaklyInfiniteDimensionalSpace (OnePoint (ℕ)) :=
  propLogic99 _ _ _ _ fact402 fact403 fact473 («conditional_rule.one-point-compactification-weakly-infinite-dimensional» (X := (ℕ)))
theorem fact475 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic91 _ _ _ fact474 fact473 («conditional_rule.sum-weakly-infinite-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact476 : ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic91 _ _ _ fact467 fact446 («conditional_rule.sum-zero-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
end TopologyByExample.Slices.PolishSpaces.Witnesses.Shared02
