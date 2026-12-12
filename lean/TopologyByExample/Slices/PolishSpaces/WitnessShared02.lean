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
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.RSWPol
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealPower
public import TopologyByExample.Spaces.RealProjectivePlane
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidDendrite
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
public import TopologyByExample.Theorems.CompactHausdorffBatch2Harvest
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
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PolishSpacesSphereRP2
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
theorem fact0 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact1 : Finite Bool :=
  have h3 : Finite Bool := inferInstance
  let : Finite Bool := h3
  (by
    let X := Bool
    let h_finite := h3
    exact (inferInstance))
theorem fact2 : AlexandrovDiscrete Bool :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Bool)))
theorem fact3 : TopologyByExample.BihomogeneousSpace Bool :=
  propLogic6 _ _ fact0 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Bool)))
theorem fact4 : CompactSpace Bool :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact5 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact6 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic0 _ _ fact5 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem fact7 : CompletelyRegularSpace Bool :=
  propLogic6 _ _ fact0 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (Bool)))
theorem fact8 : ¬(Subsingleton Bool) :=
  have h16 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h16
  (by
    let X := Bool
    let h_nontrivial := h16
    exact (not_subsingleton X))
theorem fact9 : ¬(PreconnectedSpace Bool) :=
  propLogic2 _ _ _ fact5 fact8 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact10 : ¬(TopologyByExample.PathPreconnectedSpace Bool) :=
  propLogic4 _ _ fact9 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Bool)))
theorem fact11 : ¬(ContractibleSpace Bool) :=
  propLogic5 _ _ fact10 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (Bool)))
theorem fact12 : Countable Bool :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Bool)))
theorem fact13 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic0 _ _ fact5 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact14 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact15 : TopologyByExample.CountableDimensionalSpace Bool :=
  propLogic0 _ _ fact14 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (Bool)))
theorem fact16 : TopologyByExample.DimAtMostOneSpace Bool :=
  propLogic0 _ _ fact14 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (Bool)))
theorem fact17 : TopologyByExample.FiniteDimensionalSpace Bool :=
  propLogic6 _ _ fact16 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Bool)))
theorem fact18 : ¬(TopologyByExample.FixedPointProperty Bool) :=
  propLogic10 _ _ _ fact0 fact8 (fun _ _ ↦ «conditional_rule.admits-topological-group-structure-fixed-point-property-implies-subsingleton» (X := (Bool)))
theorem fact19 : TopologyByExample.FullyT4Space Bool :=
  propLogic6 _ _ fact5 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (Bool)))
theorem fact20 : TopologyByExample.HasCountableDispersionSet Bool :=
  propLogic6 _ _ fact14 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (Bool)))
theorem fact21 : TopologyByExample.ScatteredSpace Bool :=
  propLogic6 _ _ fact5 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact22 : TopologyByExample.HasIsolatedPoint Bool :=
  propLogic31 _ _ _ fact21 fact0 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (Bool)) (h2 := h2))
theorem fact23 : ¬(TopologyByExample.HomeomorphismFixedPointProperty Bool) :=
  propLogic10 _ _ _ fact5 fact8 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Bool)))
theorem fact24 : TopologyByExample.HomogeneousSpace Bool :=
  propLogic6 _ _ fact3 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact25 : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h47 : (DiscreteTopology Bool) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) := by
      clear * -
      let X : Type _ := Bool
      intro h1
      let : DiscreteTopology Bool := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder)
    have h46 : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder := propLogic6 (DiscreteTopology Bool) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) fact5 h47
    exact h46
theorem fact26 : LocallyCompactSpace Bool :=
  propLogic6 _ _ fact2 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Bool)))
theorem fact27 : LocallyConnectedSpace Bool :=
  propLogic6 _ _ fact5 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (Bool)))
theorem fact28 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic6 _ _ fact5 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact29 : NormalSpace Bool :=
  propLogic6 _ _ fact19 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (Bool)))
theorem fact30 : WeaklyLocallyCompactSpace Bool :=
  propLogic6 _ _ fact5 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition31 : Nonempty Bool := by
  have h60 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h60
  have h59 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h60
    exact (inferInstance))
  exact h59
theorem fact32 : ¬(TopologyByExample.NowhereLocallyCompactSpace Bool) :=
  have _h61 : Nonempty Bool := condition31
  propLogic16 _ _ fact30 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (Bool)))
theorem fact33 : TotallyDisconnectedSpace Bool :=
  propLogic17 _ _ _ _ fact4 fact14 fact13 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact34 : TopologyByExample.PunctiformSpace Bool :=
  propLogic0 _ _ fact33 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (Bool)))
theorem fact35 : RegularSpace Bool :=
  propLogic6 _ _ fact7 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Bool)))
theorem fact36 : ¬(TopologyByExample.RigidSpace Bool) :=
  propLogic84 _ _ _ fact23 fact0 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-not-admits-group» (X := (Bool)) (h2 := h2))
theorem fact37 : SecondCountableTopology Bool :=
  propLogic6 _ _ fact14 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact38 : TopologicalSpace.SeparableSpace Bool :=
  propLogic6 _ _ fact37 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact39 : SigmaCompactSpace Bool :=
  propLogic6 _ _ fact4 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Bool)))
theorem fact40 : TopologyByExample.StronglyTwoHomogeneousSpace Bool :=
  propLogic6 _ _ fact5 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (Bool)))
theorem fact41 : T2Space Bool :=
  propLogic6 _ _ fact28 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact42 : T1Space Bool :=
  propLogic0 _ _ fact41 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact43 : TopologyByExample.TotallyPathDisconnectedSpace Bool :=
  propLogic6 _ _ fact33 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Bool)))
theorem fact44 : TotallySeparatedSpace Bool :=
  propLogic19 _ _ _ fact40 fact9 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (Bool)) (h2 := h2))
theorem fact45 : TopologyByExample.WeaklyInfiniteDimensionalSpace Bool :=
  propLogic33 _ _ _ fact29 fact17 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (Bool)))
theorem fact46 : ZeroDimensionalSpace Bool :=
  propLogic6 _ _ fact5 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact47 : CompactSpace (OnePoint (ℕ)) :=
  propLogic47 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
theorem fact48 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact49 : Countable ℕ :=
  have h98 : Countable ℕ := inferInstance
  let : Countable ℕ := h98
  (by
    let X := ℕ
    let h_countable := h98
    exact (inferInstance))
theorem fact50 : TopologyByExample.EmbeddableInRealLine (OnePoint (ℕ)) :=
  propLogic46 _ _ _ _ _ _ _ _ fact48 fact49 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem fact51 : TopologicalSpace.MetrizableSpace (OnePoint (ℕ)) :=
  propLogic6 _ _ fact50 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-metrizable» (X := (OnePoint (ℕ))))
