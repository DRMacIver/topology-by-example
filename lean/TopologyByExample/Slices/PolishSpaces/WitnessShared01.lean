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
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CombSpace
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.RSWPol
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Spaces.SuslinCantorCone
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedExamples
public import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CombBroomArcs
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
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupBoost
public import TopologyByExample.Theorems.HomeomorphismGroupExamples2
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
public import TopologyByExample.Theorems.PolishSpacesExamples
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
theorem fact0 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
theorem fact1 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact2 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic2 _ _ fact1 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem fact3 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic20 _ _ fact2 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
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
  propLogic20 _ _ fact7 («conditional_rule.countable-power-compact» (X := (Bool)))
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
  propLogic43 _ _ _ fact1 fact11 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact13 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic27 _ _ fact12 («conditional_rule.countable-power-connected» (X := (Bool)))
theorem fact14 : ¬(TopologyByExample.PathPreconnectedSpace Bool) :=
  propLogic7 _ _ fact12 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Bool)))
theorem fact15 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → Bool)) :=
  propLogic27 _ _ fact14 («conditional_rule.countable-power-path-connected» (X := (Bool)))
theorem fact16 : ¬(ContractibleSpace (ℕ → Bool)) :=
  propLogic6 _ _ fact15 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℕ → Bool)))
theorem fact17 : ZeroDimensionalSpace Bool :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact18 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic20 _ _ fact17 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact19 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact20 : SecondCountableTopology Bool :=
  propLogic0 _ _ fact19 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact21 : SecondCountableTopology (ℕ → Bool) :=
  propLogic20 _ _ fact20 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact22 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact23 : T2Space Bool :=
  propLogic0 _ _ fact22 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact24 : T1Space Bool :=
  propLogic2 _ _ fact23 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact25 : T1Space (ℕ → Bool) :=
  propLogic20 _ _ fact24 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact26 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact27 : TopologyByExample.BihomogeneousSpace Bool :=
  propLogic0 _ _ fact26 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Bool)))
theorem fact28 : TopologyByExample.HomogeneousSpace Bool :=
  propLogic0 _ _ fact27 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Bool)))
theorem fact29 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic0 _ _ fact28 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
theorem fact30 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic23 _ _ fact11 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact31 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic9 _ _ _ fact29 fact30 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition32 : Nonempty (ℕ → Bool) := by
  have h57 : Nonempty (ℕ → Bool) := inferInstance
  exact h57
theorem fact33 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) :=
  have _h58 : Nonempty (ℕ → Bool) := condition32
  propLogic40 _ _ _ _ _ _ fact8 fact18 fact21 fact25 fact31 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (ℕ → Bool)) (h5 := h5))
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
  propLogic50 _ _ _ _ fact38 («conditional_rule.countable-power-polish-clauses» (X := (Bool)))
theorem fact40 : TopologyByExample.HasCountableDispersionSet (ℕ → Bool) :=
  propLogic0 _ _ fact34 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℕ → Bool)))
theorem fact41 : RegularSpace Bool :=
  propLogic0 _ _ fact22 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Bool)))
theorem fact42 : RegularSpace (ℕ → Bool) :=
  propLogic20 _ _ fact41 («conditional_rule.countable-power-regular» (X := (Bool)))
theorem fact43 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic24 _ _ fact7 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
theorem fact44 : LocallyCompactSpace (ℕ → Bool) :=
  propLogic1 _ _ _ fact42 fact43 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (ℕ → Bool)))
theorem fact45 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic44 _ _ _ fact12 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
theorem fact46 : TopologicalSpace.MetrizableSpace (ℕ → Bool) :=
  propLogic20 _ _ fact22 («conditional_rule.countable-power-metrizable» (X := (Bool)))
theorem fact47 : T2Space (ℕ → Bool) :=
  propLogic20 _ _ fact23 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact48 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic24 _ _ fact7 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
theorem fact49 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → Bool)) :=
  propLogic51 _ _ _ _ _ fact47 fact4 fact48 fact0 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-groupable» (X := (ℕ → Bool)))
theorem fact50 : PerfectlyNormalSpace (ℕ → Bool) :=
  propLogic0 _ _ fact46 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → Bool)))
theorem fact51 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic2 _ _ fact1 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact52 : TotallyDisconnectedSpace Bool :=
  propLogic52 _ _ _ _ fact7 fact19 fact51 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact53 : TopologyByExample.PunctiformSpace Bool :=
  propLogic2 _ _ fact52 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (Bool)))
theorem fact54 : TopologyByExample.PunctiformSpace (ℕ → Bool) :=
  propLogic0 _ _ fact53 (fun _ ↦ «conditional_rule.countable-power-punctiform» (X := (Bool)))
theorem fact55 : ¬(TopologyByExample.RigidSpace (ℕ → Bool)) :=
  propLogic53 _ _ _ _ _ fact18 fact3 fact21 fact30 (fun _ _ _ _ ↦ «conditional_rule.zero-dim-polish-rigid-implies-discrete» (X := (ℕ → Bool)))
theorem fact56 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic23 _ _ fact11 («conditional_rule.countable-power-scattered» (X := (Bool)))
theorem fact57 : TopologicalSpace.SeparableSpace Bool :=
  propLogic0 _ _ fact20 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact58 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic20 _ _ fact57 («conditional_rule.countable-power-separable» (X := (Bool)))
theorem fact59 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → Bool)) := TopologyByExample.HomeoGroups.cantor_not_torsion
theorem fact60 : ¬(Subsingleton (ℕ → Bool)) :=
  propLogic6 _ _ fact59 (fun _ ↦ «conditional_rule.subsingleton-implies-torsion-homeomorphism-group» (X := (ℕ → Bool)))
theorem fact61 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic20 _ _ fact52 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
theorem fact62 : TopologyByExample.TotallyPathDisconnectedSpace Bool :=
  propLogic0 _ _ fact52 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Bool)))
theorem fact63 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool) :=
  propLogic20 _ _ fact62 («conditional_rule.countable-power-totally-path-disconnected» (X := (Bool)))
