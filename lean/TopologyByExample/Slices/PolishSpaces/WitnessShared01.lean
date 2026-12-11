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
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.RSWPol
public import TopologyByExample.Spaces.RationalTangentDisc
public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.SuslinCantorCone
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
public import TopologyByExample.Theorems.DispersionPoint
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
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesClassic2
public import TopologyByExample.Theorems.PolishSpacesClassic3
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesKeller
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
import TopologyByExample.Theorems.SigmaLocallyFiniteBase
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
  propLogic26 _ _ fact2 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
theorem fact4 : BaireSpace (ℕ → Bool) :=
  propLogic2 _ _ fact3 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → Bool)))
theorem fact5 : TopologyByExample.BihomogeneousSpace (ℕ → Bool) :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ → Bool)))
theorem fact6 : Finite Bool :=
  have h13 : Finite Bool := inferInstance
  let : Finite Bool := h13
  (by
    let X := Bool
    let h_finite := h13
    exact (inferInstance))
theorem fact7 : CompactSpace Bool :=
  propLogic2 _ _ fact6 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact8 : CompactSpace (ℕ → Bool) :=
  propLogic26 _ _ fact7 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact9 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact10 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h17 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * -
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h16 : CompletelyNormalSpace (ℕ → Bool) := propLogic2 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact9 h17
    exact h16
theorem fact11 : ¬(Subsingleton Bool) :=
  have h21 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h21
  (by
    let X := Bool
    let h_nontrivial := h21
    exact (not_subsingleton X))
theorem fact12 : ¬(PreconnectedSpace Bool) :=
  propLogic16 _ _ _ fact1 fact11 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact13 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic33 _ _ fact12 («conditional_rule.countable-power-connected» (X := (Bool)))
theorem fact14 : ¬(TopologyByExample.PathPreconnectedSpace Bool) :=
  propLogic7 _ _ fact12 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Bool)))
theorem fact15 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → Bool)) :=
  propLogic33 _ _ fact14 («conditional_rule.countable-power-path-connected» (X := (Bool)))
theorem fact16 : ¬(ContractibleSpace (ℕ → Bool)) :=
  propLogic6 _ _ fact15 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℕ → Bool)))
theorem fact17 : ZeroDimensionalSpace Bool :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact18 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic26 _ _ fact17 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact19 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact20 : SecondCountableTopology Bool :=
  propLogic0 _ _ fact19 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact21 : SecondCountableTopology (ℕ → Bool) :=
  propLogic26 _ _ fact20 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact22 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact23 : T2Space Bool :=
  propLogic0 _ _ fact22 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact24 : T1Space Bool :=
  propLogic2 _ _ fact23 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact25 : T1Space (ℕ → Bool) :=
  propLogic26 _ _ fact24 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact26 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact27 : TopologyByExample.BihomogeneousSpace Bool :=
  propLogic0 _ _ fact26 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Bool)))
theorem fact28 : TopologyByExample.HomogeneousSpace Bool :=
  propLogic0 _ _ fact27 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Bool)))
theorem fact29 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic0 _ _ fact28 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
theorem fact30 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic29 _ _ fact11 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact31 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic9 _ _ _ fact29 fact30 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition32 : Nonempty (ℕ → Bool) := by
  have h57 : Nonempty (ℕ → Bool) := inferInstance
  exact h57
theorem fact33 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) :=
  have _h58 : Nonempty (ℕ → Bool) := condition32
  propLogic54 _ _ _ _ _ _ fact8 fact18 fact21 fact25 fact31 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (ℕ → Bool)) (h5 := h5))
theorem fact34 : TopologyByExample.EmbeddableInRealLine (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_embeddableInRealLine
theorem fact35 : TopologyByExample.CountableDimensionalSpace (ℕ → Bool) :=
  propLogic2 _ _ fact34 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ → Bool)))
theorem fact36 : TopologyByExample.DimAtMostOneSpace (ℕ → Bool) :=
  propLogic2 _ _ fact34 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ → Bool)))
theorem fact37 : TopologyByExample.FiniteDimensionalSpace (ℕ → Bool) :=
  propLogic0 _ _ fact36 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → Bool)))
theorem fact38 : ¬(TopologyByExample.FixedPointProperty Bool) :=
  propLogic8 _ _ _ fact26 fact11 (fun _ _ ↦ «conditional_rule.admits-topological-group-structure-fixed-point-property-implies-subsingleton» (X := (Bool)))
theorem fact39 : ¬(TopologyByExample.FixedPointProperty (ℕ → Bool)) :=
  propLogic70 _ _ _ _ fact38 («conditional_rule.countable-power-polish-clauses» (X := (Bool)))
theorem fact40 : TopologyByExample.HasCountableDispersionSet (ℕ → Bool) :=
  propLogic0 _ _ fact34 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℕ → Bool)))
theorem fact41 : RegularSpace Bool :=
  propLogic0 _ _ fact22 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Bool)))
theorem fact42 : RegularSpace (ℕ → Bool) :=
  propLogic26 _ _ fact41 («conditional_rule.countable-power-regular» (X := (Bool)))
theorem fact43 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic30 _ _ fact7 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
theorem fact44 : LocallyCompactSpace (ℕ → Bool) :=
  propLogic1 _ _ _ fact42 fact43 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (ℕ → Bool)))
theorem fact45 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic51 _ _ _ fact12 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
theorem fact46 : TopologicalSpace.MetrizableSpace (ℕ → Bool) :=
  propLogic26 _ _ fact22 («conditional_rule.countable-power-metrizable» (X := (Bool)))
theorem fact47 : T2Space (ℕ → Bool) :=
  propLogic26 _ _ fact23 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact48 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic30 _ _ fact7 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
theorem fact49 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → Bool)) :=
  propLogic57 _ _ _ _ _ fact47 fact4 fact48 fact0 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-groupable» (X := (ℕ → Bool)))
theorem fact50 : PerfectlyNormalSpace (ℕ → Bool) :=
  propLogic0 _ _ fact46 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → Bool)))
theorem fact51 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic2 _ _ fact1 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact52 : TotallyDisconnectedSpace Bool :=
  propLogic40 _ _ _ _ fact7 fact19 fact51 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact53 : TopologyByExample.PunctiformSpace Bool :=
  propLogic2 _ _ fact52 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (Bool)))
theorem fact54 : TopologyByExample.PunctiformSpace (ℕ → Bool) :=
  propLogic0 _ _ fact53 (fun _ ↦ «conditional_rule.countable-power-punctiform» (X := (Bool)))
theorem fact55 : ¬(TopologyByExample.RigidSpace (ℕ → Bool)) :=
  propLogic60 _ _ _ _ _ fact18 fact3 fact21 fact30 (fun _ _ _ _ ↦ «conditional_rule.zero-dim-polish-rigid-implies-discrete» (X := (ℕ → Bool)))
theorem fact56 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic29 _ _ fact11 («conditional_rule.countable-power-scattered» (X := (Bool)))
theorem fact57 : TopologicalSpace.SeparableSpace Bool :=
  propLogic0 _ _ fact20 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact58 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic26 _ _ fact57 («conditional_rule.countable-power-separable» (X := (Bool)))
theorem fact59 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → Bool)) := TopologyByExample.HomeoGroups.cantor_not_torsion
theorem fact60 : ¬(Subsingleton (ℕ → Bool)) :=
  propLogic6 _ _ fact59 (fun _ ↦ «conditional_rule.subsingleton-implies-torsion-homeomorphism-group» (X := (ℕ → Bool)))