theorem fact52 : WeaklyLocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic6 _ _ fact47 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint (ℕ))))
theorem fact53 : TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint (ℕ)) :=
  propLogic21 _ _ _ fact51 fact52 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (OnePoint (ℕ))))
theorem fact54 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic6 _ _ fact48 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact55 : T2Space ℕ :=
  propLogic6 _ _ fact54 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact56 : TopologyByExample.KCSpace ℕ :=
  propLogic0 _ _ fact55 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ)))
theorem fact57 : LocallyConnectedSpace ℕ :=
  propLogic6 _ _ fact48 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact58 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact59 : LocallyCompactSpace ℕ :=
  propLogic29 _ _ _ fact57 fact58 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (ℕ)))
theorem fact60 : TopologyByExample.CoreCompactSpace ℕ :=
  propLogic0 _ _ fact59 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (ℕ)))
theorem fact61 : TopologyByExample.CoreCompactSpace (OnePoint (ℕ)) :=
  propLogic58 _ _ _ _ fact56 fact60 («conditional_rule.one-point-compactification-core-compact» (X := (ℕ)))
theorem fact62 : Countable (OnePoint (ℕ)) :=
  propLogic55 _ _ fact49 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
theorem fact63 : TopologyByExample.CountableDimensionalSpace ℕ :=
  propLogic6 _ _ fact49 (fun _ ↦ «conditional_rule.countable-implies-countable-dimensional» (X := (ℕ)))
theorem fact64 : TopologyByExample.CountableDimensionalSpace (OnePoint (ℕ)) :=
  propLogic49 _ _ fact63 («conditional_rule.one-point-compactification-countable-dimensional» (X := (ℕ)))
theorem fact65 : WeaklyLocallyCompactSpace ℕ :=
  propLogic6 _ _ fact48 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
theorem fact66 : TopologyByExample.DimAtMostOneSpace ℕ :=
  propLogic0 _ _ fact58 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ)))
theorem fact67 : TopologyByExample.DimAtMostOneSpace (OnePoint (ℕ)) :=
  propLogic50 _ _ _ _ fact55 fact65 fact66 («conditional_rule.one-point-compactification-dim-at-most-one» (X := (ℕ)))
theorem fact68 : ¬(Finite ℕ) :=
  have h133 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h133
  (by
    let X := ℕ
    let h_infinite := h133
    exact (Infinite.not_finite))
theorem fact69 : ¬(CompactSpace ℕ) :=
  propLogic2 _ _ _ fact48 fact68 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact70 : ¬(DiscreteTopology (OnePoint (ℕ))) :=
  propLogic12 _ _ fact69 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
theorem fact71 : ¬(Finite (OnePoint (ℕ))) :=
  propLogic85 _ _ fact68 («conditional_rule.one-point-compactification-finite» (X := (ℕ)))
theorem fact72 : TopologyByExample.FiniteDimensionalSpace ℕ :=
  propLogic6 _ _ fact66 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ)))
theorem fact73 : TopologyByExample.FiniteDimensionalSpace (OnePoint (ℕ)) :=
  propLogic0 _ _ fact72 (fun _ ↦ «conditional_rule.one-point-compactification-finite-dimensional» (X := (ℕ)))
theorem fact74 : T1Space ℕ :=
  propLogic0 _ _ fact55 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact75 : T1Space (OnePoint (ℕ)) :=
  propLogic55 _ _ fact74 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
theorem fact76 : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic32 _ _ _ fact62 fact75 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (OnePoint (ℕ))))
theorem fact77 : ¬(TopologyByExample.FinitelyGeneratedHomologySpace (OnePoint (ℕ))) :=
  propLogic8 _ _ _ fact76 fact71 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-finitely-generated-homology-implies-finite» (X := (OnePoint (ℕ))))
theorem fact78 : TopologyByExample.HasCountableDispersionSet ℕ :=
  propLogic6 _ _ fact49 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (ℕ)))
theorem fact79 : TopologyByExample.HasCountableDispersionSet (OnePoint (ℕ)) :=
  propLogic52 _ _ _ _ _ _ _ _ fact78 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem fact80 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic6 _ _ fact48 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact81 : TopologyByExample.ScatteredSpace (OnePoint (ℕ)) :=
  propLogic55 _ _ fact80 («conditional_rule.one-point-compactification-scattered» (X := (ℕ)))
theorem fact82 : ¬(TopologyByExample.NowhereLocallyCompactSpace (OnePoint (ℕ))) :=
  propLogic86 _ _ _ _ _ _ _ _ («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem fact83 : TopologyByExample.HasIsolatedPoint (OnePoint (ℕ)) :=
  propLogic87 _ _ _ fact81 fact82 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-nowhere-locally-compact» (X := (OnePoint (ℕ))) (h2 := h2))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact84 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h163 : (((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℕ
      exact («conditional_rule.one-point-compactification-countable-discrete-linearly-orderable» (X := X) : ((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder)))
    have h162 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := propLogic88 (Countable ℕ) (DiscreteTopology ℕ) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) fact49 fact48 h163
    exact h162
theorem fact85 : TopologyByExample.SoberSpace (OnePoint (ℕ)) :=
  propLogic57 _ _ _ _ _ _ _ _ _ _ fact55 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℕ)))
theorem fact86 : LocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic29 _ _ _ fact85 fact61 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (OnePoint (ℕ))))
theorem fact87 : TotallyDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic32 _ _ _ fact81 fact75 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (ℕ))))
theorem fact88 : ¬(LocallyConnectedSpace (OnePoint (ℕ))) :=
  propLogic34 _ _ _ fact87 fact70 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (OnePoint (ℕ))))
theorem fact89 : NormalSpace (OnePoint (ℕ)) :=
  propLogic89 _ _ _ _ fact55 fact65 («conditional_rule.one-point-compactification-normal» (X := (ℕ)))
theorem fact90 : TopologyByExample.PunctiformSpace (OnePoint (ℕ)) :=
  propLogic0 _ _ fact87 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (OnePoint (ℕ))))
theorem fact91 : ¬(TopologyByExample.AbelianHomeomorphismGroup ℕ) :=
  propLogic2 _ _ _ fact48 fact68 (fun _ _ ↦ «conditional_rule.discrete-abelian-homeo-implies-finite» (X := (ℕ)))
theorem fact92 : ¬(TopologyByExample.RigidSpace ℕ) :=
  propLogic4 _ _ fact91 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (ℕ)))
theorem fact93 : ¬(TopologyByExample.RigidSpace (OnePoint (ℕ))) :=
  propLogic90 _ _ fact92 («conditional_rule.one-point-compactification-rigid» (X := (ℕ)))
theorem fact94 : SecondCountableTopology (OnePoint (ℕ)) :=
  propLogic6 _ _ fact50 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (OnePoint (ℕ))))
