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
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HilbertCube
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.RSWPol
public import TopologyByExample.Spaces.RationalTangentDisc
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.SuslinCantorCone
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
public import TopologyByExample.Theorems.HomeomorphismGroupBoost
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
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesClassic3
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesKeller
public import TopologyByExample.Theorems.PolishSpacesProperties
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
  propLogic3 _ _ fact1 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem fact3 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic23 _ _ fact2 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
theorem fact4 : BaireSpace (ℕ → Bool) :=
  propLogic3 _ _ fact3 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → Bool)))
theorem fact5 : Finite Bool :=
  have h11 : Finite Bool := inferInstance
  let : Finite Bool := h11
  (by
    let X := Bool
    let h_finite := h11
    exact (inferInstance))
theorem fact6 : CompactSpace Bool :=
  propLogic3 _ _ fact5 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact7 : CompactSpace (ℕ → Bool) :=
  propLogic23 _ _ fact6 («conditional_rule.countable-power-compact» (X := (Bool)))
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
    have h14 : CompletelyNormalSpace (ℕ → Bool) := propLogic3 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact8 h15
    exact h14
theorem fact10 : ¬(Subsingleton Bool) :=
  have h19 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h19
  (by
    let X := Bool
    let h_nontrivial := h19
    exact (not_subsingleton X))
theorem fact11 : ¬(PreconnectedSpace Bool) :=
  propLogic25 _ _ _ fact1 fact10 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact12 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic73 _ _ fact11 («conditional_rule.countable-power-connected» (X := (Bool)))
theorem fact13 : ¬(TopologyByExample.PathPreconnectedSpace Bool) :=
  propLogic7 _ _ fact11 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Bool)))
theorem fact14 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → Bool)) :=
  propLogic73 _ _ fact13 («conditional_rule.countable-power-path-connected» (X := (Bool)))
theorem fact15 : ¬(ContractibleSpace (ℕ → Bool)) :=
  propLogic6 _ _ fact14 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℕ → Bool)))
theorem fact16 : ZeroDimensionalSpace Bool :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact17 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic23 _ _ fact16 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact18 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact19 : SecondCountableTopology Bool :=
  propLogic0 _ _ fact18 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact20 : SecondCountableTopology (ℕ → Bool) :=
  propLogic23 _ _ fact19 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact21 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact22 : T2Space Bool :=
  propLogic0 _ _ fact21 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact23 : T1Space Bool :=
  propLogic3 _ _ fact22 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact24 : T1Space (ℕ → Bool) :=
  propLogic23 _ _ fact23 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact25 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact26 : TopologyByExample.BihomogeneousSpace Bool :=
  propLogic0 _ _ fact25 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Bool)))
theorem fact27 : TopologyByExample.HomogeneousSpace Bool :=
  propLogic0 _ _ fact26 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Bool)))
theorem fact28 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic0 _ _ fact27 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
theorem fact29 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic44 _ _ fact10 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact30 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic19 _ _ _ fact28 fact29 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition31 : Nonempty (ℕ → Bool) := by
  have h55 : Nonempty (ℕ → Bool) := inferInstance
  exact h55
theorem fact32 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) :=
  have _h56 : Nonempty (ℕ → Bool) := condition31
  propLogic62 _ _ _ _ _ _ fact7 fact17 fact20 fact24 fact30 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (ℕ → Bool)) (h5 := h5))
theorem fact33 : TopologyByExample.EmbeddableInRealLine (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_embeddableInRealLine
theorem fact34 : TopologyByExample.CountableDimensionalSpace (ℕ → Bool) :=
  propLogic3 _ _ fact33 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ → Bool)))
theorem fact35 : TopologyByExample.DimAtMostOneSpace (ℕ → Bool) :=
  propLogic3 _ _ fact33 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ → Bool)))
theorem fact36 : TopologyByExample.FiniteDimensionalSpace (ℕ → Bool) :=
  propLogic0 _ _ fact35 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → Bool)))
theorem fact37 : ¬(TopologyByExample.FixedPointProperty Bool) :=
  propLogic10 _ _ _ fact25 fact10 (fun _ _ ↦ «conditional_rule.admits-topological-group-structure-fixed-point-property-implies-subsingleton» (X := (Bool)))
theorem fact38 : ¬(TopologyByExample.FixedPointProperty (ℕ → Bool)) :=
  propLogic74 _ _ _ _ fact37 («conditional_rule.countable-power-polish-clauses» (X := (Bool)))
theorem fact39 : TopologyByExample.HasCountableDispersionSet (ℕ → Bool) :=
  propLogic0 _ _ fact33 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℕ → Bool)))
theorem fact40 : ¬(TopologyByExample.HomeomorphismFixedPointProperty Bool) :=
  propLogic10 _ _ _ fact1 fact10 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Bool)))
theorem fact41 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → Bool)) :=
  propLogic75 _ _ fact40 («conditional_rule.countable-power-hfpp-reflects» (X := (Bool)))
theorem fact42 : AlexandrovDiscrete Bool :=
  propLogic3 _ _ fact5 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Bool)))
theorem fact43 : LocallyCompactSpace Bool :=
  propLogic0 _ _ fact42 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Bool)))
theorem fact44 : LocallyCompactSpace (ℕ → Bool) :=
  propLogic28 _ _ _ fact43 fact6 («conditional_rule.countable-power-locally-compact» (X := (Bool)))
theorem fact45 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic47 _ _ _ fact11 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
theorem fact46 : T2Space (ℕ → Bool) :=
  propLogic23 _ _ fact22 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact47 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic30 _ _ fact6 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
theorem fact48 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → Bool)) :=
  propLogic49 _ _ _ _ _ fact46 fact4 fact47 fact0 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-groupable» (X := (ℕ → Bool)))
theorem fact49 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic3 _ _ fact1 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact50 : TotallyDisconnectedSpace Bool :=
  propLogic36 _ _ _ _ fact6 fact18 fact49 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact51 : TopologyByExample.PunctiformSpace Bool :=
  propLogic3 _ _ fact50 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (Bool)))
theorem fact52 : TopologyByExample.PunctiformSpace (ℕ → Bool) :=
  propLogic0 _ _ fact51 (fun _ ↦ «conditional_rule.countable-power-punctiform» (X := (Bool)))
theorem fact53 : RegularSpace Bool :=
  propLogic0 _ _ fact21 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Bool)))
theorem fact54 : RegularSpace (ℕ → Bool) :=
  propLogic23 _ _ fact53 («conditional_rule.countable-power-regular» (X := (Bool)))
theorem fact55 : ¬(TopologyByExample.RigidSpace (ℕ → Bool)) :=
  propLogic51 _ _ _ _ _ fact17 fact3 fact20 fact29 (fun _ _ _ _ ↦ «conditional_rule.zero-dim-polish-rigid-implies-discrete» (X := (ℕ → Bool)))