theorem fact64 : TopologyByExample.StronglyTwoHomogeneousSpace Bool :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (Bool)))
theorem fact65 : TotallySeparatedSpace Bool :=
  propLogic54 _ _ _ fact64 fact12 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (Bool)) (h2 := h2))
theorem fact66 : TotallySeparatedSpace (ℕ → Bool) :=
  propLogic20 _ _ fact65 («conditional_rule.countable-power-totally-separated» (X := (Bool)))
theorem fact67 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → Bool) :=
  propLogic12 _ _ _ _ fact21 fact10 fact35 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → Bool)))
theorem fact68 : TopologyByExample.ArcConnectedSpace TopologyByExample.CombSpace := TopologyByExample.CombSpace.arcConnectedSpace
theorem fact69 : CompactSpace TopologyByExample.CombSpace := TopologyByExample.CombSpace.instCompactSpace
theorem fact70 : CountablyCompactSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact69 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CombSpace)))
theorem fact71 : TopologicalSpace.MetrizableSpace TopologyByExample.CombSpace := TopologyByExample.CombSpace.metrizableSpace
theorem fact72 : RegularSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact71 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CombSpace)))
theorem fact73 : BaireSpace TopologyByExample.CombSpace :=
  propLogic1 _ _ _ fact70 fact72 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.CombSpace)))
theorem fact74 : WeaklyLocallyCompactSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact69 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CombSpace)))
theorem fact75 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CombSpace :=
  propLogic1 _ _ _ fact71 fact74 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.CombSpace)))
theorem fact76 : PerfectlyNormalSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact71 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CombSpace)))
theorem fact77 : CompletelyNormalSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact76 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CombSpace)))
theorem fact78 : TopologyByExample.FixedPointProperty TopologyByExample.CombSpace := TopologyByExample.PolishSpaces.combSpace_fixedPointProperty
theorem fact79 : PreconnectedSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact78 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.CombSpace)))
theorem fact80 : ContractibleSpace TopologyByExample.CombSpace := TopologyByExample.PolishSpaces.combSpace_contractible
theorem fact81 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.CombSpace :=
  propLogic0 _ _ fact71 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.CombSpace)))
theorem fact82 : SecondCountableTopology TopologyByExample.CombSpace :=
  propLogic4 _ _ _ fact70 fact81 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.CombSpace)))
theorem fact83 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.CombSpace) := TopologyByExample.PolishSpaces.combSpace_not_homogeneous
theorem fact84 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.CombSpace) :=
  propLogic55 _ _ _ _ _ fact79 fact82 fact73 fact83 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (TopologyByExample.CombSpace)))
theorem fact85 : SigmaCompactSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact69 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CombSpace)))
theorem fact86 : T2Space TopologyByExample.CombSpace :=
  propLogic0 _ _ fact71 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CombSpace)))
theorem fact87 : T1Space TopologyByExample.CombSpace :=
  propLogic2 _ _ fact86 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CombSpace)))
theorem fact88 : TopologyByExample.HasCountableDispersionSet TopologyByExample.CombSpace := TopologyByExample.PolishSpaces.combSpace_hasCountableDispersionSet
theorem fact89 : TopologyByExample.DimAtMostOneSpace TopologyByExample.CombSpace :=
  propLogic3 _ _ _ _ _ fact85 fact72 fact87 fact88 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.CombSpace)))
theorem fact90 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact89 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.CombSpace)))
theorem fact91 : TopologyByExample.CountableDimensionalSpace TopologyByExample.CombSpace :=
  propLogic5 _ _ _ _ fact90 fact82 fact72 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.CombSpace)))
theorem fact92 : ¬(LocallyConnectedSpace TopologyByExample.CombSpace) := TopologyByExample.CombSpace.not_locallyConnectedSpace
theorem fact93 : ¬(DiscreteTopology TopologyByExample.CombSpace) :=
  propLogic6 _ _ fact92 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.CombSpace)))
theorem fact94 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CombSpace) := TopologyByExample.PolishSpaces.combSpace_not_embeddableInRealLine
theorem fact95 : ¬(Subsingleton TopologyByExample.CombSpace) :=
  propLogic7 _ _ fact93 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.CombSpace)))
theorem fact96 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CombSpace) :=
  propLogic14 _ _ _ _ fact79 fact87 fact95 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.CombSpace)))
theorem fact97 : ¬(LocallyPathConnectedSpace TopologyByExample.CombSpace) :=
  propLogic7 _ _ fact92 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CombSpace)))
theorem fact98 : ¬(IndiscreteTopology TopologyByExample.CombSpace) :=
  propLogic6 _ _ fact97 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.CombSpace)))
theorem fact99 : TopologyByExample.KCSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact86 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.CombSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact100 : ¬(∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) := by
  have h171 : (∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) → (PreconnectedSpace TopologyByExample.CombSpace) → (LocallyConnectedSpace TopologyByExample.CombSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.CombSpace
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.CombSpace := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.CombSpace)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.CombSpace)
  have h170 : ¬(∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) := propLogic56 (PreconnectedSpace TopologyByExample.CombSpace) (∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.CombSpace) fact79 fact92 h171
  exact h170
theorem fact101 : LocallyCompactSpace TopologyByExample.CombSpace :=
  propLogic1 _ _ _ fact72 fact74 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.CombSpace)))
theorem fact102 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CombSpace) :=
  propLogic26 _ _ _ _ _ fact86 fact73 fact85 fact80 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (TopologyByExample.CombSpace)))
theorem fact103 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact68 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.CombSpace)))
theorem fact104 : ¬(TotallyDisconnectedSpace TopologyByExample.CombSpace) :=
  propLogic19 _ _ _ fact79 fact93 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CombSpace)))
theorem fact105 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.CombSpace) :=
  propLogic8 _ _ _ fact69 fact104 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (TopologyByExample.CombSpace)))
theorem fact106 : ¬(TopologyByExample.RigidSpace TopologyByExample.CombSpace) := TopologyByExample.PolishSpaces.combSpace_not_rigid
theorem fact107 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CombSpace) :=
  propLogic57 _ _ _ fact87 fact104 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.CombSpace)))
