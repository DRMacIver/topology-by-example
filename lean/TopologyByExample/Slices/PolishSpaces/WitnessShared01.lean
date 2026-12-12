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
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CombSpace
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.DisjointCubes
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.RationalTangentDisc
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealPower
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.SuslinCantorCone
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
public import TopologyByExample.Theorems.HomeomorphismGroupBoost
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
theorem fact0 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
theorem fact1 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact2 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic2 _ _ fact1 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem fact3 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic52 _ _ fact2 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
theorem fact4 : BaireSpace (ℕ → Bool) :=
  propLogic2 _ _ fact3 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → Bool)))
theorem fact5 : Finite Bool :=
  have h11 : Finite Bool := inferInstance
  let : Finite Bool := h11
  (by
    let X := Bool
    let h_finite := h11
    exact (inferInstance))
theorem fact6 : CompactSpace Bool :=
  propLogic2 _ _ fact5 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact7 : CompactSpace (ℕ → Bool) :=
  propLogic52 _ _ fact6 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact8 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact9 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h15 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * -
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h14 : CompletelyNormalSpace (ℕ → Bool) := propLogic2 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact8 h15
    exact h14
theorem fact10 : ¬(Subsingleton Bool) :=
  have h19 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h19
  (by
    let X := Bool
    let h_nontrivial := h19
    exact (not_subsingleton X))
theorem fact11 : ¬(PreconnectedSpace Bool) :=
  propLogic31 _ _ _ fact1 fact10 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact12 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic68 _ _ fact11 («conditional_rule.countable-power-connected» (X := (Bool)))
theorem fact13 : ¬(TopologyByExample.PathPreconnectedSpace Bool) :=
  propLogic7 _ _ fact11 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Bool)))
theorem fact14 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → Bool)) :=
  propLogic68 _ _ fact13 («conditional_rule.countable-power-path-connected» (X := (Bool)))
theorem fact15 : ¬(ContractibleSpace (ℕ → Bool)) :=
  propLogic6 _ _ fact14 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℕ → Bool)))
theorem fact16 : TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → Bool) := TopologyByExample.HomeoGroups.cantor_slh
theorem fact17 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) :=
  propLogic4 _ _ _ fact3 fact16 (fun _ _ ↦ «conditional_rule.completely-metrizable-strongly-locally-homogeneous-implies-cdh» (X := (ℕ → Bool)))
theorem fact18 : TopologyByExample.EmbeddableInRealLine (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_embeddableInRealLine
theorem fact19 : TopologyByExample.CountableDimensionalSpace (ℕ → Bool) :=
  propLogic2 _ _ fact18 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ → Bool)))
theorem fact20 : TopologyByExample.DimAtMostOneSpace (ℕ → Bool) :=
  propLogic2 _ _ fact18 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ → Bool)))
theorem fact21 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic54 _ _ fact10 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact22 : TopologyByExample.FiniteDimensionalSpace (ℕ → Bool) :=
  propLogic0 _ _ fact20 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → Bool)))
theorem fact23 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact24 : ¬(TopologyByExample.FixedPointProperty Bool) :=
  propLogic8 _ _ _ fact23 fact10 (fun _ _ ↦ «conditional_rule.admits-topological-group-structure-fixed-point-property-implies-subsingleton» (X := (Bool)))
theorem fact25 : ¬(TopologyByExample.FixedPointProperty (ℕ → Bool)) :=
  propLogic69 _ _ _ _ fact24 («conditional_rule.countable-power-polish-clauses» (X := (Bool)))
theorem fact26 : TopologyByExample.HasCountableDispersionSet (ℕ → Bool) :=
  propLogic0 _ _ fact18 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℕ → Bool)))
theorem fact27 : TopologyByExample.BihomogeneousSpace Bool :=
  propLogic0 _ _ fact23 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Bool)))
theorem fact28 : TopologyByExample.HomogeneousSpace Bool :=
  propLogic0 _ _ fact27 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Bool)))
theorem fact29 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic0 _ _ fact28 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
theorem fact30 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic9 _ _ _ fact29 fact21 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
theorem fact31 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact32 : RegularSpace Bool :=
  propLogic0 _ _ fact31 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Bool)))
theorem fact33 : RegularSpace (ℕ → Bool) :=
  propLogic52 _ _ fact32 («conditional_rule.countable-power-regular» (X := (Bool)))
theorem fact34 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic56 _ _ fact6 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
theorem fact35 : LocallyCompactSpace (ℕ → Bool) :=
  propLogic1 _ _ _ fact33 fact34 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (ℕ → Bool)))
theorem fact36 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic67 _ _ _ fact11 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
theorem fact37 : TopologicalSpace.MetrizableSpace (ℕ → Bool) :=
  propLogic52 _ _ fact31 («conditional_rule.countable-power-metrizable» (X := (Bool)))
theorem fact38 : T2Space Bool :=
  propLogic0 _ _ fact31 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact39 : T2Space (ℕ → Bool) :=
  propLogic52 _ _ fact38 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact40 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic56 _ _ fact6 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
theorem fact41 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → Bool)) :=
  propLogic57 _ _ _ _ _ fact39 fact4 fact40 fact0 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-groupable» (X := (ℕ → Bool)))
theorem fact42 : PerfectlyNormalSpace (ℕ → Bool) :=
  propLogic0 _ _ fact37 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → Bool)))
theorem fact43 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact44 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic2 _ _ fact1 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact45 : TotallyDisconnectedSpace Bool :=
  propLogic60 _ _ _ _ fact6 fact43 fact44 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact46 : TopologyByExample.PunctiformSpace Bool :=
  propLogic2 _ _ fact45 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (Bool)))
theorem fact47 : TopologyByExample.PunctiformSpace (ℕ → Bool) :=
  propLogic0 _ _ fact46 (fun _ ↦ «conditional_rule.countable-power-punctiform» (X := (Bool)))
theorem fact48 : ZeroDimensionalSpace Bool :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact49 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic52 _ _ fact48 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact50 : SecondCountableTopology Bool :=
  propLogic0 _ _ fact43 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact51 : SecondCountableTopology (ℕ → Bool) :=
  propLogic52 _ _ fact50 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact52 : ¬(TopologyByExample.RigidSpace (ℕ → Bool)) :=
  propLogic70 _ _ _ _ _ fact49 fact3 fact51 fact21 (fun _ _ _ _ ↦ «conditional_rule.zero-dim-polish-rigid-implies-discrete» (X := (ℕ → Bool)))
theorem fact53 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic54 _ _ fact10 («conditional_rule.countable-power-scattered» (X := (Bool)))
theorem fact54 : TopologicalSpace.SeparableSpace Bool :=
  propLogic0 _ _ fact50 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact55 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic52 _ _ fact54 («conditional_rule.countable-power-separable» (X := (Bool)))
theorem fact56 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → Bool)) := TopologyByExample.HomeoGroups.cantor_not_torsion
theorem fact57 : ¬(Subsingleton (ℕ → Bool)) :=
  propLogic6 _ _ fact56 (fun _ ↦ «conditional_rule.subsingleton-implies-torsion-homeomorphism-group» (X := (ℕ → Bool)))
theorem fact58 : T1Space Bool :=
  propLogic2 _ _ fact38 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact59 : T1Space (ℕ → Bool) :=
  propLogic52 _ _ fact58 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact60 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic52 _ _ fact45 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
theorem fact61 : TopologyByExample.TotallyPathDisconnectedSpace Bool :=
  propLogic0 _ _ fact45 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Bool)))
theorem fact62 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool) :=
  propLogic52 _ _ fact61 («conditional_rule.countable-power-totally-path-disconnected» (X := (Bool)))
theorem fact63 : TopologyByExample.StronglyTwoHomogeneousSpace Bool :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (Bool)))
theorem fact64 : TotallySeparatedSpace Bool :=
  propLogic71 _ _ _ fact63 fact11 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (Bool)) (h2 := h2))