theorem fact56 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic44 _ _ fact10 («conditional_rule.countable-power-scattered» (X := (Bool)))
theorem fact57 : TopologicalSpace.SeparableSpace Bool :=
  propLogic0 _ _ fact19 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact58 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic23 _ _ fact57 («conditional_rule.countable-power-separable» (X := (Bool)))
theorem fact59 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → Bool)) := TopologyByExample.HomeoGroups.cantor_not_torsion
theorem fact60 : ¬(Subsingleton (ℕ → Bool)) :=
  propLogic6 _ _ fact59 (fun _ ↦ «conditional_rule.subsingleton-implies-torsion-homeomorphism-group» (X := (ℕ → Bool)))
theorem fact61 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic23 _ _ fact50 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
theorem fact62 : TopologyByExample.TotallyPathDisconnectedSpace Bool :=
  propLogic0 _ _ fact50 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Bool)))
theorem fact63 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool) :=
  propLogic23 _ _ fact62 («conditional_rule.countable-power-totally-path-disconnected» (X := (Bool)))
theorem fact64 : TopologyByExample.StronglyTwoHomogeneousSpace Bool :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (Bool)))
theorem fact65 : TotallySeparatedSpace Bool :=
  propLogic38 _ _ _ fact64 fact11 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (Bool)) (h2 := h2))
theorem fact66 : TotallySeparatedSpace (ℕ → Bool) :=
  propLogic23 _ _ fact65 («conditional_rule.countable-power-totally-separated» (X := (Bool)))
theorem fact67 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → Bool) :=
  propLogic33 _ _ _ _ fact20 fact9 fact34 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → Bool)))
theorem fact68 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact69 : ¬(Finite ℕ) :=
  have h127 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h127
  (by
    let X := ℕ
    let h_infinite := h127
    exact (Infinite.not_finite))
theorem fact70 : ¬(TopologyByExample.AbelianHomeomorphismGroup ℕ) :=
  propLogic25 _ _ _ fact68 fact69 (fun _ _ ↦ «conditional_rule.discrete-abelian-homeo-implies-finite» (X := (ℕ)))
theorem fact71 : TopologyByExample.AdmitsTopologicalGroupStructure ℕ := TopologyByExample.PolishSpaces.nat_admitsTopologicalGroupStructure
theorem fact72 : TopologyByExample.BihomogeneousSpace ℕ :=
  propLogic0 _ _ fact71 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ)))
theorem fact73 : ¬(CompactSpace ℕ) :=
  propLogic25 _ _ _ fact68 fact69 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact74 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogic3 _ _ fact68 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
theorem fact75 : ¬(Subsingleton ℕ) :=
  propLogic7 _ _ fact69 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem fact76 : ¬(PreconnectedSpace ℕ) :=
  propLogic25 _ _ _ fact68 fact75 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
theorem fact77 : ¬(TopologyByExample.PathPreconnectedSpace ℕ) :=
  propLogic7 _ _ fact76 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℕ)))
theorem fact78 : ¬(ContractibleSpace ℕ) :=
  propLogic6 _ _ fact77 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℕ)))
theorem fact79 : LocallyConnectedSpace ℕ :=
  propLogic0 _ _ fact68 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact80 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact81 : LocallyCompactSpace ℕ :=
  propLogic65 _ _ _ fact79 fact80 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (ℕ)))
theorem fact82 : TopologyByExample.CoreCompactSpace ℕ :=
  propLogic3 _ _ fact81 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (ℕ)))
theorem fact83 : Countable ℕ :=
  have h150 : Countable ℕ := inferInstance
  let : Countable ℕ := h150
  (by
    let X := ℕ
    let h_countable := h150
    exact (inferInstance))
theorem fact84 : TopologyByExample.CountableDenseHomogeneousSpace ℕ :=
  propLogic3 _ _ fact68 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (ℕ)))
theorem fact85 : TopologyByExample.CountableDimensionalSpace ℕ :=
  propLogic0 _ _ fact83 (fun _ ↦ «conditional_rule.countable-implies-countable-dimensional» (X := (ℕ)))
theorem fact86 : TopologyByExample.DimAtMostOneSpace ℕ :=
  propLogic3 _ _ fact80 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ)))
theorem fact87 : TopologyByExample.FiniteDimensionalSpace ℕ :=
  propLogic0 _ _ fact86 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ)))
theorem fact88 : ¬(TopologyByExample.FixedPointProperty ℕ) :=
  propLogic32 _ _ _ fact80 fact73 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (ℕ)))
theorem fact89 : TopologyByExample.FullyT4Space ℕ :=
  propLogic0 _ _ fact68 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (ℕ)))
theorem fact90 : TopologyByExample.HasCountableDispersionSet ℕ :=
  propLogic0 _ _ fact83 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (ℕ)))
theorem fact91 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic0 _ _ fact68 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact92 : TopologyByExample.HasIsolatedPoint ℕ :=
  propLogic34 _ _ _ fact91 fact71 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (ℕ)) (h2 := h2))
theorem fact93 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ℕ) :=
  propLogic10 _ _ _ fact68 fact75 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (ℕ)))
theorem fact94 : TopologyByExample.HomogeneousSpace ℕ :=
  propLogic0 _ _ fact72 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ)))
theorem fact95 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic0 _ _ fact68 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact96 : T2Space ℕ :=
  propLogic0 _ _ fact95 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact97 : TopologyByExample.KCSpace ℕ :=
  propLogic3 _ _ fact96 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ)))
theorem fact98 : LindelofSpace ℕ :=
  propLogic0 _ _ fact83 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact99 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h182 : (DiscreteTopology ℕ) → (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) := by
      clear * -
      let X : Type _ := ℕ
      intro h1
      let : DiscreteTopology ℕ := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder)
    have h181 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := propLogic0 (DiscreteTopology ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) fact68 h182
    exact h181
theorem fact100 : NormalSpace ℕ :=
  propLogic0 _ _ fact89 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (ℕ)))
theorem fact101 : ¬(TopologyByExample.NowhereLocallyCompactSpace ℕ) :=
  propLogic35 _ _ fact92 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ)))
theorem fact102 : ZeroDimensionalSpace ℕ :=
  propLogic0 _ _ fact68 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact103 : T0Space ℕ :=
  propLogic0 _ _ fact91 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact104 : TotallySeparatedSpace ℕ :=
  propLogic65 _ _ _ fact102 fact103 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem fact105 : TotallyDisconnectedSpace ℕ :=
  propLogic3 _ _ fact104 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem fact106 : TopologyByExample.PunctiformSpace ℕ :=
  propLogic3 _ _ fact105 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℕ)))
theorem fact107 : RegularSpace ℕ :=
  propLogic0 _ _ fact95 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (ℕ)))
theorem fact108 : ¬(TopologyByExample.RigidSpace ℕ) :=
  propLogic7 _ _ fact70 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (ℕ)))
theorem fact109 : SecondCountableTopology ℕ :=
  propLogic0 _ _ fact80 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact110 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic0 _ _ fact83 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact111 : SigmaCompactSpace ℕ :=
  propLogic0 _ _ fact83 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ)))