theorem fact95 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic6 _ _ fact49 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact96 : TopologicalSpace.SeparableSpace (OnePoint (ℕ)) :=
  propLogic55 _ _ fact95 («conditional_rule.one-point-compactification-separable» (X := (ℕ)))
theorem fact97 : SigmaCompactSpace (OnePoint (ℕ)) :=
  propLogic6 _ _ fact47 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (OnePoint (ℕ))))
theorem fact98 : T0Space ℕ :=
  propLogic6 _ _ fact80 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact99 : T0Space (OnePoint (ℕ)) :=
  propLogic55 _ _ fact98 («conditional_rule.one-point-compactification-t0» (X := (ℕ)))
theorem fact100 : T2Space (OnePoint (ℕ)) :=
  propLogic91 _ _ _ fact55 fact65 («conditional_rule.one-point-compactification-t2» (X := (ℕ)))
theorem fact101 : ZeroDimensionalSpace ℕ :=
  propLogic6 _ _ fact48 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact102 : ZeroDimensionalSpace (OnePoint (ℕ)) :=
  propLogic54 _ _ _ fact101 fact65 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (ℕ)))
theorem fact103 : TotallySeparatedSpace (OnePoint (ℕ)) :=
  propLogic29 _ _ _ fact102 fact99 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (OnePoint (ℕ))))
theorem fact104 : TopologyByExample.FullyT4Space ℕ :=
  propLogic6 _ _ fact48 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (ℕ)))
theorem fact105 : NormalSpace ℕ :=
  propLogic6 _ _ fact104 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (ℕ)))
theorem fact106 : TopologyByExample.WeaklyInfiniteDimensionalSpace ℕ :=
  propLogic33 _ _ _ fact105 fact72 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (ℕ)))
theorem fact107 : TopologyByExample.WeaklyInfiniteDimensionalSpace (OnePoint (ℕ)) :=
  propLogic59 _ _ _ _ fact55 fact65 fact106 («conditional_rule.one-point-compactification-weakly-infinite-dimensional» (X := (ℕ)))
theorem fact108 : TopologyByExample.RigidSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.rigidSpace
theorem fact109 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact108 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact110 : ¬(CompactSpace TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_compactSpace
theorem fact111 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.isCompletelyMetrizableSpace
theorem fact112 : ContractibleSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.contractibleSpace
theorem fact113 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenRigidDendrite :=
  propLogic6 _ _ fact112 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact114 : PreconnectedSpace TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact113 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact115 : SecondCountableTopology TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.secondCountableTopology
theorem fact116 : LindelofSpace TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact115 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact117 : LocallyCompactSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.locallyCompactSpace
theorem fact118 : WeaklyLocallyCompactSpace TopologyByExample.OpenRigidDendrite :=
  propLogic6 _ _ fact117 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact119 : SigmaCompactSpace TopologyByExample.OpenRigidDendrite :=
  propLogic25 _ _ _ fact116 fact118 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact120 : TopologicalSpace.MetrizableSpace TopologyByExample.OpenRigidDendrite :=
  propLogic6 _ _ fact111 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact121 : RegularSpace TopologyByExample.OpenRigidDendrite :=
  propLogic6 _ _ fact120 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact122 : T2Space TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.t2Space
theorem fact123 : T1Space TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact122 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact124 : TopologyByExample.HasCountableDispersionSet TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.hasCountableDispersionSet
theorem fact125 : TopologyByExample.DimAtMostOneSpace TopologyByExample.OpenRigidDendrite :=
  propLogic69 _ _ _ _ _ fact119 fact121 fact123 fact124 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact126 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic6 _ _ fact125 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact127 : TopologyByExample.CountableDimensionalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic70 _ _ _ _ fact126 fact115 fact121 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact128 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_embeddableInRealLine
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact129 : ¬(∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) := by
  have h236 : (SecondCountableTopology TopologyByExample.OpenRigidDendrite) → (∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenRigidDendrite
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.OpenRigidDendrite := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite)
  have h235 : ¬(∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) (∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) (SecondCountableTopology TopologyByExample.OpenRigidDendrite) fact115 fact128 h236
  exact h235
theorem fact130 : ¬(DiscreteTopology TopologyByExample.OpenRigidDendrite) :=
  propLogic5 _ _ fact129 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact131 : ¬(Finite TopologyByExample.OpenRigidDendrite) :=
  propLogic4 _ _ fact110 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact132 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition133 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h242 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h242
theorem fact134 : ¬(Subsingleton TopologyByExample.OpenRigidDendrite) :=
  have _h243 : Nonempty TopologyByExample.OpenRigidDendrite := condition133
  propLogic4 _ _ fact132 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact135 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.OpenRigidDendrite) :=
  propLogic64 _ _ _ _ fact114 fact123 fact134 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact136 : LocallyConnectedSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.locallyConnectedSpace
theorem fact137 : ParacompactSpace TopologyByExample.OpenRigidDendrite :=
  propLogic6 _ _ fact120 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact138 : NormalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic21 _ _ _ fact137 fact122 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact139 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.OpenRigidDendrite) :=
  have _h251 : Nonempty TopologyByExample.OpenRigidDendrite := condition133
  propLogic16 _ _ fact118 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact140 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic38 _ _ _ fact113 fact134 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact141 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic5 _ _ fact140 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact142 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic92 _ _ _ _ fact123 fact109 fact131 (fun _ _ _ ↦ «conditional_rule.scattered-t1-abelian-homeo-implies-finite» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact143 : TopologicalSpace.SeparableSpace TopologyByExample.OpenRigidDendrite :=
  propLogic6 _ _ fact115 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact144 : ¬(TotallyDisconnectedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic5 _ _ fact140 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact145 : ¬(TotallySeparatedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic4 _ _ fact144 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact146 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic33 _ _ _ fact138 fact126 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact147 : ¬(ZeroDimensionalSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic73 _ _ _ _ fact115 fact123 fact128 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact148 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition149 : Nonempty ℝ := by
  have h270 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h270
theorem fact150 : ¬(CompactSpace (ℝ × ℝ)) :=
  have _h271 : Nonempty ℝ := condition149
  have _h272 : Nonempty ℝ := condition149
  propLogic67 _ _ fact148 («conditional_rule.product-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact151 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact152 : TopologicalSpace.IsCompletelyMetrizableSpace (ℝ × ℝ) :=
  propLogic82 _ _ fact151 fact151 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact153 : TopologyByExample.CountableDenseHomogeneousSpace (ℝ × ℝ) := TopologyByExample.PolishSpaces.plane_countableDenseHomogeneous
theorem fact154 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact155 : TopologyByExample.CountableDimensionalSpace ℝ :=
  propLogic0 _ _ fact154 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℝ)))
theorem fact156 : TopologyByExample.CountableDimensionalSpace (ℝ × ℝ) :=
  propLogic82 _ _ fact155 fact155 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℝ)) (Y := (ℝ)))