theorem fact108 : TopologicalSpace.SeparableSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact82 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CombSpace)))
theorem fact109 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CombSpace) :=
  propLogic17 _ _ _ fact103 fact95 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.CombSpace)))
theorem fact110 : ¬(TotallySeparatedSpace TopologyByExample.CombSpace) :=
  propLogic7 _ _ fact104 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CombSpace)))
theorem fact111 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.CombSpace :=
  propLogic12 _ _ _ _ fact82 fact77 fact91 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.CombSpace)))
theorem fact112 : TopologyByExample.WellFilteredSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact99 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.CombSpace)))
theorem fact113 : ¬(ZeroDimensionalSpace TopologyByExample.CombSpace) :=
  propLogic19 _ _ _ fact79 fact98 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CombSpace)))
theorem fact114 : ¬(TopologyByExample.AbelianHomeomorphismGroup (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HomeoGroups.halfOpenInterval_not_abelian
theorem fact115 : TopologyByExample.ArcConnectedSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.arcConnectedSpace_halfOpenInterval
theorem fact116 : TopologicalSpace.MetrizableSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.metrizableSpace
theorem fact117 : RegularSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact116 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact118 : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) ∧ WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.sigmaLocallyCompact
theorem fact119 : WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact118 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem fact120 : BaireSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ _ fact117 fact119 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact121 : ¬(CompactSpace (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HalfOpenInterval.not_compactSpace
theorem fact122 : TopologicalSpace.IsCompletelyMetrizableSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ _ fact116 fact119 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact123 : TopologyByExample.PathPreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact115 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact124 : PreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact123 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact125 : TopologyByExample.EmbeddableInRealLine (Set.Ico (0 : ℝ) 1) := TopologyByExample.PolishSpaces.halfOpenInterval_embeddableInRealLine
theorem fact126 : TopologyByExample.CountableDimensionalSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact125 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact127 : ¬(TopologyByExample.FixedPointProperty (Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.halfOpenInterval_not_fixedPointProperty
theorem fact128 : T2Space (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact116 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact129 : T1Space (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact128 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Set.Ico (0 : ℝ) 1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition130 : Nonempty (Set.Ico (0 : ℝ) 1) := by
  have h216 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  exact h216
theorem fact131 : ¬(Subsingleton (Set.Ico (0 : ℝ) 1)) :=
  have _h217 : Nonempty (Set.Ico (0 : ℝ) 1) := condition130
  propLogic7 _ _ fact127 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact132 : ¬(TopologyByExample.HasIsolatedPoint (Set.Ico (0 : ℝ) 1)) :=
  propLogic14 _ _ _ _ fact124 fact129 fact131 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact133 : ¬(IndiscreteTopology (Set.Ico (0 : ℝ) 1)) :=
  propLogic7 _ _ fact121 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact134 : TopologyByExample.LocallyArcConnectedSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.locallyArcConnectedSpace_halfOpenInterval
theorem fact135 : LocallyCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ _ fact117 fact119 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact136 : LocallyPathConnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact134 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact137 : LocallyConnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact136 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact138 : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact118 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem fact139 : ¬(TopologyByExample.NowhereLocallyCompactSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic16 _ _ _ _ _ fact128 fact120 fact138 fact131 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact140 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic17 _ _ _ fact123 fact131 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact141 : ¬(TopologyByExample.PunctiformSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic6 _ _ fact140 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact142 : ¬(TopologyByExample.RigidSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic7 _ _ fact114 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact143 : ¬(TopologyByExample.ScatteredSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic8 _ _ _ fact115 fact131 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact144 : SecondCountableTopology (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact125 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact145 : TopologicalSpace.SeparableSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact144 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact146 : ¬(TotallyDisconnectedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic6 _ _ fact140 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact147 : ¬(TotallySeparatedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic7 _ _ fact146 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact148 : ¬(ZeroDimensionalSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic19 _ _ _ fact124 fact133 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact149 : CompactSpace (OnePoint (ℕ)) :=
  propLogic58 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
theorem fact150 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact151 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic0 _ _ fact150 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact152 : T2Space ℕ :=
  propLogic0 _ _ fact151 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact153 : WeaklyLocallyCompactSpace ℕ :=
  propLogic0 _ _ fact150 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
theorem fact154 : RegularSpace (OnePoint (ℕ)) :=
  propLogic59 _ _ _ _ fact152 fact153 («conditional_rule.one-point-compactification-regular-iff» (X := (ℕ)))
theorem fact155 : T2Space (OnePoint (ℕ)) :=
  propLogic60 _ _ _ fact152 fact153 («conditional_rule.one-point-compactification-t2» (X := (ℕ)))
theorem fact156 : Countable ℕ :=
  have h268 : Countable ℕ := inferInstance
  let : Countable ℕ := h268
  (by
    let X := ℕ
    let h_countable := h268
    exact (inferInstance))
theorem fact157 : TopologyByExample.EmbeddableInRealLine (OnePoint (ℕ)) :=
  propLogic61 _ _ _ _ _ _ _ _ fact150 fact156 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem fact158 : SecondCountableTopology (OnePoint (ℕ)) :=
  propLogic0 _ _ fact157 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (OnePoint (ℕ))))
theorem fact159 : TopologicalSpace.MetrizableSpace (OnePoint (ℕ)) :=
  propLogic5 _ _ _ _ fact154 fact155 fact158 (fun _ _ _ ↦ «conditional_rule.regular-t2-second-countable-implies-metrizable» (X := (OnePoint (ℕ))))
theorem fact160 : WeaklyLocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic0 _ _ fact149 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint (ℕ))))
theorem fact161 : TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint (ℕ)) :=
  propLogic1 _ _ _ fact159 fact160 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (OnePoint (ℕ))))
theorem fact162 : Countable (OnePoint (ℕ)) :=
  propLogic62 _ _ fact156 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
theorem fact163 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact164 : TopologyByExample.CountableDimensionalSpace ℕ :=
  propLogic2 _ _ fact163 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ)))
theorem fact165 : TopologyByExample.CountableDimensionalSpace (OnePoint (ℕ)) :=
  propLogic63 _ _ fact164 («conditional_rule.one-point-compactification-countable-dimensional» (X := (ℕ)))
theorem fact166 : TopologyByExample.DimAtMostOneSpace ℕ :=
  propLogic2 _ _ fact163 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ)))
theorem fact167 : TopologyByExample.DimAtMostOneSpace (OnePoint (ℕ)) :=
  propLogic64 _ _ _ _ fact152 fact153 fact166 («conditional_rule.one-point-compactification-dim-at-most-one» (X := (ℕ)))
theorem fact168 : ¬(Finite ℕ) :=
  have h288 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h288
  (by
    let X := ℕ
    let h_infinite := h288
    exact (Infinite.not_finite))
theorem fact169 : ¬(CompactSpace ℕ) :=
  propLogic43 _ _ _ fact150 fact168 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact170 : ¬(DiscreteTopology (OnePoint (ℕ))) :=
  propLogic65 _ _ fact169 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
theorem fact171 : TopologyByExample.FiniteDimensionalSpace ℕ :=
  propLogic0 _ _ fact166 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ)))
