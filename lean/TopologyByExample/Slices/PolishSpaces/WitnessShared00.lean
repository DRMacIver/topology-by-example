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
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.FiniteRealIntervalSums
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.RationalTangentDisc
public import TopologyByExample.Spaces.RealExtensions
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.UnitInterval
import TopologyByExample.Theorems.AlexandrovSpaces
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
public import TopologyByExample.Theorems.HomeomorphismGroupBoost
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
public import TopologyByExample.Theorems.IsolatedComposition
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
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic2
public import TopologyByExample.Theorems.PolishSpacesClassic3
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesGlue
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
public import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated shared intermediate witness facts (shard 00).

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
namespace TopologyByExample.Slices.PolishSpaces.Witnesses.Shared00
open TopologyByExample.Slices.PolishSpaces.Witnesses.Core
theorem fact0 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
theorem fact1 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact2 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem fact3 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic1 _ _ fact2 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
theorem fact4 : BaireSpace (ℕ → Bool) :=
  propLogic0 _ _ fact3 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → Bool)))
theorem fact5 : Finite Bool :=
  have h11 : Finite Bool := inferInstance
  let : Finite Bool := h11
  (by
    let X := Bool
    let h_finite := h11
    exact (inferInstance))
theorem fact6 : CompactSpace Bool :=
  propLogic0 _ _ fact5 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact7 : CompactSpace (ℕ → Bool) :=
  propLogic1 _ _ fact6 («conditional_rule.countable-power-compact» (X := (Bool)))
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
    have h14 : CompletelyNormalSpace (ℕ → Bool) := propLogic0 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact8 h15
    exact h14
theorem fact10 : ¬(Subsingleton Bool) :=
  have h19 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h19
  (by
    let X := Bool
    let h_nontrivial := h19
    exact (not_subsingleton X))
theorem fact11 : ¬(PreconnectedSpace Bool) :=
  propLogic2 _ _ _ fact1 fact10 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact12 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic3 _ _ fact11 («conditional_rule.countable-power-connected» (X := (Bool)))
theorem fact13 : ¬(TopologyByExample.PathPreconnectedSpace Bool) :=
  propLogic4 _ _ fact11 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Bool)))
theorem fact14 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → Bool)) :=
  propLogic3 _ _ fact13 («conditional_rule.countable-power-path-connected» (X := (Bool)))
theorem fact15 : ¬(ContractibleSpace (ℕ → Bool)) :=
  propLogic5 _ _ fact14 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℕ → Bool)))
theorem fact16 : ZeroDimensionalSpace Bool :=
  propLogic6 _ _ fact1 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact17 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic1 _ _ fact16 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact18 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact19 : SecondCountableTopology Bool :=
  propLogic6 _ _ fact18 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact20 : SecondCountableTopology (ℕ → Bool) :=
  propLogic1 _ _ fact19 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact21 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic6 _ _ fact1 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact22 : T2Space Bool :=
  propLogic6 _ _ fact21 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact23 : T1Space Bool :=
  propLogic0 _ _ fact22 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact24 : T1Space (ℕ → Bool) :=
  propLogic1 _ _ fact23 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact25 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact26 : TopologyByExample.BihomogeneousSpace Bool :=
  propLogic6 _ _ fact25 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Bool)))
theorem fact27 : TopologyByExample.HomogeneousSpace Bool :=
  propLogic6 _ _ fact26 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Bool)))
theorem fact28 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic6 _ _ fact27 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
theorem fact29 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic7 _ _ fact10 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact30 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic8 _ _ _ fact28 fact29 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition31 : Nonempty (ℕ → Bool) := by
  have h55 : Nonempty (ℕ → Bool) := inferInstance
  exact h55
theorem fact32 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) :=
  have _h56 : Nonempty (ℕ → Bool) := condition31
  propLogic9 _ _ _ _ _ _ fact7 fact17 fact20 fact24 fact30 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (ℕ → Bool)) (h5 := h5))
theorem fact33 : TopologyByExample.EmbeddableInRealLine (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_embeddableInRealLine
theorem fact34 : TopologyByExample.CountableDimensionalSpace (ℕ → Bool) :=
  propLogic0 _ _ fact33 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ → Bool)))
theorem fact35 : TopologyByExample.DimAtMostOneSpace (ℕ → Bool) :=
  propLogic0 _ _ fact33 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ → Bool)))
theorem fact36 : TopologyByExample.FiniteDimensionalSpace (ℕ → Bool) :=
  propLogic6 _ _ fact35 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → Bool)))
theorem fact37 : ¬(TopologyByExample.FixedPointProperty Bool) :=
  propLogic10 _ _ _ fact25 fact10 (fun _ _ ↦ «conditional_rule.admits-topological-group-structure-fixed-point-property-implies-subsingleton» (X := (Bool)))
theorem fact38 : ¬(TopologyByExample.FixedPointProperty (ℕ → Bool)) :=
  propLogic11 _ _ _ _ fact37 («conditional_rule.countable-power-polish-clauses» (X := (Bool)))
theorem fact39 : TopologyByExample.HasCountableDispersionSet (ℕ → Bool) :=
  propLogic6 _ _ fact33 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℕ → Bool)))
theorem fact40 : ¬(TopologyByExample.HomeomorphismFixedPointProperty Bool) :=
  propLogic10 _ _ _ fact1 fact10 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Bool)))
theorem fact41 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → Bool)) :=
  propLogic12 _ _ fact40 («conditional_rule.countable-power-hfpp-reflects» (X := (Bool)))
theorem fact42 : AlexandrovDiscrete Bool :=
  propLogic0 _ _ fact5 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Bool)))
theorem fact43 : LocallyCompactSpace Bool :=
  propLogic6 _ _ fact42 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Bool)))
theorem fact44 : LocallyCompactSpace (ℕ → Bool) :=
  propLogic13 _ _ _ fact43 fact6 («conditional_rule.countable-power-locally-compact» (X := (Bool)))
theorem fact45 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic14 _ _ _ fact11 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
theorem fact46 : T2Space (ℕ → Bool) :=
  propLogic1 _ _ fact22 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact47 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic15 _ _ fact6 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
theorem fact48 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → Bool)) :=
  propLogic16 _ _ _ _ _ fact46 fact4 fact47 fact0 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-groupable» (X := (ℕ → Bool)))
theorem fact49 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact50 : TotallyDisconnectedSpace Bool :=
  propLogic17 _ _ _ _ fact6 fact18 fact49 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact51 : TopologyByExample.PunctiformSpace Bool :=
  propLogic0 _ _ fact50 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (Bool)))
theorem fact52 : TopologyByExample.PunctiformSpace (ℕ → Bool) :=
  propLogic6 _ _ fact51 (fun _ ↦ «conditional_rule.countable-power-punctiform» (X := (Bool)))
theorem fact53 : RegularSpace Bool :=
  propLogic6 _ _ fact21 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Bool)))
theorem fact54 : RegularSpace (ℕ → Bool) :=
  propLogic1 _ _ fact53 («conditional_rule.countable-power-regular» (X := (Bool)))