theorem fact61 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic26 _ _ fact52 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
theorem fact62 : TopologyByExample.TotallyPathDisconnectedSpace Bool :=
  propLogic0 _ _ fact52 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Bool)))
theorem fact63 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool) :=
  propLogic26 _ _ fact62 («conditional_rule.countable-power-totally-path-disconnected» (X := (Bool)))
theorem fact64 : TopologyByExample.StronglyTwoHomogeneousSpace Bool :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (Bool)))
theorem fact65 : TotallySeparatedSpace Bool :=
  propLogic71 _ _ _ fact64 fact12 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (Bool)) (h2 := h2))
theorem fact66 : TotallySeparatedSpace (ℕ → Bool) :=
  propLogic26 _ _ fact65 («conditional_rule.countable-power-totally-separated» (X := (Bool)))
theorem fact67 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → Bool) :=
  propLogic12 _ _ _ _ fact21 fact10 fact35 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → Bool)))
theorem fact68 : ¬(TopologyByExample.AbelianHomeomorphismGroup (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HomeoGroups.halfOpenInterval_not_abelian
theorem fact69 : TopologyByExample.ArcConnectedSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.arcConnectedSpace_halfOpenInterval
theorem fact70 : TopologicalSpace.MetrizableSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.metrizableSpace
theorem fact71 : RegularSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact70 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact72 : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) ∧ WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.sigmaLocallyCompact
theorem fact73 : WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact72 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem fact74 : BaireSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ _ fact71 fact73 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact75 : ¬(CompactSpace (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HalfOpenInterval.not_compactSpace
theorem fact76 : TopologicalSpace.IsCompletelyMetrizableSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ _ fact70 fact73 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact77 : TopologyByExample.PathPreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact69 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact78 : PreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact77 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact79 : TopologyByExample.EmbeddableInRealLine (Set.Ico (0 : ℝ) 1) := TopologyByExample.PolishSpaces.halfOpenInterval_embeddableInRealLine
theorem fact80 : TopologyByExample.CountableDimensionalSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact79 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact81 : TopologyByExample.CWComplexSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.CWManifolds.halfOpenInterval_cwComplexSpace
theorem fact82 : ¬(TopologyByExample.FixedPointProperty (Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.halfOpenInterval_not_fixedPointProperty
theorem fact83 : T2Space (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact70 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact84 : T1Space (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact83 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Set.Ico (0 : ℝ) 1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition85 : Nonempty (Set.Ico (0 : ℝ) 1) := by
  have h144 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  exact h144
theorem fact86 : ¬(Subsingleton (Set.Ico (0 : ℝ) 1)) :=
  have _h145 : Nonempty (Set.Ico (0 : ℝ) 1) := condition85
  propLogic7 _ _ fact82 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact87 : ¬(TopologyByExample.HasIsolatedPoint (Set.Ico (0 : ℝ) 1)) :=
  propLogic17 _ _ _ _ fact78 fact84 fact86 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact88 : ¬(IndiscreteTopology (Set.Ico (0 : ℝ) 1)) :=
  propLogic7 _ _ fact75 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact89 : LocallyCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ _ fact71 fact73 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact90 : LocallyConnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact81 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact91 : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact72 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem fact92 : ¬(TopologyByExample.NowhereLocallyCompactSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic24 _ _ _ _ _ fact83 fact74 fact91 fact86 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact93 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic35 _ _ _ fact77 fact86 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact94 : ¬(TopologyByExample.PunctiformSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic6 _ _ fact93 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact95 : ¬(TopologyByExample.RigidSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic7 _ _ fact68 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact96 : ¬(TopologyByExample.ScatteredSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic8 _ _ _ fact69 fact86 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact97 : SecondCountableTopology (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact79 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact98 : TopologicalSpace.SeparableSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact97 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact99 : ¬(TotallyDisconnectedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic6 _ _ fact93 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact100 : ¬(TotallySeparatedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic7 _ _ fact99 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact101 : ¬(ZeroDimensionalSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic19 _ _ _ fact78 fact88 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact102 : CompactSpace TopologyByExample.PolCompactum := TopologyByExample.polCompactum_compact
theorem fact103 : TopologicalSpace.MetrizableSpace TopologyByExample.PolCompactum := TopologyByExample.polCompactum_metrizable
theorem fact104 : WeaklyLocallyCompactSpace TopologyByExample.PolCompactum :=
  propLogic0 _ _ fact102 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PolCompactum)))
theorem fact105 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PolCompactum :=
  propLogic1 _ _ _ fact103 fact104 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.PolCompactum)))
theorem fact106 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.PolCompactum) := TopologyByExample.polCompactum_not_countableDenseHomogeneous
theorem fact107 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.PolCompactum) := TopologyByExample.polCompactum_not_countableDimensional
theorem fact108 : TopologicalSpace.SeparableSpace TopologyByExample.PolCompactum :=
  propLogic34 _ _ fact106 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.PolCompactum)) (h1 := h1))
theorem fact109 : SecondCountableTopology TopologyByExample.PolCompactum :=
  propLogic4 _ _ _ fact103 fact108 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.PolCompactum)))
theorem fact110 : RegularSpace TopologyByExample.PolCompactum :=
  propLogic0 _ _ fact103 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PolCompactum)))
theorem fact111 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.PolCompactum) :=
  propLogic28 _ _ _ _ fact109 fact110 fact107 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.PolCompactum)))
theorem fact112 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.PolCompactum) :=
  propLogic6 _ _ fact111 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.PolCompactum)))
theorem fact113 : SigmaCompactSpace TopologyByExample.PolCompactum :=
  propLogic0 _ _ fact102 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.PolCompactum)))
theorem fact114 : T2Space TopologyByExample.PolCompactum :=
  propLogic0 _ _ fact103 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.PolCompactum)))
theorem fact115 : T1Space TopologyByExample.PolCompactum :=
  propLogic2 _ _ fact114 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.PolCompactum)))
theorem fact116 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.PolCompactum) :=
  propLogic72 _ _ _ _ _ fact113 fact110 fact115 fact112 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.PolCompactum)))
theorem fact117 : TopologyByExample.HasIsolatedPoint TopologyByExample.PolCompactum := TopologyByExample.polCompactum_hasIsolatedPoint
theorem fact118 : LocallyCompactSpace TopologyByExample.PolCompactum :=
  propLogic1 _ _ _ fact110 fact104 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.PolCompactum)))
theorem fact119 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.PolCompactum := TopologyByExample.polCompactum_weaklyInfiniteDimensional
theorem fact120 : ¬(WeaklyLocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.MetricFan.not_weaklyLocallyCompactSpace
theorem fact121 : ¬(CompactSpace TopologyByExample.MetricFan) :=
  propLogic6 _ _ fact120 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition122 : Nonempty TopologyByExample.MetricFan := by
  have h204 : Nonempty TopologyByExample.MetricFan := inferInstance
  exact h204
theorem fact123 : ¬(CompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h203 : Nonempty (ℕ → Bool) := condition32
  have _h205 : Nonempty TopologyByExample.MetricFan := condition122
  propLogic52 _ _ _ fact121 («conditional_rule.product-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact124 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.MetricFan := TopologyByExample.MetricFan.instAlmostDiscreteSpace
theorem fact125 : TopologyByExample.ScatteredSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact124 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.MetricFan)))
theorem fact126 : TopologicalSpace.MetrizableSpace TopologyByExample.MetricFan := inferInstance
theorem fact127 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.MetricFan :=
  propLogic36 _ _ _ fact125 fact126 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-completely-metrizable» (X := (TopologyByExample.MetricFan)))