theorem fact65 : TotallySeparatedSpace (ℕ → Bool) :=
  propLogic52 _ _ fact64 («conditional_rule.countable-power-totally-separated» (X := (Bool)))
theorem fact66 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → Bool) :=
  propLogic12 _ _ _ _ fact51 fact9 fact19 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → Bool)))
theorem fact67 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.isCompletelyMetrizableSpace
theorem fact68 : BaireSpace TopologyByExample.DisjointCubes :=
  propLogic2 _ _ fact67 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.DisjointCubes)))
theorem fact69 : ¬(CompactSpace TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_compactSpace
theorem fact70 : TopologicalSpace.MetrizableSpace TopologyByExample.DisjointCubes :=
  propLogic0 _ _ fact67 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.DisjointCubes)))
theorem fact71 : PerfectlyNormalSpace TopologyByExample.DisjointCubes :=
  propLogic0 _ _ fact70 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.DisjointCubes)))
theorem fact72 : CompletelyNormalSpace TopologyByExample.DisjointCubes :=
  propLogic2 _ _ fact71 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.DisjointCubes)))
theorem fact73 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DisjointCubes) := TopologyByExample.PolishSpaces.disjointCubes_not_countableDenseHomogeneous
theorem fact74 : TopologyByExample.CountableDimensionalSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.countableDimensionalSpace
theorem fact75 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.DisjointCubes) := TopologyByExample.PolishSpaces.disjointCubes_not_finiteDimensional
theorem fact76 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.DisjointCubes) :=
  propLogic6 _ _ fact75 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.DisjointCubes)))
theorem fact77 : ¬(DiscreteTopology TopologyByExample.DisjointCubes) :=
  propLogic7 _ _ fact73 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (TopologyByExample.DisjointCubes)))
theorem fact78 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_embeddableInRealLine
theorem fact79 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_hasCountableDispersionSet
theorem fact80 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_hasIsolatedPoint
theorem fact81 : SecondCountableTopology TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.secondCountableTopology
theorem fact82 : LindelofSpace TopologyByExample.DisjointCubes :=
  propLogic2 _ _ fact81 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.DisjointCubes)))
theorem fact83 : LocallyCompactSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.locallyCompactSpace
theorem fact84 : LocallyConnectedSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.locallyConnectedSpace
theorem fact85 : LocallyPathConnectedSpace TopologyByExample.DisjointCubes :=
  propLogic20 _ _ _ fact67 fact84 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.DisjointCubes)))
theorem fact86 : T2Space TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.t2Space
theorem fact87 : WeaklyLocallyCompactSpace TopologyByExample.DisjointCubes :=
  propLogic0 _ _ fact83 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.DisjointCubes)))
theorem fact88 : SigmaCompactSpace TopologyByExample.DisjointCubes :=
  propLogic4 _ _ _ fact82 fact87 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.DisjointCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition89 : Nonempty TopologyByExample.DisjointCubes := by
  have h142 : Nonempty TopologyByExample.DisjointCubes := inferInstance
  exact h142
theorem fact90 : ¬(Subsingleton TopologyByExample.DisjointCubes) :=
  have _h143 : Nonempty TopologyByExample.DisjointCubes := condition89
  propLogic7 _ _ fact80 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.DisjointCubes)))
theorem fact91 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.DisjointCubes) :=
  propLogic15 _ _ _ _ _ fact86 fact68 fact88 fact90 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (TopologyByExample.DisjointCubes)))
theorem fact92 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_punctiformSpace
theorem fact93 : ¬(TopologyByExample.RigidSpace TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_rigidSpace
theorem fact94 : T1Space TopologyByExample.DisjointCubes :=
  propLogic2 _ _ fact86 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DisjointCubes)))
theorem fact95 : ¬(TotallyDisconnectedSpace TopologyByExample.DisjointCubes) :=
  propLogic7 _ _ fact79 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.DisjointCubes)))
theorem fact96 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.DisjointCubes) :=
  propLogic72 _ _ _ fact94 fact95 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.DisjointCubes)))
theorem fact97 : TopologicalSpace.SeparableSpace TopologyByExample.DisjointCubes :=
  propLogic0 _ _ fact81 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.DisjointCubes)))
theorem fact98 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DisjointCubes) :=
  propLogic11 _ _ _ fact85 fact77 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.DisjointCubes)))
theorem fact99 : ¬(TotallySeparatedSpace TopologyByExample.DisjointCubes) :=
  propLogic7 _ _ fact95 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DisjointCubes)))
theorem fact100 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.DisjointCubes :=
  propLogic12 _ _ _ _ fact81 fact72 fact74 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.DisjointCubes)))
theorem fact101 : ¬(ZeroDimensionalSpace TopologyByExample.DisjointCubes) :=
  propLogic10 _ _ _ fact82 fact76 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.DisjointCubes)))
theorem fact102 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.isCompletelyMetrizableSpace
theorem fact103 : BaireSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic2 _ _ fact102 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact104 : CompactSpace TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.compactSpace
theorem fact105 : TopologicalSpace.MetrizableSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic0 _ _ fact102 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact106 : PerfectlyNormalSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic0 _ _ fact105 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact107 : CompletelyNormalSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic2 _ _ fact106 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact108 : TopologyByExample.FixedPointProperty TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.fixedPointProperty
theorem fact109 : PreconnectedSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic2 _ _ fact108 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact110 : ContractibleSpace TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.contractibleSpace
theorem fact111 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.HilbertCubeWithTail) := TopologyByExample.HilbertCubeWithTail.not_countableDenseHomogeneousSpace
theorem fact112 : SecondCountableTopology TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.secondCountableTopology
theorem fact113 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.HilbertCubeWithTail) := TopologyByExample.HilbertCubeWithTail.not_weaklyInfiniteDimensionalSpace
theorem fact114 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic73 _ _ _ _ fact112 fact107 fact113 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact115 : RegularSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic0 _ _ fact105 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact116 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic74 _ _ _ _ fact112 fact115 fact114 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact117 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic6 _ _ fact116 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact118 : ¬(DiscreteTopology TopologyByExample.HilbertCubeWithTail) :=
  propLogic7 _ _ fact111 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact119 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.HilbertCubeWithTail) := TopologyByExample.HilbertCubeWithTail.not_embeddableInRealLine
theorem fact120 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HilbertCubeWithTail) := TopologyByExample.HilbertCubeWithTail.not_hasCountableDispersionSet
theorem fact121 : T2Space TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.t2Space
theorem fact122 : T1Space TopologyByExample.HilbertCubeWithTail :=
  propLogic2 _ _ fact121 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact123 : ¬(Subsingleton TopologyByExample.HilbertCubeWithTail) :=
  propLogic7 _ _ fact118 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact124 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.HilbertCubeWithTail) :=
  propLogic14 _ _ _ _ fact109 fact122 fact123 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact125 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.HilbertCubeWithTail) := TopologyByExample.HilbertCubeWithTail.not_homogeneousSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact126 : ¬(∃ o : LinearOrder TopologyByExample.HilbertCubeWithTail, @OrderTopology TopologyByExample.HilbertCubeWithTail _ o.toPreorder) := by
  have h189 : (SecondCountableTopology TopologyByExample.HilbertCubeWithTail) → (∃ o : LinearOrder TopologyByExample.HilbertCubeWithTail, @OrderTopology TopologyByExample.HilbertCubeWithTail _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.HilbertCubeWithTail) := by
    clear * -
    let X : Type _ := TopologyByExample.HilbertCubeWithTail
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.HilbertCubeWithTail := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.HilbertCubeWithTail)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.HilbertCubeWithTail)
  have h188 : ¬(∃ o : LinearOrder TopologyByExample.HilbertCubeWithTail, @OrderTopology TopologyByExample.HilbertCubeWithTail _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine TopologyByExample.HilbertCubeWithTail) (∃ o : LinearOrder TopologyByExample.HilbertCubeWithTail, @OrderTopology TopologyByExample.HilbertCubeWithTail _ o.toPreorder) (SecondCountableTopology TopologyByExample.HilbertCubeWithTail) fact112 fact119 h189
  exact h188
theorem fact127 : WeaklyLocallyCompactSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic0 _ _ fact104 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact128 : LocallyCompactSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic1 _ _ _ fact115 fact127 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact129 : LocallyConnectedSpace TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.locallyConnectedSpace
theorem fact130 : LocallyPathConnectedSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic20 _ _ _ fact102 fact129 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact131 : SigmaCompactSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic0 _ _ fact104 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact132 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic41 _ _ _ _ _ fact121 fact103 fact131 fact110 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact133 : ¬(TotallyDisconnectedSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic7 _ _ fact120 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact134 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic8 _ _ _ fact104 fact133 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact135 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic72 _ _ _ fact122 fact133 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact136 : TopologicalSpace.SeparableSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic0 _ _ fact112 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact137 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic11 _ _ _ fact130 fact118 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact138 : ¬(TotallySeparatedSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic7 _ _ fact133 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact139 : ¬(ZeroDimensionalSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic43 _ _ _ _ fact112 fact122 fact119 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact140 : TopologicalSpace.MetrizableSpace TopologyByExample.CombSpace := TopologyByExample.CombSpace.metrizableSpace
theorem fact141 : CompactSpace TopologyByExample.CombSpace := TopologyByExample.CombSpace.instCompactSpace
theorem fact142 : WeaklyLocallyCompactSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact141 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CombSpace)))
theorem fact143 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CombSpace :=
  propLogic1 _ _ _ fact140 fact142 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.CombSpace)))
theorem fact144 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic18 _ _ _ fact3 fact143 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact145 : T2Space TopologyByExample.CombSpace :=
  propLogic0 _ _ fact140 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CombSpace)))
theorem fact146 : PerfectlyNormalSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact140 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CombSpace)))
theorem fact147 : PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic75 _ _ _ _ _ _ _ _ fact7 fact39 fact42 fact141 fact145 fact146 fact51 («conditional_rule.product-compact-perfectly-normal-second-countable-first» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact148 : CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic2 _ _ fact147 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))))
theorem fact149 : SigmaCompactSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact141 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CombSpace)))
theorem fact150 : RegularSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact140 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CombSpace)))
theorem fact151 : T1Space TopologyByExample.CombSpace :=
  propLogic2 _ _ fact145 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CombSpace)))
theorem fact152 : TopologyByExample.HasCountableDispersionSet TopologyByExample.CombSpace := TopologyByExample.PolishSpaces.combSpace_hasCountableDispersionSet
theorem fact153 : TopologyByExample.DimAtMostOneSpace TopologyByExample.CombSpace :=
  propLogic40 _ _ _ _ _ fact149 fact150 fact151 fact152 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.CombSpace)))
theorem fact154 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact153 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.CombSpace)))
theorem fact155 : CountablyCompactSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact141 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CombSpace)))
theorem fact156 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.CombSpace :=
  propLogic0 _ _ fact140 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.CombSpace)))
theorem fact157 : SecondCountableTopology TopologyByExample.CombSpace :=
  propLogic4 _ _ _ fact155 fact156 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.CombSpace)))
theorem fact158 : TopologyByExample.CountableDimensionalSpace TopologyByExample.CombSpace :=
  propLogic5 _ _ _ _ fact154 fact157 fact150 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.CombSpace)))
theorem fact159 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic18 _ _ _ fact19 fact158 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact160 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic76 _ _ _ _ _ _ _ _ fact7 fact49 fact141 fact153 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact161 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic77 _ _ _ _ _ _ _ _ fact7 fact49 fact141 fact154 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact162 : TopologyByExample.FixedPointProperty TopologyByExample.CombSpace := TopologyByExample.PolishSpaces.combSpace_fixedPointProperty
theorem fact163 : PreconnectedSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact162 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.CombSpace)))
theorem fact164 : ¬(LocallyConnectedSpace TopologyByExample.CombSpace) := TopologyByExample.CombSpace.not_locallyConnectedSpace
theorem fact165 : ¬(DiscreteTopology TopologyByExample.CombSpace) :=
  propLogic6 _ _ fact164 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.CombSpace)))
theorem fact166 : ¬(TotallyDisconnectedSpace TopologyByExample.CombSpace) :=
  propLogic17 _ _ _ fact163 fact165 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CombSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition167 : Nonempty (ℕ → Bool) := by
  have h259 : Nonempty (ℕ → Bool) := inferInstance
  exact h259
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition168 : Nonempty TopologyByExample.CombSpace := by
  have h261 : Nonempty TopologyByExample.CombSpace := inferInstance
  exact h261
theorem fact169 : ¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h260 : Nonempty (ℕ → Bool) := condition167
  have _h262 : Nonempty TopologyByExample.CombSpace := condition168
  propLogic78 _ _ _ _ _ _ _ _ _ _ _ _ _ fact4 fact59 fact30 fact166 («conditional_rule.product-cds-polish-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact170 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  propLogic58 _ _ _ fact30 («conditional_rule.product-has-isolated-point» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact171 : LocallyCompactSpace TopologyByExample.CombSpace :=
  propLogic1 _ _ _ fact150 fact142 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.CombSpace)))
theorem fact172 : LocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic18 _ _ _ fact35 fact171 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact173 : SecondCountableTopology ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic18 _ _ _ fact51 fact157 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact174 : TopologicalSpace.SeparableSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact157 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CombSpace)))
theorem fact175 : TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic18 _ _ _ fact55 fact174 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact176 : SigmaCompactSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic18 _ _ _ fact40 fact149 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact177 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic12 _ _ _ _ fact173 fact148 fact159 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))))
theorem fact178 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact179 : ¬(Finite ℕ) :=
  have h284 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h284
  (by
    let X := ℕ
    let h_infinite := h284
    exact (Infinite.not_finite))
theorem fact180 : ¬(CompactSpace ℕ) :=
  propLogic31 _ _ _ fact178 fact179 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition181 : Nonempty ℕ := by
  have h288 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h288
  have h287 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h288
    exact (inferInstance))
  exact h287
theorem fact182 : ¬(CompactSpace ((ℕ → Bool) × (ℕ))) :=
  have _h286 : Nonempty (ℕ → Bool) := condition167
  have _h289 : Nonempty ℕ := condition181
  propLogic59 _ _ _ fact180 («conditional_rule.product-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact183 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogic2 _ _ fact178 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
theorem fact184 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic18 _ _ _ fact3 fact183 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact185 : CompletelyNormalSpace ((ℕ → Bool) × (ℕ)) :=
  have _h296 : Nonempty ℕ := condition181
  propLogic79 _ _ _ fact178 fact9 («conditional_rule.product-with-discrete-second-factor-completely-normal» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact186 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic80 _ _ _ _ _ fact17 fact178 («conditional_rule.product-discrete-cdh» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact187 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact188 : TopologyByExample.CountableDimensionalSpace ℕ :=
  propLogic2 _ _ fact187 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ)))
theorem fact189 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic18 _ _ _ fact19 fact188 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact190 : Countable ℕ :=
  have h308 : Countable ℕ := inferInstance
  let : Countable ℕ := h308
  (by
    let X := ℕ
    let h_countable := h308
    exact (inferInstance))
theorem fact191 : LindelofSpace ℕ :=
  propLogic0 _ _ fact190 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (ℕ)))
theorem fact192 : LindelofSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic81 _ _ _ _ _ fact7 fact191 («conditional_rule.product-lindelof-compact-factor» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact193 : ZeroDimensionalSpace ℕ :=
  propLogic0 _ _ fact178 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact194 : ZeroDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic18 _ _ _ fact49 fact193 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact195 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic1 _ _ _ fact192 fact194 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := ((ℕ → Bool) × (ℕ))))