theorem fact55 : ¬(TopologyByExample.RigidSpace (ℕ → Bool)) :=
  propLogic18 _ _ _ _ _ fact17 fact3 fact20 fact29 (fun _ _ _ _ ↦ «conditional_rule.zero-dim-polish-rigid-implies-discrete» (X := (ℕ → Bool)))
theorem fact56 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic7 _ _ fact10 («conditional_rule.countable-power-scattered» (X := (Bool)))
theorem fact57 : TopologicalSpace.SeparableSpace Bool :=
  propLogic6 _ _ fact19 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact58 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic1 _ _ fact57 («conditional_rule.countable-power-separable» (X := (Bool)))
theorem fact59 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → Bool)) := TopologyByExample.HomeoGroups.cantor_not_torsion
theorem fact60 : ¬(Subsingleton (ℕ → Bool)) :=
  propLogic5 _ _ fact59 (fun _ ↦ «conditional_rule.subsingleton-implies-torsion-homeomorphism-group» (X := (ℕ → Bool)))
theorem fact61 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic1 _ _ fact50 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
theorem fact62 : TopologyByExample.TotallyPathDisconnectedSpace Bool :=
  propLogic6 _ _ fact50 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Bool)))
theorem fact63 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool) :=
  propLogic1 _ _ fact62 («conditional_rule.countable-power-totally-path-disconnected» (X := (Bool)))
theorem fact64 : TopologyByExample.StronglyTwoHomogeneousSpace Bool :=
  propLogic6 _ _ fact1 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (Bool)))
theorem fact65 : TotallySeparatedSpace Bool :=
  propLogic19 _ _ _ fact64 fact11 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (Bool)) (h2 := h2))
theorem fact66 : TotallySeparatedSpace (ℕ → Bool) :=
  propLogic1 _ _ fact65 («conditional_rule.countable-power-totally-separated» (X := (Bool)))
theorem fact67 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → Bool) :=
  propLogic20 _ _ _ _ fact20 fact9 fact34 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → Bool)))
theorem fact68 : CompactSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact69 : CompactSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic1 _ _ fact68 («conditional_rule.countable-power-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact70 : TopologicalSpace.MetrizableSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact71 : WeaklyLocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic6 _ _ fact68 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact72 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic21 _ _ _ fact70 fact71 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact73 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic1 _ _ fact72 («conditional_rule.countable-power-completely-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact74 : TopologicalSpace.MetrizableSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic1 _ _ fact70 («conditional_rule.countable-power-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact75 : PerfectlyNormalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic6 _ _ fact74 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact76 : CompletelyNormalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic0 _ _ fact75 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact77 : SecondCountableTopology TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact78 : SecondCountableTopology (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic1 _ _ fact77 («conditional_rule.countable-power-second-countable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact79 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) := TopologyByExample.OpenProblemSpaceProperties.countablePower_pseudoArc_not_weaklyInfiniteDimensional
theorem fact80 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic22 _ _ _ _ fact78 fact76 fact79 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact81 : T2Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic6 _ _ fact70 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact82 : T2Space (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic1 _ _ fact81 («conditional_rule.countable-power-t2» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact83 : NormalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic23 _ _ _ fact69 fact82 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact84 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic2 _ _ _ fact83 fact79 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact85 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic5 _ _ fact84 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact86 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PolishSpaces.pseudoArc_not_hasCountableDispersionSet
theorem fact87 : ¬(TotallyDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic4 _ _ fact86 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact88 : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic24 _ _ _ fact87 («conditional_rule.countable-power-not-cds-of-not-td» (X := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition89 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := by
  have h157 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h157
theorem fact90 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  have _h158 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition89
  propLogic25 _ _ («conditional_rule.countable-power-nontrivial-clauses» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact91 : RegularSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic6 _ _ fact70 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact92 : LocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic21 _ _ _ fact91 fact71 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact93 : LocallyCompactSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic13 _ _ _ fact92 fact68 («conditional_rule.countable-power-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact94 : ¬(TopologyByExample.RigidSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  have _h167 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition89
  propLogic26 _ _ («conditional_rule.countable-power-nontrivial-clauses» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact95 : TopologicalSpace.SeparableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic6 _ _ fact77 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact96 : TopologicalSpace.SeparableSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic1 _ _ fact95 («conditional_rule.countable-power-separable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact97 : SigmaCompactSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic15 _ _ fact68 («conditional_rule.countable-power-sigma-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact98 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PseudoArcConstruction.totallyPathDisconnectedSpace
theorem fact99 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic1 _ _ fact98 («conditional_rule.countable-power-totally-path-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact100 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact101 : ¬(Finite ℕ) :=
  have h180 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h180
  (by
    let X := ℕ
    let h_infinite := h180
    exact (Infinite.not_finite))
theorem fact102 : ¬(TopologyByExample.AbelianHomeomorphismGroup ℕ) :=
  propLogic2 _ _ _ fact100 fact101 (fun _ _ ↦ «conditional_rule.discrete-abelian-homeo-implies-finite» (X := (ℕ)))
theorem fact103 : TopologyByExample.AdmitsTopologicalGroupStructure ℕ := TopologyByExample.PolishSpaces.nat_admitsTopologicalGroupStructure
theorem fact104 : TopologyByExample.BihomogeneousSpace ℕ :=
  propLogic6 _ _ fact103 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ)))
theorem fact105 : ¬(CompactSpace ℕ) :=
  propLogic2 _ _ _ fact100 fact101 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact106 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogic0 _ _ fact100 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
theorem fact107 : ¬(Subsingleton ℕ) :=
  propLogic4 _ _ fact101 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem fact108 : ¬(PreconnectedSpace ℕ) :=
  propLogic2 _ _ _ fact100 fact107 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
theorem fact109 : ¬(TopologyByExample.PathPreconnectedSpace ℕ) :=
  propLogic4 _ _ fact108 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℕ)))
theorem fact110 : ¬(ContractibleSpace ℕ) :=
  propLogic5 _ _ fact109 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℕ)))
theorem fact111 : LocallyConnectedSpace ℕ :=
  propLogic6 _ _ fact100 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact112 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact113 : LocallyCompactSpace ℕ :=
  propLogic27 _ _ _ fact111 fact112 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (ℕ)))
theorem fact114 : TopologyByExample.CoreCompactSpace ℕ :=
  propLogic0 _ _ fact113 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (ℕ)))
theorem fact115 : Countable ℕ :=
  have h203 : Countable ℕ := inferInstance
  let : Countable ℕ := h203
  (by
    let X := ℕ
    let h_countable := h203
    exact (inferInstance))
theorem fact116 : TopologyByExample.CountableDenseHomogeneousSpace ℕ :=
  propLogic0 _ _ fact100 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (ℕ)))
theorem fact117 : TopologyByExample.CountableDimensionalSpace ℕ :=
  propLogic6 _ _ fact115 (fun _ ↦ «conditional_rule.countable-implies-countable-dimensional» (X := (ℕ)))
theorem fact118 : TopologyByExample.DimAtMostOneSpace ℕ :=
  propLogic0 _ _ fact112 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ)))