theorem fact128 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic36 _ _ _ fact3 fact127 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact129 : TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic36 _ _ _ fact46 fact126 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact130 : PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic0 _ _ fact129 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
theorem fact131 : CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic2 _ _ fact130 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
theorem fact132 : Countable TopologyByExample.MetricFan := inferInstance
theorem fact133 : SigmaCompactSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact132 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.MetricFan)))
theorem fact134 : SigmaCompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic36 _ _ _ fact48 fact133 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact135 : FirstCountableTopology TopologyByExample.MetricFan :=
  propLogic2 _ _ fact126 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.MetricFan)))
theorem fact136 : SecondCountableTopology TopologyByExample.MetricFan :=
  propLogic23 _ _ _ fact132 fact135 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.MetricFan)))
theorem fact137 : SecondCountableTopology ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic36 _ _ _ fact21 fact136 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact138 : T2Space TopologyByExample.MetricFan :=
  propLogic0 _ _ fact126 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.MetricFan)))
theorem fact139 : T2Space ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic36 _ _ _ fact47 fact138 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact140 : ¬(LocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_locallyCompact
theorem fact141 : ¬(LocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h235 : Nonempty (ℕ → Bool) := condition32
  have _h236 : Nonempty TopologyByExample.MetricFan := condition122
  propLogic45 _ _ _ fact140 («conditional_rule.product-locally-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact142 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  propLogic73 _ _ _ _ _ fact134 fact137 fact139 fact141 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
theorem fact143 : ZeroDimensionalSpace TopologyByExample.MetricFan :=
  propLogic3 _ _ _ fact125 fact126 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.MetricFan)))
theorem fact144 : TopologyByExample.CountableDimensionalSpace TopologyByExample.MetricFan :=
  propLogic2 _ _ fact143 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (TopologyByExample.MetricFan)))
theorem fact145 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic36 _ _ _ fact35 fact144 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact146 : LindelofSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact132 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.MetricFan)))
theorem fact147 : LindelofSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic56 _ _ _ _ _ fact8 fact146 («conditional_rule.product-lindelof-compact-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact148 : ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic36 _ _ _ fact18 fact143 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact149 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic1 _ _ _ fact147 fact148 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
theorem fact150 : ¬(DiscreteTopology ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h254 : Nonempty TopologyByExample.MetricFan := condition122
  propLogic44 _ _ fact30 («conditional_rule.product-discrete-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact151 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic0 _ _ fact149 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
theorem fact152 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  propLogic48 _ _ _ fact31 («conditional_rule.product-has-isolated-point» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact153 : ¬(LocallyConnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h261 : Nonempty (ℕ → Bool) := condition32
  have _h262 : Nonempty TopologyByExample.MetricFan := condition122
  propLogic48 _ _ _ fact45 («conditional_rule.product-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact154 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_nowhereLocallyCompact
theorem fact155 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  propLogic59 _ _ _ fact49 fact154 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact156 : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h267 : Nonempty (ℕ → Bool) := condition32
  have _h268 : Nonempty TopologyByExample.MetricFan := condition122
  propLogic61 _ _ _ fact55 («conditional_rule.product-rigid-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact157 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h271 : Nonempty (ℕ → Bool) := condition32
  have _h272 : Nonempty TopologyByExample.MetricFan := condition122
  propLogic48 _ _ _ fact56 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact158 : TopologicalSpace.SeparableSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact132 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.MetricFan)))
theorem fact159 : TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic36 _ _ _ fact58 fact158 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact160 : T1Space TopologyByExample.MetricFan :=
  propLogic2 _ _ fact138 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MetricFan)))
theorem fact161 : TotallyDisconnectedSpace TopologyByExample.MetricFan :=
  propLogic23 _ _ _ fact125 fact160 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.MetricFan)))
theorem fact162 : TotallyDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic36 _ _ _ fact61 fact161 (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact163 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MetricFan :=
  propLogic23 _ _ _ fact132 fact160 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.MetricFan)))
theorem fact164 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic36 _ _ _ fact63 fact163 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact165 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic12 _ _ _ _ fact137 fact131 fact145 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
theorem fact166 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
theorem fact167 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
theorem fact168 : WeaklyLocallyCompactSpace unitInterval :=
  propLogic0 _ _ fact167 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (unitInterval)))
theorem fact169 : TopologicalSpace.IsCompletelyMetrizableSpace unitInterval :=
  propLogic1 _ _ _ fact166 fact168 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (unitInterval)))
theorem fact170 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → unitInterval) :=
  propLogic26 _ _ fact169 («conditional_rule.countable-power-completely-metrizable» (X := (unitInterval)))
theorem fact171 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RationalTangentDisc := TopologyByExample.RationalTangentDisc.isCompletelyMetrizableSpace
theorem fact172 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic36 _ _ _ fact170 fact171 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact173 : BaireSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic2 _ _ fact172 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))))
theorem fact174 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.RationalTangentDisc.not_weaklyLocallyCompactSpace
theorem fact175 : ¬(CompactSpace TopologyByExample.RationalTangentDisc) :=
  propLogic6 _ _ fact174 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition176 : Nonempty (ℕ → unitInterval) := by
  have h303 : Nonempty (ℕ → unitInterval) := inferInstance
  exact h303
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition177 : Nonempty TopologyByExample.RationalTangentDisc := by
  have h305 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  exact h305
theorem fact178 : ¬(CompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h304 : Nonempty (ℕ → unitInterval) := condition176
  have _h306 : Nonempty TopologyByExample.RationalTangentDisc := condition177
  propLogic52 _ _ _ fact175 («conditional_rule.product-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact179 : TopologyByExample.FixedPointProperty unitInterval := TopologyByExample.PolishSpaces.unitInterval_fixedPointProperty
theorem fact180 : PreconnectedSpace unitInterval :=
  propLogic2 _ _ fact179 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (unitInterval)))
theorem fact181 : PreconnectedSpace (ℕ → unitInterval) :=
  propLogic26 _ _ fact180 («conditional_rule.countable-power-connected» (X := (unitInterval)))
theorem fact182 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RationalTangentDisc := inferInstance
theorem fact183 : PreconnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact182 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact184 : PreconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic36 _ _ _ fact181 fact183 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact185 : TopologyByExample.EmbeddableInRealLine unitInterval := TopologyByExample.PolishSpaces.unitInterval_embeddableInRealLine
theorem fact186 : SecondCountableTopology unitInterval :=
  propLogic0 _ _ fact185 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (unitInterval)))
theorem fact187 : SecondCountableTopology (ℕ → unitInterval) :=
  propLogic26 _ _ fact186 («conditional_rule.countable-power-second-countable» (X := (unitInterval)))
theorem fact188 : TopologicalSpace.MetrizableSpace (ℕ → unitInterval) :=
  propLogic26 _ _ fact166 («conditional_rule.countable-power-metrizable» (X := (unitInterval)))
theorem fact189 : PerfectlyNormalSpace (ℕ → unitInterval) :=
  propLogic0 _ _ fact188 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → unitInterval)))