theorem fact112 : T1Space ℕ :=
  propLogic3 _ _ fact96 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact113 : TopologyByExample.TotallyPathDisconnectedSpace ℕ :=
  propLogic31 _ _ _ fact83 fact112 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (ℕ)))
theorem fact114 : TopologyByExample.WeaklyInfiniteDimensionalSpace ℕ :=
  propLogic17 _ _ _ fact100 fact87 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (ℕ)))
theorem fact115 : WeaklyLocallyCompactSpace ℕ :=
  propLogic0 _ _ fact68 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
theorem fact116 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
theorem fact117 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
theorem fact118 : WeaklyLocallyCompactSpace unitInterval :=
  propLogic0 _ _ fact117 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (unitInterval)))
theorem fact119 : TopologicalSpace.IsCompletelyMetrizableSpace unitInterval :=
  propLogic1 _ _ _ fact116 fact118 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (unitInterval)))
theorem fact120 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → unitInterval) :=
  propLogic23 _ _ fact119 («conditional_rule.countable-power-completely-metrizable» (X := (unitInterval)))
theorem fact121 : BaireSpace (ℕ → unitInterval) :=
  propLogic3 _ _ fact120 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → unitInterval)))
theorem fact122 : TopologyByExample.BihomogeneousSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_bihomogeneous
theorem fact123 : CompactSpace (ℕ → unitInterval) :=
  propLogic23 _ _ fact117 («conditional_rule.countable-power-compact» (X := (unitInterval)))
theorem fact124 : TopologicalSpace.MetrizableSpace (ℕ → unitInterval) :=
  propLogic23 _ _ fact116 («conditional_rule.countable-power-metrizable» (X := (unitInterval)))
theorem fact125 : PerfectlyNormalSpace (ℕ → unitInterval) :=
  propLogic0 _ _ fact124 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → unitInterval)))
theorem fact126 : CompletelyNormalSpace (ℕ → unitInterval) :=
  propLogic3 _ _ fact125 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → unitInterval)))
theorem fact127 : TopologyByExample.FixedPointProperty unitInterval := TopologyByExample.PolishSpaces.unitInterval_fixedPointProperty
theorem fact128 : PreconnectedSpace unitInterval :=
  propLogic3 _ _ fact127 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (unitInterval)))
theorem fact129 : PreconnectedSpace (ℕ → unitInterval) :=
  propLogic23 _ _ fact128 («conditional_rule.countable-power-connected» (X := (unitInterval)))
theorem fact130 : ContractibleSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_contractible
theorem fact131 : TopologyByExample.EmbeddableInRealLine unitInterval := TopologyByExample.PolishSpaces.unitInterval_embeddableInRealLine
theorem fact132 : SecondCountableTopology unitInterval :=
  propLogic0 _ _ fact131 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (unitInterval)))
theorem fact133 : SecondCountableTopology (ℕ → unitInterval) :=
  propLogic23 _ _ fact132 («conditional_rule.countable-power-second-countable» (X := (unitInterval)))
theorem fact134 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.not_weaklyInfiniteDimensionalSpace_hilbertCube
theorem fact135 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → unitInterval)) :=
  propLogic24 _ _ _ _ fact133 fact126 fact134 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → unitInterval)))
theorem fact136 : T2Space unitInterval :=
  propLogic0 _ _ fact116 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
theorem fact137 : T2Space (ℕ → unitInterval) :=
  propLogic23 _ _ fact136 («conditional_rule.countable-power-t2» (X := (unitInterval)))
theorem fact138 : NormalSpace (ℕ → unitInterval) :=
  propLogic13 _ _ _ fact123 fact137 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (ℕ → unitInterval)))
theorem fact139 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → unitInterval)) :=
  propLogic25 _ _ _ fact138 fact134 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (ℕ → unitInterval)))
theorem fact140 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → unitInterval)) :=
  propLogic6 _ _ fact139 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → unitInterval)))
theorem fact141 : ¬(TopologyByExample.AbelianHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_abelian
theorem fact142 : ¬(Subsingleton unitInterval) :=
  propLogic7 _ _ fact141 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (unitInterval)))
theorem fact143 : ¬(DiscreteTopology (ℕ → unitInterval)) :=
  propLogic44 _ _ fact142 («conditional_rule.countable-power-discrete» (X := (unitInterval)))
theorem fact144 : ¬(TopologyByExample.EmbeddableInRealLine (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_embeddableInRealLine
theorem fact145 : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_hasCountableDispersionSet
theorem fact146 : TopologyByExample.HomogeneousSpace (ℕ → unitInterval) :=
  propLogic0 _ _ fact122 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ → unitInterval)))
theorem fact147 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → unitInterval)) :=
  propLogic19 _ _ _ fact146 fact143 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → unitInterval)))
theorem fact148 : ¬(∃ o : LinearOrder (ℕ → unitInterval), @OrderTopology (ℕ → unitInterval) _ o.toPreorder) := TopologyByExample.CompactHausdorff.hilbertCube_not_linearlyOrderable
theorem fact149 : TopologyByExample.CWComplexSpace unitInterval := TopologyByExample.CWManifolds.unitInterval_cwComplexSpace
theorem fact150 : LocallyCompactSpace unitInterval :=
  propLogic17 _ _ _ fact149 fact117 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (unitInterval)))
theorem fact151 : LocallyCompactSpace (ℕ → unitInterval) :=
  propLogic28 _ _ _ fact150 fact117 («conditional_rule.countable-power-locally-compact» (X := (unitInterval)))
theorem fact152 : LocallyConnectedSpace unitInterval :=
  propLogic0 _ _ fact149 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (unitInterval)))
theorem fact153 : LocallyConnectedSpace (ℕ → unitInterval) :=
  propLogic28 _ _ _ fact152 fact128 («conditional_rule.countable-power-locally-connected» (X := (unitInterval)))
theorem fact154 : SigmaCompactSpace (ℕ → unitInterval) :=
  propLogic30 _ _ fact117 («conditional_rule.countable-power-sigma-compact» (X := (unitInterval)))
theorem fact155 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → unitInterval)) :=
  propLogic76 _ _ _ _ _ fact137 fact121 fact154 fact130 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (ℕ → unitInterval)))
theorem fact156 : TopologyByExample.ArcConnectedSpace unitInterval := TopologyByExample.arcConnectedSpace_unitInterval
theorem fact157 : TopologyByExample.PathPreconnectedSpace unitInterval :=
  propLogic0 _ _ fact156 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (unitInterval)))
theorem fact158 : TopologyByExample.PathPreconnectedSpace (ℕ → unitInterval) :=
  propLogic23 _ _ fact157 («conditional_rule.countable-power-path-connected» (X := (unitInterval)))
theorem fact159 : TopologyByExample.LocallyArcConnectedSpace unitInterval := TopologyByExample.locallyArcConnectedSpace_unitInterval
theorem fact160 : LocallyPathConnectedSpace unitInterval :=
  propLogic0 _ _ fact159 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (unitInterval)))