theorem fact196 : ¬(DiscreteTopology ((ℕ → Bool) × (ℕ))) :=
  have _h317 : Nonempty ℕ := condition181
  propLogic82 _ _ fact21 («conditional_rule.product-discrete-first-factor» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact197 : SecondCountableTopology ℕ :=
  propLogic0 _ _ fact187 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact198 : SecondCountableTopology ((ℕ → Bool) × (ℕ)) :=
  propLogic18 _ _ _ fact51 fact197 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact199 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic0 _ _ fact178 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact200 : T2Space ℕ :=
  propLogic0 _ _ fact199 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact201 : T1Space ℕ :=
  propLogic2 _ _ fact200 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact202 : T1Space ((ℕ → Bool) × (ℕ)) :=
  propLogic18 _ _ _ fact59 fact201 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact203 : TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) × (ℕ)) :=
  propLogic21 _ _ _ _ fact194 fact198 fact202 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := ((ℕ → Bool) × (ℕ))))
theorem fact204 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic0 _ _ fact195 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := ((ℕ → Bool) × (ℕ))))
theorem fact205 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic0 _ _ fact178 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact206 : T0Space ℕ :=
  propLogic0 _ _ fact205 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact207 : TotallySeparatedSpace ℕ :=
  propLogic23 _ _ _ fact193 fact206 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem fact208 : TotallyDisconnectedSpace ℕ :=
  propLogic2 _ _ fact207 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem fact209 : TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) × (ℕ)) :=
  have _h344 : Nonempty (ℕ → Bool) := condition167
  have _h345 : Nonempty ℕ := condition181
  propLogic83 _ _ _ _ _ _ _ _ _ _ _ _ _ fact26 fact190 fact208 («conditional_rule.product-cds-polish-clauses» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact210 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (ℕ))) :=
  propLogic58 _ _ _ fact30 («conditional_rule.product-has-isolated-point» (X := (ℕ → Bool)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact211 : ∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h350 : (ZeroDimensionalSpace ((ℕ → Bool) × (ℕ))) → (SecondCountableTopology ((ℕ → Bool) × (ℕ))) → (T1Space ((ℕ → Bool) × (ℕ))) → (∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder) := by
      clear * -
      let X : Type _ := (ℕ → Bool) × (ℕ)
      intro h1 h2 h3
      let : ZeroDimensionalSpace ((ℕ → Bool) × (ℕ)) := h1
      let : SecondCountableTopology ((ℕ → Bool) × (ℕ)) := h2
      let : T1Space ((ℕ → Bool) × (ℕ)) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder)
    have h349 : ∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder := propLogic21 (∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder) (SecondCountableTopology ((ℕ → Bool) × (ℕ))) (T1Space ((ℕ → Bool) × (ℕ))) (ZeroDimensionalSpace ((ℕ → Bool) × (ℕ))) fact194 fact198 fact202 h350
    exact h349
theorem fact212 : LocallyConnectedSpace ℕ :=
  propLogic0 _ _ fact178 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact213 : LocallyCompactSpace ℕ :=
  propLogic23 _ _ _ fact212 fact187 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (ℕ)))
theorem fact214 : LocallyCompactSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic18 _ _ _ fact35 fact213 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact215 : ¬(LocallyConnectedSpace ((ℕ → Bool) × (ℕ))) :=
  have _h358 : Nonempty (ℕ → Bool) := condition167
  have _h359 : Nonempty ℕ := condition181
  propLogic58 _ _ _ fact36 («conditional_rule.product-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact216 : TopologyByExample.AdmitsTopologicalGroupStructure ℕ := TopologyByExample.PolishSpaces.nat_admitsTopologicalGroupStructure
theorem fact217 : TopologyByExample.HasIsolatedPoint ℕ :=
  propLogic64 _ _ _ fact205 fact216 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (ℕ)) (h2 := h2))
theorem fact218 : ¬(TopologyByExample.NowhereLocallyCompactSpace ℕ) :=
  propLogic66 _ _ fact217 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ)))
theorem fact219 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (ℕ))) :=
  propLogic55 _ _ _ fact41 fact218 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact220 : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (ℕ))) :=
  have _h368 : Nonempty (ℕ → Bool) := condition167
  have _h369 : Nonempty ℕ := condition181
  propLogic84 _ _ _ fact52 («conditional_rule.product-rigid-reflects» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact221 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (ℕ))) :=
  have _h372 : Nonempty (ℕ → Bool) := condition167
  have _h373 : Nonempty ℕ := condition181
  propLogic58 _ _ _ fact53 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact222 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic0 _ _ fact190 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact223 : TopologicalSpace.SeparableSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic18 _ _ _ fact55 fact222 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact224 : SigmaCompactSpace ℕ :=
  propLogic0 _ _ fact190 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ)))
theorem fact225 : SigmaCompactSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic18 _ _ _ fact40 fact224 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact226 : TotallyDisconnectedSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic18 _ _ _ fact60 fact208 (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact227 : TopologyByExample.TotallyPathDisconnectedSpace ℕ :=
  propLogic20 _ _ _ fact190 fact201 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (ℕ)))
theorem fact228 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic18 _ _ _ fact62 fact227 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact229 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic12 _ _ _ _ fact198 fact185 fact189 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (ℕ))))
theorem fact230 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.RationalTangentDisc.not_weaklyLocallyCompactSpace
theorem fact231 : ¬(CompactSpace TopologyByExample.RationalTangentDisc) :=
  propLogic6 _ _ fact230 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact232 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RationalTangentDisc := TopologyByExample.RationalTangentDisc.isCompletelyMetrizableSpace
theorem fact233 : TopologicalSpace.MetrizableSpace TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact232 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact234 : PerfectlyNormalSpace TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact233 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact235 : CompletelyNormalSpace TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact234 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact236 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RationalTangentDisc := inferInstance
theorem fact237 : PreconnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact236 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact238 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_countableDenseHomogeneous
theorem fact239 : TopologyByExample.CountableDimensionalSpace TopologyByExample.RationalTangentDisc := TopologyByExample.PolishSpaces.rationalTangentDisc_countableDimensional
theorem fact240 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_dimAtMostOne
theorem fact241 : ¬(DiscreteTopology TopologyByExample.RationalTangentDisc) :=
  propLogic6 _ _ fact230 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact242 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_embeddableInRealLine
theorem fact243 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.RationalTangentDisc := TopologyByExample.PolishSpaces.rationalTangentDisc_finiteDimensional
theorem fact244 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_fixedPointProperty
theorem fact245 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_hasCountableDispersionSet
theorem fact246 : T2Space TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact233 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact247 : T1Space TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact246 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition248 : Nonempty TopologyByExample.RationalTangentDisc := by
  have h409 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  exact h409
theorem fact249 : ¬(Subsingleton TopologyByExample.RationalTangentDisc) :=
  have _h410 : Nonempty TopologyByExample.RationalTangentDisc := condition248
  propLogic7 _ _ fact244 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact250 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RationalTangentDisc) :=
  propLogic14 _ _ _ _ fact237 fact247 fact249 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact251 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_homogeneous
theorem fact252 : SigmaCompactSpace TopologyByExample.RationalTangentDisc := inferInstance
theorem fact253 : LindelofSpace TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact252 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact254 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RationalTangentDisc := TopologyByExample.RationalTangentDisc.locallyArcConnectedSpace
theorem fact255 : ¬(LocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_locallyCompact
theorem fact256 : LocallyPathConnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact254 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact257 : LocallyConnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact256 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact258 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_nowhereLocallyCompact
theorem fact259 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.RationalTangentDisc) :=
  propLogic16 _ _ _ fact237 fact251 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact260 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RationalTangentDisc) :=
  propLogic11 _ _ _ fact256 fact241 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact261 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RationalTangentDisc) :=
  propLogic6 _ _ fact260 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact262 : ¬(TopologyByExample.RigidSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_rigid
theorem fact263 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RationalTangentDisc) :=
  propLogic10 _ _ _ fact254 fact241 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact264 : TopologicalSpace.SeparableSpace TopologyByExample.RationalTangentDisc :=
  propLogic85 _ _ fact238 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.RationalTangentDisc)) (h1 := h1))