theorem fact157 : ¬(TopologyByExample.DimAtMostOneSpace (ℝ × ℝ)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_plane
theorem fact158 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact159 : PreconnectedSpace ℝ :=
  propLogic0 _ _ fact158 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact160 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
theorem fact161 : ¬(Subsingleton ℝ) :=
  have _h285 : Nonempty ℝ := condition149
  propLogic4 _ _ fact160 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact162 : ¬(DiscreteTopology ℝ) :=
  propLogic72 _ _ _ fact159 fact161 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact163 : ¬(DiscreteTopology (ℝ × ℝ)) :=
  have _h288 : Nonempty ℝ := condition149
  propLogic12 _ _ fact162 («conditional_rule.product-discrete-first-factor» (X := (ℝ)) (Y := (ℝ)))
theorem fact164 : ¬(TopologyByExample.EmbeddableInRealLine (ℝ × ℝ)) := TopologyByExample.PolishSpaces.plane_not_embeddableInRealLine
theorem fact165 : TopologyByExample.FiniteDimensionalSpace (ℝ × ℝ) := TopologyByExample.PolishSpaces.plane_finiteDimensional
theorem fact166 : ¬(TopologyByExample.HasCountableDispersionSet (ℝ × ℝ)) := TopologyByExample.PolishSpaces.plane_not_hasCountableDispersionSet
theorem fact167 : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem fact168 : TopologyByExample.BihomogeneousSpace ℝ :=
  propLogic6 _ _ fact167 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ)))
theorem fact169 : TopologyByExample.HomogeneousSpace ℝ :=
  propLogic6 _ _ fact168 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ)))
theorem fact170 : ¬(TopologyByExample.HasIsolatedPoint ℝ) :=
  propLogic8 _ _ _ fact169 fact162 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℝ)))
theorem fact171 : ¬(TopologyByExample.HasIsolatedPoint (ℝ × ℝ)) :=
  propLogic67 _ _ fact170 («conditional_rule.product-has-isolated-point» (X := (ℝ)) (Y := (ℝ)))
theorem fact172 : LocallyCompactSpace ℝ :=
  propLogic32 _ _ _ fact159 fact154 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (ℝ)))
theorem fact173 : LocallyCompactSpace (ℝ × ℝ) :=
  propLogic82 _ _ fact172 fact172 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact174 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact175 : LocallyConnectedSpace ℝ :=
  propLogic0 _ _ fact174 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact176 : LocallyConnectedSpace (ℝ × ℝ) :=
  propLogic82 _ _ fact175 fact175 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact177 : CompletelyRegularSpace ℝ :=
  propLogic6 _ _ fact167 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℝ)))
theorem fact178 : RegularSpace ℝ :=
  propLogic6 _ _ fact177 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℝ)))
theorem fact179 : RegularSpace (ℝ × ℝ) :=
  propLogic82 _ _ fact178 fact178 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact180 : SecondCountableTopology ℝ :=
  propLogic6 _ _ fact154 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact181 : TopologyByExample.SigmaLocallyFiniteBase ℝ :=
  propLogic6 _ _ fact180 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (ℝ)))
theorem fact182 : TopologyByExample.SigmaLocallyFiniteBase (ℝ × ℝ) :=
  propLogic82 _ _ fact181 fact181 (fun _ _ ↦ «conditional_rule.product-sigma-locally-finite-base.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact183 : NormalSpace (ℝ × ℝ) :=
  propLogic21 _ _ _ fact179 fact182 (fun _ _ ↦ «conditional_rule.regular-sigma-locally-finite-base-implies-normal» (X := (ℝ × ℝ)))
theorem fact184 : ¬(TopologyByExample.NowhereLocallyCompactSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_nowhereLocallyCompact
theorem fact185 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ × ℝ)) :=
  propLogic65 _ _ fact184 fact184 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℝ)) (Y := (ℝ)))
theorem fact186 : ¬(TopologyByExample.PunctiformSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_punctiform
theorem fact187 : ¬(TopologyByExample.PunctiformSpace (ℝ × ℝ)) :=
  have _h323 : Nonempty ℝ := condition149
  have _h324 : Nonempty ℝ := condition149
  propLogic83 _ _ fact186 («conditional_rule.product-punctiform-reflects» (X := (ℝ)) (Y := (ℝ)))
theorem fact188 : ¬(TopologyByExample.RigidSpace ℝ) :=
  propLogic93 _ _ _ fact154 fact186 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (ℝ)) (h2 := h2))
theorem fact189 : ¬(TopologyByExample.RigidSpace (ℝ × ℝ)) :=
  have _h329 : Nonempty ℝ := condition149
  have _h330 : Nonempty ℝ := condition149
  propLogic83 _ _ fact188 («conditional_rule.product-rigid-reflects» (X := (ℝ)) (Y := (ℝ)))
theorem fact190 : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem fact191 : ¬(TopologyByExample.ScatteredSpace ℝ) :=
  propLogic10 _ _ _ fact190 fact161 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (ℝ)))
theorem fact192 : ¬(TopologyByExample.ScatteredSpace (ℝ × ℝ)) :=
  have _h335 : Nonempty ℝ := condition149
  have _h336 : Nonempty ℝ := condition149
  propLogic67 _ _ fact191 («conditional_rule.product-scattered» (X := (ℝ)) (Y := (ℝ)))
theorem fact193 : SecondCountableTopology (ℝ × ℝ) :=
  propLogic82 _ _ fact180 fact180 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact194 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic6 _ _ fact180 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (ℝ)))
theorem fact195 : TopologicalSpace.SeparableSpace (ℝ × ℝ) :=
  propLogic82 _ _ fact194 fact194 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℝ)) (Y := (ℝ)))
theorem fact196 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact197 : SigmaCompactSpace ℝ :=
  propLogic0 _ _ fact196 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact198 : SigmaCompactSpace (ℝ × ℝ) :=
  propLogic82 _ _ fact197 fact197 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact199 : ¬(TotallyDisconnectedSpace ℝ) :=
  propLogic4 _ _ fact186 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℝ)))
theorem fact200 : ¬(TotallyDisconnectedSpace (ℝ × ℝ)) :=
  have _h351 : Nonempty ℝ := condition149
  have _h352 : Nonempty ℝ := condition149
  propLogic67 _ _ fact199 («conditional_rule.product-totally-disconnected» (X := (ℝ)) (Y := (ℝ)))
theorem fact201 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ) :=
  propLogic38 _ _ _ fact158 fact161 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (ℝ)))