theorem fact161 : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous
theorem fact162 : ¬(DiscreteTopology unitInterval) :=
  propLogic7 _ _ fact161 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (unitInterval)))
theorem fact163 : ¬(TopologyByExample.TotallyPathDisconnectedSpace unitInterval) :=
  propLogic32 _ _ _ fact160 fact162 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (unitInterval)))
theorem fact164 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic73 _ _ fact163 («conditional_rule.countable-power-totally-path-disconnected» (X := (unitInterval)))
theorem fact165 : ¬(TopologyByExample.PunctiformSpace (ℕ → unitInterval)) :=
  propLogic6 _ _ fact164 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (ℕ → unitInterval)))
theorem fact166 : ¬(TopologyByExample.RigidSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_rigid
theorem fact167 : ¬(TopologyByExample.ScatteredSpace (ℕ → unitInterval)) :=
  propLogic44 _ _ fact142 («conditional_rule.countable-power-scattered» (X := (unitInterval)))
theorem fact168 : TopologicalSpace.SeparableSpace unitInterval :=
  propLogic53 _ _ fact161 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (unitInterval)) (h1 := h1))
theorem fact169 : TopologicalSpace.SeparableSpace (ℕ → unitInterval) :=
  propLogic23 _ _ fact168 («conditional_rule.countable-power-separable» (X := (unitInterval)))
theorem fact170 : ¬(Subsingleton (ℕ → unitInterval)) :=
  propLogic7 _ _ fact143 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (ℕ → unitInterval)))
theorem fact171 : T1Space unitInterval :=
  propLogic3 _ _ fact136 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (unitInterval)))
theorem fact172 : T1Space (ℕ → unitInterval) :=
  propLogic23 _ _ fact171 («conditional_rule.countable-power-t1» (X := (unitInterval)))
theorem fact173 : ¬(TopologyByExample.PunctiformSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_punctiform
theorem fact174 : ¬(TotallyDisconnectedSpace unitInterval) :=
  propLogic7 _ _ fact173 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (unitInterval)))
theorem fact175 : ¬(TotallyDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic73 _ _ fact174 («conditional_rule.countable-power-totally-disconnected» (X := (unitInterval)))
theorem fact176 : ¬(TotallySeparatedSpace unitInterval) :=
  propLogic7 _ _ fact174 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (unitInterval)))
theorem fact177 : ¬(TotallySeparatedSpace (ℕ → unitInterval)) :=
  propLogic73 _ _ fact176 («conditional_rule.countable-power-totally-separated» (X := (unitInterval)))
theorem fact178 : T0Space unitInterval :=
  propLogic3 _ _ fact171 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (unitInterval)))
theorem fact179 : ¬(ZeroDimensionalSpace unitInterval) :=
  propLogic15 _ _ _ fact178 fact176 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (unitInterval)))
theorem fact180 : ¬(ZeroDimensionalSpace (ℕ → unitInterval)) :=
  propLogic73 _ _ fact179 («conditional_rule.countable-power-zero-dimensional» (X := (unitInterval)))
theorem fact181 : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
theorem fact182 : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
theorem fact183 : CompactSpace Unit :=
  propLogic40 _ _ _ fact181 fact182 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (Unit)))
theorem fact184 : Subsingleton Unit := inferInstance
theorem fact185 : DiscreteTopology Unit :=
  propLogic3 _ _ fact184 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Unit)))
theorem fact186 : TopologicalSpace.IsCompletelyMetrizableSpace Unit :=
  propLogic3 _ _ fact185 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Unit)))
theorem fact187 : TopologyByExample.CountableDenseHomogeneousSpace Unit :=
  propLogic3 _ _ fact185 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Unit)))
theorem fact188 : TopologyByExample.CountableDimensionalSpace Unit :=
  propLogic3 _ _ fact182 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (Unit)))
theorem fact189 : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
theorem fact190 : TopologyByExample.DimAtMostOneSpace Unit :=
  propLogic3 _ _ fact182 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (Unit)))
theorem fact191 : TopologyByExample.FiniteDimensionalSpace Unit :=
  propLogic0 _ _ fact190 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Unit)))
theorem fact192 : TopologyByExample.HasCountableDispersionSet Unit :=
  propLogic0 _ _ fact182 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition193 : Nonempty Unit := by
  have h328 : Nonempty Unit := inferInstance
  exact h328
theorem fact194 : TopologyByExample.HasIsolatedPoint Unit :=
  have _h329 : Nonempty Unit := condition193
  propLogic3 _ _ fact184 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (Unit)))
theorem fact195 : LocallyCompactSpace Unit :=
  propLogic17 _ _ _ fact189 fact183 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (Unit)))
theorem fact196 : LocallyConnectedSpace Unit :=
  propLogic0 _ _ fact189 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Unit)))
theorem fact197 : T2Space Unit :=
  propLogic0 _ _ fact189 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (Unit)))
theorem fact198 : NormalSpace Unit :=
  propLogic13 _ _ _ fact183 fact197 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (Unit)))
theorem fact199 : ¬(TopologyByExample.NowhereLocallyCompactSpace Unit) :=
  propLogic35 _ _ fact194 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (Unit)))
theorem fact200 : TopologyByExample.RigidSpace Unit := TopologyByExample.PolishSpaces.rigid_of_subsingleton
theorem fact201 : TopologyByExample.PunctiformSpace Unit :=
  propLogic77 _ _ _ fact182 fact200 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (Unit)) (h2 := h2))
theorem fact202 : SecondCountableTopology Unit :=
  propLogic0 _ _ fact182 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Unit)))
theorem fact203 : TopologicalSpace.SeparableSpace Unit :=
  propLogic0 _ _ fact202 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Unit)))
theorem fact204 : SigmaCompactSpace Unit :=
  propLogic0 _ _ fact183 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Unit)))
theorem fact205 : T1Space Unit :=
  propLogic3 _ _ fact197 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Unit)))
theorem fact206 : TotallyDisconnectedSpace Unit :=
  propLogic31 _ _ _ fact183 fact201 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (Unit)))
theorem fact207 : TopologyByExample.WeaklyInfiniteDimensionalSpace Unit :=
  propLogic17 _ _ _ fact198 fact191 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (Unit)))