theorem fact265 : SecondCountableTopology TopologyByExample.RationalTangentDisc :=
  propLogic4 _ _ _ fact233 fact264 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact266 : ¬(TotallyDisconnectedSpace TopologyByExample.RationalTangentDisc) :=
  propLogic7 _ _ fact245 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact267 : ¬(TotallySeparatedSpace TopologyByExample.RationalTangentDisc) :=
  propLogic7 _ _ fact266 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact268 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RationalTangentDisc :=
  propLogic12 _ _ _ _ fact265 fact235 fact239 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact269 : ¬(ZeroDimensionalSpace TopologyByExample.RationalTangentDisc) :=
  propLogic10 _ _ _ fact253 fact240 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact270 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact271 : ¬(CompactSpace (ℕ → ℝ)) :=
  propLogic86 _ _ fact270 («conditional_rule.countable-power-compact» (X := (ℝ)))
theorem fact272 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → ℝ)) := TopologyByExample.HomeoGroups.realPower_not_compactOpenHomeoGroup
theorem fact273 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact274 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℝ) :=
  propLogic28 _ _ fact273 («conditional_rule.countable-power-completely-metrizable» (X := (ℝ)))
theorem fact275 : TopologicalSpace.MetrizableSpace ℝ :=
  propLogic0 _ _ fact273 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (ℝ)))
theorem fact276 : TopologicalSpace.MetrizableSpace (ℕ → ℝ) :=
  propLogic28 _ _ fact275 («conditional_rule.countable-power-metrizable» (X := (ℝ)))
theorem fact277 : PerfectlyNormalSpace (ℕ → ℝ) :=
  propLogic0 _ _ fact276 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → ℝ)))
theorem fact278 : CompletelyNormalSpace (ℕ → ℝ) :=
  propLogic2 _ _ fact277 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → ℝ)))
theorem fact279 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact280 : PreconnectedSpace ℝ :=
  propLogic2 _ _ fact279 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact281 : PreconnectedSpace (ℕ → ℝ) :=
  propLogic28 _ _ fact280 («conditional_rule.countable-power-connected» (X := (ℝ)))
theorem fact282 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℝ) := TopologyByExample.PolishSpaces.realPower_countableDenseHomogeneous
theorem fact283 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact284 : SecondCountableTopology ℝ :=
  propLogic0 _ _ fact283 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact285 : SecondCountableTopology (ℕ → ℝ) :=
  propLogic28 _ _ fact284 («conditional_rule.countable-power-second-countable» (X := (ℝ)))
theorem fact286 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℝ)) := TopologyByExample.PolishSpaces.not_weaklyInfiniteDimensionalSpace_realPower
theorem fact287 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → ℝ)) :=
  propLogic73 _ _ _ _ fact285 fact278 fact286 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → ℝ)))
theorem fact288 : TopologyByExample.RealcompactSpace ℝ := inferInstance
theorem fact289 : CompletelyRegularSpace ℝ :=
  propLogic2 _ _ fact288 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (ℝ)))
theorem fact290 : RegularSpace ℝ :=
  propLogic0 _ _ fact289 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℝ)))
theorem fact291 : RegularSpace (ℕ → ℝ) :=
  propLogic28 _ _ fact290 («conditional_rule.countable-power-regular» (X := (ℝ)))
theorem fact292 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → ℝ)) :=
  propLogic74 _ _ _ _ fact285 fact291 fact287 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (ℕ → ℝ)))
theorem fact293 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → ℝ)) :=
  propLogic6 _ _ fact292 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → ℝ)))
theorem fact294 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition295 : Nonempty ℝ := by
  have h473 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h473
theorem fact296 : ¬(Subsingleton ℝ) :=
  have _h474 : Nonempty ℝ := condition295
  propLogic7 _ _ fact294 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact297 : ¬(DiscreteTopology (ℕ → ℝ)) :=
  propLogic54 _ _ fact296 («conditional_rule.countable-power-discrete» (X := (ℝ)))
theorem fact298 : ¬(TopologyByExample.EmbeddableInRealLine (ℕ → ℝ)) := TopologyByExample.PolishSpaces.realPower_not_embeddableInRealLine
theorem fact299 : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → ℝ)) := TopologyByExample.PolishSpaces.realPower_not_hasCountableDispersionSet
theorem fact300 : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℝ) := TopologyByExample.PolishSpaces.realPower_nowhereLocallyCompact
theorem fact301 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → ℝ)) :=
  propLogic87 _ _ fact300 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ → ℝ)))
theorem fact302 : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem fact303 : TopologyByExample.BihomogeneousSpace ℝ :=
  propLogic0 _ _ fact302 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ)))
theorem fact304 : TopologyByExample.HomogeneousSpace ℝ :=
  propLogic0 _ _ fact303 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ)))
theorem fact305 : TopologyByExample.HomogeneousSpace (ℕ → ℝ) :=
  propLogic2 _ _ fact304 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (ℝ)))
theorem fact306 : ¬(WeaklyLocallyCompactSpace (ℕ → ℝ)) :=
  propLogic88 _ _ fact270 («conditional_rule.countable-power-weakly-locally-compact» (X := (ℝ)))
theorem fact307 : ¬(LocallyCompactSpace (ℕ → ℝ)) :=
  propLogic6 _ _ fact306 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℕ → ℝ)))
theorem fact308 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact309 : LocallyConnectedSpace ℝ :=
  propLogic2 _ _ fact308 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact310 : LocallyConnectedSpace (ℕ → ℝ) :=
  propLogic89 _ _ _ fact309 fact280 («conditional_rule.countable-power-locally-connected» (X := (ℝ)))
theorem fact311 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ) :=
  propLogic16 _ _ _ fact279 fact296 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (ℝ)))
theorem fact312 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → ℝ)) :=
  propLogic86 _ _ fact311 («conditional_rule.countable-power-totally-path-disconnected» (X := (ℝ)))
theorem fact313 : ¬(TopologyByExample.PunctiformSpace (ℕ → ℝ)) :=
  propLogic6 _ _ fact312 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (ℕ → ℝ)))
theorem fact314 : ¬(TopologyByExample.RigidSpace (ℕ → ℝ)) :=
  propLogic7 _ _ fact272 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (ℕ → ℝ)))
theorem fact315 : ¬(TopologyByExample.ScatteredSpace (ℕ → ℝ)) :=
  propLogic54 _ _ fact296 («conditional_rule.countable-power-scattered» (X := (ℝ)))
theorem fact316 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic0 _ _ fact284 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (ℝ)))
theorem fact317 : TopologicalSpace.SeparableSpace (ℕ → ℝ) :=
  propLogic28 _ _ fact316 («conditional_rule.countable-power-separable» (X := (ℝ)))
theorem fact318 : ¬(SigmaCompactSpace (ℕ → ℝ)) :=
  propLogic88 _ _ fact270 («conditional_rule.countable-power-sigma-compact» (X := (ℝ)))
theorem fact319 : ¬(TopologyByExample.PunctiformSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_punctiform
theorem fact320 : ¬(TotallyDisconnectedSpace ℝ) :=
  propLogic7 _ _ fact319 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℝ)))
theorem fact321 : ¬(TotallyDisconnectedSpace (ℕ → ℝ)) :=
  propLogic86 _ _ fact320 («conditional_rule.countable-power-totally-disconnected» (X := (ℝ)))
theorem fact322 : ¬(TotallySeparatedSpace ℝ) :=
  propLogic7 _ _ fact320 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℝ)))
theorem fact323 : ¬(TotallySeparatedSpace (ℕ → ℝ)) :=
  propLogic86 _ _ fact322 («conditional_rule.countable-power-totally-separated» (X := (ℝ)))
theorem fact324 : ¬(IndiscreteTopology ℝ) :=
  propLogic7 _ _ fact270 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact325 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic17 _ _ _ fact280 fact324 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact326 : ¬(ZeroDimensionalSpace (ℕ → ℝ)) :=
  propLogic86 _ _ fact325 («conditional_rule.countable-power-zero-dimensional» (X := (ℝ)))