theorem fact172 : TopologyByExample.FiniteDimensionalSpace (OnePoint (ℕ)) :=
  propLogic64 _ _ _ _ fact152 fact153 fact171 («conditional_rule.one-point-compactification-finite-dimensional» (X := (ℕ)))
theorem fact173 : TopologyByExample.HasCountableDispersionSet ℕ :=
  propLogic0 _ _ fact156 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (ℕ)))
theorem fact174 : TopologyByExample.HasCountableDispersionSet (OnePoint (ℕ)) :=
  propLogic66 _ _ _ _ _ _ _ _ fact173 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem fact175 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic0 _ _ fact150 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact176 : TopologyByExample.ScatteredSpace (OnePoint (ℕ)) :=
  propLogic62 _ _ fact175 («conditional_rule.one-point-compactification-scattered» (X := (ℕ)))
theorem fact177 : ¬(TopologyByExample.NowhereLocallyCompactSpace (OnePoint (ℕ))) :=
  propLogic67 _ _ _ _ _ _ _ _ («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem fact178 : TopologyByExample.HasIsolatedPoint (OnePoint (ℕ)) :=
  propLogic68 _ _ _ fact176 fact177 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-nowhere-locally-compact» (X := (OnePoint (ℕ))) (h2 := h2))
theorem fact179 : LocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic1 _ _ _ fact154 fact160 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (OnePoint (ℕ))))
theorem fact180 : T1Space ℕ :=
  propLogic2 _ _ fact152 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact181 : T1Space (OnePoint (ℕ)) :=
  propLogic62 _ _ fact180 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
theorem fact182 : TotallyDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic31 _ _ _ fact176 fact181 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (ℕ))))
theorem fact183 : ¬(LocallyConnectedSpace (OnePoint (ℕ))) :=
  propLogic30 _ _ _ fact182 fact170 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (OnePoint (ℕ))))
theorem fact184 : NormalSpace (OnePoint (ℕ)) :=
  propLogic59 _ _ _ _ fact152 fact153 («conditional_rule.one-point-compactification-normal» (X := (ℕ)))
theorem fact185 : TopologyByExample.PunctiformSpace (OnePoint (ℕ)) :=
  propLogic2 _ _ fact182 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (OnePoint (ℕ))))
theorem fact186 : ¬(TopologyByExample.RigidSpace (OnePoint (ℕ))) :=
  propLogic69 _ _ _ _ fact176 fact181 fact170 (fun _ _ _ ↦ «conditional_rule.scattered-t1-rigid-implies-discrete» (X := (OnePoint (ℕ))))
theorem fact187 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic0 _ _ fact156 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact188 : TopologicalSpace.SeparableSpace (OnePoint (ℕ)) :=
  propLogic62 _ _ fact187 («conditional_rule.one-point-compactification-separable» (X := (ℕ)))
theorem fact189 : SigmaCompactSpace (OnePoint (ℕ)) :=
  propLogic0 _ _ fact149 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (OnePoint (ℕ))))
theorem fact190 : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic31 _ _ _ fact162 fact181 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (OnePoint (ℕ))))
theorem fact191 : SecondCountableTopology ℕ :=
  propLogic0 _ _ fact163 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact192 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h337 : (DiscreteTopology ℕ) → (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) := by
      clear * -
      let X : Type _ := ℕ
      intro h1
      let : DiscreteTopology ℕ := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder)
    have h336 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := propLogic0 (DiscreteTopology ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) fact150 h337
    exact h336
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact193 : CompletelyNormalSpace ℕ := by
  first
  | infer_instance
  |
    have h338 : (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) → (CompletelyNormalSpace ℕ) := by
      clear * -
      let X : Type _ := ℕ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℕ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℕ)
    have h335 : CompletelyNormalSpace ℕ := propLogic2 (CompletelyNormalSpace ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) fact192 h338
    exact h335
theorem fact194 : TopologyByExample.WeaklyInfiniteDimensionalSpace ℕ :=
  propLogic12 _ _ _ _ fact191 fact193 fact164 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ)))
theorem fact195 : TopologyByExample.WeaklyInfiniteDimensionalSpace (OnePoint (ℕ)) :=
  propLogic70 _ _ _ _ fact152 fact153 fact194 («conditional_rule.one-point-compactification-weakly-infinite-dimensional» (X := (ℕ)))