theorem fact208 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.isCompletelyMetrizableSpace
theorem fact209 : BaireSpace TopologyByExample.OpenRigidDendrite :=
  propLogic3 _ _ fact208 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact210 : ¬(CompactSpace TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_compactSpace
theorem fact211 : ContractibleSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.contractibleSpace
theorem fact212 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact211 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact213 : PreconnectedSpace TopologyByExample.OpenRigidDendrite :=
  propLogic3 _ _ fact212 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact214 : SecondCountableTopology TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.secondCountableTopology
theorem fact215 : LindelofSpace TopologyByExample.OpenRigidDendrite :=
  propLogic3 _ _ fact214 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact216 : LocallyCompactSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.locallyCompactSpace
theorem fact217 : WeaklyLocallyCompactSpace TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact216 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact218 : SigmaCompactSpace TopologyByExample.OpenRigidDendrite :=
  propLogic13 _ _ _ fact215 fact217 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact219 : TopologicalSpace.MetrizableSpace TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact208 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact220 : RegularSpace TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact219 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact221 : T2Space TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.t2Space
theorem fact222 : T1Space TopologyByExample.OpenRigidDendrite :=
  propLogic3 _ _ fact221 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact223 : TopologyByExample.HasCountableDispersionSet TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.hasCountableDispersionSet
theorem fact224 : TopologyByExample.DimAtMostOneSpace TopologyByExample.OpenRigidDendrite :=
  propLogic4 _ _ _ _ _ fact218 fact220 fact222 fact223 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact225 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact224 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact226 : TopologyByExample.CountableDimensionalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic5 _ _ _ _ fact225 fact214 fact220 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact227 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_embeddableInRealLine
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact228 : ¬(∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) := by
  have h381 : (SecondCountableTopology TopologyByExample.OpenRigidDendrite) → (∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenRigidDendrite
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.OpenRigidDendrite := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite)
  have h380 : ¬(∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) := propLogic19 (TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) (∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) (SecondCountableTopology TopologyByExample.OpenRigidDendrite) fact214 fact227 h381
  exact h380
theorem fact229 : ¬(DiscreteTopology TopologyByExample.OpenRigidDendrite) :=
  propLogic6 _ _ fact228 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact230 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition231 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h385 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h385
theorem fact232 : ¬(Subsingleton TopologyByExample.OpenRigidDendrite) :=
  have _h386 : Nonempty TopologyByExample.OpenRigidDendrite := condition231
  propLogic7 _ _ fact230 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact233 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.OpenRigidDendrite) :=
  propLogic8 _ _ _ _ fact213 fact222 fact232 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact234 : LocallyConnectedSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.locallyConnectedSpace
theorem fact235 : ParacompactSpace TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact219 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact236 : NormalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic1 _ _ _ fact235 fact221 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact237 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic76 _ _ _ _ _ fact221 fact209 fact218 fact211 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact238 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic15 _ _ _ fact212 fact232 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact239 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic6 _ _ fact238 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact240 : TopologyByExample.RigidSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.rigidSpace
theorem fact241 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic78 _ _ _ _ fact222 fact240 fact232 (fun _ _ _ ↦ «conditional_rule.scattered-t1-rigid-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact242 : TopologicalSpace.SeparableSpace TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact214 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact243 : ¬(TotallyDisconnectedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic6 _ _ fact238 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact244 : ¬(TotallySeparatedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic7 _ _ fact243 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact245 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic17 _ _ _ fact236 fact225 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact246 : ¬(ZeroDimensionalSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic18 _ _ _ _ fact214 fact222 fact227 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact247 : CompactSpace TopologyByExample.PolCompactum := TopologyByExample.polCompactum_compact
theorem fact248 : TopologicalSpace.MetrizableSpace TopologyByExample.PolCompactum := TopologyByExample.polCompactum_metrizable
theorem fact249 : WeaklyLocallyCompactSpace TopologyByExample.PolCompactum :=
  propLogic0 _ _ fact247 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PolCompactum)))
theorem fact250 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PolCompactum :=
  propLogic1 _ _ _ fact248 fact249 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.PolCompactum)))
theorem fact251 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.PolCompactum) := TopologyByExample.polCompactum_not_countableDenseHomogeneous
theorem fact252 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.PolCompactum) := TopologyByExample.polCompactum_not_countableDimensional
theorem fact253 : TopologicalSpace.SeparableSpace TopologyByExample.PolCompactum :=
  propLogic53 _ _ fact251 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.PolCompactum)) (h1 := h1))
theorem fact254 : SecondCountableTopology TopologyByExample.PolCompactum :=
  propLogic13 _ _ _ fact248 fact253 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.PolCompactum)))
theorem fact255 : RegularSpace TopologyByExample.PolCompactum :=
  propLogic0 _ _ fact248 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PolCompactum)))
theorem fact256 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.PolCompactum) :=
  propLogic79 _ _ _ _ fact254 fact255 fact252 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.PolCompactum)))
theorem fact257 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.PolCompactum) :=
  propLogic6 _ _ fact256 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.PolCompactum)))
theorem fact258 : SigmaCompactSpace TopologyByExample.PolCompactum :=
  propLogic0 _ _ fact247 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.PolCompactum)))
theorem fact259 : T2Space TopologyByExample.PolCompactum :=
  propLogic0 _ _ fact248 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.PolCompactum)))
theorem fact260 : T1Space TopologyByExample.PolCompactum :=
  propLogic3 _ _ fact259 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.PolCompactum)))
theorem fact261 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.PolCompactum) :=
  propLogic80 _ _ _ _ _ fact258 fact255 fact260 fact257 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.PolCompactum)))
theorem fact262 : TopologyByExample.HasIsolatedPoint TopologyByExample.PolCompactum := TopologyByExample.polCompactum_hasIsolatedPoint
theorem fact263 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.PolCompactum := TopologyByExample.polCompactum_weaklyInfiniteDimensional
theorem fact264 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RationalTangentDisc := TopologyByExample.RationalTangentDisc.isCompletelyMetrizableSpace
theorem fact265 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic40 _ _ _ fact120 fact264 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact266 : BaireSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic3 _ _ fact265 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))))
theorem fact267 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.RationalTangentDisc.not_weaklyLocallyCompactSpace
theorem fact268 : ¬(CompactSpace TopologyByExample.RationalTangentDisc) :=
  propLogic6 _ _ fact267 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition269 : Nonempty (ℕ → unitInterval) := by
  have h440 : Nonempty (ℕ → unitInterval) := inferInstance
  exact h440
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition270 : Nonempty TopologyByExample.RationalTangentDisc := by
  have h442 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  exact h442