theorem fact119 : ExtremallyDisconnected ℕ :=
  propLogic6 _ _ fact100 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (ℕ)))
theorem fact120 : TopologyByExample.FiniteDimensionalSpace ℕ :=
  propLogic6 _ _ fact118 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ)))
theorem fact121 : ¬(TopologyByExample.FixedPointProperty ℕ) :=
  propLogic28 _ _ _ fact112 fact105 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (ℕ)))
theorem fact122 : TopologyByExample.FullyT4Space ℕ :=
  propLogic6 _ _ fact100 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (ℕ)))
theorem fact123 : TopologyByExample.HasCountableDispersionSet ℕ :=
  propLogic6 _ _ fact115 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (ℕ)))
theorem fact124 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic6 _ _ fact100 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact125 : TopologyByExample.HasIsolatedPoint ℕ :=
  propLogic29 _ _ _ fact124 fact103 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (ℕ)) (h2 := h2))
theorem fact126 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ℕ) :=
  propLogic10 _ _ _ fact100 fact107 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (ℕ)))
theorem fact127 : TopologyByExample.HomogeneousSpace ℕ :=
  propLogic6 _ _ fact104 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ)))
theorem fact128 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic6 _ _ fact100 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact129 : T2Space ℕ :=
  propLogic6 _ _ fact128 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact130 : TopologyByExample.KCSpace ℕ :=
  propLogic0 _ _ fact129 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ)))
theorem fact131 : LindelofSpace ℕ :=
  propLogic6 _ _ fact115 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact132 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h237 : (DiscreteTopology ℕ) → (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) := by
      clear * -
      let X : Type _ := ℕ
      intro h1
      let : DiscreteTopology ℕ := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder)
    have h236 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := propLogic6 (DiscreteTopology ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) fact100 h237
    exact h236
theorem fact133 : NormalSpace ℕ :=
  propLogic6 _ _ fact122 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (ℕ)))
theorem fact134 : ¬(TopologyByExample.NowhereLocallyCompactSpace ℕ) :=
  propLogic30 _ _ fact125 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ)))
theorem fact135 : ZeroDimensionalSpace ℕ :=
  propLogic6 _ _ fact100 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact136 : T0Space ℕ :=
  propLogic6 _ _ fact124 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact137 : TotallySeparatedSpace ℕ :=
  propLogic27 _ _ _ fact135 fact136 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem fact138 : TotallyDisconnectedSpace ℕ :=
  propLogic0 _ _ fact137 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem fact139 : TopologyByExample.PunctiformSpace ℕ :=
  propLogic0 _ _ fact138 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℕ)))
theorem fact140 : RegularSpace ℕ :=
  propLogic6 _ _ fact128 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (ℕ)))
theorem fact141 : ¬(TopologyByExample.RigidSpace ℕ) :=
  propLogic4 _ _ fact102 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (ℕ)))
theorem fact142 : SecondCountableTopology ℕ :=
  propLogic6 _ _ fact112 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact143 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic6 _ _ fact115 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact144 : TopologyByExample.SequentiallyDiscreteSpace ℕ :=
  propLogic23 _ _ _ fact119 fact129 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (ℕ)))
theorem fact145 : SigmaCompactSpace ℕ :=
  propLogic6 _ _ fact115 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ)))
theorem fact146 : T1Space ℕ :=
  propLogic0 _ _ fact129 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact147 : TopologyByExample.TotallyPathDisconnectedSpace ℕ :=
  propLogic6 _ _ fact144 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (ℕ)))
theorem fact148 : TopologyByExample.WeaklyInfiniteDimensionalSpace ℕ :=
  propLogic31 _ _ _ fact133 fact120 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (ℕ)))
theorem fact149 : WeaklyLocallyCompactSpace ℕ :=
  propLogic6 _ _ fact100 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
theorem fact150 : ¬(LocallyCompactSpace TopologyByExample.DiscreteRationalExtension) := TopologyByExample.PolishSpaces.discreteRationalExtension_not_locallyCompact
theorem fact151 : ¬(AlexandrovDiscrete TopologyByExample.DiscreteRationalExtension) :=
  propLogic5 _ _ fact150 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact152 : ¬(SigmaCompactSpace TopologyByExample.DiscreteRationalExtension) := TopologyByExample.DiscreteRationalExtension.not_sigmaCompactSpace
theorem fact153 : ¬(CompactSpace TopologyByExample.DiscreteRationalExtension) :=
  propLogic5 _ _ fact152 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact154 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.DiscreteRationalExtension) := TopologyByExample.HomeoGroups.discreteRationalExtension_not_compactOpenHomeoGroup
theorem fact155 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.DiscreteRationalExtension := TopologyByExample.DiscreteRationalExtension.isCompletelyMetrizableSpace
theorem fact156 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DiscreteRationalExtension) := TopologyByExample.PolishSpaces.discreteRationalExtension_not_countableDenseHomogeneous
theorem fact157 : ZeroDimensionalSpace TopologyByExample.DiscreteRationalExtension := TopologyByExample.DiscreteRationalExtension.zeroDimensionalSpace
theorem fact158 : TopologyByExample.CountableDimensionalSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic0 _ _ fact157 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact159 : SecondCountableTopology TopologyByExample.DiscreteRationalExtension := TopologyByExample.DiscreteRationalExtension.secondCountableTopology
theorem fact160 : LindelofSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic0 _ _ fact159 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact161 : TopologyByExample.DimAtMostOneSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic21 _ _ _ fact160 fact157 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact162 : ¬(DiscreteTopology TopologyByExample.DiscreteRationalExtension) :=
  propLogic4 _ _ fact154 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact163 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic6 _ _ fact161 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact164 : TopologyByExample.HasIsolatedPoint TopologyByExample.DiscreteRationalExtension := TopologyByExample.PolishSpaces.discreteRationalExtension_hasIsolatedPoint
theorem fact165 : ¬(LocallyConnectedSpace TopologyByExample.DiscreteRationalExtension) :=
  propLogic32 _ _ _ fact157 fact151 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact166 : TopologicalSpace.MetrizableSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic6 _ _ fact155 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact167 : ParacompactSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic6 _ _ fact166 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact168 : T2Space TopologyByExample.DiscreteRationalExtension :=
  propLogic6 _ _ fact166 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact169 : NormalSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic21 _ _ _ fact167 fact168 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact170 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.DiscreteRationalExtension) := TopologyByExample.PolishSpaces.discreteRationalExtension_not_nowhereLocallyCompact