theorem fact196 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.isCompletelyMetrizableSpace
theorem fact197 : BaireSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact196 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact198 : ¬(CompactSpace TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_compactSpace
theorem fact199 : TopologicalSpace.MetrizableSpace TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact196 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact200 : PerfectlyNormalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact199 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact201 : CompletelyNormalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact200 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact202 : ContractibleSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.contractibleSpace
theorem fact203 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact202 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact204 : PreconnectedSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact203 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact205 : SecondCountableTopology TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.secondCountableTopology
theorem fact206 : LindelofSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact205 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact207 : LocallyCompactSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.locallyCompactSpace
theorem fact208 : WeaklyLocallyCompactSpace TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact207 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact209 : SigmaCompactSpace TopologyByExample.OpenRigidDendrite :=
  propLogic4 _ _ _ fact206 fact208 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact210 : RegularSpace TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact199 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact211 : T2Space TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.t2Space
theorem fact212 : T1Space TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact211 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact213 : TopologyByExample.HasCountableDispersionSet TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.hasCountableDispersionSet
theorem fact214 : TopologyByExample.DimAtMostOneSpace TopologyByExample.OpenRigidDendrite :=
  propLogic3 _ _ _ _ _ fact209 fact210 fact212 fact213 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact215 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact214 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact216 : TopologyByExample.CountableDimensionalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic5 _ _ _ _ fact215 fact205 fact210 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact217 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_embeddableInRealLine
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact218 : ¬(∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) := by
  have h371 : (SecondCountableTopology TopologyByExample.OpenRigidDendrite) → (∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenRigidDendrite
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.OpenRigidDendrite := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite)
  have h370 : ¬(∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) (∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) (SecondCountableTopology TopologyByExample.OpenRigidDendrite) fact205 fact217 h371
  exact h370
theorem fact219 : ¬(DiscreteTopology TopologyByExample.OpenRigidDendrite) :=
  propLogic6 _ _ fact218 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact220 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition221 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h375 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h375
theorem fact222 : ¬(Subsingleton TopologyByExample.OpenRigidDendrite) :=
  have _h376 : Nonempty TopologyByExample.OpenRigidDendrite := condition221
  propLogic7 _ _ fact220 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact223 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.OpenRigidDendrite) :=
  propLogic14 _ _ _ _ fact204 fact212 fact222 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact224 : LocallyConnectedSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.locallyConnectedSpace
theorem fact225 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic26 _ _ _ _ _ fact211 fact197 fact209 fact202 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact226 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic17 _ _ _ fact203 fact222 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact227 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic6 _ _ fact226 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact228 : TopologyByExample.RigidSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.rigidSpace
theorem fact229 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic71 _ _ _ _ fact212 fact228 fact222 (fun _ _ _ ↦ «conditional_rule.scattered-t1-rigid-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact230 : TopologicalSpace.SeparableSpace TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact205 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact231 : ¬(TotallyDisconnectedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic6 _ _ fact226 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact232 : ¬(TotallySeparatedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic7 _ _ fact231 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact233 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic12 _ _ _ _ fact205 fact201 fact216 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact234 : ¬(ZeroDimensionalSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic72 _ _ _ _ fact205 fact212 fact217 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact235 : TopologyByExample.AdmitsTopologicalGroupStructure (ℝ × ℝ) := TopologyByExample.PolishSpaces.plane_admitsTopologicalGroupStructure
theorem fact236 : TopologyByExample.BihomogeneousSpace (ℝ × ℝ) :=
  propLogic0 _ _ fact235 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ × ℝ)))
theorem fact237 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition238 : Nonempty ℝ := by
  have h400 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h400
theorem fact239 : ¬(CompactSpace (ℝ × ℝ)) :=
  have _h401 : Nonempty ℝ := condition238
  have _h402 : Nonempty ℝ := condition238
  propLogic49 _ _ fact237 («conditional_rule.product-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact240 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact241 : TopologicalSpace.IsCompletelyMetrizableSpace (ℝ × ℝ) :=
  propLogic73 _ _ fact240 fact240 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact242 : TopologicalSpace.MetrizableSpace ℝ :=
  propLogic0 _ _ fact240 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (ℝ)))
theorem fact243 : TopologicalSpace.MetrizableSpace (ℝ × ℝ) :=
  propLogic73 _ _ fact242 fact242 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact244 : PerfectlyNormalSpace (ℝ × ℝ) :=
  propLogic0 _ _ fact243 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℝ × ℝ)))
theorem fact245 : CompletelyNormalSpace (ℝ × ℝ) :=
  propLogic2 _ _ fact244 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℝ × ℝ)))
theorem fact246 : TopologyByExample.CountableDenseHomogeneousSpace (ℝ × ℝ) := TopologyByExample.PolishSpaces.plane_countableDenseHomogeneous
theorem fact247 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact248 : TopologyByExample.CountableDimensionalSpace ℝ :=
  propLogic2 _ _ fact247 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℝ)))
theorem fact249 : TopologyByExample.CountableDimensionalSpace (ℝ × ℝ) :=
  propLogic73 _ _ fact248 fact248 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℝ)) (Y := (ℝ)))
theorem fact250 : ¬(TopologyByExample.DimAtMostOneSpace (ℝ × ℝ)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_plane
theorem fact251 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact252 : PreconnectedSpace ℝ :=
  propLogic2 _ _ fact251 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact253 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
theorem fact254 : ¬(Subsingleton ℝ) :=
  have _h423 : Nonempty ℝ := condition238
  propLogic7 _ _ fact253 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact255 : ¬(DiscreteTopology ℝ) :=
  propLogic56 _ _ _ fact252 fact254 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact256 : ¬(DiscreteTopology (ℝ × ℝ)) :=
  have _h426 : Nonempty ℝ := condition238
  propLogic65 _ _ fact255 («conditional_rule.product-discrete-first-factor» (X := (ℝ)) (Y := (ℝ)))
theorem fact257 : ¬(TopologyByExample.EmbeddableInRealLine (ℝ × ℝ)) := TopologyByExample.PolishSpaces.plane_not_embeddableInRealLine
theorem fact258 : TopologyByExample.FiniteDimensionalSpace (ℝ × ℝ) := TopologyByExample.PolishSpaces.plane_finiteDimensional
theorem fact259 : ¬(TopologyByExample.HasCountableDispersionSet (ℝ × ℝ)) := TopologyByExample.PolishSpaces.plane_not_hasCountableDispersionSet
theorem fact260 : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem fact261 : TopologyByExample.BihomogeneousSpace ℝ :=
  propLogic0 _ _ fact260 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ)))
theorem fact262 : TopologyByExample.HomogeneousSpace ℝ :=
  propLogic0 _ _ fact261 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ)))
theorem fact263 : ¬(TopologyByExample.HasIsolatedPoint ℝ) :=
  propLogic9 _ _ _ fact262 fact255 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℝ)))