theorem fact327 : ¬(CompactSpace (ℕ → ℕ)) :=
  propLogic68 _ _ fact180 («conditional_rule.countable-power-compact» (X := (ℕ)))
theorem fact328 : ¬(CompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic58 _ _ _ fact327 («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact329 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℕ) :=
  propLogic52 _ _ fact183 («conditional_rule.countable-power-completely-metrizable» (X := (ℕ)))
theorem fact330 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CompactCubes := TopologyByExample.CompactCubes.isCompletelyMetrizableSpace
theorem fact331 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) :=
  propLogic53 _ _ _ fact329 fact330 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact332 : TopologicalSpace.SeparableSpace (ℕ → ℕ) :=
  propLogic52 _ _ fact222 («conditional_rule.countable-power-separable» (X := (ℕ)))
theorem fact333 : SecondCountableTopology TopologyByExample.CompactCubes := TopologyByExample.CompactCubes.secondCountableTopology
theorem fact334 : TopologicalSpace.SeparableSpace TopologyByExample.CompactCubes :=
  propLogic0 _ _ fact333 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CompactCubes)))
theorem fact335 : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℕ) :=
  propLogic90 _ _ _ _ fact180 («conditional_rule.countable-power-polish-clauses» (X := (ℕ)))
theorem fact336 : TopologicalSpace.MetrizableSpace TopologyByExample.CompactCubes :=
  propLogic0 _ _ fact330 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.CompactCubes)))
theorem fact337 : RegularSpace TopologyByExample.CompactCubes :=
  propLogic0 _ _ fact336 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CompactCubes)))
theorem fact338 : CompactSpace TopologyByExample.CompactCubes := TopologyByExample.CompactCubes.compactSpace
theorem fact339 : WeaklyLocallyCompactSpace TopologyByExample.CompactCubes :=
  propLogic0 _ _ fact338 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CompactCubes)))
theorem fact340 : LocallyCompactSpace TopologyByExample.CompactCubes :=
  propLogic1 _ _ _ fact337 fact339 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.CompactCubes)))
theorem fact341 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.CompactCubes) := TopologyByExample.PolishSpaces.compactCubes_not_countableDenseHomogeneous
theorem fact342 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic91 _ _ _ _ _ _ _ _ _ _ fact332 fact334 fact335 fact340 fact341 («conditional_rule.sum-nlc-lc-symmetry» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact343 : ZeroDimensionalSpace (ℕ → ℕ) :=
  propLogic52 _ _ fact193 («conditional_rule.countable-power-zero-dimensional» (X := (ℕ)))
theorem fact344 : TopologyByExample.CountableDimensionalSpace (ℕ → ℕ) :=
  propLogic2 _ _ fact343 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (ℕ → ℕ)))
theorem fact345 : TopologyByExample.CountableDimensionalSpace TopologyByExample.CompactCubes := TopologyByExample.CompactCubes.countableDimensionalSpace
theorem fact346 : TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) :=
  propLogic53 _ _ _ fact344 fact345 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact347 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.CompactCubes) := TopologyByExample.PolishSpaces.compactCubes_not_finiteDimensional
theorem fact348 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.CompactCubes) :=
  propLogic6 _ _ fact347 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.CompactCubes)))
theorem fact349 : ¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic59 _ _ _ fact348 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact350 : ¬(Subsingleton ℕ) :=
  propLogic7 _ _ fact179 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem fact351 : ¬(DiscreteTopology (ℕ → ℕ)) :=
  propLogic54 _ _ fact350 («conditional_rule.countable-power-discrete» (X := (ℕ)))
theorem fact352 : ¬(DiscreteTopology ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic58 _ _ _ fact351 («conditional_rule.sum-discrete» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact353 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_embeddableInRealLine
theorem fact354 : ¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic59 _ _ _ fact353 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact355 : ¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic59 _ _ _ fact347 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact356 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_hasCountableDispersionSet
theorem fact357 : ¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic59 _ _ _ fact356 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact358 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → ℕ)) :=
  propLogic87 _ _ fact335 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ → ℕ)))
theorem fact359 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_hasIsolatedPoint
theorem fact360 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic55 _ _ _ fact358 fact359 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact361 : ¬(WeaklyLocallyCompactSpace (ℕ → ℕ)) :=
  propLogic88 _ _ fact180 («conditional_rule.countable-power-weakly-locally-compact» (X := (ℕ)))
theorem fact362 : ¬(LocallyCompactSpace (ℕ → ℕ)) :=
  propLogic6 _ _ fact361 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℕ → ℕ)))
theorem fact363 : ¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic58 _ _ _ fact362 («conditional_rule.sum-locally-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact364 : ¬(PreconnectedSpace ℕ) :=
  propLogic31 _ _ _ fact178 fact350 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
theorem fact365 : ¬(LocallyConnectedSpace (ℕ → ℕ)) :=
  propLogic67 _ _ _ fact364 («conditional_rule.countable-power-locally-connected» (X := (ℕ)))
theorem fact366 : ¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic58 _ _ _ fact365 («conditional_rule.sum-locally-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact367 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_punctiformSpace
theorem fact368 : ¬(TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic59 _ _ _ fact367 («conditional_rule.sum-punctiform» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact369 : ¬(TopologyByExample.ScatteredSpace (ℕ → ℕ)) :=
  propLogic54 _ _ fact350 («conditional_rule.countable-power-scattered» (X := (ℕ)))
theorem fact370 : ¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic58 _ _ _ fact369 («conditional_rule.sum-scattered» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact371 : SecondCountableTopology (ℕ → ℕ) :=
  propLogic52 _ _ fact197 («conditional_rule.countable-power-second-countable» (X := (ℕ)))
theorem fact372 : SecondCountableTopology ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) :=
  propLogic53 _ _ _ fact371 fact333 («conditional_rule.sum-second-countable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact373 : TopologicalSpace.SeparableSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) :=
  propLogic53 _ _ _ fact332 fact334 («conditional_rule.sum-separable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact374 : ¬(SigmaCompactSpace (ℕ → ℕ)) :=
  propLogic88 _ _ fact180 («conditional_rule.countable-power-sigma-compact» (X := (ℕ)))
theorem fact375 : ¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic58 _ _ _ fact374 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact376 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CompactCubes) := TopologyByExample.PolishSpaces.compactCubes_not_totallyPathDisconnected
theorem fact377 : ¬(TotallyDisconnectedSpace TopologyByExample.CompactCubes) :=
  propLogic6 _ _ fact376 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.CompactCubes)))
theorem fact378 : ¬(TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic59 _ _ _ fact377 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact379 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic59 _ _ _ fact376 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact380 : ¬(TotallySeparatedSpace TopologyByExample.CompactCubes) :=
  propLogic7 _ _ fact377 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CompactCubes)))
theorem fact381 : ¬(TotallySeparatedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic59 _ _ _ fact380 («conditional_rule.sum-totally-separated» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact382 : TopologicalSpace.MetrizableSpace (ℕ → ℕ) :=
  propLogic52 _ _ fact199 («conditional_rule.countable-power-metrizable» (X := (ℕ)))
theorem fact383 : PerfectlyNormalSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact382 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → ℕ)))
theorem fact384 : CompletelyNormalSpace (ℕ → ℕ) :=
  propLogic2 _ _ fact383 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → ℕ)))
theorem fact385 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℕ) :=
  propLogic12 _ _ _ _ fact371 fact384 fact344 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → ℕ)))
theorem fact386 : PerfectlyNormalSpace TopologyByExample.CompactCubes :=
  propLogic0 _ _ fact336 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CompactCubes)))
theorem fact387 : CompletelyNormalSpace TopologyByExample.CompactCubes :=
  propLogic2 _ _ fact386 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CompactCubes)))
theorem fact388 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.CompactCubes :=
  propLogic12 _ _ _ _ fact333 fact387 fact345 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.CompactCubes)))