theorem fact171 : ¬(TopologyByExample.RigidSpace TopologyByExample.DiscreteRationalExtension) := TopologyByExample.PolishSpaces.discreteRationalExtension_not_rigid
theorem fact172 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.DiscreteRationalExtension) :=
  propLogic2 _ _ _ fact159 fact152 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact173 : TopologicalSpace.SeparableSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic6 _ _ fact159 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact174 : T1Space TopologyByExample.DiscreteRationalExtension :=
  propLogic0 _ _ fact168 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact175 : T0Space TopologyByExample.DiscreteRationalExtension :=
  propLogic0 _ _ fact174 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact176 : TotallySeparatedSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic27 _ _ _ fact157 fact175 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact177 : TotallyDisconnectedSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic0 _ _ fact176 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact178 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic31 _ _ _ fact169 fact163 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact179 : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
theorem fact180 : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
theorem fact181 : CompactSpace Unit :=
  propLogic33 _ _ _ fact179 fact180 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (Unit)))
theorem fact182 : Subsingleton Unit := inferInstance
theorem fact183 : DiscreteTopology Unit :=
  propLogic0 _ _ fact182 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Unit)))
theorem fact184 : TopologicalSpace.IsCompletelyMetrizableSpace Unit :=
  propLogic0 _ _ fact183 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Unit)))
theorem fact185 : TopologyByExample.CountableDenseHomogeneousSpace Unit :=
  propLogic0 _ _ fact183 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Unit)))
theorem fact186 : TopologyByExample.CountableDimensionalSpace Unit :=
  propLogic0 _ _ fact180 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (Unit)))
theorem fact187 : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
theorem fact188 : TopologyByExample.DimAtMostOneSpace Unit :=
  propLogic0 _ _ fact180 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (Unit)))
theorem fact189 : TopologyByExample.FiniteDimensionalSpace Unit :=
  propLogic6 _ _ fact188 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Unit)))
theorem fact190 : TopologyByExample.HasCountableDispersionSet Unit :=
  propLogic6 _ _ fact180 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition191 : Nonempty Unit := by
  have h327 : Nonempty Unit := inferInstance
  exact h327
theorem fact192 : TopologyByExample.HasIsolatedPoint Unit :=
  have _h328 : Nonempty Unit := condition191
  propLogic0 _ _ fact182 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (Unit)))
theorem fact193 : LocallyCompactSpace Unit :=
  propLogic31 _ _ _ fact187 fact181 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (Unit)))
theorem fact194 : LocallyConnectedSpace Unit :=
  propLogic6 _ _ fact187 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Unit)))
theorem fact195 : T2Space Unit :=
  propLogic6 _ _ fact187 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (Unit)))
theorem fact196 : NormalSpace Unit :=
  propLogic23 _ _ _ fact181 fact195 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (Unit)))
theorem fact197 : ¬(TopologyByExample.NowhereLocallyCompactSpace Unit) :=
  propLogic30 _ _ fact192 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (Unit)))
theorem fact198 : TopologyByExample.RigidSpace Unit := TopologyByExample.PolishSpaces.rigid_of_subsingleton
theorem fact199 : TopologyByExample.PunctiformSpace Unit :=
  propLogic34 _ _ _ fact180 fact198 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (Unit)) (h2 := h2))
theorem fact200 : SecondCountableTopology Unit :=
  propLogic6 _ _ fact180 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Unit)))
theorem fact201 : TopologicalSpace.SeparableSpace Unit :=
  propLogic6 _ _ fact200 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Unit)))
theorem fact202 : SigmaCompactSpace Unit :=
  propLogic6 _ _ fact181 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Unit)))
theorem fact203 : T1Space Unit :=
  propLogic0 _ _ fact195 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Unit)))
theorem fact204 : TotallyDisconnectedSpace Unit :=
  propLogic35 _ _ _ fact181 fact199 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (Unit)))
theorem fact205 : TopologyByExample.WeaklyInfiniteDimensionalSpace Unit :=
  propLogic31 _ _ _ fact196 fact189 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (Unit)))
theorem fact206 : CountablyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic6 _ _ fact68 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact207 : BaireSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic21 _ _ _ fact206 fact91 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact208 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PseudoArcConstruction.not_biconnected
theorem fact209 : PreconnectedSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact210 : ¬(LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PseudoArcConstruction.not_locallyConnectedSpace
theorem fact211 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic36 _ _ _ _ _ _ fact72 fact95 fact209 fact92 fact210 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact212 : TopologyByExample.DimAtMostOneSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PolishSpaces.pseudoArc_dimAtMostOne
theorem fact213 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic6 _ _ fact212 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact214 : TopologyByExample.CountableDimensionalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic37 _ _ _ _ fact213 fact77 fact91 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact215 : ¬(DiscreteTopology TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic5 _ _ fact210 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact216 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PolishSpaces.pseudoArc_not_embeddableInRealLine
theorem fact217 : TopologyByExample.FixedPointProperty TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PolishSpaces.pseudoArc_fixedPointProperty
theorem fact218 : TopologyByExample.HomogeneousSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PolishSpaces.pseudoArc_homogeneous
theorem fact219 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic8 _ _ _ fact218 fact215 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact220 : NormalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic23 _ _ _ fact68 fact81 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact221 : SigmaCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic6 _ _ fact68 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact222 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic38 _ _ _ _ _ fact81 fact207 fact221 fact217 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-fixed-point-property» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact223 : ¬(Subsingleton TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic4 _ _ fact208 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact224 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic39 _ _ _ fact98 fact223 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact225 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic10 _ _ _ fact68 fact87 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact226 : ¬(TopologyByExample.RigidSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic10 _ _ _ fact218 fact223 (fun _ _ ↦ «conditional_rule.homogeneous-rigid-implies-subsingleton» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact227 : T1Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact98 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact228 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic40 _ _ _ fact227 fact87 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact229 : ¬(TotallySeparatedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic4 _ _ fact87 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact230 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic31 _ _ _ fact220 fact213 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact231 : ¬(ZeroDimensionalSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic41 _ _ _ _ fact77 fact227 fact216 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact232 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.RationalTangentDisc.not_weaklyLocallyCompactSpace
theorem fact233 : ¬(CompactSpace TopologyByExample.RationalTangentDisc) :=
  propLogic5 _ _ fact232 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact234 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RationalTangentDisc := TopologyByExample.RationalTangentDisc.isCompletelyMetrizableSpace
theorem fact235 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RationalTangentDisc := inferInstance
theorem fact236 : PreconnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact235 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact237 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_countableDenseHomogeneous
theorem fact238 : TopologyByExample.CountableDimensionalSpace TopologyByExample.RationalTangentDisc := TopologyByExample.PolishSpaces.rationalTangentDisc_countableDimensional
theorem fact239 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_dimAtMostOne
theorem fact240 : ¬(DiscreteTopology TopologyByExample.RationalTangentDisc) :=
  propLogic5 _ _ fact232 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact241 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_embeddableInRealLine
theorem fact242 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.RationalTangentDisc := TopologyByExample.PolishSpaces.rationalTangentDisc_finiteDimensional
theorem fact243 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_fixedPointProperty
theorem fact244 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_hasCountableDispersionSet
theorem fact245 : TopologicalSpace.MetrizableSpace TopologyByExample.RationalTangentDisc :=
  propLogic6 _ _ fact234 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact246 : T2Space TopologyByExample.RationalTangentDisc :=
  propLogic6 _ _ fact245 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact247 : T1Space TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact246 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition248 : Nonempty TopologyByExample.RationalTangentDisc := by
  have h406 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  exact h406
theorem fact249 : ¬(Subsingleton TopologyByExample.RationalTangentDisc) :=
  have _h407 : Nonempty TopologyByExample.RationalTangentDisc := condition248
  propLogic4 _ _ fact243 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact250 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RationalTangentDisc) :=
  propLogic42 _ _ _ _ fact236 fact247 fact249 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact251 : SigmaCompactSpace TopologyByExample.RationalTangentDisc := inferInstance
theorem fact252 : LindelofSpace TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact251 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact253 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RationalTangentDisc := TopologyByExample.RationalTangentDisc.locallyArcConnectedSpace
theorem fact254 : ¬(LocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_locallyCompact
theorem fact255 : LocallyPathConnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic6 _ _ fact253 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact256 : LocallyConnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact255 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact257 : ParacompactSpace TopologyByExample.RationalTangentDisc :=
  propLogic6 _ _ fact245 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact258 : NormalSpace TopologyByExample.RationalTangentDisc :=
  propLogic21 _ _ _ fact257 fact246 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact259 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_nowhereLocallyCompact
theorem fact260 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RationalTangentDisc) :=
  propLogic28 _ _ _ fact255 fact240 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact261 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RationalTangentDisc) :=
  propLogic5 _ _ fact260 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact262 : ¬(TopologyByExample.RigidSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_rigid
theorem fact263 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RationalTangentDisc) :=
  propLogic43 _ _ _ fact253 fact240 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact264 : TopologicalSpace.SeparableSpace TopologyByExample.RationalTangentDisc :=
  propLogic44 _ _ fact237 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.RationalTangentDisc)) (h1 := h1))
theorem fact265 : SecondCountableTopology TopologyByExample.RationalTangentDisc :=
  propLogic23 _ _ _ fact245 fact264 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact266 : ¬(TotallyDisconnectedSpace TopologyByExample.RationalTangentDisc) :=
  propLogic4 _ _ fact244 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact267 : ¬(TotallySeparatedSpace TopologyByExample.RationalTangentDisc) :=
  propLogic4 _ _ fact266 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact268 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RationalTangentDisc :=
  propLogic31 _ _ _ fact258 fact242 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact269 : ¬(ZeroDimensionalSpace TopologyByExample.RationalTangentDisc) :=
  propLogic43 _ _ _ fact252 fact239 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact270 : TopologyByExample.RigidSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.rigidSpace
theorem fact271 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RigidRealPower :=
  propLogic0 _ _ fact270 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.RigidRealPower)))