theorem fact202 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × ℝ)) :=
  have _h357 : Nonempty ℝ := condition149
  have _h358 : Nonempty ℝ := condition149
  propLogic67 _ _ fact201 («conditional_rule.product-totally-path-disconnected» (X := (ℝ)) (Y := (ℝ)))
theorem fact203 : ¬(TotallySeparatedSpace ℝ) :=
  propLogic4 _ _ fact199 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℝ)))
theorem fact204 : ¬(TotallySeparatedSpace (ℝ × ℝ)) :=
  have _h363 : Nonempty ℝ := condition149
  have _h364 : Nonempty ℝ := condition149
  propLogic67 _ _ fact203 («conditional_rule.product-totally-separated» (X := (ℝ)) (Y := (ℝ)))
theorem fact205 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ × ℝ) :=
  propLogic33 _ _ _ fact183 fact165 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (ℝ × ℝ)))
theorem fact206 : ¬(IndiscreteTopology ℝ) :=
  propLogic4 _ _ fact148 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact207 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic44 _ _ _ fact159 fact206 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact208 : ¬(ZeroDimensionalSpace (ℝ × ℝ)) :=
  have _h373 : Nonempty ℝ := condition149
  have _h374 : Nonempty ℝ := condition149
  propLogic67 _ _ fact207 («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (ℝ)))
theorem fact209 : CompactSpace TopologyByExample.PolCompactum := TopologyByExample.polCompactum_compact
theorem fact210 : TopologicalSpace.MetrizableSpace TopologyByExample.PolCompactum := TopologyByExample.polCompactum_metrizable
theorem fact211 : WeaklyLocallyCompactSpace TopologyByExample.PolCompactum :=
  propLogic6 _ _ fact209 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PolCompactum)))
theorem fact212 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PolCompactum :=
  propLogic21 _ _ _ fact210 fact211 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.PolCompactum)))
theorem fact213 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.PolCompactum) := TopologyByExample.polCompactum_not_countableDenseHomogeneous
theorem fact214 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.PolCompactum) := TopologyByExample.polCompactum_not_countableDimensional
theorem fact215 : TopologicalSpace.SeparableSpace TopologyByExample.PolCompactum :=
  propLogic37 _ _ fact213 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.PolCompactum)) (h1 := h1))
theorem fact216 : SecondCountableTopology TopologyByExample.PolCompactum :=
  propLogic25 _ _ _ fact210 fact215 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.PolCompactum)))
theorem fact217 : RegularSpace TopologyByExample.PolCompactum :=
  propLogic6 _ _ fact210 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PolCompactum)))
theorem fact218 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.PolCompactum) :=
  propLogic94 _ _ _ _ fact216 fact217 fact214 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.PolCompactum)))
theorem fact219 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.PolCompactum) :=
  propLogic5 _ _ fact218 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.PolCompactum)))
theorem fact220 : SigmaCompactSpace TopologyByExample.PolCompactum :=
  propLogic6 _ _ fact209 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.PolCompactum)))
theorem fact221 : T2Space TopologyByExample.PolCompactum :=
  propLogic6 _ _ fact210 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.PolCompactum)))
theorem fact222 : T1Space TopologyByExample.PolCompactum :=
  propLogic0 _ _ fact221 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.PolCompactum)))
theorem fact223 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.PolCompactum) :=
  propLogic95 _ _ _ _ _ fact220 fact217 fact222 fact219 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.PolCompactum)))
theorem fact224 : TopologyByExample.HasIsolatedPoint TopologyByExample.PolCompactum := TopologyByExample.polCompactum_hasIsolatedPoint
theorem fact225 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.PolCompactum := TopologyByExample.polCompactum_weaklyInfiniteDimensional
theorem fact226 : ∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder := TopologyByExample.PolishSpaces.realLine_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact227 : CompletelyNormalSpace ℝ := by
  first
  | infer_instance
  |
    have h399 : (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (CompletelyNormalSpace ℝ) := by
      clear * -
      let X : Type _ := ℝ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℝ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℝ)
    have h398 : CompletelyNormalSpace ℝ := propLogic0 (CompletelyNormalSpace ℝ) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) fact226 h399
    exact h398
theorem fact228 : TopologyByExample.CountableDenseHomogeneousSpace ℝ := TopologyByExample.PolishSpaces.realLine_countableDenseHomogeneous
theorem fact229 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact230 : TopologyByExample.DimAtMostOneSpace ℝ :=
  propLogic0 _ _ fact154 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℝ)))
theorem fact231 : TopologyByExample.FiniteDimensionalSpace ℝ :=
  propLogic6 _ _ fact230 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℝ)))
theorem fact232 : TopologyByExample.HasCountableDispersionSet ℝ :=
  propLogic6 _ _ fact154 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℝ)))
theorem fact233 : T2Space ℝ :=
  propLogic6 _ _ fact229 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact234 : T1Space ℝ :=
  propLogic0 _ _ fact233 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact235 : TopologyByExample.WeaklyInfiniteDimensionalSpace ℝ :=
  propLogic20 _ _ _ _ fact180 fact227 fact155 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℝ)))
theorem fact236 : ¬(CompactSpace (ℕ → ℝ)) :=
  propLogic85 _ _ fact148 («conditional_rule.countable-power-compact» (X := (ℝ)))
theorem fact237 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → ℝ)) := TopologyByExample.HomeoGroups.realPower_not_compactOpenHomeoGroup
theorem fact238 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℝ) :=
  propLogic55 _ _ fact151 («conditional_rule.countable-power-completely-metrizable» (X := (ℝ)))
theorem fact239 : PreconnectedSpace (ℕ → ℝ) :=
  propLogic55 _ _ fact159 («conditional_rule.countable-power-connected» (X := (ℝ)))
theorem fact240 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℝ) := TopologyByExample.PolishSpaces.realPower_countableDenseHomogeneous
theorem fact241 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → ℝ)) :=
  propLogic35 _ _ _ _ _ fact233 fact201 («conditional_rule.countable-power-closed-arc-dimension» (X := (ℝ)))
theorem fact242 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → ℝ)) :=
  propLogic36 _ _ _ _ _ fact233 fact201 («conditional_rule.countable-power-closed-arc-dimension» (X := (ℝ)))
theorem fact243 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → ℝ)) :=
  propLogic5 _ _ fact242 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → ℝ)))
theorem fact244 : ¬(DiscreteTopology (ℕ → ℝ)) :=
  propLogic7 _ _ fact161 («conditional_rule.countable-power-discrete» (X := (ℝ)))