theorem fact264 : ¬(TopologyByExample.HasIsolatedPoint (ℝ × ℝ)) :=
  propLogic49 _ _ fact263 («conditional_rule.product-has-isolated-point» (X := (ℝ)) (Y := (ℝ)))
theorem fact265 : TopologyByExample.HomogeneousSpace (ℝ × ℝ) :=
  propLogic73 _ _ fact262 fact262 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (ℝ)) (Y := (ℝ)))
theorem fact266 : LocallyCompactSpace ℝ :=
  propLogic31 _ _ _ fact252 fact247 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (ℝ)))
theorem fact267 : LocallyCompactSpace (ℝ × ℝ) :=
  propLogic73 _ _ fact266 fact266 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact268 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact269 : LocallyConnectedSpace ℝ :=
  propLogic2 _ _ fact268 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact270 : LocallyConnectedSpace (ℝ × ℝ) :=
  propLogic73 _ _ fact269 fact269 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact271 : ¬(TopologyByExample.NowhereLocallyCompactSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_nowhereLocallyCompact
theorem fact272 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ × ℝ)) :=
  propLogic47 _ _ fact271 fact271 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℝ)) (Y := (ℝ)))
theorem fact273 : ¬(TopologyByExample.PunctiformSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_punctiform
theorem fact274 : ¬(TopologyByExample.PunctiformSpace (ℝ × ℝ)) :=
  have _h449 : Nonempty ℝ := condition238
  have _h450 : Nonempty ℝ := condition238
  propLogic74 _ _ fact273 («conditional_rule.product-punctiform-reflects» (X := (ℝ)) (Y := (ℝ)))
theorem fact275 : ¬(TopologyByExample.RigidSpace ℝ) :=
  propLogic75 _ _ _ fact247 fact273 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (ℝ)) (h2 := h2))
theorem fact276 : ¬(TopologyByExample.RigidSpace (ℝ × ℝ)) :=
  have _h455 : Nonempty ℝ := condition238
  have _h456 : Nonempty ℝ := condition238
  propLogic74 _ _ fact275 («conditional_rule.product-rigid-reflects» (X := (ℝ)) (Y := (ℝ)))
theorem fact277 : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem fact278 : ¬(TopologyByExample.ScatteredSpace ℝ) :=
  propLogic8 _ _ _ fact277 fact254 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (ℝ)))
theorem fact279 : ¬(TopologyByExample.ScatteredSpace (ℝ × ℝ)) :=
  have _h461 : Nonempty ℝ := condition238
  have _h462 : Nonempty ℝ := condition238
  propLogic49 _ _ fact278 («conditional_rule.product-scattered» (X := (ℝ)) (Y := (ℝ)))
theorem fact280 : SecondCountableTopology ℝ :=
  propLogic0 _ _ fact247 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact281 : SecondCountableTopology (ℝ × ℝ) :=
  propLogic73 _ _ fact280 fact280 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact282 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic0 _ _ fact280 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (ℝ)))
theorem fact283 : TopologicalSpace.SeparableSpace (ℝ × ℝ) :=
  propLogic73 _ _ fact282 fact282 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℝ)) (Y := (ℝ)))
theorem fact284 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact285 : SigmaCompactSpace ℝ :=
  propLogic2 _ _ fact284 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact286 : SigmaCompactSpace (ℝ × ℝ) :=
  propLogic73 _ _ fact285 fact285 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact287 : ¬(TotallyDisconnectedSpace ℝ) :=
  propLogic7 _ _ fact273 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℝ)))
theorem fact288 : ¬(TotallyDisconnectedSpace (ℝ × ℝ)) :=
  have _h479 : Nonempty ℝ := condition238
  have _h480 : Nonempty ℝ := condition238
  propLogic49 _ _ fact287 («conditional_rule.product-totally-disconnected» (X := (ℝ)) (Y := (ℝ)))
theorem fact289 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ) :=
  propLogic17 _ _ _ fact251 fact254 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (ℝ)))
theorem fact290 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × ℝ)) :=
  have _h485 : Nonempty ℝ := condition238
  have _h486 : Nonempty ℝ := condition238
  propLogic49 _ _ fact289 («conditional_rule.product-totally-path-disconnected» (X := (ℝ)) (Y := (ℝ)))
theorem fact291 : ¬(TotallySeparatedSpace ℝ) :=
  propLogic7 _ _ fact287 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℝ)))
theorem fact292 : ¬(TotallySeparatedSpace (ℝ × ℝ)) :=
  have _h491 : Nonempty ℝ := condition238
  have _h492 : Nonempty ℝ := condition238
  propLogic49 _ _ fact291 («conditional_rule.product-totally-separated» (X := (ℝ)) (Y := (ℝ)))
theorem fact293 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ × ℝ) :=
  propLogic12 _ _ _ _ fact281 fact245 fact249 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℝ × ℝ)))
theorem fact294 : ¬(IndiscreteTopology ℝ) :=
  propLogic7 _ _ fact237 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact295 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic19 _ _ _ fact252 fact294 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact296 : ¬(ZeroDimensionalSpace (ℝ × ℝ)) :=
  have _h501 : Nonempty ℝ := condition238
  have _h502 : Nonempty ℝ := condition238
  propLogic49 _ _ fact295 («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition297 : Nonempty ℕ := by
  have h507 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h507
  have h506 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h507
    exact (inferInstance))
  exact h506
theorem fact298 : ¬(CompactSpace ((ℕ → Bool) × (ℕ))) :=
  have _h505 : Nonempty (ℕ → Bool) := condition32
  have _h508 : Nonempty ℕ := condition297
  propLogic33 _ _ _ fact169 («conditional_rule.product-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact299 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogic2 _ _ fact150 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
theorem fact300 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic29 _ _ _ fact3 fact299 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact301 : CompletelyNormalSpace ((ℕ → Bool) × (ℕ)) :=
  have _h515 : Nonempty ℕ := condition297
  propLogic76 _ _ _ fact150 fact10 («conditional_rule.product-with-discrete-second-factor-completely-normal» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact302 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic77 _ _ _ _ _ fact33 fact150 («conditional_rule.product-discrete-cdh» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact303 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic29 _ _ _ fact35 fact164 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact304 : LindelofSpace ℕ :=
  propLogic0 _ _ fact156 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (ℕ)))
theorem fact305 : LindelofSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic78 _ _ _ _ _ fact8 fact304 («conditional_rule.product-lindelof-compact-factor» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact306 : ZeroDimensionalSpace ℕ :=
  propLogic0 _ _ fact150 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact307 : ZeroDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic29 _ _ _ fact18 fact306 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact308 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic1 _ _ _ fact305 fact307 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := ((ℕ → Bool) × (ℕ))))