theorem fact190 : CompletelyNormalSpace (ℕ → unitInterval) :=
  propLogic2 _ _ fact189 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → unitInterval)))
theorem fact191 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.not_weaklyInfiniteDimensionalSpace_hilbertCube
theorem fact192 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → unitInterval)) :=
  propLogic27 _ _ _ _ fact187 fact190 fact191 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → unitInterval)))
theorem fact193 : ¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h329 : Nonempty (ℕ → unitInterval) := condition176
  have _h330 : Nonempty TopologyByExample.RationalTangentDisc := condition177
  propLogic61 _ _ _ fact192 («conditional_rule.product-countable-dimensional-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact194 : RegularSpace unitInterval :=
  propLogic0 _ _ fact166 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (unitInterval)))
theorem fact195 : RegularSpace (ℕ → unitInterval) :=
  propLogic26 _ _ fact194 («conditional_rule.countable-power-regular» (X := (unitInterval)))
theorem fact196 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → unitInterval)) :=
  propLogic28 _ _ _ _ fact187 fact195 fact192 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (ℕ → unitInterval)))
theorem fact197 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → unitInterval)) :=
  propLogic6 _ _ fact196 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → unitInterval)))
theorem fact198 : ¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h341 : Nonempty (ℕ → unitInterval) := condition176
  have _h342 : Nonempty TopologyByExample.RationalTangentDisc := condition177
  propLogic61 _ _ _ fact197 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact199 : ¬(TopologyByExample.AbelianHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_abelian
theorem fact200 : ¬(Subsingleton unitInterval) :=
  propLogic7 _ _ fact199 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (unitInterval)))
theorem fact201 : ¬(DiscreteTopology (ℕ → unitInterval)) :=
  propLogic29 _ _ fact200 («conditional_rule.countable-power-discrete» (X := (unitInterval)))
theorem fact202 : ¬(DiscreteTopology ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h349 : Nonempty TopologyByExample.RationalTangentDisc := condition177
  propLogic44 _ _ fact201 («conditional_rule.product-discrete-first-factor» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact203 : ¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h352 : Nonempty (ℕ → unitInterval) := condition176
  have _h353 : Nonempty TopologyByExample.RationalTangentDisc := condition177
  propLogic61 _ _ _ fact196 («conditional_rule.product-finite-dimensional-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact204 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_fixedPointProperty
theorem fact205 : ¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  propLogic45 _ _ _ fact204 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact206 : TopologyByExample.BihomogeneousSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_bihomogeneous
theorem fact207 : TopologyByExample.HomogeneousSpace (ℕ → unitInterval) :=
  propLogic0 _ _ fact206 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ → unitInterval)))
theorem fact208 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → unitInterval)) :=
  propLogic9 _ _ _ fact207 fact201 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → unitInterval)))
theorem fact209 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  propLogic48 _ _ _ fact208 («conditional_rule.product-has-isolated-point» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact210 : ¬(LocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_locallyCompact
theorem fact211 : ¬(LocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h364 : Nonempty (ℕ → unitInterval) := condition176
  have _h365 : Nonempty TopologyByExample.RationalTangentDisc := condition177
  propLogic45 _ _ _ fact210 («conditional_rule.product-locally-compact-factors» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact212 : TopologyByExample.CWComplexSpace unitInterval := TopologyByExample.CWManifolds.unitInterval_cwComplexSpace
theorem fact213 : LocallyConnectedSpace unitInterval :=
  propLogic0 _ _ fact212 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (unitInterval)))
theorem fact214 : LocallyConnectedSpace (ℕ → unitInterval) :=
  propLogic31 _ _ _ fact213 fact180 («conditional_rule.countable-power-locally-connected» (X := (unitInterval)))
theorem fact215 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RationalTangentDisc := TopologyByExample.RationalTangentDisc.locallyArcConnectedSpace
theorem fact216 : LocallyPathConnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact215 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact217 : LocallyConnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact216 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact218 : LocallyConnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic36 _ _ _ fact214 fact217 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact219 : T2Space unitInterval :=
  propLogic0 _ _ fact166 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
theorem fact220 : T2Space (ℕ → unitInterval) :=
  propLogic26 _ _ fact219 («conditional_rule.countable-power-t2» (X := (unitInterval)))
theorem fact221 : BaireSpace (ℕ → unitInterval) :=
  propLogic2 _ _ fact170 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → unitInterval)))
theorem fact222 : SigmaCompactSpace (ℕ → unitInterval) :=
  propLogic30 _ _ fact167 («conditional_rule.countable-power-sigma-compact» (X := (unitInterval)))
theorem fact223 : ContractibleSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_contractible
theorem fact224 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → unitInterval)) :=
  propLogic32 _ _ _ _ _ fact220 fact221 fact222 fact223 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (ℕ → unitInterval)))
theorem fact225 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_nowhereLocallyCompact
theorem fact226 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  propLogic59 _ _ _ fact224 fact225 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact227 : TopologyByExample.ArcConnectedSpace unitInterval := TopologyByExample.arcConnectedSpace_unitInterval
theorem fact228 : TopologyByExample.PathPreconnectedSpace unitInterval :=
  propLogic0 _ _ fact227 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (unitInterval)))
theorem fact229 : TopologyByExample.PathPreconnectedSpace (ℕ → unitInterval) :=
  propLogic26 _ _ fact228 («conditional_rule.countable-power-path-connected» (X := (unitInterval)))
theorem fact230 : TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic36 _ _ _ fact229 fact182 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact231 : TopologyByExample.LocallyArcConnectedSpace unitInterval := TopologyByExample.locallyArcConnectedSpace_unitInterval
theorem fact232 : LocallyPathConnectedSpace unitInterval :=
  propLogic0 _ _ fact231 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (unitInterval)))
theorem fact233 : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous
theorem fact234 : ¬(DiscreteTopology unitInterval) :=
  propLogic7 _ _ fact233 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (unitInterval)))
theorem fact235 : ¬(TopologyByExample.TotallyPathDisconnectedSpace unitInterval) :=
  propLogic11 _ _ _ fact232 fact234 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (unitInterval)))
theorem fact236 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic33 _ _ fact235 («conditional_rule.countable-power-totally-path-disconnected» (X := (unitInterval)))
theorem fact237 : ¬(TopologyByExample.PunctiformSpace (ℕ → unitInterval)) :=
  propLogic6 _ _ fact236 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (ℕ → unitInterval)))
theorem fact238 : ¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h406 : Nonempty (ℕ → unitInterval) := condition176
  have _h407 : Nonempty TopologyByExample.RationalTangentDisc := condition177
  propLogic61 _ _ _ fact237 («conditional_rule.product-punctiform-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact239 : ¬(TopologyByExample.RigidSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_rigid
theorem fact240 : ¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h410 : Nonempty (ℕ → unitInterval) := condition176
  have _h411 : Nonempty TopologyByExample.RationalTangentDisc := condition177
  propLogic61 _ _ _ fact239 («conditional_rule.product-rigid-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact241 : ¬(TopologyByExample.ScatteredSpace (ℕ → unitInterval)) :=
  propLogic29 _ _ fact200 («conditional_rule.countable-power-scattered» (X := (unitInterval)))
theorem fact242 : ¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h416 : Nonempty (ℕ → unitInterval) := condition176
  have _h417 : Nonempty TopologyByExample.RationalTangentDisc := condition177
  propLogic48 _ _ _ fact241 («conditional_rule.product-scattered» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact243 : TopologicalSpace.MetrizableSpace TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact171 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact244 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_countableDenseHomogeneous
theorem fact245 : TopologicalSpace.SeparableSpace TopologyByExample.RationalTangentDisc :=
  propLogic34 _ _ fact244 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.RationalTangentDisc)) (h1 := h1))
theorem fact246 : SecondCountableTopology TopologyByExample.RationalTangentDisc :=
  propLogic4 _ _ _ fact243 fact245 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact247 : SecondCountableTopology ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic36 _ _ _ fact187 fact246 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact248 : TopologicalSpace.SeparableSpace unitInterval :=
  propLogic34 _ _ fact233 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (unitInterval)) (h1 := h1))