theorem fact272 : ¬(SigmaCompactSpace TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_sigmaCompactSpace
theorem fact273 : ¬(CompactSpace TopologyByExample.RigidRealPower) :=
  propLogic5 _ _ fact272 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact274 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.isCompletelyMetrizableSpace
theorem fact275 : TopologicalSpace.MetrizableSpace TopologyByExample.RigidRealPower :=
  propLogic6 _ _ fact274 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RigidRealPower)))
theorem fact276 : PerfectlyNormalSpace TopologyByExample.RigidRealPower :=
  propLogic6 _ _ fact275 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RigidRealPower)))
theorem fact277 : CompletelyNormalSpace TopologyByExample.RigidRealPower :=
  propLogic0 _ _ fact276 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RigidRealPower)))
theorem fact278 : ContractibleSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.contractibleSpace
theorem fact279 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidRealPower :=
  propLogic6 _ _ fact278 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.RigidRealPower)))
theorem fact280 : PreconnectedSpace TopologyByExample.RigidRealPower :=
  propLogic0 _ _ fact279 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RigidRealPower)))
theorem fact281 : ¬(Countable TopologyByExample.RigidRealPower) :=
  propLogic5 _ _ fact272 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact282 : TopologicalSpace.SeparableSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.separableSpace
theorem fact283 : ∀ S : Set (Set TopologyByExample.RigidRealPower), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact282 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.RigidRealPower)))
theorem fact284 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidRealPower) :=
  propLogic45 _ _ _ _ fact282 fact271 fact281 (fun _ _ _ ↦ «conditional_rule.separable-cdh-abelian-implies-countable» (X := (TopologyByExample.RigidRealPower)))
theorem fact285 : SecondCountableTopology TopologyByExample.RigidRealPower :=
  propLogic23 _ _ _ fact275 fact282 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RigidRealPower)))
theorem fact286 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_weaklyInfiniteDimensionalSpace
theorem fact287 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidRealPower) :=
  propLogic22 _ _ _ _ fact285 fact277 fact286 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RigidRealPower)))
theorem fact288 : ParacompactSpace TopologyByExample.RigidRealPower :=
  propLogic6 _ _ fact275 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.RigidRealPower)))
theorem fact289 : T2Space TopologyByExample.RigidRealPower :=
  propLogic6 _ _ fact275 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RigidRealPower)))
theorem fact290 : NormalSpace TopologyByExample.RigidRealPower :=
  propLogic21 _ _ _ fact288 fact289 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.RigidRealPower)))
theorem fact291 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidRealPower) :=
  propLogic2 _ _ _ fact290 fact286 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RigidRealPower)))
theorem fact292 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidRealPower) :=
  propLogic5 _ _ fact291 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.RigidRealPower)))
theorem fact293 : ¬(DiscreteTopology TopologyByExample.RigidRealPower) :=
  propLogic43 _ _ _ fact283 fact281 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.RigidRealPower)) (h1 := h1))
theorem fact294 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_hasCountableDispersionSet
theorem fact295 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidRealPower) :=
  propLogic5 _ _ fact294 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.RigidRealPower)))
theorem fact296 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_fixedPointProperty
theorem fact297 : ¬(LocallyCompactSpace TopologyByExample.RigidRealPower) :=
  propLogic46 _ _ _ _ fact280 fact275 fact272 (fun _ _ _ ↦ «conditional_rule.connected-locally-compact-metrizable-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact298 : LocallyConnectedSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.locallyConnectedSpace
theorem fact299 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_nowhereLocallyCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition300 : Nonempty TopologyByExample.RigidRealPower := by
  have h481 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  exact h481
theorem fact301 : ¬(Subsingleton TopologyByExample.RigidRealPower) :=
  have _h482 : Nonempty TopologyByExample.RigidRealPower := condition300
  propLogic4 _ _ fact296 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.RigidRealPower)))
theorem fact302 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidRealPower) :=
  propLogic47 _ _ _ fact279 fact301 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.RigidRealPower)))
theorem fact303 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidRealPower) :=
  propLogic5 _ _ fact302 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.RigidRealPower)))
theorem fact304 : RegularSpace TopologyByExample.RigidRealPower :=
  propLogic6 _ _ fact275 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RigidRealPower)))