theorem fact245 : ¬(TopologyByExample.EmbeddableInRealLine (ℕ → ℝ)) := TopologyByExample.PolishSpaces.realPower_not_embeddableInRealLine
theorem fact246 : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → ℝ)) := TopologyByExample.PolishSpaces.realPower_not_hasCountableDispersionSet
theorem fact247 : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℝ) := TopologyByExample.PolishSpaces.realPower_nowhereLocallyCompact
theorem fact248 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → ℝ)) :=
  propLogic96 _ _ fact247 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ → ℝ)))
theorem fact249 : TopologyByExample.HomogeneousSpace (ℕ → ℝ) :=
  propLogic0 _ _ fact169 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (ℝ)))
theorem fact250 : ¬(LocallyCompactSpace (ℕ → ℝ)) :=
  propLogic97 _ _ _ fact148 («conditional_rule.countable-power-locally-compact» (X := (ℝ)))
theorem fact251 : LocallyConnectedSpace (ℕ → ℝ) :=
  propLogic98 _ _ _ fact175 fact159 («conditional_rule.countable-power-locally-connected» (X := (ℝ)))
theorem fact252 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → ℝ)) :=
  propLogic85 _ _ fact201 («conditional_rule.countable-power-totally-path-disconnected» (X := (ℝ)))
theorem fact253 : ¬(TopologyByExample.PunctiformSpace (ℕ → ℝ)) :=
  propLogic5 _ _ fact252 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (ℕ → ℝ)))
theorem fact254 : ¬(TopologyByExample.RigidSpace (ℕ → ℝ)) :=
  propLogic4 _ _ fact237 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (ℕ → ℝ)))
theorem fact255 : ¬(TopologyByExample.ScatteredSpace (ℕ → ℝ)) :=
  propLogic7 _ _ fact161 («conditional_rule.countable-power-scattered» (X := (ℝ)))
theorem fact256 : SecondCountableTopology (ℕ → ℝ) :=
  propLogic55 _ _ fact180 («conditional_rule.countable-power-second-countable» (X := (ℝ)))
theorem fact257 : TopologicalSpace.SeparableSpace (ℕ → ℝ) :=
  propLogic55 _ _ fact194 («conditional_rule.countable-power-separable» (X := (ℝ)))
theorem fact258 : ¬(SigmaCompactSpace (ℕ → ℝ)) :=
  propLogic99 _ _ fact148 («conditional_rule.countable-power-sigma-compact» (X := (ℝ)))
theorem fact259 : ¬(TotallyDisconnectedSpace (ℕ → ℝ)) :=
  propLogic85 _ _ fact199 («conditional_rule.countable-power-totally-disconnected» (X := (ℝ)))
theorem fact260 : ¬(TotallySeparatedSpace (ℕ → ℝ)) :=
  propLogic85 _ _ fact203 («conditional_rule.countable-power-totally-separated» (X := (ℝ)))
theorem fact261 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℝ)) := TopologyByExample.PolishSpaces.not_weaklyInfiniteDimensionalSpace_realPower
theorem fact262 : ¬(ZeroDimensionalSpace (ℕ → ℝ)) :=
  propLogic85 _ _ fact207 («conditional_rule.countable-power-zero-dimensional» (X := (ℝ)))
theorem fact263 : TopologyByExample.BihomogeneousSpace TopologyByExample.RealProjectivePlane := TopologyByExample.PolishSpaces.realProjectivePlane_bihomogeneous
theorem fact264 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RealProjectivePlane) := TopologyByExample.HomeoGroups.realProjectivePlane_not_torsion
theorem fact265 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RealProjectivePlane) :=
  propLogic2 _ _ _ fact263 fact264 (fun _ _ ↦ «conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact266 : ¬(TopologyByExample.AsphericalSpace TopologyByExample.RealProjectivePlane) := TopologyByExample.CWManifolds.realProjectivePlane_not_aspherical
theorem fact267 : CompactSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.compactSpace
theorem fact268 : TopologicalSpace.MetrizableSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.metrizableSpace
theorem fact269 : WeaklyLocallyCompactSpace TopologyByExample.RealProjectivePlane :=
  propLogic6 _ _ fact267 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact270 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RealProjectivePlane :=
  propLogic21 _ _ _ fact268 fact269 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact271 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.pathPreconnectedSpace
theorem fact272 : PreconnectedSpace TopologyByExample.RealProjectivePlane :=
  propLogic0 _ _ fact271 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact273 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.RealProjectivePlane := TopologyByExample.PolishSpaces.realProjectivePlane_finiteDimensional
theorem fact274 : TopologyByExample.CWComplexSpace TopologyByExample.RealProjectivePlane := TopologyByExample.CWManifolds.realProjectivePlane_cwComplexSpace
theorem fact275 : TopologicalSpace.SeparableSpace TopologyByExample.RealProjectivePlane :=
  propLogic33 _ _ _ fact274 fact267 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact276 : SecondCountableTopology TopologyByExample.RealProjectivePlane :=
  propLogic25 _ _ _ fact268 fact275 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact277 : RegularSpace TopologyByExample.RealProjectivePlane :=
  propLogic6 _ _ fact268 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact278 : TopologyByExample.CountableDimensionalSpace TopologyByExample.RealProjectivePlane :=
  propLogic70 _ _ _ _ fact273 fact276 fact277 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact279 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RealProjectivePlane) := TopologyByExample.PolishSpaces.realProjectivePlane_not_dimAtMostOne
theorem fact280 : ¬(∃ o : LinearOrder TopologyByExample.RealProjectivePlane, @OrderTopology TopologyByExample.RealProjectivePlane _ o.toPreorder) := TopologyByExample.CompactHausdorff.realProjectivePlane_not_linearlyOrderable
theorem fact281 : ¬(DiscreteTopology TopologyByExample.RealProjectivePlane) :=
  propLogic5 _ _ fact280 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact282 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RealProjectivePlane) := TopologyByExample.PolishSpaces.realProjectivePlane_not_hasCountableDispersionSet
theorem fact283 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RealProjectivePlane) :=
  propLogic5 _ _ fact282 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact284 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.locallyArcConnectedSpace
theorem fact285 : LocallyCompactSpace TopologyByExample.RealProjectivePlane :=
  propLogic33 _ _ _ fact274 fact267 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact286 : T2Space TopologyByExample.RealProjectivePlane :=
  propLogic6 _ _ fact268 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact287 : NormalSpace TopologyByExample.RealProjectivePlane :=
  propLogic25 _ _ _ fact267 fact286 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.RealProjectivePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition288 : Nonempty TopologyByExample.RealProjectivePlane := by
  have h481 : Nonempty TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.nonempty
  exact h481