theorem fact309 : ¬(DiscreteTopology ((ℕ → Bool) × (ℕ))) :=
  have _h532 : Nonempty ℕ := condition297
  propLogic35 _ _ fact30 («conditional_rule.product-discrete-first-factor» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact310 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic0 _ _ fact308 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := ((ℕ → Bool) × (ℕ))))
theorem fact311 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (ℕ))) :=
  propLogic37 _ _ _ fact31 («conditional_rule.product-has-isolated-point» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact312 : LocallyConnectedSpace ℕ :=
  propLogic0 _ _ fact150 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact313 : LocallyCompactSpace ℕ :=
  propLogic79 _ _ _ fact312 fact163 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (ℕ)))
theorem fact314 : LocallyCompactSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic29 _ _ _ fact44 fact313 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact315 : ¬(LocallyConnectedSpace ((ℕ → Bool) × (ℕ))) :=
  have _h545 : Nonempty (ℕ → Bool) := condition32
  have _h546 : Nonempty ℕ := condition297
  propLogic37 _ _ _ fact45 («conditional_rule.product-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact316 : TopologyByExample.AdmitsTopologicalGroupStructure ℕ := TopologyByExample.PolishSpaces.nat_admitsTopologicalGroupStructure
theorem fact317 : TopologyByExample.HasIsolatedPoint ℕ :=
  propLogic80 _ _ _ fact175 fact316 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (ℕ)) (h2 := h2))
theorem fact318 : ¬(TopologyByExample.NowhereLocallyCompactSpace ℕ) :=
  propLogic81 _ _ fact317 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ)))
theorem fact319 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (ℕ))) :=
  propLogic38 _ _ _ fact49 fact318 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact320 : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (ℕ))) :=
  have _h555 : Nonempty (ℕ → Bool) := condition32
  have _h556 : Nonempty ℕ := condition297
  propLogic34 _ _ _ fact55 («conditional_rule.product-rigid-reflects» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact321 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (ℕ))) :=
  have _h559 : Nonempty (ℕ → Bool) := condition32
  have _h560 : Nonempty ℕ := condition297
  propLogic37 _ _ _ fact56 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact322 : SecondCountableTopology ((ℕ → Bool) × (ℕ)) :=
  propLogic29 _ _ _ fact21 fact191 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact323 : TopologicalSpace.SeparableSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic29 _ _ _ fact58 fact187 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact324 : SigmaCompactSpace ℕ :=
  propLogic0 _ _ fact156 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ)))
theorem fact325 : SigmaCompactSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic29 _ _ _ fact48 fact324 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact326 : T0Space ℕ :=
  propLogic0 _ _ fact175 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact327 : TotallySeparatedSpace ℕ :=
  propLogic79 _ _ _ fact306 fact326 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem fact328 : TotallyDisconnectedSpace ℕ :=
  propLogic2 _ _ fact327 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem fact329 : TotallyDisconnectedSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic29 _ _ _ fact61 fact328 (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact330 : TopologyByExample.TotallyPathDisconnectedSpace ℕ :=
  propLogic31 _ _ _ fact156 fact180 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (ℕ)))
theorem fact331 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic29 _ _ _ fact63 fact330 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact332 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic12 _ _ _ _ fact322 fact301 fact303 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (ℕ))))
theorem fact333 : ¬(SigmaCompactSpace TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_sigmaCompactSpace
theorem fact334 : ¬(CompactSpace TopologyByExample.RigidRealPower) :=
  propLogic6 _ _ fact333 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact335 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.isCompletelyMetrizableSpace
theorem fact336 : TopologicalSpace.MetrizableSpace TopologyByExample.RigidRealPower :=
  propLogic0 _ _ fact335 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RigidRealPower)))
theorem fact337 : PerfectlyNormalSpace TopologyByExample.RigidRealPower :=
  propLogic0 _ _ fact336 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RigidRealPower)))
theorem fact338 : CompletelyNormalSpace TopologyByExample.RigidRealPower :=
  propLogic2 _ _ fact337 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RigidRealPower)))
theorem fact339 : ContractibleSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.contractibleSpace
theorem fact340 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidRealPower :=
  propLogic0 _ _ fact339 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.RigidRealPower)))
theorem fact341 : PreconnectedSpace TopologyByExample.RigidRealPower :=
  propLogic2 _ _ fact340 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RigidRealPower)))
theorem fact342 : ¬(Countable TopologyByExample.RigidRealPower) :=
  propLogic6 _ _ fact333 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact343 : TopologicalSpace.SeparableSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.separableSpace
theorem fact344 : ∀ S : Set (Set TopologyByExample.RigidRealPower), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic2 _ _ fact343 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.RigidRealPower)))
theorem fact345 : TopologyByExample.RigidSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.rigidSpace
theorem fact346 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition347 : Nonempty TopologyByExample.RigidRealPower := by
  have h602 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  exact h602
theorem fact348 : ¬(Subsingleton TopologyByExample.RigidRealPower) :=
  have _h603 : Nonempty TopologyByExample.RigidRealPower := condition347
  propLogic7 _ _ fact346 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.RigidRealPower)))
theorem fact349 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidRealPower) :=
  propLogic82 _ _ _ _ fact345 fact343 fact348 (fun _ _ _ ↦ «conditional_rule.cdh-rigid-separable-implies-subsingleton» (X := (TopologyByExample.RigidRealPower)))
theorem fact350 : SecondCountableTopology TopologyByExample.RigidRealPower :=
  propLogic4 _ _ _ fact336 fact343 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RigidRealPower)))