theorem fact305 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidRealPower) :=
  propLogic2 _ _ _ fact285 fact272 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact306 : T0Space TopologyByExample.RigidRealPower :=
  propLogic6 _ _ fact270 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (TopologyByExample.RigidRealPower)))
theorem fact307 : ¬(TotallyDisconnectedSpace TopologyByExample.RigidRealPower) :=
  propLogic4 _ _ fact294 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RigidRealPower)))
theorem fact308 : ¬(TotallySeparatedSpace TopologyByExample.RigidRealPower) :=
  propLogic4 _ _ fact307 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RigidRealPower)))
theorem fact309 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RigidRealPower) :=
  propLogic43 _ _ _ fact304 fact297 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact310 : ¬(ZeroDimensionalSpace TopologyByExample.RigidRealPower) :=
  propLogic47 _ _ _ fact306 fact308 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.RigidRealPower)))
theorem fact311 : ¬(CompactSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic48 _ _ _ fact105 («conditional_rule.sum-compact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact312 : RegularSpace (OnePoint (ℕ)) :=
  propLogic49 _ _ _ _ fact129 fact149 («conditional_rule.one-point-compactification-regular-iff» (X := (ℕ)))
theorem fact313 : T2Space (OnePoint (ℕ)) :=
  propLogic50 _ _ _ fact129 fact149 («conditional_rule.one-point-compactification-t2» (X := (ℕ)))
theorem fact314 : TopologyByExample.EmbeddableInRealLine (OnePoint (ℕ)) :=
  propLogic51 _ _ _ _ _ _ _ _ fact100 fact115 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem fact315 : SecondCountableTopology (OnePoint (ℕ)) :=
  propLogic6 _ _ fact314 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (OnePoint (ℕ))))
theorem fact316 : TopologicalSpace.MetrizableSpace (OnePoint (ℕ)) :=
  propLogic37 _ _ _ _ fact312 fact313 fact315 (fun _ _ _ ↦ «conditional_rule.regular-t2-second-countable-implies-metrizable» (X := (OnePoint (ℕ))))
theorem fact317 : CompactSpace (OnePoint (ℕ)) :=
  propLogic52 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
theorem fact318 : WeaklyLocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic6 _ _ fact317 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint (ℕ))))
theorem fact319 : TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint (ℕ)) :=
  propLogic21 _ _ _ fact316 fact318 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (OnePoint (ℕ))))
theorem fact320 : TopologicalSpace.IsCompletelyMetrizableSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic53 _ _ _ fact319 fact106 («conditional_rule.sum-completely-metrizable» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact321 : TopologyByExample.CountableDimensionalSpace (OnePoint (ℕ)) :=
  propLogic54 _ _ fact117 («conditional_rule.one-point-compactification-countable-dimensional» (X := (ℕ)))
theorem fact322 : TopologyByExample.CountableDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic53 _ _ _ fact321 fact117 («conditional_rule.sum-countable-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact323 : TopologyByExample.DimAtMostOneSpace (OnePoint (ℕ)) :=
  propLogic55 _ _ _ _ fact129 fact149 fact118 («conditional_rule.one-point-compactification-dim-at-most-one» (X := (ℕ)))
theorem fact324 : TopologyByExample.DimAtMostOneSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic53 _ _ _ fact323 fact118 («conditional_rule.sum-dim-at-most-one» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact325 : ¬(DiscreteTopology (OnePoint (ℕ))) :=
  propLogic12 _ _ fact105 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
theorem fact326 : ¬(DiscreteTopology ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic56 _ _ _ fact325 («conditional_rule.sum-discrete» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact327 : TopologyByExample.EmbeddableInRealLine ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic53 _ _ _ fact314 fact112 («conditional_rule.sum-embeddable-in-real-line» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact328 : TopologyByExample.FiniteDimensionalSpace (OnePoint (ℕ)) :=
  propLogic55 _ _ _ _ fact129 fact149 fact120 («conditional_rule.one-point-compactification-finite-dimensional» (X := (ℕ)))
theorem fact329 : TopologyByExample.FiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic53 _ _ _ fact328 fact120 («conditional_rule.sum-finite-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact330 : TopologyByExample.HasCountableDispersionSet (OnePoint (ℕ)) :=
  propLogic57 _ _ _ _ _ _ _ _ fact123 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem fact331 : TopologyByExample.HasCountableDispersionSet ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic53 _ _ _ fact330 fact123 («conditional_rule.sum-has-countable-dispersion-set» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact332 : TopologyByExample.HasIsolatedPoint ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic58 _ _ _ fact125 («conditional_rule.sum-has-isolated-point-clauses» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact333 : ZeroDimensionalSpace (OnePoint (ℕ)) :=
  propLogic59 _ _ _ fact135 fact149 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (ℕ)))
theorem fact334 : ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic53 _ _ _ fact333 fact135 («conditional_rule.sum-zero-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact335 : SecondCountableTopology ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic53 _ _ _ fact315 fact142 («conditional_rule.sum-second-countable» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact336 : T1Space (OnePoint (ℕ)) :=
  propLogic60 _ _ fact146 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
theorem fact337 : T1Space ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic53 _ _ _ fact336 fact146 («conditional_rule.sum-t1» (X := (OnePoint (ℕ))) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact338 : ∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h555 : (ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ))) → (SecondCountableTopology ((OnePoint (ℕ)) ⊕ (ℕ))) → (T1Space ((OnePoint (ℕ)) ⊕ (ℕ))) → (∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder) := by
      clear * -
      let X : Type _ := (OnePoint (ℕ)) ⊕ (ℕ)
      intro h1 h2 h3
      let : ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) := h1
      let : SecondCountableTopology ((OnePoint (ℕ)) ⊕ (ℕ)) := h2
      let : T1Space ((OnePoint (ℕ)) ⊕ (ℕ)) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder)
    have h544 : ∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder := propLogic61 (∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder) (SecondCountableTopology ((OnePoint (ℕ)) ⊕ (ℕ))) (T1Space ((OnePoint (ℕ)) ⊕ (ℕ))) (ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ))) fact334 fact335 fact337 h555
    exact h544
theorem fact339 : TopologyByExample.SoberSpace (OnePoint (ℕ)) :=
  propLogic62 _ _ _ _ _ _ _ _ _ _ fact129 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℕ)))
theorem fact340 : TopologyByExample.CoreCompactSpace (OnePoint (ℕ)) :=
  propLogic63 _ _ _ _ fact130 fact114 («conditional_rule.one-point-compactification-core-compact» (X := (ℕ)))
theorem fact341 : LocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic27 _ _ _ fact339 fact340 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (OnePoint (ℕ))))
theorem fact342 : LocallyCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic53 _ _ _ fact341 fact113 («conditional_rule.sum-locally-compact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact343 : TopologyByExample.ScatteredSpace (OnePoint (ℕ)) :=
  propLogic60 _ _ fact124 («conditional_rule.one-point-compactification-scattered» (X := (ℕ)))
theorem fact344 : TotallyDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic35 _ _ _ fact343 fact336 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (ℕ))))
theorem fact345 : ¬(LocallyConnectedSpace (OnePoint (ℕ))) :=
  propLogic32 _ _ _ fact344 fact325 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (OnePoint (ℕ))))