theorem fact271 : ¬(CompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h441 : Nonempty (ℕ → unitInterval) := condition269
  have _h443 : Nonempty TopologyByExample.RationalTangentDisc := condition270
  propLogic39 _ _ _ fact268 («conditional_rule.product-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact272 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RationalTangentDisc := inferInstance
theorem fact273 : PreconnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic3 _ _ fact272 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact274 : PreconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic40 _ _ _ fact129 fact273 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact275 : ¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h450 : Nonempty (ℕ → unitInterval) := condition269
  have _h451 : Nonempty TopologyByExample.RationalTangentDisc := condition270
  propLogic52 _ _ _ fact135 («conditional_rule.product-countable-dimensional-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact276 : ¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h454 : Nonempty (ℕ → unitInterval) := condition269
  have _h455 : Nonempty TopologyByExample.RationalTangentDisc := condition270
  propLogic52 _ _ _ fact140 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact277 : ¬(DiscreteTopology ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h458 : Nonempty TopologyByExample.RationalTangentDisc := condition270
  propLogic45 _ _ fact143 («conditional_rule.product-discrete-first-factor» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact278 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RationalTangentDisc := TopologyByExample.RationalTangentDisc.locallyArcConnectedSpace
theorem fact279 : LocallyPathConnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact278 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact280 : ¬(DiscreteTopology TopologyByExample.RationalTangentDisc) :=
  propLogic6 _ _ fact267 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact281 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RationalTangentDisc) :=
  propLogic32 _ _ _ fact279 fact280 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact282 : ¬(TopologyByExample.EmbeddableInRealLine ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h467 : Nonempty (ℕ → unitInterval) := condition269
  have _h468 : Nonempty TopologyByExample.RationalTangentDisc := condition270
  propLogic81 _ _ _ fact164 fact281 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact283 : ¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h471 : Nonempty (ℕ → unitInterval) := condition269
  have _h472 : Nonempty TopologyByExample.RationalTangentDisc := condition270
  propLogic52 _ _ _ fact139 («conditional_rule.product-finite-dimensional-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact284 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_fixedPointProperty
theorem fact285 : ¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  propLogic41 _ _ _ fact284 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact286 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  propLogic46 _ _ _ fact147 («conditional_rule.product-has-isolated-point» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact287 : ¬(LocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_locallyCompact
theorem fact288 : ¬(LocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h479 : Nonempty (ℕ → unitInterval) := condition269
  have _h480 : Nonempty TopologyByExample.RationalTangentDisc := condition270
  propLogic41 _ _ _ fact287 («conditional_rule.product-locally-compact-factors» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact289 : LocallyConnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic3 _ _ fact279 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact290 : LocallyConnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic40 _ _ _ fact153 fact289 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact291 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_nowhereLocallyCompact
theorem fact292 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  propLogic50 _ _ _ fact155 fact291 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact293 : TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic40 _ _ _ fact158 fact272 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact294 : ¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h491 : Nonempty (ℕ → unitInterval) := condition269
  have _h492 : Nonempty TopologyByExample.RationalTangentDisc := condition270
  propLogic52 _ _ _ fact165 («conditional_rule.product-punctiform-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact295 : ¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h495 : Nonempty (ℕ → unitInterval) := condition269
  have _h496 : Nonempty TopologyByExample.RationalTangentDisc := condition270
  propLogic52 _ _ _ fact166 («conditional_rule.product-rigid-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact296 : ¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h499 : Nonempty (ℕ → unitInterval) := condition269
  have _h500 : Nonempty TopologyByExample.RationalTangentDisc := condition270
  propLogic46 _ _ _ fact167 («conditional_rule.product-scattered» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact297 : TopologicalSpace.MetrizableSpace TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact264 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact298 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_countableDenseHomogeneous
theorem fact299 : TopologicalSpace.SeparableSpace TopologyByExample.RationalTangentDisc :=
  propLogic53 _ _ fact298 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.RationalTangentDisc)) (h1 := h1))
theorem fact300 : SecondCountableTopology TopologyByExample.RationalTangentDisc :=
  propLogic13 _ _ _ fact297 fact299 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact301 : SecondCountableTopology ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic40 _ _ _ fact133 fact300 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact302 : TopologicalSpace.SeparableSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic40 _ _ _ fact169 fact299 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact303 : SigmaCompactSpace TopologyByExample.RationalTangentDisc := inferInstance
theorem fact304 : SigmaCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic40 _ _ _ fact154 fact303 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact305 : ¬(Subsingleton ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  propLogic7 _ _ fact277 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))))
theorem fact306 : T2Space TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact297 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact307 : T1Space TopologyByExample.RationalTangentDisc :=
  propLogic3 _ _ fact306 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact308 : T1Space ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic40 _ _ _ fact172 fact307 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact309 : T2Space ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic40 _ _ _ fact137 fact306 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact310 : ¬(TotallyDisconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h525 : Nonempty (ℕ → unitInterval) := condition269
  have _h526 : Nonempty TopologyByExample.RationalTangentDisc := condition270
  propLogic46 _ _ _ fact175 («conditional_rule.product-totally-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact311 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h529 : Nonempty (ℕ → unitInterval) := condition269
  have _h530 : Nonempty TopologyByExample.RationalTangentDisc := condition270
  propLogic46 _ _ _ fact164 («conditional_rule.product-totally-path-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact312 : ¬(TotallySeparatedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h533 : Nonempty (ℕ → unitInterval) := condition269
  have _h534 : Nonempty TopologyByExample.RationalTangentDisc := condition270
  propLogic46 _ _ _ fact177 («conditional_rule.product-totally-separated» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact313 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h537 : Nonempty (ℕ → unitInterval) := condition269
  have _h538 : Nonempty TopologyByExample.RationalTangentDisc := condition270
  propLogic52 _ _ _ fact134 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact314 : ¬(WeaklyLocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h541 : Nonempty (ℕ → unitInterval) := condition269
  have _h542 : Nonempty TopologyByExample.RationalTangentDisc := condition270
  propLogic39 _ _ _ fact267 («conditional_rule.product-weakly-locally-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact315 : ¬(ZeroDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h545 : Nonempty (ℕ → unitInterval) := condition269
  have _h546 : Nonempty TopologyByExample.RationalTangentDisc := condition270
  propLogic46 _ _ _ fact180 («conditional_rule.product-zero-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact316 : TopologyByExample.RigidSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.rigidSpace
theorem fact317 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RigidRealPower :=
  propLogic3 _ _ fact316 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.RigidRealPower)))
theorem fact318 : ¬(SigmaCompactSpace TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_sigmaCompactSpace
theorem fact319 : ¬(CompactSpace TopologyByExample.RigidRealPower) :=
  propLogic6 _ _ fact318 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact320 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.isCompletelyMetrizableSpace
theorem fact321 : TopologicalSpace.MetrizableSpace TopologyByExample.RigidRealPower :=
  propLogic0 _ _ fact320 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RigidRealPower)))
theorem fact322 : PerfectlyNormalSpace TopologyByExample.RigidRealPower :=
  propLogic0 _ _ fact321 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RigidRealPower)))
theorem fact323 : CompletelyNormalSpace TopologyByExample.RigidRealPower :=
  propLogic3 _ _ fact322 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RigidRealPower)))
theorem fact324 : ContractibleSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.contractibleSpace
theorem fact325 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidRealPower :=
  propLogic0 _ _ fact324 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.RigidRealPower)))
theorem fact326 : PreconnectedSpace TopologyByExample.RigidRealPower :=
  propLogic3 _ _ fact325 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RigidRealPower)))
theorem fact327 : ¬(Countable TopologyByExample.RigidRealPower) :=
  propLogic6 _ _ fact318 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact328 : TopologicalSpace.SeparableSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.separableSpace
theorem fact329 : ∀ S : Set (Set TopologyByExample.RigidRealPower), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 _ _ fact328 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.RigidRealPower)))
theorem fact330 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidRealPower) :=
  propLogic82 _ _ _ _ fact328 fact317 fact327 (fun _ _ _ ↦ «conditional_rule.separable-cdh-abelian-implies-countable» (X := (TopologyByExample.RigidRealPower)))