theorem fact351 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_weaklyInfiniteDimensionalSpace
theorem fact352 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidRealPower) :=
  propLogic21 _ _ _ _ fact350 fact338 fact351 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RigidRealPower)))
theorem fact353 : RegularSpace TopologyByExample.RigidRealPower :=
  propLogic0 _ _ fact336 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RigidRealPower)))
theorem fact354 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidRealPower) :=
  propLogic22 _ _ _ _ fact350 fact353 fact352 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.RigidRealPower)))
theorem fact355 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidRealPower) :=
  propLogic6 _ _ fact354 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.RigidRealPower)))
theorem fact356 : ¬(DiscreteTopology TopologyByExample.RigidRealPower) :=
  propLogic10 _ _ _ fact344 fact342 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.RigidRealPower)) (h1 := h1))
theorem fact357 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_hasCountableDispersionSet
theorem fact358 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidRealPower) :=
  propLogic6 _ _ fact357 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.RigidRealPower)))
theorem fact359 : LindelofSpace TopologyByExample.RigidRealPower :=
  propLogic2 _ _ fact350 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.RigidRealPower)))
theorem fact360 : ¬(LocallyCompactSpace TopologyByExample.RigidRealPower) :=
  propLogic83 _ _ _ _ fact341 fact336 fact333 (fun _ _ _ ↦ «conditional_rule.connected-locally-compact-metrizable-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact361 : LocallyConnectedSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.locallyConnectedSpace
theorem fact362 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_nowhereLocallyCompactSpace
theorem fact363 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidRealPower) :=
  propLogic17 _ _ _ fact340 fact348 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.RigidRealPower)))
theorem fact364 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidRealPower) :=
  propLogic6 _ _ fact363 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.RigidRealPower)))
theorem fact365 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidRealPower) :=
  propLogic43 _ _ _ fact350 fact333 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact366 : T0Space TopologyByExample.RigidRealPower :=
  propLogic0 _ _ fact345 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (TopologyByExample.RigidRealPower)))
theorem fact367 : ¬(TotallyDisconnectedSpace TopologyByExample.RigidRealPower) :=
  propLogic7 _ _ fact357 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RigidRealPower)))
theorem fact368 : ¬(TotallySeparatedSpace TopologyByExample.RigidRealPower) :=
  propLogic7 _ _ fact367 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RigidRealPower)))
theorem fact369 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RigidRealPower) :=
  propLogic19 _ _ _ fact359 fact333 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact370 : ¬(ZeroDimensionalSpace TopologyByExample.RigidRealPower) :=
  propLogic17 _ _ _ fact366 fact368 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.RigidRealPower)))
theorem fact371 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RSWSpace := TopologyByExample.rswSpace_completelyMetrizable
theorem fact372 : TopologicalSpace.MetrizableSpace TopologyByExample.RSWSpace :=
  propLogic0 _ _ fact371 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RSWSpace)))
theorem fact373 : PerfectlyNormalSpace TopologyByExample.RSWSpace :=
  propLogic0 _ _ fact372 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RSWSpace)))
theorem fact374 : CompletelyNormalSpace TopologyByExample.RSWSpace :=
  propLogic2 _ _ fact373 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RSWSpace)))
theorem fact375 : TopologicalSpace.SeparableSpace TopologyByExample.RSWSpace := TopologyByExample.rswSpace_separable
theorem fact376 : SecondCountableTopology TopologyByExample.RSWSpace :=
  propLogic4 _ _ _ fact372 fact375 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RSWSpace)))
theorem fact377 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RSWSpace) := TopologyByExample.rswSpace_not_weaklyInfiniteDimensional
theorem fact378 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RSWSpace) :=
  propLogic21 _ _ _ _ fact376 fact374 fact377 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RSWSpace)))
theorem fact379 : RegularSpace TopologyByExample.RSWSpace :=
  propLogic0 _ _ fact372 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RSWSpace)))
theorem fact380 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RSWSpace) :=
  propLogic22 _ _ _ _ fact376 fact379 fact378 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.RSWSpace)))
theorem fact381 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RSWSpace) :=
  propLogic6 _ _ fact380 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.RSWSpace)))
theorem fact382 : TotallySeparatedSpace TopologyByExample.RSWSpace := TopologyByExample.rswSpace_totallySeparated
theorem fact383 : TotallyDisconnectedSpace TopologyByExample.RSWSpace :=
  propLogic2 _ _ fact382 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RSWSpace)))
theorem fact384 : TopologyByExample.PunctiformSpace TopologyByExample.RSWSpace :=
  propLogic2 _ _ fact383 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (TopologyByExample.RSWSpace)))
theorem fact385 : T2Space TopologyByExample.RSWSpace :=
  propLogic2 _ _ fact382 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.RSWSpace)))
theorem fact386 : T1Space TopologyByExample.RSWSpace :=
  propLogic2 _ _ fact385 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RSWSpace)))
theorem fact387 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RSWSpace :=
  propLogic0 _ _ fact383 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.RSWSpace)))
theorem fact388 : CompactSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic84 _ _ _ fact8 fact7 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact389 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic84 _ _ _ fact3 fact2 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact390 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic29 _ _ _ fact33 fact51 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact391 : TopologyByExample.ScatteredSpace Bool :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact392 : TopologyByExample.HasIsolatedPoint Bool :=
  propLogic80 _ _ _ fact391 fact26 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (Bool)) (h2 := h2))
theorem fact393 : TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic85 _ _ _ fact392 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact394 : AlexandrovDiscrete Bool :=
  propLogic2 _ _ fact6 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Bool)))
theorem fact395 : LocallyCompactSpace Bool :=
  propLogic0 _ _ fact394 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Bool)))
theorem fact396 : LocallyCompactSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic84 _ _ _ fact44 fact395 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact397 : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic37 _ _ _ fact45 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact398 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic84 _ _ _ fact58 fact57 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact399 : SigmaCompactSpace Bool :=
  propLogic0 _ _ fact7 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Bool)))
theorem fact400 : SigmaCompactSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic84 _ _ _ fact48 fact399 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (Bool)))
end TopologyByExample.Slices.PolishSpaces.Witnesses.Shared01