theorem fact346 : ¬(LocallyConnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic56 _ _ _ fact345 («conditional_rule.sum-locally-connected» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact347 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic48 _ _ _ fact134 («conditional_rule.sum-nowhere-locally-compact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact348 : TopologyByExample.PunctiformSpace (OnePoint (ℕ)) :=
  propLogic0 _ _ fact344 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (OnePoint (ℕ))))
theorem fact349 : TopologyByExample.PunctiformSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic53 _ _ _ fact348 fact139 («conditional_rule.sum-punctiform» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact350 : TopologyByExample.ScatteredSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic53 _ _ _ fact343 fact124 («conditional_rule.sum-scattered» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact351 : TopologicalSpace.SeparableSpace (OnePoint (ℕ)) :=
  propLogic60 _ _ fact143 («conditional_rule.one-point-compactification-separable» (X := (ℕ)))
theorem fact352 : TopologicalSpace.SeparableSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic53 _ _ _ fact351 fact143 («conditional_rule.sum-separable» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact353 : SigmaCompactSpace (OnePoint (ℕ)) :=
  propLogic6 _ _ fact317 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (OnePoint (ℕ))))
theorem fact354 : SigmaCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic53 _ _ _ fact353 fact145 («conditional_rule.sum-sigma-compact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact355 : TotallyDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic53 _ _ _ fact344 fact138 («conditional_rule.sum-totally-disconnected» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact356 : Countable (OnePoint (ℕ)) :=
  propLogic60 _ _ fact115 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
theorem fact357 : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic35 _ _ _ fact356 fact336 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (OnePoint (ℕ))))
theorem fact358 : TopologyByExample.TotallyPathDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic53 _ _ _ fact357 fact147 («conditional_rule.sum-totally-path-disconnected» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact359 : T0Space (OnePoint (ℕ)) :=
  propLogic60 _ _ fact136 («conditional_rule.one-point-compactification-t0» (X := (ℕ)))
theorem fact360 : TotallySeparatedSpace (OnePoint (ℕ)) :=
  propLogic27 _ _ _ fact333 fact359 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (OnePoint (ℕ))))
theorem fact361 : TotallySeparatedSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic53 _ _ _ fact360 fact137 («conditional_rule.sum-totally-separated» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact362 : TopologyByExample.WeaklyInfiniteDimensionalSpace (OnePoint (ℕ)) :=
  propLogic64 _ _ _ _ fact129 fact149 fact148 («conditional_rule.one-point-compactification-weakly-infinite-dimensional» (X := (ℕ)))
theorem fact363 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic53 _ _ _ fact362 fact148 («conditional_rule.sum-weakly-infinite-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition364 : Nonempty ℕ := by
  have h610 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h610
  have h609 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h610
    exact (inferInstance))
  exact h609
theorem fact365 : ¬(CompactSpace ((ℕ → Bool) × (ℕ))) :=
  have _h608 : Nonempty (ℕ → Bool) := condition31
  have _h611 : Nonempty ℕ := condition364
  propLogic65 _ _ _ fact105 («conditional_rule.product-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact366 : ¬(CompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic56 _ _ _ fact365 («conditional_rule.sum-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact367 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic33 _ _ _ fact3 fact106 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact368 : TopologicalSpace.IsCompletelyMetrizableSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic53 _ _ _ fact367 fact72 («conditional_rule.sum-completely-metrizable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact369 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (ℕ))) :=
  propLogic66 _ _ _ fact30 («conditional_rule.product-has-isolated-point» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact370 : ¬(TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic67 _ _ _ fact369 fact219 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact371 : LocallyCompactSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic33 _ _ _ fact44 fact113 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact372 : LocallyCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic53 _ _ _ fact371 fact92 («conditional_rule.sum-locally-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact373 : SecondCountableTopology ((ℕ → Bool) × (ℕ)) :=
  propLogic33 _ _ _ fact20 fact142 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact374 : SecondCountableTopology (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic53 _ _ _ fact373 fact77 («conditional_rule.sum-second-countable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact375 : TopologicalSpace.SeparableSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic33 _ _ _ fact58 fact143 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact376 : TopologicalSpace.SeparableSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic53 _ _ _ fact375 fact95 («conditional_rule.sum-separable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact377 : SigmaCompactSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic33 _ _ _ fact47 fact145 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact378 : SigmaCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic53 _ _ _ fact377 fact221 («conditional_rule.sum-sigma-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact379 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic33 _ _ _ fact63 fact147 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact380 : TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic53 _ _ _ fact379 fact98 («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact381 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
theorem fact382 : CompactSpace (unitInterval ⊕ unitInterval) :=
  propLogic68 _ _ fact381 fact381 («conditional_rule.sum-compact» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact383 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
theorem fact384 : WeaklyLocallyCompactSpace unitInterval :=
  propLogic6 _ _ fact381 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (unitInterval)))
theorem fact385 : TopologicalSpace.IsCompletelyMetrizableSpace unitInterval :=
  propLogic21 _ _ _ fact383 fact384 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (unitInterval)))
theorem fact386 : TopologicalSpace.IsCompletelyMetrizableSpace (unitInterval ⊕ unitInterval) :=
  propLogic68 _ _ fact385 fact385 («conditional_rule.sum-completely-metrizable» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact387 : TopologyByExample.EmbeddableInRealLine unitInterval := TopologyByExample.PolishSpaces.unitInterval_embeddableInRealLine
theorem fact388 : TopologyByExample.CountableDimensionalSpace unitInterval :=
  propLogic0 _ _ fact387 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (unitInterval)))
theorem fact389 : TopologyByExample.CountableDimensionalSpace (unitInterval ⊕ unitInterval) :=
  propLogic68 _ _ fact388 fact388 («conditional_rule.sum-countable-dimensional» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact390 : TopologyByExample.DimAtMostOneSpace unitInterval := TopologyByExample.PolishSpaces.unitInterval_dimAtMostOne
theorem fact391 : TopologyByExample.DimAtMostOneSpace (unitInterval ⊕ unitInterval) :=
  propLogic68 _ _ fact390 fact390 («conditional_rule.sum-dim-at-most-one» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact392 : TopologyByExample.EmbeddableInRealLine (unitInterval ⊕ unitInterval) :=
  propLogic68 _ _ fact387 fact387 («conditional_rule.sum-embeddable-in-real-line» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact393 : TopologyByExample.FiniteDimensionalSpace unitInterval :=
  propLogic6 _ _ fact390 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (unitInterval)))
theorem fact394 : TopologyByExample.FiniteDimensionalSpace (unitInterval ⊕ unitInterval) :=
  propLogic68 _ _ fact393 fact393 («conditional_rule.sum-finite-dimensional» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact395 : TopologyByExample.HasCountableDispersionSet unitInterval :=
  propLogic6 _ _ fact387 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (unitInterval)))
theorem fact396 : TopologyByExample.HasCountableDispersionSet (unitInterval ⊕ unitInterval) :=
  propLogic68 _ _ fact395 fact395 («conditional_rule.sum-has-countable-dispersion-set» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact397 : TopologyByExample.FixedPointProperty unitInterval := TopologyByExample.PolishSpaces.unitInterval_fixedPointProperty
theorem fact398 : PreconnectedSpace unitInterval :=
  propLogic0 _ _ fact397 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (unitInterval)))
theorem fact399 : T2Space unitInterval :=
  propLogic6 _ _ fact383 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
theorem fact400 : T1Space unitInterval :=
  propLogic0 _ _ fact399 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (unitInterval)))
theorem fact401 : ¬(TopologyByExample.AbelianHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_abelian
theorem fact402 : ¬(Subsingleton unitInterval) :=
  propLogic4 _ _ fact401 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (unitInterval)))
theorem fact403 : ¬(TopologyByExample.HasIsolatedPoint unitInterval) :=
  propLogic42 _ _ _ _ fact398 fact400 fact402 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (unitInterval)))
theorem fact404 : ¬(TopologyByExample.HasIsolatedPoint (unitInterval ⊕ unitInterval)) :=
  propLogic69 _ _ fact403 fact403 («conditional_rule.sum-has-isolated-point-clauses» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact405 : ∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder := TopologyByExample.CompactHausdorff.unitInterval_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact406 : ∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h679 : (((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder))) := by
      clear * -
      let X : Type _ := unitInterval
      let Y : Type _ := unitInterval
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)))
    have h678 : ∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder := propLogic70 (CompactSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) fact381 fact381 fact405 fact405 h679
    exact h678