theorem fact289 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RealProjectivePlane) :=
  have _h482 : Nonempty TopologyByExample.RealProjectivePlane := condition288
  propLogic16 _ _ fact269 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact290 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RealProjectivePlane) :=
  propLogic4 _ _ fact266 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-aspherical» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact291 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RealProjectivePlane) :=
  propLogic5 _ _ fact290 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact292 : ¬(TopologyByExample.RigidSpace TopologyByExample.RealProjectivePlane) :=
  propLogic4 _ _ fact265 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact293 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RealProjectivePlane) :=
  propLogic23 _ _ _ fact284 fact281 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact294 : SigmaCompactSpace TopologyByExample.RealProjectivePlane :=
  propLogic6 _ _ fact267 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact295 : ¬(TotallyDisconnectedSpace TopologyByExample.RealProjectivePlane) :=
  propLogic4 _ _ fact282 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact296 : ¬(TotallySeparatedSpace TopologyByExample.RealProjectivePlane) :=
  propLogic4 _ _ fact295 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact297 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RealProjectivePlane :=
  propLogic33 _ _ _ fact287 fact273 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact298 : ¬(ZeroDimensionalSpace TopologyByExample.RealProjectivePlane) :=
  propLogic75 _ _ _ _ _ fact267 fact286 fact268 fact280 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact299 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RSWSpace := TopologyByExample.rswSpace_completelyMetrizable
theorem fact300 : TopologicalSpace.MetrizableSpace TopologyByExample.RSWSpace :=
  propLogic6 _ _ fact299 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RSWSpace)))
theorem fact301 : PerfectlyNormalSpace TopologyByExample.RSWSpace :=
  propLogic6 _ _ fact300 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RSWSpace)))
theorem fact302 : CompletelyNormalSpace TopologyByExample.RSWSpace :=
  propLogic0 _ _ fact301 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RSWSpace)))
theorem fact303 : TopologicalSpace.SeparableSpace TopologyByExample.RSWSpace := TopologyByExample.rswSpace_separable
theorem fact304 : SecondCountableTopology TopologyByExample.RSWSpace :=
  propLogic25 _ _ _ fact300 fact303 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RSWSpace)))
theorem fact305 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RSWSpace) := TopologyByExample.rswSpace_not_weaklyInfiniteDimensional
theorem fact306 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RSWSpace) :=
  propLogic24 _ _ _ _ fact304 fact302 fact305 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RSWSpace)))
theorem fact307 : ParacompactSpace TopologyByExample.RSWSpace :=
  propLogic6 _ _ fact300 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.RSWSpace)))
theorem fact308 : TotallySeparatedSpace TopologyByExample.RSWSpace := TopologyByExample.rswSpace_totallySeparated
theorem fact309 : T2Space TopologyByExample.RSWSpace :=
  propLogic0 _ _ fact308 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.RSWSpace)))
theorem fact310 : NormalSpace TopologyByExample.RSWSpace :=
  propLogic21 _ _ _ fact307 fact309 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.RSWSpace)))
theorem fact311 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RSWSpace) :=
  propLogic2 _ _ _ fact310 fact305 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RSWSpace)))
theorem fact312 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RSWSpace) :=
  propLogic5 _ _ fact311 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.RSWSpace)))
theorem fact313 : TotallyDisconnectedSpace TopologyByExample.RSWSpace :=
  propLogic0 _ _ fact308 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RSWSpace)))
theorem fact314 : TopologyByExample.HasCountableDispersionSet TopologyByExample.RSWSpace :=
  propLogic0 _ _ fact313 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RSWSpace)))
theorem fact315 : TopologyByExample.HasIsolatedPoint TopologyByExample.RSWSpace := TopologyByExample.rswSpace_hasIsolatedPoint
theorem fact316 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RSWSpace) :=
  propLogic40 _ _ fact315 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (TopologyByExample.RSWSpace)))
theorem fact317 : TopologyByExample.PunctiformSpace TopologyByExample.RSWSpace :=
  propLogic0 _ _ fact313 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (TopologyByExample.RSWSpace)))
theorem fact318 : ¬(TopologyByExample.RigidSpace TopologyByExample.RSWSpace) := TopologyByExample.rswSpace_not_rigid
theorem fact319 : T1Space TopologyByExample.RSWSpace :=
  propLogic0 _ _ fact309 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RSWSpace)))
theorem fact320 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RSWSpace :=
  propLogic6 _ _ fact313 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.RSWSpace)))
theorem fact321 : CompactSpace (ℕ → Bool) :=
  propLogic1 _ _ fact4 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact322 : CompactSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic78 _ _ _ fact321 fact4 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact323 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic1 _ _ fact6 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
theorem fact324 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic78 _ _ _ fact323 fact6 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact325 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic1 _ _ fact46 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact326 : SecondCountableTopology (ℕ → Bool) :=
  propLogic1 _ _ fact37 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact327 : T1Space (ℕ → Bool) :=
  propLogic1 _ _ fact42 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact328 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic6 _ _ fact24 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
theorem fact329 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic7 _ _ fact8 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact330 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic8 _ _ _ fact328 fact329 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition331 : Nonempty (ℕ → Bool) := by
  have h556 : Nonempty (ℕ → Bool) := inferInstance
  exact h556
theorem fact332 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) :=
  have _h557 : Nonempty (ℕ → Bool) := condition331
  propLogic9 _ _ _ _ _ _ fact321 fact325 fact326 fact327 fact330 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (ℕ → Bool)) (h5 := h5))
theorem fact333 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic39 _ _ _ fact332 fact13 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact334 : TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic80 _ _ _ fact22 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact335 : LocallyCompactSpace (ℕ → Bool) :=
  propLogic13 _ _ _ fact26 fact4 («conditional_rule.countable-power-locally-compact» (X := (Bool)))
theorem fact336 : LocallyCompactSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic78 _ _ _ fact335 fact26 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact337 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic14 _ _ _ fact9 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
theorem fact338 : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic61 _ _ _ fact337 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact339 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic1 _ _ fact38 («conditional_rule.countable-power-separable» (X := (Bool)))
theorem fact340 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic78 _ _ _ fact339 fact38 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact341 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic15 _ _ fact4 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
theorem fact342 : SigmaCompactSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic78 _ _ _ fact341 fact39 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact343 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact344 : CompactSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic48 _ _ _ fact343 fact321 («conditional_rule.sum-compact» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact345 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem fact346 : WeaklyLocallyCompactSpace Circle :=
  propLogic6 _ _ fact343 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Circle)))
theorem fact347 : TopologicalSpace.IsCompletelyMetrizableSpace Circle :=
  propLogic21 _ _ _ fact345 fact346 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (Circle)))
theorem fact348 : TopologicalSpace.IsCompletelyMetrizableSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic48 _ _ _ fact347 fact323 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact349 : TopologyByExample.CountableDenseHomogeneousSpace Circle := TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous
theorem fact350 : TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic21 _ _ _ fact349 fact332 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact351 : TopologyByExample.DimAtMostOneSpace Circle := TopologyByExample.CWManifolds.circle_dimAtMostOne
theorem fact352 : TopologyByExample.FiniteDimensionalSpace Circle :=
  propLogic6 _ _ fact351 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Circle)))