theorem fact389 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) :=
  propLogic53 _ _ _ fact385 fact388 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact390 : LindelofSpace TopologyByExample.CompactCubes :=
  propLogic2 _ _ fact333 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.CompactCubes)))
theorem fact391 : ¬(ZeroDimensionalSpace TopologyByExample.CompactCubes) :=
  propLogic10 _ _ _ fact390 fact348 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.CompactCubes)))
theorem fact392 : ¬(ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic59 _ _ _ fact391 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact393 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact394 : CompactSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic62 _ _ _ fact393 fact7 («conditional_rule.sum-compact» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact395 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem fact396 : WeaklyLocallyCompactSpace Circle :=
  propLogic0 _ _ fact393 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Circle)))
theorem fact397 : TopologicalSpace.IsCompletelyMetrizableSpace Circle :=
  propLogic1 _ _ _ fact395 fact396 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (Circle)))
theorem fact398 : TopologicalSpace.IsCompletelyMetrizableSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic62 _ _ _ fact397 fact3 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact399 : TopologyByExample.CountableDenseHomogeneousSpace Circle := TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous
theorem fact400 : TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic1 _ _ _ fact399 fact17 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact401 : TopologyByExample.DimAtMostOneSpace Circle := TopologyByExample.CWManifolds.circle_dimAtMostOne
theorem fact402 : TopologyByExample.FiniteDimensionalSpace Circle :=
  propLogic0 _ _ fact401 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Circle)))
theorem fact403 : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
theorem fact404 : TopologicalSpace.SeparableSpace Circle :=
  propLogic3 _ _ _ fact403 fact393 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (Circle)))
theorem fact405 : SecondCountableTopology Circle :=
  propLogic4 _ _ _ fact395 fact404 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (Circle)))
theorem fact406 : RegularSpace Circle :=
  propLogic0 _ _ fact395 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Circle)))
theorem fact407 : TopologyByExample.CountableDimensionalSpace Circle :=
  propLogic5 _ _ _ _ fact402 fact405 fact406 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (Circle)))
theorem fact408 : TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic62 _ _ _ fact407 fact19 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact409 : TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic62 _ _ _ fact401 fact20 («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact410 : ¬(DiscreteTopology ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic61 _ _ _ fact21 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact411 : ¬(TopologyByExample.EmbeddableInRealLine Circle) := TopologyByExample.PolishSpaces.circle_not_embeddableInRealLine
theorem fact412 : ¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic63 _ _ _ fact411 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact413 : TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic62 _ _ _ fact402 fact22 («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact414 : TopologyByExample.HasCountableDispersionSet Circle := TopologyByExample.PolishSpaces.circle_hasCountableDispersionSet
theorem fact415 : TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic62 _ _ _ fact414 fact26 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact416 : TopologyByExample.AdmitsTopologicalGroupStructure Circle := TopologyByExample.PolishSpaces.circle_admitsTopologicalGroupStructure
theorem fact417 : TopologyByExample.BihomogeneousSpace Circle :=
  propLogic0 _ _ fact416 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Circle)))
theorem fact418 : TopologyByExample.HomogeneousSpace Circle :=
  propLogic0 _ _ fact417 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Circle)))
theorem fact419 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
theorem fact420 : ¬(DiscreteTopology Circle) :=
  propLogic6 _ _ fact419 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (Circle)))
theorem fact421 : ¬(TopologyByExample.HasIsolatedPoint Circle) :=
  propLogic9 _ _ _ fact418 fact420 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (Circle)))
theorem fact422 : ¬(TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic92 _ _ _ fact421 fact30 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact423 : ¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ → Bool)), @OrderTopology ((Circle) ⊕ (ℕ → Bool)) _ o.toPreorder) :=
  propLogic93 _ _ _ _ _ fact393 fact7 fact419 («conditional_rule.sum-linearly-orderable-compact» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact424 : LocallyCompactSpace Circle :=
  propLogic3 _ _ _ fact403 fact393 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (Circle)))
theorem fact425 : LocallyCompactSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic62 _ _ _ fact424 fact35 («conditional_rule.sum-locally-compact» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact426 : ¬(LocallyConnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic61 _ _ _ fact36 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact427 : ¬(TopologyByExample.PunctiformSpace Circle) := TopologyByExample.PolishSpaces.circle_not_punctiform
theorem fact428 : ¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic63 _ _ _ fact427 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact429 : ¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic61 _ _ _ fact53 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact430 : SecondCountableTopology ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic62 _ _ _ fact405 fact51 («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact431 : TopologicalSpace.SeparableSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic62 _ _ _ fact404 fact55 («conditional_rule.sum-separable» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact432 : SigmaCompactSpace Circle :=
  propLogic0 _ _ fact393 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Circle)))
theorem fact433 : SigmaCompactSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic62 _ _ _ fact432 fact40 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact434 : T2Space Circle :=
  propLogic0 _ _ fact395 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem fact435 : T1Space Circle :=
  propLogic2 _ _ fact434 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
theorem fact436 : T1Space ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic62 _ _ _ fact435 fact59 («conditional_rule.sum-t1» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact437 : ¬(TotallyDisconnectedSpace Circle) :=
  propLogic7 _ _ fact427 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (Circle)))
theorem fact438 : ¬(TotallyDisconnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic63 _ _ _ fact437 («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact439 : TopologyByExample.LocallyArcConnectedSpace Circle := TopologyByExample.locallyArcConnectedSpace_circle
theorem fact440 : LocallyPathConnectedSpace Circle :=
  propLogic0 _ _ fact439 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Circle)))
theorem fact441 : ¬(TopologyByExample.TotallyPathDisconnectedSpace Circle) :=
  propLogic11 _ _ _ fact440 fact420 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (Circle)))
theorem fact442 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic63 _ _ _ fact441 («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact443 : ¬(TotallySeparatedSpace Circle) :=
  propLogic7 _ _ fact437 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Circle)))
theorem fact444 : ¬(TotallySeparatedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic63 _ _ _ fact443 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact445 : PerfectlyNormalSpace Circle :=
  propLogic0 _ _ fact395 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (Circle)))
theorem fact446 : CompletelyNormalSpace Circle :=
  propLogic2 _ _ fact445 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Circle)))
theorem fact447 : TopologyByExample.WeaklyInfiniteDimensionalSpace Circle :=
  propLogic12 _ _ _ _ fact405 fact446 fact407 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (Circle)))
theorem fact448 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic62 _ _ _ fact447 fact66 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact449 : ¬(ZeroDimensionalSpace Circle) :=
  propLogic13 _ _ _ _ _ fact393 fact434 fact395 fact419 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (Circle)))
theorem fact450 : ¬(ZeroDimensionalSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic63 _ _ _ fact449 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact451 : TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic53 _ _ _ fact67 fact2 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact452 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) :=
  propLogic94 _ _ _ _ _ _ _ _ _ _ fact97 fact54 fact80 fact1 fact73 («conditional_rule.sum-crowded-discrete-symmetry» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact453 : TopologyByExample.CountableDimensionalSpace Bool :=
  propLogic2 _ _ fact43 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (Bool)))
theorem fact454 : TopologyByExample.CountableDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic53 _ _ _ fact74 fact453 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact455 : ¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) :=
  propLogic58 _ _ _ fact76 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact456 : ¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) :=
  propLogic58 _ _ _ fact75 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact457 : TopologyByExample.ScatteredSpace Bool :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact458 : TopologyByExample.HasIsolatedPoint Bool :=
  propLogic64 _ _ _ fact457 fact23 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (Bool)) (h2 := h2))
theorem fact459 : TopologyByExample.HasIsolatedPoint ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic95 _ _ _ fact458 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact460 : AlexandrovDiscrete Bool :=
  propLogic2 _ _ fact5 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Bool)))
theorem fact461 : LocallyCompactSpace Bool :=
  propLogic0 _ _ fact460 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Bool)))