theorem fact407 : TopologyByExample.CWComplexSpace unitInterval := TopologyByExample.CWManifolds.unitInterval_cwComplexSpace
theorem fact408 : LocallyCompactSpace unitInterval :=
  propLogic31 _ _ _ fact407 fact381 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (unitInterval)))
theorem fact409 : LocallyCompactSpace (unitInterval ⊕ unitInterval) :=
  propLogic68 _ _ fact408 fact408 («conditional_rule.sum-locally-compact» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact410 : LocallyConnectedSpace unitInterval :=
  propLogic6 _ _ fact407 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (unitInterval)))
theorem fact411 : LocallyConnectedSpace (unitInterval ⊕ unitInterval) :=
  propLogic68 _ _ fact410 fact410 («conditional_rule.sum-locally-connected» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact412 : ¬(TopologyByExample.HomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_homogeneous
theorem fact413 : ¬(TopologyByExample.OpenOrbitsSpace unitInterval) :=
  propLogic47 _ _ _ fact398 fact412 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (unitInterval)))
theorem fact414 : ¬(TopologyByExample.OpenOrbitsSpace (unitInterval ⊕ unitInterval)) :=
  propLogic71 _ _ fact413 («conditional_rule.sum-open-orbits» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact415 : ¬(TopologyByExample.PunctiformSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_punctiform
theorem fact416 : ¬(TopologyByExample.PunctiformSpace (unitInterval ⊕ unitInterval)) :=
  propLogic71 _ _ fact415 («conditional_rule.sum-punctiform» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact417 : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous
theorem fact418 : TopologicalSpace.SeparableSpace unitInterval :=
  propLogic44 _ _ fact417 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (unitInterval)) (h1 := h1))
theorem fact419 : TopologicalSpace.SeparableSpace (unitInterval ⊕ unitInterval) :=
  propLogic68 _ _ fact418 fact418 («conditional_rule.sum-separable» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact420 : SigmaCompactSpace unitInterval :=
  propLogic6 _ _ fact381 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (unitInterval)))
theorem fact421 : SigmaCompactSpace (unitInterval ⊕ unitInterval) :=
  propLogic68 _ _ fact420 fact420 («conditional_rule.sum-sigma-compact» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact422 : T1Space (unitInterval ⊕ unitInterval) :=
  propLogic68 _ _ fact400 fact400 («conditional_rule.sum-t1» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact423 : ¬(TotallyDisconnectedSpace unitInterval) :=
  propLogic4 _ _ fact415 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (unitInterval)))
theorem fact424 : ¬(TotallyDisconnectedSpace (unitInterval ⊕ unitInterval)) :=
  propLogic71 _ _ fact423 («conditional_rule.sum-totally-disconnected» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact425 : TopologyByExample.LocallyArcConnectedSpace unitInterval := TopologyByExample.locallyArcConnectedSpace_unitInterval
theorem fact426 : LocallyPathConnectedSpace unitInterval :=
  propLogic6 _ _ fact425 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (unitInterval)))
theorem fact427 : ¬(DiscreteTopology unitInterval) :=
  propLogic4 _ _ fact417 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (unitInterval)))
theorem fact428 : ¬(TopologyByExample.TotallyPathDisconnectedSpace unitInterval) :=
  propLogic28 _ _ _ fact426 fact427 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (unitInterval)))
theorem fact429 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (unitInterval ⊕ unitInterval)) :=
  propLogic71 _ _ fact428 («conditional_rule.sum-totally-path-disconnected» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact430 : ¬(TotallySeparatedSpace unitInterval) :=
  propLogic4 _ _ fact423 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (unitInterval)))
theorem fact431 : ¬(TotallySeparatedSpace (unitInterval ⊕ unitInterval)) :=
  propLogic71 _ _ fact430 («conditional_rule.sum-totally-separated» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact432 : SecondCountableTopology unitInterval :=
  propLogic6 _ _ fact387 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact433 : CompletelyNormalSpace unitInterval := by
  first
  | infer_instance
  |
    have h725 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (CompletelyNormalSpace unitInterval) := by
      clear * -
      let X : Type _ := unitInterval
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace unitInterval)
    have h724 : CompletelyNormalSpace unitInterval := propLogic0 (CompletelyNormalSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) fact405 h725
    exact h724
theorem fact434 : TopologyByExample.WeaklyInfiniteDimensionalSpace unitInterval :=
  propLogic20 _ _ _ _ fact432 fact433 fact388 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (unitInterval)))
theorem fact435 : TopologyByExample.WeaklyInfiniteDimensionalSpace (unitInterval ⊕ unitInterval) :=
  propLogic68 _ _ fact434 fact434 («conditional_rule.sum-weakly-infinite-dimensional» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact436 : T0Space unitInterval :=
  propLogic0 _ _ fact400 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (unitInterval)))
theorem fact437 : ¬(ZeroDimensionalSpace unitInterval) :=
  propLogic47 _ _ _ fact436 fact430 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (unitInterval)))
theorem fact438 : ¬(ZeroDimensionalSpace (unitInterval ⊕ unitInterval)) :=
  propLogic71 _ _ fact437 («conditional_rule.sum-zero-dimensional» (X := (unitInterval)) (Y := (unitInterval)))
end TopologyByExample.Slices.PolishSpaces.Witnesses.Shared00