theorem fact249 : TopologicalSpace.SeparableSpace (ℕ → unitInterval) :=
  propLogic26 _ _ fact248 («conditional_rule.countable-power-separable» (X := (unitInterval)))
theorem fact250 : TopologicalSpace.SeparableSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic36 _ _ _ fact249 fact245 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact251 : SigmaCompactSpace TopologyByExample.RationalTangentDisc := inferInstance
theorem fact252 : SigmaCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic36 _ _ _ fact222 fact251 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact253 : ¬(Subsingleton ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  propLogic7 _ _ fact202 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))))
theorem fact254 : T1Space unitInterval :=
  propLogic2 _ _ fact219 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (unitInterval)))
theorem fact255 : T1Space (ℕ → unitInterval) :=
  propLogic26 _ _ fact254 («conditional_rule.countable-power-t1» (X := (unitInterval)))
theorem fact256 : T2Space TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact243 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact257 : T1Space TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact256 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact258 : T1Space ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic36 _ _ _ fact255 fact257 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact259 : T2Space ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic36 _ _ _ fact220 fact256 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact260 : ¬(TopologyByExample.PunctiformSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_punctiform
theorem fact261 : ¬(TotallyDisconnectedSpace unitInterval) :=
  propLogic7 _ _ fact260 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (unitInterval)))
theorem fact262 : ¬(TotallyDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic33 _ _ fact261 («conditional_rule.countable-power-totally-disconnected» (X := (unitInterval)))
theorem fact263 : ¬(TotallyDisconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h454 : Nonempty (ℕ → unitInterval) := condition176
  have _h455 : Nonempty TopologyByExample.RationalTangentDisc := condition177
  propLogic48 _ _ _ fact262 («conditional_rule.product-totally-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact264 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h458 : Nonempty (ℕ → unitInterval) := condition176
  have _h459 : Nonempty TopologyByExample.RationalTangentDisc := condition177
  propLogic48 _ _ _ fact236 («conditional_rule.product-totally-path-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact265 : ¬(TotallySeparatedSpace unitInterval) :=
  propLogic7 _ _ fact261 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (unitInterval)))
theorem fact266 : ¬(TotallySeparatedSpace (ℕ → unitInterval)) :=
  propLogic33 _ _ fact265 («conditional_rule.countable-power-totally-separated» (X := (unitInterval)))
theorem fact267 : ¬(TotallySeparatedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h466 : Nonempty (ℕ → unitInterval) := condition176
  have _h467 : Nonempty TopologyByExample.RationalTangentDisc := condition177
  propLogic48 _ _ _ fact266 («conditional_rule.product-totally-separated» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact268 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h470 : Nonempty (ℕ → unitInterval) := condition176
  have _h471 : Nonempty TopologyByExample.RationalTangentDisc := condition177
  propLogic61 _ _ _ fact191 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact269 : ¬(WeaklyLocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h474 : Nonempty (ℕ → unitInterval) := condition176
  have _h475 : Nonempty TopologyByExample.RationalTangentDisc := condition177
  propLogic52 _ _ _ fact174 («conditional_rule.product-weakly-locally-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact270 : T0Space unitInterval :=
  propLogic2 _ _ fact254 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (unitInterval)))
theorem fact271 : ¬(ZeroDimensionalSpace unitInterval) :=
  propLogic35 _ _ _ fact270 fact265 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (unitInterval)))
theorem fact272 : ¬(ZeroDimensionalSpace (ℕ → unitInterval)) :=
  propLogic33 _ _ fact271 («conditional_rule.countable-power-zero-dimensional» (X := (unitInterval)))
theorem fact273 : ¬(ZeroDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h484 : Nonempty (ℕ → unitInterval) := condition176
  have _h485 : Nonempty TopologyByExample.RationalTangentDisc := condition177
  propLogic48 _ _ _ fact272 («conditional_rule.product-zero-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact274 : CompactSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact275 : CountablyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact274 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact276 : TopologicalSpace.MetrizableSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact277 : RegularSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact276 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact278 : BaireSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic1 _ _ _ fact275 fact277 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact279 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PseudoArcConstruction.not_biconnected
theorem fact280 : WeaklyLocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact274 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact281 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic1 _ _ _ fact276 fact280 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact282 : PerfectlyNormalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact276 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact283 : CompletelyNormalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2 _ _ fact282 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact284 : PreconnectedSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact285 : SecondCountableTopology TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact286 : TopologicalSpace.SeparableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact285 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact287 : LocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic1 _ _ _ fact277 fact280 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact288 : ¬(LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PseudoArcConstruction.not_locallyConnectedSpace
theorem fact289 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic74 _ _ _ _ _ _ fact281 fact286 fact284 fact287 fact288 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact290 : TopologyByExample.DimAtMostOneSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PolishSpaces.pseudoArc_dimAtMostOne
theorem fact291 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact290 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact292 : TopologyByExample.CountableDimensionalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic5 _ _ _ _ fact291 fact285 fact277 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact293 : ¬(DiscreteTopology TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic6 _ _ fact288 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact294 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PolishSpaces.pseudoArc_not_embeddableInRealLine
theorem fact295 : TopologyByExample.FixedPointProperty TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PolishSpaces.pseudoArc_fixedPointProperty
theorem fact296 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PolishSpaces.pseudoArc_not_hasCountableDispersionSet
theorem fact297 : TopologyByExample.HomogeneousSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PolishSpaces.pseudoArc_homogeneous
theorem fact298 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic9 _ _ _ fact297 fact293 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact299 : ¬(∃ o : LinearOrder TopologyByExample.PseudoArcConstruction.Space, @OrderTopology TopologyByExample.PseudoArcConstruction.Space _ o.toPreorder) := by
  have h516 : (∃ o : LinearOrder TopologyByExample.PseudoArcConstruction.Space, @OrderTopology TopologyByExample.PseudoArcConstruction.Space _ o.toPreorder) → (PreconnectedSpace TopologyByExample.PseudoArcConstruction.Space) → (LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.PseudoArcConstruction.Space
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.PseudoArcConstruction.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space)
  have h515 : ¬(∃ o : LinearOrder TopologyByExample.PseudoArcConstruction.Space, @OrderTopology TopologyByExample.PseudoArcConstruction.Space _ o.toPreorder) := propLogic49 (PreconnectedSpace TopologyByExample.PseudoArcConstruction.Space) (∃ o : LinearOrder TopologyByExample.PseudoArcConstruction.Space, @OrderTopology TopologyByExample.PseudoArcConstruction.Space _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) fact284 fact288 h516
  exact h515
theorem fact300 : T2Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact276 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact301 : SigmaCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact274 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact302 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic32 _ _ _ _ _ fact300 fact278 fact301 fact295 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-fixed-point-property» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact303 : ¬(TotallyDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic7 _ _ fact296 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact304 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic8 _ _ _ fact274 fact303 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact305 : ¬(Subsingleton TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic7 _ _ fact279 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact306 : ¬(TopologyByExample.RigidSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic8 _ _ _ fact297 fact305 (fun _ _ ↦ «conditional_rule.homogeneous-rigid-implies-subsingleton» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact307 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PseudoArcConstruction.totallyPathDisconnectedSpace
theorem fact308 : T1Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2 _ _ fact307 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact309 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic25 _ _ _ fact308 fact303 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact310 : ¬(TotallySeparatedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic7 _ _ fact303 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact311 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic12 _ _ _ _ fact285 fact283 fact292 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact312 : ¬(ZeroDimensionalSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic63 _ _ _ _ fact285 fact308 fact294 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact313 : ¬(SigmaCompactSpace TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_sigmaCompactSpace
theorem fact314 : ¬(CompactSpace TopologyByExample.RigidRealPower) :=
  propLogic6 _ _ fact313 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact315 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.isCompletelyMetrizableSpace
theorem fact316 : TopologicalSpace.MetrizableSpace TopologyByExample.RigidRealPower :=
  propLogic0 _ _ fact315 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RigidRealPower)))
theorem fact317 : PerfectlyNormalSpace TopologyByExample.RigidRealPower :=
  propLogic0 _ _ fact316 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RigidRealPower)))
theorem fact318 : CompletelyNormalSpace TopologyByExample.RigidRealPower :=
  propLogic2 _ _ fact317 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RigidRealPower)))
theorem fact319 : ContractibleSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.contractibleSpace
theorem fact320 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidRealPower :=
  propLogic0 _ _ fact319 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.RigidRealPower)))
theorem fact321 : PreconnectedSpace TopologyByExample.RigidRealPower :=
  propLogic2 _ _ fact320 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RigidRealPower)))