theorem fact462 : LocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic53 _ _ _ fact83 fact461 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact463 : LocallyConnectedSpace Bool :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (Bool)))
theorem fact464 : LocallyConnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic53 _ _ _ fact84 fact463 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact465 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) :=
  propLogic58 _ _ _ fact91 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact466 : SecondCountableTopology ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic53 _ _ _ fact81 fact50 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact467 : TopologicalSpace.SeparableSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic53 _ _ _ fact97 fact54 («conditional_rule.sum-separable» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact468 : SigmaCompactSpace Bool :=
  propLogic0 _ _ fact6 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Bool)))
theorem fact469 : SigmaCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic53 _ _ _ fact88 fact468 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact470 : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h769 : (DiscreteTopology Bool) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) := by
      clear * -
      let X : Type _ := Bool
      intro h1
      let : DiscreteTopology Bool := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder)
    have h768 : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder := propLogic0 (DiscreteTopology Bool) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) fact1 h769
    exact h768
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact471 : CompletelyNormalSpace Bool := by
  first
  | infer_instance
  |
    have h770 : (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) → (CompletelyNormalSpace Bool) := by
      clear * -
      let X : Type _ := Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace Bool)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace Bool)
    have h767 : CompletelyNormalSpace Bool := propLogic2 (CompletelyNormalSpace Bool) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) fact470 h770
    exact h767
theorem fact472 : TopologyByExample.WeaklyInfiniteDimensionalSpace Bool :=
  propLogic12 _ _ _ _ fact50 fact471 fact453 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (Bool)))
theorem fact473 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic53 _ _ _ fact100 fact472 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact474 : ¬(TopologyByExample.AbelianHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_abelian
theorem fact475 : TopologyByExample.ArcConnectedSpace unitInterval := TopologyByExample.arcConnectedSpace_unitInterval
theorem fact476 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
theorem fact477 : CountablyCompactSpace unitInterval :=
  propLogic0 _ _ fact476 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (unitInterval)))
theorem fact478 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
theorem fact479 : RegularSpace unitInterval :=
  propLogic0 _ _ fact478 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (unitInterval)))
theorem fact480 : BaireSpace unitInterval :=
  propLogic1 _ _ _ fact477 fact479 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (unitInterval)))
theorem fact481 : WeaklyLocallyCompactSpace unitInterval :=
  propLogic0 _ _ fact476 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (unitInterval)))
theorem fact482 : TopologicalSpace.IsCompletelyMetrizableSpace unitInterval :=
  propLogic1 _ _ _ fact478 fact481 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (unitInterval)))
theorem fact483 : ∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder := TopologyByExample.CompactHausdorff.unitInterval_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact484 : CompletelyNormalSpace unitInterval := by
  first
  | infer_instance
  |
    have h784 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (CompletelyNormalSpace unitInterval) := by
      clear * -
      let X : Type _ := unitInterval
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace unitInterval)
    have h783 : CompletelyNormalSpace unitInterval := propLogic2 (CompletelyNormalSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) fact483 h784
    exact h783
theorem fact485 : TopologyByExample.FixedPointProperty unitInterval := TopologyByExample.PolishSpaces.unitInterval_fixedPointProperty
theorem fact486 : PreconnectedSpace unitInterval :=
  propLogic2 _ _ fact485 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (unitInterval)))
theorem fact487 : ContractibleSpace unitInterval := TopologyByExample.PolishSpaces.unitInterval_contractible
theorem fact488 : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous
theorem fact489 : TopologyByExample.EmbeddableInRealLine unitInterval := TopologyByExample.PolishSpaces.unitInterval_embeddableInRealLine
theorem fact490 : TopologyByExample.CountableDimensionalSpace unitInterval :=
  propLogic2 _ _ fact489 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (unitInterval)))
theorem fact491 : TopologyByExample.CWComplexSpace unitInterval := TopologyByExample.CWManifolds.unitInterval_cwComplexSpace
theorem fact492 : TopologyByExample.DimAtMostOneSpace unitInterval := TopologyByExample.PolishSpaces.unitInterval_dimAtMostOne
theorem fact493 : ¬(DiscreteTopology unitInterval) :=
  propLogic7 _ _ fact488 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (unitInterval)))
theorem fact494 : TopologyByExample.FiniteDimensionalSpace unitInterval :=
  propLogic0 _ _ fact492 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (unitInterval)))
theorem fact495 : TopologyByExample.HasCountableDispersionSet unitInterval :=
  propLogic0 _ _ fact489 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (unitInterval)))
theorem fact496 : T2Space unitInterval :=
  propLogic0 _ _ fact478 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
theorem fact497 : T1Space unitInterval :=
  propLogic2 _ _ fact496 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (unitInterval)))
theorem fact498 : ¬(Subsingleton unitInterval) :=
  propLogic7 _ _ fact474 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (unitInterval)))
theorem fact499 : ¬(TopologyByExample.HasIsolatedPoint unitInterval) :=
  propLogic14 _ _ _ _ fact486 fact497 fact498 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (unitInterval)))
theorem fact500 : ¬(TopologyByExample.HomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_homogeneous
theorem fact501 : TopologyByExample.LocallyArcConnectedSpace unitInterval := TopologyByExample.locallyArcConnectedSpace_unitInterval
theorem fact502 : LocallyCompactSpace unitInterval :=
  propLogic3 _ _ _ fact491 fact476 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (unitInterval)))
theorem fact503 : LocallyConnectedSpace unitInterval :=
  propLogic0 _ _ fact491 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (unitInterval)))
theorem fact504 : LocallyPathConnectedSpace unitInterval :=
  propLogic0 _ _ fact501 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (unitInterval)))
theorem fact505 : SigmaCompactSpace unitInterval :=
  propLogic0 _ _ fact476 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (unitInterval)))
theorem fact506 : ¬(TopologyByExample.NowhereLocallyCompactSpace unitInterval) :=
  propLogic41 _ _ _ _ _ fact496 fact480 fact505 fact487 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (unitInterval)))
theorem fact507 : ¬(TopologyByExample.OpenOrbitsSpace unitInterval) :=
  propLogic16 _ _ _ fact486 fact500 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (unitInterval)))
theorem fact508 : TopologyByExample.PathPreconnectedSpace unitInterval :=
  propLogic0 _ _ fact475 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (unitInterval)))
theorem fact509 : ¬(TopologyByExample.PunctiformSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_punctiform
theorem fact510 : ¬(TopologyByExample.RigidSpace unitInterval) :=
  propLogic7 _ _ fact474 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (unitInterval)))
theorem fact511 : ¬(TopologyByExample.ScatteredSpace unitInterval) :=
  propLogic10 _ _ _ fact501 fact493 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (unitInterval)))
theorem fact512 : SecondCountableTopology unitInterval :=
  propLogic0 _ _ fact489 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (unitInterval)))
theorem fact513 : TopologicalSpace.SeparableSpace unitInterval :=
  propLogic85 _ _ fact488 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (unitInterval)) (h1 := h1))
theorem fact514 : T0Space unitInterval :=
  propLogic2 _ _ fact497 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (unitInterval)))
theorem fact515 : ¬(TotallyDisconnectedSpace unitInterval) :=
  propLogic7 _ _ fact509 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (unitInterval)))
theorem fact516 : ¬(TopologyByExample.TotallyPathDisconnectedSpace unitInterval) :=
  propLogic11 _ _ _ fact504 fact493 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (unitInterval)))
theorem fact517 : ¬(TotallySeparatedSpace unitInterval) :=
  propLogic7 _ _ fact515 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (unitInterval)))
theorem fact518 : TopologyByExample.WeaklyInfiniteDimensionalSpace unitInterval :=
  propLogic12 _ _ _ _ fact512 fact484 fact490 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (unitInterval)))
theorem fact519 : ¬(ZeroDimensionalSpace unitInterval) :=
  propLogic16 _ _ _ fact514 fact517 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (unitInterval)))
end TopologyByExample.Slices.PolishSpaces.Witnesses.Shared01