theorem fact353 : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
theorem fact354 : TopologicalSpace.SeparableSpace Circle :=
  propLogic33 _ _ _ fact353 fact343 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (Circle)))
theorem fact355 : SecondCountableTopology Circle :=
  propLogic25 _ _ _ fact345 fact354 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (Circle)))
theorem fact356 : RegularSpace Circle :=
  propLogic6 _ _ fact345 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Circle)))
theorem fact357 : TopologyByExample.CountableDimensionalSpace Circle :=
  propLogic70 _ _ _ _ fact352 fact355 fact356 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (Circle)))
theorem fact358 : TopologyByExample.EmbeddableInRealLine (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_embeddableInRealLine
theorem fact359 : TopologyByExample.CountableDimensionalSpace (ℕ → Bool) :=
  propLogic0 _ _ fact358 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ → Bool)))
theorem fact360 : TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic48 _ _ _ fact357 fact359 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact361 : TopologyByExample.DimAtMostOneSpace (ℕ → Bool) :=
  propLogic0 _ _ fact358 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ → Bool)))
theorem fact362 : TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic48 _ _ _ fact351 fact361 («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact363 : ¬(DiscreteTopology ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic45 _ _ _ fact329 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact364 : ¬(TopologyByExample.EmbeddableInRealLine Circle) := TopologyByExample.PolishSpaces.circle_not_embeddableInRealLine
theorem fact365 : ¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic51 _ _ _ fact364 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact366 : TopologyByExample.FiniteDimensionalSpace (ℕ → Bool) :=
  propLogic6 _ _ fact361 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → Bool)))
theorem fact367 : TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic48 _ _ _ fact352 fact366 («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact368 : TopologyByExample.HasCountableDispersionSet Circle := TopologyByExample.PolishSpaces.circle_hasCountableDispersionSet
theorem fact369 : TopologyByExample.HasCountableDispersionSet (ℕ → Bool) :=
  propLogic6 _ _ fact358 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℕ → Bool)))
theorem fact370 : TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic48 _ _ _ fact368 fact369 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact371 : TopologyByExample.AdmitsTopologicalGroupStructure Circle := TopologyByExample.PolishSpaces.circle_admitsTopologicalGroupStructure
theorem fact372 : TopologyByExample.BihomogeneousSpace Circle :=
  propLogic6 _ _ fact371 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Circle)))
theorem fact373 : TopologyByExample.HomogeneousSpace Circle :=
  propLogic6 _ _ fact372 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Circle)))
theorem fact374 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
theorem fact375 : ¬(DiscreteTopology Circle) :=
  propLogic5 _ _ fact374 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (Circle)))
theorem fact376 : ¬(TopologyByExample.HasIsolatedPoint Circle) :=
  propLogic8 _ _ _ fact373 fact375 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (Circle)))
theorem fact377 : ¬(TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic62 _ _ _ fact376 fact330 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact378 : ¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ → Bool)), @OrderTopology ((Circle) ⊕ (ℕ → Bool)) _ o.toPreorder) :=
  propLogic100 _ _ _ _ _ fact343 fact321 fact374 («conditional_rule.sum-linearly-orderable-compact» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact379 : LocallyCompactSpace Circle :=
  propLogic33 _ _ _ fact353 fact343 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (Circle)))
theorem fact380 : LocallyCompactSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic48 _ _ _ fact379 fact335 («conditional_rule.sum-locally-compact» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact381 : ¬(LocallyConnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic45 _ _ _ fact337 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact382 : ¬(TopologyByExample.PunctiformSpace Circle) := TopologyByExample.PolishSpaces.circle_not_punctiform
theorem fact383 : ¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic51 _ _ _ fact382 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact384 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic7 _ _ fact8 («conditional_rule.countable-power-scattered» (X := (Bool)))
theorem fact385 : ¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic45 _ _ _ fact384 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact386 : SecondCountableTopology ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic48 _ _ _ fact355 fact326 («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact387 : TopologicalSpace.SeparableSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic48 _ _ _ fact354 fact339 («conditional_rule.sum-separable» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact388 : SigmaCompactSpace Circle :=
  propLogic6 _ _ fact343 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Circle)))
theorem fact389 : SigmaCompactSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic48 _ _ _ fact388 fact341 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact390 : T2Space Circle :=
  propLogic6 _ _ fact345 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem fact391 : T1Space Circle :=
  propLogic0 _ _ fact390 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
theorem fact392 : T1Space ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic48 _ _ _ fact391 fact327 («conditional_rule.sum-t1» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact393 : ¬(TotallyDisconnectedSpace Circle) :=
  propLogic4 _ _ fact382 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (Circle)))
theorem fact394 : ¬(TotallyDisconnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic51 _ _ _ fact393 («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact395 : TopologyByExample.EulerCharacteristicZeroSpace Circle := TopologyByExample.CWManifolds.circle_eulerCharacteristicZero
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition396 : Nonempty Circle := by
  have h662 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h662
theorem fact397 : ¬(TopologyByExample.TotallyPathDisconnectedSpace Circle) :=
  have _h663 : Nonempty Circle := condition396
  propLogic74 _ _ fact395 (fun _ ↦ «conditional_rule.nonempty-totally-path-disconnected-implies-not-euler-characteristic-zero» (X := (Circle)))
theorem fact398 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic51 _ _ _ fact397 («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact399 : ¬(TotallySeparatedSpace Circle) :=
  propLogic4 _ _ fact393 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Circle)))
theorem fact400 : ¬(TotallySeparatedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic51 _ _ _ fact399 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact401 : NormalSpace Circle :=
  propLogic25 _ _ _ fact343 fact390 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (Circle)))
theorem fact402 : TopologyByExample.WeaklyInfiniteDimensionalSpace Circle :=
  propLogic33 _ _ _ fact401 fact352 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (Circle)))
theorem fact403 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact404 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h677 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * -
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h676 : CompletelyNormalSpace (ℕ → Bool) := propLogic0 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact403 h677
    exact h676
theorem fact405 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → Bool) :=
  propLogic20 _ _ _ _ fact326 fact404 fact359 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → Bool)))
theorem fact406 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic48 _ _ _ fact402 fact405 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact407 : ¬(ZeroDimensionalSpace Circle) :=
  propLogic75 _ _ _ _ _ fact343 fact390 fact345 fact374 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (Circle)))
theorem fact408 : ¬(ZeroDimensionalSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic51 _ _ _ fact407 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
end TopologyByExample.Slices.PolishSpaces.Witnesses.Shared02