theorem fact322 : ¬(Countable TopologyByExample.RigidRealPower) :=
  propLogic6 _ _ fact313 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact323 : TopologicalSpace.SeparableSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.separableSpace
theorem fact324 : ∀ S : Set (Set TopologyByExample.RigidRealPower), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic2 _ _ fact323 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.RigidRealPower)))
theorem fact325 : TopologyByExample.RigidSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.rigidSpace
theorem fact326 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition327 : Nonempty TopologyByExample.RigidRealPower := by
  have h559 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  exact h559
theorem fact328 : ¬(Subsingleton TopologyByExample.RigidRealPower) :=
  have _h560 : Nonempty TopologyByExample.RigidRealPower := condition327
  propLogic7 _ _ fact326 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.RigidRealPower)))
theorem fact329 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidRealPower) :=
  propLogic75 _ _ _ _ fact325 fact323 fact328 (fun _ _ _ ↦ «conditional_rule.cdh-rigid-separable-implies-subsingleton» (X := (TopologyByExample.RigidRealPower)))
theorem fact330 : SecondCountableTopology TopologyByExample.RigidRealPower :=
  propLogic4 _ _ _ fact316 fact323 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RigidRealPower)))
theorem fact331 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_weaklyInfiniteDimensionalSpace
theorem fact332 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidRealPower) :=
  propLogic27 _ _ _ _ fact330 fact318 fact331 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RigidRealPower)))
theorem fact333 : RegularSpace TopologyByExample.RigidRealPower :=
  propLogic0 _ _ fact316 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RigidRealPower)))
theorem fact334 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidRealPower) :=
  propLogic28 _ _ _ _ fact330 fact333 fact332 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.RigidRealPower)))
theorem fact335 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidRealPower) :=
  propLogic6 _ _ fact334 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.RigidRealPower)))
theorem fact336 : ¬(DiscreteTopology TopologyByExample.RigidRealPower) :=
  propLogic10 _ _ _ fact324 fact322 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.RigidRealPower)) (h1 := h1))
theorem fact337 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_hasCountableDispersionSet
theorem fact338 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidRealPower) :=
  propLogic6 _ _ fact337 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.RigidRealPower)))
theorem fact339 : ¬(LocallyCompactSpace TopologyByExample.RigidRealPower) :=
  propLogic76 _ _ _ _ fact321 fact316 fact313 (fun _ _ _ ↦ «conditional_rule.connected-locally-compact-metrizable-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact340 : LocallyConnectedSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.locallyConnectedSpace
theorem fact341 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_nowhereLocallyCompactSpace
theorem fact342 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidRealPower) :=
  propLogic35 _ _ _ fact320 fact328 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.RigidRealPower)))
theorem fact343 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidRealPower) :=
  propLogic6 _ _ fact342 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.RigidRealPower)))
theorem fact344 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidRealPower) :=
  propLogic16 _ _ _ fact330 fact313 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact345 : T0Space TopologyByExample.RigidRealPower :=
  propLogic0 _ _ fact325 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (TopologyByExample.RigidRealPower)))
theorem fact346 : ¬(TotallyDisconnectedSpace TopologyByExample.RigidRealPower) :=
  propLogic7 _ _ fact337 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RigidRealPower)))
theorem fact347 : ¬(TotallySeparatedSpace TopologyByExample.RigidRealPower) :=
  propLogic7 _ _ fact346 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RigidRealPower)))
theorem fact348 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RigidRealPower) :=
  propLogic10 _ _ _ fact333 fact339 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact349 : ¬(ZeroDimensionalSpace TopologyByExample.RigidRealPower) :=
  propLogic35 _ _ _ fact345 fact347 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.RigidRealPower)))
theorem fact350 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact351 : ¬(Finite ℕ) :=
  have h599 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h599
  (by
    let X := ℕ
    let h_infinite := h599
    exact (Infinite.not_finite))
theorem fact352 : ¬(CompactSpace ℕ) :=
  propLogic16 _ _ _ fact350 fact351 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact353 : ¬(CompactSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic52 _ _ _ fact352 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact354 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogic2 _ _ fact350 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
theorem fact355 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic65 _ _ _ fact3 fact354 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition356 : Nonempty ℕ := by
  have h609 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h609
  have h608 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h609
    exact (inferInstance))
  exact h608
theorem fact357 : ¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  have _h607 : Nonempty (ℕ → Bool) := condition32
  have _h610 : Nonempty ℕ := condition356
  propLogic77 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact358 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  have _h614 : Nonempty (ℕ → Bool) := condition32
  have _h615 : Nonempty ℕ := condition356
  propLogic77 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact359 : ¬(ContractibleSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic6 _ _ fact358 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → Bool) ⊕ (ℕ))))
theorem fact360 : TopologyByExample.CountableDenseHomogeneousSpace ℕ :=
  propLogic2 _ _ fact350 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (ℕ)))
theorem fact361 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic36 _ _ _ fact33 fact360 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact362 : ¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic48 _ _ _ fact30 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact363 : ¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic7 _ _ fact357 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → Bool) ⊕ (ℕ))))
theorem fact364 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic0 _ _ fact350 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact365 : TopologyByExample.AdmitsTopologicalGroupStructure ℕ := TopologyByExample.PolishSpaces.nat_admitsTopologicalGroupStructure
theorem fact366 : TopologyByExample.HasIsolatedPoint ℕ :=
  propLogic58 _ _ _ fact364 fact365 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (ℕ)) (h2 := h2))