theorem fact331 : SecondCountableTopology TopologyByExample.RigidRealPower :=
  propLogic13 _ _ _ fact321 fact328 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RigidRealPower)))
theorem fact332 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_weaklyInfiniteDimensionalSpace
theorem fact333 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidRealPower) :=
  propLogic24 _ _ _ _ fact331 fact323 fact332 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RigidRealPower)))
theorem fact334 : ParacompactSpace TopologyByExample.RigidRealPower :=
  propLogic0 _ _ fact321 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.RigidRealPower)))
theorem fact335 : T2Space TopologyByExample.RigidRealPower :=
  propLogic0 _ _ fact321 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RigidRealPower)))
theorem fact336 : NormalSpace TopologyByExample.RigidRealPower :=
  propLogic1 _ _ _ fact334 fact335 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.RigidRealPower)))
theorem fact337 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidRealPower) :=
  propLogic25 _ _ _ fact336 fact332 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RigidRealPower)))
theorem fact338 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidRealPower) :=
  propLogic6 _ _ fact337 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.RigidRealPower)))
theorem fact339 : ¬(DiscreteTopology TopologyByExample.RigidRealPower) :=
  propLogic20 _ _ _ fact329 fact327 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.RigidRealPower)) (h1 := h1))
theorem fact340 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_hasCountableDispersionSet
theorem fact341 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidRealPower) :=
  propLogic6 _ _ fact340 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.RigidRealPower)))
theorem fact342 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_fixedPointProperty
theorem fact343 : LindelofSpace TopologyByExample.RigidRealPower :=
  propLogic3 _ _ fact331 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.RigidRealPower)))
theorem fact344 : ¬(LocallyCompactSpace TopologyByExample.RigidRealPower) :=
  propLogic83 _ _ _ _ fact326 fact321 fact318 (fun _ _ _ ↦ «conditional_rule.connected-locally-compact-metrizable-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact345 : LocallyConnectedSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.locallyConnectedSpace
theorem fact346 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_nowhereLocallyCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition347 : Nonempty TopologyByExample.RigidRealPower := by
  have h593 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  exact h593
theorem fact348 : ¬(Subsingleton TopologyByExample.RigidRealPower) :=
  have _h594 : Nonempty TopologyByExample.RigidRealPower := condition347
  propLogic7 _ _ fact342 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.RigidRealPower)))
theorem fact349 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidRealPower) :=
  propLogic15 _ _ _ fact325 fact348 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.RigidRealPower)))
theorem fact350 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidRealPower) :=
  propLogic6 _ _ fact349 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.RigidRealPower)))
theorem fact351 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidRealPower) :=
  propLogic25 _ _ _ fact331 fact318 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact352 : T0Space TopologyByExample.RigidRealPower :=
  propLogic0 _ _ fact316 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (TopologyByExample.RigidRealPower)))
theorem fact353 : ¬(TotallyDisconnectedSpace TopologyByExample.RigidRealPower) :=
  propLogic7 _ _ fact340 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RigidRealPower)))
theorem fact354 : ¬(TotallySeparatedSpace TopologyByExample.RigidRealPower) :=
  propLogic7 _ _ fact353 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RigidRealPower)))
theorem fact355 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RigidRealPower) :=
  propLogic9 _ _ _ fact343 fact318 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact356 : ¬(ZeroDimensionalSpace TopologyByExample.RigidRealPower) :=
  propLogic15 _ _ _ fact352 fact354 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.RigidRealPower)))
theorem fact357 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RSWSpace := TopologyByExample.rswSpace_completelyMetrizable
theorem fact358 : TopologicalSpace.MetrizableSpace TopologyByExample.RSWSpace :=
  propLogic0 _ _ fact357 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RSWSpace)))
theorem fact359 : PerfectlyNormalSpace TopologyByExample.RSWSpace :=
  propLogic0 _ _ fact358 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RSWSpace)))
theorem fact360 : CompletelyNormalSpace TopologyByExample.RSWSpace :=
  propLogic3 _ _ fact359 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RSWSpace)))
theorem fact361 : TopologicalSpace.SeparableSpace TopologyByExample.RSWSpace := TopologyByExample.rswSpace_separable
theorem fact362 : SecondCountableTopology TopologyByExample.RSWSpace :=
  propLogic13 _ _ _ fact358 fact361 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RSWSpace)))
theorem fact363 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RSWSpace) := TopologyByExample.rswSpace_not_weaklyInfiniteDimensional
theorem fact364 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RSWSpace) :=
  propLogic24 _ _ _ _ fact362 fact360 fact363 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RSWSpace)))
theorem fact365 : ParacompactSpace TopologyByExample.RSWSpace :=
  propLogic0 _ _ fact358 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.RSWSpace)))
theorem fact366 : TotallySeparatedSpace TopologyByExample.RSWSpace := TopologyByExample.rswSpace_totallySeparated
theorem fact367 : T2Space TopologyByExample.RSWSpace :=
  propLogic3 _ _ fact366 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.RSWSpace)))
theorem fact368 : NormalSpace TopologyByExample.RSWSpace :=
  propLogic1 _ _ _ fact365 fact367 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.RSWSpace)))
theorem fact369 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RSWSpace) :=
  propLogic25 _ _ _ fact368 fact363 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RSWSpace)))
theorem fact370 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RSWSpace) :=
  propLogic6 _ _ fact369 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.RSWSpace)))
theorem fact371 : TotallyDisconnectedSpace TopologyByExample.RSWSpace :=
  propLogic3 _ _ fact366 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RSWSpace)))
theorem fact372 : TopologyByExample.HasCountableDispersionSet TopologyByExample.RSWSpace :=
  propLogic3 _ _ fact371 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RSWSpace)))
theorem fact373 : TopologyByExample.HasIsolatedPoint TopologyByExample.RSWSpace := TopologyByExample.rswSpace_hasIsolatedPoint
theorem fact374 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RSWSpace) :=
  propLogic35 _ _ fact373 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (TopologyByExample.RSWSpace)))
theorem fact375 : TopologyByExample.PunctiformSpace TopologyByExample.RSWSpace :=
  propLogic3 _ _ fact371 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (TopologyByExample.RSWSpace)))
theorem fact376 : ¬(TopologyByExample.RigidSpace TopologyByExample.RSWSpace) := TopologyByExample.rswSpace_not_rigid
theorem fact377 : T1Space TopologyByExample.RSWSpace :=
  propLogic3 _ _ fact367 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RSWSpace)))
theorem fact378 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RSWSpace :=
  propLogic0 _ _ fact371 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.RSWSpace)))
theorem fact379 : CompactSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic60 _ _ _ fact7 fact6 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact380 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic60 _ _ _ fact3 fact2 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact381 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic40 _ _ _ fact32 fact49 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact382 : TopologyByExample.ScatteredSpace Bool :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact383 : TopologyByExample.HasIsolatedPoint Bool :=
  propLogic34 _ _ _ fact382 fact25 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (Bool)) (h2 := h2))