theorem fact367 : TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic78 _ _ _ fact366 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact368 : LocallyConnectedSpace ℕ :=
  propLogic0 _ _ fact350 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact369 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact370 : LocallyCompactSpace ℕ :=
  propLogic21 _ _ _ fact368 fact369 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (ℕ)))
theorem fact371 : LocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic65 _ _ _ fact44 fact370 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact372 : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic48 _ _ _ fact45 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact373 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic48 _ _ _ fact49 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact374 : SecondCountableTopology ℕ :=
  propLogic0 _ _ fact369 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact375 : SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic65 _ _ _ fact21 fact374 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact376 : Countable ℕ :=
  have h649 : Countable ℕ := inferInstance
  let : Countable ℕ := h649
  (by
    let X := ℕ
    let h_countable := h649
    exact (inferInstance))
theorem fact377 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic0 _ _ fact376 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact378 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic65 _ _ _ fact58 fact377 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact379 : SigmaCompactSpace ℕ :=
  propLogic0 _ _ fact376 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ)))
theorem fact380 : SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic65 _ _ _ fact48 fact379 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact381 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic0 _ _ fact350 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact382 : T2Space ℕ :=
  propLogic0 _ _ fact381 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact383 : T1Space ℕ :=
  propLogic2 _ _ fact382 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact384 : T1Space ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic65 _ _ _ fact25 fact383 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact385 : ZeroDimensionalSpace ℕ :=
  propLogic0 _ _ fact350 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact386 : T0Space ℕ :=
  propLogic0 _ _ fact364 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact387 : TotallySeparatedSpace ℕ :=
  propLogic21 _ _ _ fact385 fact386 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem fact388 : TotallyDisconnectedSpace ℕ :=
  propLogic2 _ _ fact387 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem fact389 : TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic65 _ _ _ fact61 fact388 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact390 : ¬(CompactSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic79 _ _ _ fact352 («conditional_rule.sum-compact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact391 : WeaklyLocallyCompactSpace ℕ :=
  propLogic0 _ _ fact350 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
theorem fact392 : RegularSpace (OnePoint (ℕ)) :=
  propLogic80 _ _ _ _ fact382 fact391 («conditional_rule.one-point-compactification-regular-iff» (X := (ℕ)))
theorem fact393 : T2Space (OnePoint (ℕ)) :=
  propLogic81 _ _ _ fact382 fact391 («conditional_rule.one-point-compactification-t2» (X := (ℕ)))
theorem fact394 : TopologyByExample.EmbeddableInRealLine (OnePoint (ℕ)) :=
  propLogic82 _ _ _ _ _ _ _ _ fact350 fact376 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem fact395 : SecondCountableTopology (OnePoint (ℕ)) :=
  propLogic0 _ _ fact394 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (OnePoint (ℕ))))
theorem fact396 : TopologicalSpace.MetrizableSpace (OnePoint (ℕ)) :=
  propLogic5 _ _ _ _ fact392 fact393 fact395 (fun _ _ _ ↦ «conditional_rule.regular-t2-second-countable-implies-metrizable» (X := (OnePoint (ℕ))))
theorem fact397 : CompactSpace (OnePoint (ℕ)) :=
  propLogic83 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
theorem fact398 : WeaklyLocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic0 _ _ fact397 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint (ℕ))))
theorem fact399 : TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint (ℕ)) :=
  propLogic1 _ _ _ fact396 fact398 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (OnePoint (ℕ))))
theorem fact400 : TopologicalSpace.IsCompletelyMetrizableSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic84 _ _ _ fact399 fact354 («conditional_rule.sum-completely-metrizable» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact401 : TopologyByExample.CountableDimensionalSpace ℕ :=
  propLogic2 _ _ fact369 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ)))
theorem fact402 : TopologyByExample.CountableDimensionalSpace (OnePoint (ℕ)) :=
  propLogic85 _ _ fact401 («conditional_rule.one-point-compactification-countable-dimensional» (X := (ℕ)))
theorem fact403 : TopologyByExample.CountableDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic84 _ _ _ fact402 fact401 («conditional_rule.sum-countable-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact404 : TopologyByExample.DimAtMostOneSpace ℕ :=
  propLogic2 _ _ fact369 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ)))
theorem fact405 : TopologyByExample.DimAtMostOneSpace (OnePoint (ℕ)) :=
  propLogic86 _ _ _ _ fact382 fact391 fact404 («conditional_rule.one-point-compactification-dim-at-most-one» (X := (ℕ)))
theorem fact406 : TopologyByExample.DimAtMostOneSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic84 _ _ _ fact405 fact404 («conditional_rule.sum-dim-at-most-one» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact407 : ¬(DiscreteTopology (OnePoint (ℕ))) :=
  propLogic87 _ _ fact352 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
theorem fact408 : ¬(DiscreteTopology ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic88 _ _ _ fact407 («conditional_rule.sum-discrete» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact409 : TopologyByExample.EmbeddableInRealLine ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic84 _ _ _ fact394 fact369 («conditional_rule.sum-embeddable-in-real-line» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact410 : TopologyByExample.FiniteDimensionalSpace ℕ :=
  propLogic0 _ _ fact404 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ)))
theorem fact411 : TopologyByExample.FiniteDimensionalSpace (OnePoint (ℕ)) :=
  propLogic86 _ _ _ _ fact382 fact391 fact410 («conditional_rule.one-point-compactification-finite-dimensional» (X := (ℕ)))
theorem fact412 : TopologyByExample.FiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic84 _ _ _ fact411 fact410 («conditional_rule.sum-finite-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact413 : TopologyByExample.HasCountableDispersionSet ℕ :=
  propLogic0 _ _ fact376 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (ℕ)))
theorem fact414 : TopologyByExample.HasCountableDispersionSet (OnePoint (ℕ)) :=
  propLogic89 _ _ _ _ _ _ _ _ fact413 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem fact415 : TopologyByExample.HasCountableDispersionSet ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic84 _ _ _ fact414 fact413 («conditional_rule.sum-has-countable-dispersion-set» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact416 : TopologyByExample.HasIsolatedPoint ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic90 _ _ _ fact366 («conditional_rule.sum-has-isolated-point-clauses» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact417 : LocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic1 _ _ _ fact392 fact398 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (OnePoint (ℕ))))
theorem fact418 : LocallyCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic84 _ _ _ fact417 fact370 («conditional_rule.sum-locally-compact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact419 : TopologyByExample.ScatteredSpace (OnePoint (ℕ)) :=
  propLogic91 _ _ fact364 («conditional_rule.one-point-compactification-scattered» (X := (ℕ)))
theorem fact420 : T1Space (OnePoint (ℕ)) :=
  propLogic91 _ _ fact383 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
theorem fact421 : TotallyDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic23 _ _ _ fact419 fact420 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (ℕ))))
theorem fact422 : ¬(LocallyConnectedSpace (OnePoint (ℕ))) :=
  propLogic92 _ _ _ fact421 fact407 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (OnePoint (ℕ))))
theorem fact423 : ¬(LocallyConnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic88 _ _ _ fact422 («conditional_rule.sum-locally-connected» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact424 : TopologyByExample.PunctiformSpace (OnePoint (ℕ)) :=
  propLogic2 _ _ fact421 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (OnePoint (ℕ))))
theorem fact425 : TopologyByExample.PunctiformSpace ℕ :=
  propLogic2 _ _ fact388 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℕ)))
theorem fact426 : TopologyByExample.PunctiformSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic84 _ _ _ fact424 fact425 («conditional_rule.sum-punctiform» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact427 : TopologyByExample.ScatteredSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic84 _ _ _ fact419 fact364 («conditional_rule.sum-scattered» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact428 : SecondCountableTopology ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic84 _ _ _ fact395 fact374 («conditional_rule.sum-second-countable» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact429 : TopologicalSpace.SeparableSpace (OnePoint (ℕ)) :=
  propLogic91 _ _ fact377 («conditional_rule.one-point-compactification-separable» (X := (ℕ)))
theorem fact430 : TopologicalSpace.SeparableSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic84 _ _ _ fact429 fact377 («conditional_rule.sum-separable» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact431 : SigmaCompactSpace (OnePoint (ℕ)) :=
  propLogic0 _ _ fact397 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (OnePoint (ℕ))))
theorem fact432 : SigmaCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic84 _ _ _ fact431 fact379 («conditional_rule.sum-sigma-compact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact433 : T1Space ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic84 _ _ _ fact420 fact383 («conditional_rule.sum-t1» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact434 : TotallyDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic84 _ _ _ fact421 fact388 («conditional_rule.sum-totally-disconnected» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact435 : Countable (OnePoint (ℕ)) :=
  propLogic91 _ _ fact376 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
theorem fact436 : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic23 _ _ _ fact435 fact420 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (OnePoint (ℕ))))
theorem fact437 : ExtremallyDisconnected ℕ :=
  propLogic0 _ _ fact350 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (ℕ)))
theorem fact438 : TopologyByExample.SequentiallyDiscreteSpace ℕ :=
  propLogic4 _ _ _ fact437 fact382 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (ℕ)))
theorem fact439 : TopologyByExample.TotallyPathDisconnectedSpace ℕ :=
  propLogic0 _ _ fact438 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (ℕ)))
theorem fact440 : TopologyByExample.TotallyPathDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic84 _ _ _ fact436 fact439 («conditional_rule.sum-totally-path-disconnected» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact441 : ZeroDimensionalSpace (OnePoint (ℕ)) :=
  propLogic93 _ _ _ fact385 fact391 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (ℕ)))
theorem fact442 : T0Space (OnePoint (ℕ)) :=
  propLogic91 _ _ fact386 («conditional_rule.one-point-compactification-t0» (X := (ℕ)))
theorem fact443 : TotallySeparatedSpace (OnePoint (ℕ)) :=
  propLogic21 _ _ _ fact441 fact442 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (OnePoint (ℕ))))
theorem fact444 : TotallySeparatedSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic84 _ _ _ fact443 fact387 («conditional_rule.sum-totally-separated» (X := (OnePoint (ℕ))) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact445 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h789 : (DiscreteTopology ℕ) → (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) := by
      clear * -
      let X : Type _ := ℕ
      intro h1
      let : DiscreteTopology ℕ := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder)
    have h788 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := propLogic0 (DiscreteTopology ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) fact350 h789
    exact h788
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact446 : CompletelyNormalSpace ℕ := by
  first
  | infer_instance
  |
    have h790 : (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) → (CompletelyNormalSpace ℕ) := by
      clear * -
      let X : Type _ := ℕ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℕ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℕ)
    have h787 : CompletelyNormalSpace ℕ := propLogic2 (CompletelyNormalSpace ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) fact445 h790
    exact h787
theorem fact447 : TopologyByExample.WeaklyInfiniteDimensionalSpace ℕ :=
  propLogic12 _ _ _ _ fact374 fact446 fact401 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ)))
theorem fact448 : TopologyByExample.WeaklyInfiniteDimensionalSpace (OnePoint (ℕ)) :=
  propLogic94 _ _ _ _ fact382 fact391 fact447 («conditional_rule.one-point-compactification-weakly-infinite-dimensional» (X := (ℕ)))
theorem fact449 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic84 _ _ _ fact448 fact447 («conditional_rule.sum-weakly-infinite-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact450 : ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic84 _ _ _ fact441 fact385 («conditional_rule.sum-zero-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact451 : CountablyCompactSpace unitInterval :=
  propLogic0 _ _ fact167 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (unitInterval)))
theorem fact452 : BaireSpace unitInterval :=
  propLogic1 _ _ _ fact451 fact194 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (unitInterval)))
theorem fact453 : ∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder := TopologyByExample.CompactHausdorff.unitInterval_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact454 : CompletelyNormalSpace unitInterval := by
  first
  | infer_instance
  |
    have h801 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (CompletelyNormalSpace unitInterval) := by
      clear * -
      let X : Type _ := unitInterval
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace unitInterval)
    have h800 : CompletelyNormalSpace unitInterval := propLogic2 (CompletelyNormalSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) fact453 h801
    exact h800
theorem fact455 : ContractibleSpace unitInterval := TopologyByExample.PolishSpaces.unitInterval_contractible
theorem fact456 : TopologyByExample.CountableDimensionalSpace unitInterval :=
  propLogic2 _ _ fact185 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (unitInterval)))
theorem fact457 : TopologyByExample.DimAtMostOneSpace unitInterval := TopologyByExample.PolishSpaces.unitInterval_dimAtMostOne
theorem fact458 : TopologyByExample.FiniteDimensionalSpace unitInterval :=
  propLogic0 _ _ fact457 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (unitInterval)))
theorem fact459 : TopologyByExample.HasCountableDispersionSet unitInterval :=
  propLogic0 _ _ fact185 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (unitInterval)))
theorem fact460 : ¬(TopologyByExample.HasIsolatedPoint unitInterval) :=
  propLogic17 _ _ _ _ fact180 fact254 fact200 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (unitInterval)))
theorem fact461 : ¬(TopologyByExample.HomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_homogeneous
theorem fact462 : LocallyCompactSpace unitInterval :=
  propLogic3 _ _ _ fact212 fact167 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (unitInterval)))
theorem fact463 : SigmaCompactSpace unitInterval :=
  propLogic0 _ _ fact167 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (unitInterval)))
theorem fact464 : ¬(TopologyByExample.NowhereLocallyCompactSpace unitInterval) :=
  propLogic32 _ _ _ _ _ fact219 fact452 fact463 fact455 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (unitInterval)))
theorem fact465 : ¬(TopologyByExample.OpenOrbitsSpace unitInterval) :=
  propLogic35 _ _ _ fact180 fact461 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (unitInterval)))
theorem fact466 : PerfectlyNormalSpace unitInterval :=
  propLogic0 _ _ fact166 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (unitInterval)))
theorem fact467 : ¬(TopologyByExample.RigidSpace unitInterval) :=
  propLogic7 _ _ fact199 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (unitInterval)))
theorem fact468 : ¬(TopologyByExample.ScatteredSpace unitInterval) :=
  propLogic10 _ _ _ fact231 fact234 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (unitInterval)))
theorem fact469 : TopologyByExample.WeaklyInfiniteDimensionalSpace unitInterval :=
  propLogic12 _ _ _ _ fact186 fact454 fact456 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (unitInterval)))
end TopologyByExample.Slices.PolishSpaces.Witnesses.Shared01