theorem fact384 : TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic63 _ _ _ fact383 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact385 : LocallyCompactSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic60 _ _ _ fact44 fact43 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact386 : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic46 _ _ _ fact45 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact387 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic60 _ _ _ fact58 fact57 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact388 : SigmaCompactSpace Bool :=
  propLogic0 _ _ fact6 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Bool)))
theorem fact389 : SigmaCompactSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic60 _ _ _ fact47 fact388 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact390 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact391 : CompactSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic67 _ _ _ fact390 fact7 («conditional_rule.sum-compact» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact392 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem fact393 : WeaklyLocallyCompactSpace Circle :=
  propLogic0 _ _ fact390 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Circle)))
theorem fact394 : TopologicalSpace.IsCompletelyMetrizableSpace Circle :=
  propLogic1 _ _ _ fact392 fact393 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (Circle)))
theorem fact395 : TopologicalSpace.IsCompletelyMetrizableSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic67 _ _ _ fact394 fact3 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact396 : TopologyByExample.CountableDenseHomogeneousSpace Circle := TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous
theorem fact397 : TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic1 _ _ _ fact396 fact32 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact398 : TopologyByExample.DimAtMostOneSpace Circle := TopologyByExample.CWManifolds.circle_dimAtMostOne
theorem fact399 : TopologyByExample.FiniteDimensionalSpace Circle :=
  propLogic0 _ _ fact398 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Circle)))
theorem fact400 : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
theorem fact401 : TopologicalSpace.SeparableSpace Circle :=
  propLogic17 _ _ _ fact400 fact390 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (Circle)))
theorem fact402 : SecondCountableTopology Circle :=
  propLogic13 _ _ _ fact392 fact401 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (Circle)))
theorem fact403 : RegularSpace Circle :=
  propLogic0 _ _ fact392 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Circle)))
theorem fact404 : TopologyByExample.CountableDimensionalSpace Circle :=
  propLogic5 _ _ _ _ fact399 fact402 fact403 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (Circle)))
theorem fact405 : TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic67 _ _ _ fact404 fact34 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact406 : TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic67 _ _ _ fact398 fact35 («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact407 : ¬(DiscreteTopology ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic84 _ _ _ fact29 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact408 : ¬(TopologyByExample.EmbeddableInRealLine Circle) := TopologyByExample.PolishSpaces.circle_not_embeddableInRealLine
theorem fact409 : ¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic66 _ _ _ fact408 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact410 : TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic67 _ _ _ fact399 fact36 («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact411 : TopologyByExample.HasCountableDispersionSet Circle := TopologyByExample.PolishSpaces.circle_hasCountableDispersionSet
theorem fact412 : TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic67 _ _ _ fact411 fact39 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact413 : TopologyByExample.AdmitsTopologicalGroupStructure Circle := TopologyByExample.PolishSpaces.circle_admitsTopologicalGroupStructure
theorem fact414 : TopologyByExample.BihomogeneousSpace Circle :=
  propLogic0 _ _ fact413 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Circle)))
theorem fact415 : TopologyByExample.HomogeneousSpace Circle :=
  propLogic0 _ _ fact414 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Circle)))
theorem fact416 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
theorem fact417 : ¬(DiscreteTopology Circle) :=
  propLogic6 _ _ fact416 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (Circle)))
theorem fact418 : ¬(TopologyByExample.HasIsolatedPoint Circle) :=
  propLogic19 _ _ _ fact415 fact417 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (Circle)))
theorem fact419 : ¬(TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic68 _ _ _ fact418 fact30 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact420 : ¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ → Bool)), @OrderTopology ((Circle) ⊕ (ℕ → Bool)) _ o.toPreorder) :=
  propLogic85 _ _ _ _ _ fact390 fact7 fact416 («conditional_rule.sum-linearly-orderable-compact» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact421 : LocallyCompactSpace Circle :=
  propLogic17 _ _ _ fact400 fact390 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (Circle)))
theorem fact422 : LocallyCompactSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic67 _ _ _ fact421 fact44 («conditional_rule.sum-locally-compact» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact423 : ¬(LocallyConnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic84 _ _ _ fact45 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact424 : ¬(TopologyByExample.PunctiformSpace Circle) := TopologyByExample.PolishSpaces.circle_not_punctiform
theorem fact425 : ¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic66 _ _ _ fact424 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact426 : ¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic84 _ _ _ fact56 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact427 : SecondCountableTopology ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic67 _ _ _ fact402 fact20 («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact428 : TopologicalSpace.SeparableSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic67 _ _ _ fact401 fact58 («conditional_rule.sum-separable» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact429 : SigmaCompactSpace Circle :=
  propLogic0 _ _ fact390 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Circle)))
theorem fact430 : SigmaCompactSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic67 _ _ _ fact429 fact47 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact431 : T2Space Circle :=
  propLogic0 _ _ fact392 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem fact432 : T1Space Circle :=
  propLogic3 _ _ fact431 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
theorem fact433 : T1Space ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic67 _ _ _ fact432 fact24 («conditional_rule.sum-t1» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact434 : ¬(TotallyDisconnectedSpace Circle) :=
  propLogic7 _ _ fact424 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (Circle)))
theorem fact435 : ¬(TotallyDisconnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic66 _ _ _ fact434 («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact436 : TopologyByExample.EulerCharacteristicZeroSpace Circle := TopologyByExample.CWManifolds.circle_eulerCharacteristicZero
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition437 : Nonempty Circle := by
  have h738 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h738
theorem fact438 : ¬(TopologyByExample.TotallyPathDisconnectedSpace Circle) :=
  have _h739 : Nonempty Circle := condition437
  propLogic21 _ _ fact436 (fun _ ↦ «conditional_rule.nonempty-totally-path-disconnected-implies-not-euler-characteristic-zero» (X := (Circle)))
theorem fact439 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic66 _ _ _ fact438 («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact440 : ¬(TotallySeparatedSpace Circle) :=
  propLogic7 _ _ fact434 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Circle)))
theorem fact441 : ¬(TotallySeparatedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic66 _ _ _ fact440 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact442 : NormalSpace Circle :=
  propLogic13 _ _ _ fact390 fact431 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (Circle)))
theorem fact443 : TopologyByExample.WeaklyInfiniteDimensionalSpace Circle :=
  propLogic17 _ _ _ fact442 fact399 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (Circle)))
theorem fact444 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic67 _ _ _ fact443 fact67 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact445 : ¬(ZeroDimensionalSpace Circle) :=
  propLogic22 _ _ _ _ _ fact390 fact431 fact392 fact416 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (Circle)))
theorem fact446 : ¬(ZeroDimensionalSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic66 _ _ _ fact445 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
end TopologyByExample.Slices.PolishSpaces.Witnesses.Shared01
