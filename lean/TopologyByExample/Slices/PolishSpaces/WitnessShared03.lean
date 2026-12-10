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
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.FiniteRealIntervalSums
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidAttachments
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
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PolishSpacesPseudoArc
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
theorem fact0 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact1 : ¬(Finite ℕ) :=
  have h4 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h4
  (by
    let X := ℕ
    let h_infinite := h4
    exact (Infinite.not_finite))
theorem fact2 : ¬(TopologyByExample.AbelianHomeomorphismGroup ℕ) :=
  propLogic8 _ _ _ fact0 fact1 (fun _ _ ↦ «conditional_rule.discrete-abelian-homeo-implies-finite» (X := (ℕ)))
theorem fact3 : TopologyByExample.AdmitsTopologicalGroupStructure ℕ := TopologyByExample.PolishSpaces.nat_admitsTopologicalGroupStructure
theorem fact4 : TopologyByExample.BihomogeneousSpace ℕ :=
  propLogic2 _ _ fact3 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ)))
theorem fact5 : ¬(CompactSpace ℕ) :=
  propLogic8 _ _ _ fact0 fact1 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact6 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact7 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h14 : (DiscreteTopology ℕ) → (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) := by
      clear * -
      let X : Type _ := ℕ
      intro h1
      let : DiscreteTopology ℕ := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder)
    have h13 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := propLogic2 (DiscreteTopology ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) fact0 h14
    exact h13
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact8 : CompletelyNormalSpace ℕ := by
  first
  | infer_instance
  |
    have h15 : (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) → (CompletelyNormalSpace ℕ) := by
      clear * -
      let X : Type _ := ℕ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℕ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℕ)
    have h12 : CompletelyNormalSpace ℕ := propLogic0 (CompletelyNormalSpace ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) fact7 h15
    exact h12
theorem fact9 : ¬(Subsingleton ℕ) :=
  propLogic3 _ _ fact1 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem fact10 : ¬(PreconnectedSpace ℕ) :=
  propLogic8 _ _ _ fact0 fact9 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
theorem fact11 : ¬(TopologyByExample.PathPreconnectedSpace ℕ) :=
  propLogic3 _ _ fact10 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℕ)))
theorem fact12 : ¬(ContractibleSpace ℕ) :=
  propLogic1 _ _ fact11 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℕ)))
theorem fact13 : Countable ℕ :=
  have h25 : Countable ℕ := inferInstance
  let : Countable ℕ := h25
  (by
    let X := ℕ
    let h_countable := h25
    exact (inferInstance))
theorem fact14 : TopologyByExample.CountableDenseHomogeneousSpace ℕ :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (ℕ)))
theorem fact15 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact16 : TopologyByExample.CountableDimensionalSpace ℕ :=
  propLogic0 _ _ fact15 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ)))
theorem fact17 : TopologyByExample.DimAtMostOneSpace ℕ :=
  propLogic0 _ _ fact15 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ)))
theorem fact18 : TopologyByExample.FiniteDimensionalSpace ℕ :=
  propLogic2 _ _ fact17 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ)))
theorem fact19 : ¬(TopologyByExample.FixedPointProperty ℕ) :=
  propLogic5 _ _ _ fact15 fact5 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (ℕ)))
theorem fact20 : TopologyByExample.HasCountableDispersionSet ℕ :=
  propLogic2 _ _ fact13 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (ℕ)))
theorem fact21 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact22 : TopologyByExample.HasIsolatedPoint ℕ :=
  propLogic58 _ _ _ fact21 fact3 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (ℕ)) (h2 := h2))
theorem fact23 : TopologyByExample.HomogeneousSpace ℕ :=
  propLogic2 _ _ fact4 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ)))
theorem fact24 : LindelofSpace ℕ :=
  propLogic2 _ _ fact13 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (ℕ)))
theorem fact25 : LocallyConnectedSpace ℕ :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact26 : LocallyCompactSpace ℕ :=
  propLogic13 _ _ _ fact25 fact15 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (ℕ)))
theorem fact27 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact28 : ¬(TopologyByExample.NowhereLocallyCompactSpace ℕ) :=
  propLogic86 _ _ fact22 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ)))
theorem fact29 : ZeroDimensionalSpace ℕ :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact30 : T0Space ℕ :=
  propLogic2 _ _ fact21 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact31 : TotallySeparatedSpace ℕ :=
  propLogic13 _ _ _ fact29 fact30 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem fact32 : TotallyDisconnectedSpace ℕ :=
  propLogic0 _ _ fact31 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem fact33 : TopologyByExample.PunctiformSpace ℕ :=
  propLogic0 _ _ fact32 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℕ)))
theorem fact34 : RegularSpace ℕ :=
  propLogic2 _ _ fact27 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (ℕ)))
theorem fact35 : ¬(TopologyByExample.RigidSpace ℕ) :=
  propLogic3 _ _ fact2 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (ℕ)))
theorem fact36 : SecondCountableTopology ℕ :=
  propLogic2 _ _ fact15 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact37 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic2 _ _ fact13 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact38 : SigmaCompactSpace ℕ :=
  propLogic2 _ _ fact13 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ)))
theorem fact39 : T2Space ℕ :=
  propLogic2 _ _ fact27 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact40 : T1Space ℕ :=
  propLogic0 _ _ fact39 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact41 : TopologyByExample.TotallyPathDisconnectedSpace ℕ :=
  propLogic15 _ _ _ fact13 fact40 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (ℕ)))
theorem fact42 : TopologyByExample.WeaklyInfiniteDimensionalSpace ℕ :=
  propLogic16 _ _ _ _ fact36 fact8 fact16 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ)))
theorem fact43 : WeaklyLocallyCompactSpace ℕ :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
theorem fact44 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact45 : Finite Bool :=
  have h86 : Finite Bool := inferInstance
  let : Finite Bool := h86
  (by
    let X := Bool
    let h_finite := h86
    exact (inferInstance))
theorem fact46 : AlexandrovDiscrete Bool :=
  propLogic0 _ _ fact45 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Bool)))
theorem fact47 : TopologyByExample.BihomogeneousSpace Bool :=
  propLogic2 _ _ fact44 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Bool)))
theorem fact48 : CompactSpace Bool :=
  propLogic0 _ _ fact45 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact49 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact50 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic0 _ _ fact49 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact51 : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h97 : (DiscreteTopology Bool) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) := by
      clear * -
      let X : Type _ := Bool
      intro h1
      let : DiscreteTopology Bool := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder)
    have h96 : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder := propLogic2 (DiscreteTopology Bool) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) fact49 h97
    exact h96
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact52 : CompletelyNormalSpace Bool := by
  first
  | infer_instance
  |
    have h98 : (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) → (CompletelyNormalSpace Bool) := by
      clear * -
      let X : Type _ := Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace Bool)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace Bool)
    have h95 : CompletelyNormalSpace Bool := propLogic0 (CompletelyNormalSpace Bool) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) fact51 h98
    exact h95
theorem fact53 : ¬(Subsingleton Bool) :=
  have h101 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h101
  (by
    let X := Bool
    let h_nontrivial := h101
    exact (not_subsingleton X))
theorem fact54 : ¬(PreconnectedSpace Bool) :=
  propLogic8 _ _ _ fact49 fact53 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact55 : ¬(TopologyByExample.PathPreconnectedSpace Bool) :=
  propLogic3 _ _ fact54 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Bool)))
theorem fact56 : ¬(ContractibleSpace Bool) :=
  propLogic1 _ _ fact55 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (Bool)))
theorem fact57 : Countable Bool :=
  propLogic0 _ _ fact45 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Bool)))
theorem fact58 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic0 _ _ fact49 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact59 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact60 : TopologyByExample.CountableDimensionalSpace Bool :=
  propLogic0 _ _ fact59 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (Bool)))
theorem fact61 : TopologyByExample.DimAtMostOneSpace Bool :=
  propLogic0 _ _ fact59 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (Bool)))
theorem fact62 : TopologyByExample.FiniteDimensionalSpace Bool :=
  propLogic2 _ _ fact61 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Bool)))
theorem fact63 : ¬(TopologyByExample.FixedPointProperty Bool) :=
  propLogic20 _ _ _ fact44 fact53 (fun _ _ ↦ «conditional_rule.admits-topological-group-structure-fixed-point-property-implies-subsingleton» (X := (Bool)))
theorem fact64 : TopologyByExample.HasCountableDispersionSet Bool :=
  propLogic2 _ _ fact59 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (Bool)))
theorem fact65 : TopologyByExample.ScatteredSpace Bool :=
  propLogic2 _ _ fact49 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact66 : TopologyByExample.HasIsolatedPoint Bool :=
  propLogic58 _ _ _ fact65 fact44 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (Bool)) (h2 := h2))
theorem fact67 : ¬(TopologyByExample.HomeomorphismFixedPointProperty Bool) :=
  propLogic20 _ _ _ fact49 fact53 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Bool)))
theorem fact68 : TopologyByExample.HomogeneousSpace Bool :=
  propLogic2 _ _ fact47 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Bool)))
theorem fact69 : LocallyCompactSpace Bool :=
  propLogic2 _ _ fact46 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Bool)))
theorem fact70 : LocallyConnectedSpace Bool :=
  propLogic2 _ _ fact49 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (Bool)))
theorem fact71 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic2 _ _ fact49 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact72 : ¬(TopologyByExample.NowhereLocallyCompactSpace Bool) :=
  propLogic86 _ _ fact66 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (Bool)))
theorem fact73 : TotallyDisconnectedSpace Bool :=
  propLogic38 _ _ _ _ fact48 fact59 fact58 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact74 : TopologyByExample.PunctiformSpace Bool :=
  propLogic0 _ _ fact73 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (Bool)))
theorem fact75 : RegularSpace Bool :=
  propLogic2 _ _ fact71 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Bool)))
theorem fact76 : ¬(TopologyByExample.RigidSpace Bool) :=
  propLogic99 _ _ _ fact67 fact44 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-not-admits-group» (X := (Bool)) (h2 := h2))
theorem fact77 : SecondCountableTopology Bool :=
  propLogic2 _ _ fact59 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact78 : TopologicalSpace.SeparableSpace Bool :=
  propLogic2 _ _ fact77 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact79 : SigmaCompactSpace Bool :=
  propLogic2 _ _ fact48 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Bool)))
theorem fact80 : TopologyByExample.StronglyTwoHomogeneousSpace Bool :=
  propLogic2 _ _ fact49 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (Bool)))
theorem fact81 : T2Space Bool :=
  propLogic2 _ _ fact71 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact82 : T1Space Bool :=
  propLogic0 _ _ fact81 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact83 : TopologyByExample.TotallyPathDisconnectedSpace Bool :=
  propLogic2 _ _ fact73 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Bool)))
theorem fact84 : TotallySeparatedSpace Bool :=
  propLogic84 _ _ _ fact80 fact54 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (Bool)) (h2 := h2))
theorem fact85 : TopologyByExample.WeaklyInfiniteDimensionalSpace Bool :=
  propLogic16 _ _ _ _ fact77 fact52 fact60 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (Bool)))
theorem fact86 : ZeroDimensionalSpace Bool :=
  propLogic2 _ _ fact49 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact87 : CompactSpace (OnePoint (ℕ)) :=
  propLogic64 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
theorem fact88 : RegularSpace (OnePoint (ℕ)) :=
  propLogic61 _ _ _ _ fact39 fact43 («conditional_rule.one-point-compactification-regular-iff» (X := (ℕ)))
theorem fact89 : T2Space (OnePoint (ℕ)) :=
  propLogic62 _ _ _ fact39 fact43 («conditional_rule.one-point-compactification-t2» (X := (ℕ)))
theorem fact90 : TopologyByExample.EmbeddableInRealLine (OnePoint (ℕ)) :=
  propLogic63 _ _ _ _ _ _ _ _ fact0 fact13 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem fact91 : SecondCountableTopology (OnePoint (ℕ)) :=
  propLogic2 _ _ fact90 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (OnePoint (ℕ))))
theorem fact92 : TopologicalSpace.MetrizableSpace (OnePoint (ℕ)) :=
  propLogic7 _ _ _ _ fact88 fact89 fact91 (fun _ _ _ ↦ «conditional_rule.regular-t2-second-countable-implies-metrizable» (X := (OnePoint (ℕ))))
theorem fact93 : WeaklyLocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic2 _ _ fact87 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint (ℕ))))
theorem fact94 : TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint (ℕ)) :=
  propLogic17 _ _ _ fact92 fact93 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (OnePoint (ℕ))))
theorem fact95 : Countable (OnePoint (ℕ)) :=
  propLogic72 _ _ fact13 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
theorem fact96 : TopologyByExample.CountableDimensionalSpace (OnePoint (ℕ)) :=
  propLogic66 _ _ fact16 («conditional_rule.one-point-compactification-countable-dimensional» (X := (ℕ)))
theorem fact97 : TopologyByExample.DimAtMostOneSpace (OnePoint (ℕ)) :=
  propLogic67 _ _ _ _ fact39 fact43 fact17 («conditional_rule.one-point-compactification-dim-at-most-one» (X := (ℕ)))
theorem fact98 : ¬(DiscreteTopology (OnePoint (ℕ))) :=
  propLogic68 _ _ fact5 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
theorem fact99 : TopologyByExample.FiniteDimensionalSpace (OnePoint (ℕ)) :=
  propLogic67 _ _ _ _ fact39 fact43 fact18 («conditional_rule.one-point-compactification-finite-dimensional» (X := (ℕ)))
theorem fact100 : TopologyByExample.HasCountableDispersionSet (OnePoint (ℕ)) :=
  propLogic70 _ _ _ _ _ _ _ _ fact20 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem fact101 : TopologyByExample.ScatteredSpace (OnePoint (ℕ)) :=
  propLogic72 _ _ fact21 («conditional_rule.one-point-compactification-scattered» (X := (ℕ)))
theorem fact102 : ¬(TopologyByExample.NowhereLocallyCompactSpace (OnePoint (ℕ))) :=
  propLogic100 _ _ _ _ _ _ _ _ («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem fact103 : TopologyByExample.HasIsolatedPoint (OnePoint (ℕ)) :=
  propLogic101 _ _ _ fact101 fact102 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-nowhere-locally-compact» (X := (OnePoint (ℕ))) (h2 := h2))
theorem fact104 : LocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic17 _ _ _ fact88 fact93 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (OnePoint (ℕ))))
theorem fact105 : T1Space (OnePoint (ℕ)) :=
  propLogic72 _ _ fact40 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
theorem fact106 : TotallyDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic15 _ _ _ fact101 fact105 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (ℕ))))
theorem fact107 : ¬(LocallyConnectedSpace (OnePoint (ℕ))) :=
  propLogic73 _ _ _ fact106 fact98 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (OnePoint (ℕ))))
theorem fact108 : NormalSpace (OnePoint (ℕ)) :=
  propLogic61 _ _ _ _ fact39 fact43 («conditional_rule.one-point-compactification-normal» (X := (ℕ)))
theorem fact109 : TopologyByExample.PunctiformSpace (OnePoint (ℕ)) :=
  propLogic0 _ _ fact106 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (OnePoint (ℕ))))
theorem fact110 : ¬(TopologyByExample.RigidSpace (OnePoint (ℕ))) :=
  propLogic102 _ _ _ _ fact101 fact105 fact98 (fun _ _ _ ↦ «conditional_rule.scattered-t1-rigid-implies-discrete» (X := (OnePoint (ℕ))))
theorem fact111 : TopologicalSpace.SeparableSpace (OnePoint (ℕ)) :=
  propLogic72 _ _ fact37 («conditional_rule.one-point-compactification-separable» (X := (ℕ)))
theorem fact112 : SigmaCompactSpace (OnePoint (ℕ)) :=
  propLogic2 _ _ fact87 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (OnePoint (ℕ))))
theorem fact113 : T0Space (OnePoint (ℕ)) :=
  propLogic72 _ _ fact30 («conditional_rule.one-point-compactification-t0» (X := (ℕ)))
theorem fact114 : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic15 _ _ _ fact95 fact105 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (OnePoint (ℕ))))
theorem fact115 : ZeroDimensionalSpace (OnePoint (ℕ)) :=
  propLogic74 _ _ _ fact29 fact43 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (ℕ)))
theorem fact116 : TotallySeparatedSpace (OnePoint (ℕ)) :=
  propLogic13 _ _ _ fact115 fact113 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (OnePoint (ℕ))))
theorem fact117 : TopologyByExample.WeaklyInfiniteDimensionalSpace (OnePoint (ℕ)) :=
  propLogic75 _ _ _ _ fact39 fact43 fact42 («conditional_rule.one-point-compactification-weakly-infinite-dimensional» (X := (ℕ)))
theorem fact118 : TopologyByExample.AdmitsTopologicalGroupStructure (ℝ × ℝ) := TopologyByExample.PolishSpaces.plane_admitsTopologicalGroupStructure
theorem fact119 : TopologyByExample.BihomogeneousSpace (ℝ × ℝ) :=
  propLogic2 _ _ fact118 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ × ℝ)))
theorem fact120 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition121 : Nonempty ℝ := by
  have h230 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h230
theorem fact122 : ¬(CompactSpace (ℝ × ℝ)) :=
  have _h231 : Nonempty ℝ := condition121
  have _h232 : Nonempty ℝ := condition121
  propLogic52 _ _ fact120 («conditional_rule.product-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact123 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact124 : TopologicalSpace.IsCompletelyMetrizableSpace (ℝ × ℝ) :=
  propLogic88 _ _ fact123 fact123 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact125 : TopologicalSpace.MetrizableSpace ℝ :=
  propLogic2 _ _ fact123 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (ℝ)))
theorem fact126 : TopologicalSpace.MetrizableSpace (ℝ × ℝ) :=
  propLogic88 _ _ fact125 fact125 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact127 : PerfectlyNormalSpace (ℝ × ℝ) :=
  propLogic2 _ _ fact126 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℝ × ℝ)))
theorem fact128 : CompletelyNormalSpace (ℝ × ℝ) :=
  propLogic0 _ _ fact127 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℝ × ℝ)))
theorem fact129 : TopologyByExample.CountableDenseHomogeneousSpace (ℝ × ℝ) := TopologyByExample.PolishSpaces.plane_countableDenseHomogeneous
theorem fact130 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact131 : TopologyByExample.CountableDimensionalSpace ℝ :=
  propLogic0 _ _ fact130 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℝ)))
theorem fact132 : TopologyByExample.CountableDimensionalSpace (ℝ × ℝ) :=
  propLogic88 _ _ fact131 fact131 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℝ)) (Y := (ℝ)))
theorem fact133 : ¬(TopologyByExample.DimAtMostOneSpace (ℝ × ℝ)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_plane
theorem fact134 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact135 : PreconnectedSpace ℝ :=
  propLogic0 _ _ fact134 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact136 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
theorem fact137 : ¬(Subsingleton ℝ) :=
  have _h253 : Nonempty ℝ := condition121
  propLogic3 _ _ fact136 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact138 : ¬(DiscreteTopology ℝ) :=
  propLogic47 _ _ _ fact135 fact137 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact139 : ¬(DiscreteTopology (ℝ × ℝ)) :=
  have _h256 : Nonempty ℝ := condition121
  propLogic68 _ _ fact138 («conditional_rule.product-discrete-first-factor» (X := (ℝ)) (Y := (ℝ)))
theorem fact140 : ¬(TopologyByExample.EmbeddableInRealLine (ℝ × ℝ)) := TopologyByExample.PolishSpaces.plane_not_embeddableInRealLine
theorem fact141 : TopologyByExample.FiniteDimensionalSpace (ℝ × ℝ) := TopologyByExample.PolishSpaces.plane_finiteDimensional
theorem fact142 : ¬(TopologyByExample.HasCountableDispersionSet (ℝ × ℝ)) := TopologyByExample.PolishSpaces.plane_not_hasCountableDispersionSet
theorem fact143 : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem fact144 : TopologyByExample.BihomogeneousSpace ℝ :=
  propLogic2 _ _ fact143 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ)))
theorem fact145 : TopologyByExample.HomogeneousSpace ℝ :=
  propLogic2 _ _ fact144 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ)))
theorem fact146 : ¬(TopologyByExample.HasIsolatedPoint ℝ) :=
  propLogic31 _ _ _ fact145 fact138 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℝ)))
theorem fact147 : ¬(TopologyByExample.HasIsolatedPoint (ℝ × ℝ)) :=
  propLogic52 _ _ fact146 («conditional_rule.product-has-isolated-point» (X := (ℝ)) (Y := (ℝ)))
theorem fact148 : TopologyByExample.HomogeneousSpace (ℝ × ℝ) :=
  propLogic88 _ _ fact145 fact145 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (ℝ)) (Y := (ℝ)))
theorem fact149 : LocallyCompactSpace ℝ :=
  propLogic15 _ _ _ fact135 fact130 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (ℝ)))
theorem fact150 : LocallyCompactSpace (ℝ × ℝ) :=
  propLogic88 _ _ fact149 fact149 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact151 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact152 : LocallyConnectedSpace ℝ :=
  propLogic0 _ _ fact151 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact153 : LocallyConnectedSpace (ℝ × ℝ) :=
  propLogic88 _ _ fact152 fact152 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact154 : ¬(TopologyByExample.NowhereLocallyCompactSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_nowhereLocallyCompact
theorem fact155 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ × ℝ)) :=
  propLogic51 _ _ fact154 fact154 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℝ)) (Y := (ℝ)))
theorem fact156 : ¬(TopologyByExample.PunctiformSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_punctiform
theorem fact157 : ¬(TopologyByExample.PunctiformSpace (ℝ × ℝ)) :=
  have _h279 : Nonempty ℝ := condition121
  have _h280 : Nonempty ℝ := condition121
  propLogic89 _ _ fact156 («conditional_rule.product-punctiform-reflects» (X := (ℝ)) (Y := (ℝ)))
theorem fact158 : ¬(TopologyByExample.RigidSpace ℝ) :=
  propLogic93 _ _ _ fact130 fact156 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (ℝ)) (h2 := h2))
theorem fact159 : ¬(TopologyByExample.RigidSpace (ℝ × ℝ)) :=
  have _h285 : Nonempty ℝ := condition121
  have _h286 : Nonempty ℝ := condition121
  propLogic89 _ _ fact158 («conditional_rule.product-rigid-reflects» (X := (ℝ)) (Y := (ℝ)))
theorem fact160 : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem fact161 : ¬(TopologyByExample.ScatteredSpace ℝ) :=
  propLogic20 _ _ _ fact160 fact137 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (ℝ)))
theorem fact162 : ¬(TopologyByExample.ScatteredSpace (ℝ × ℝ)) :=
  have _h291 : Nonempty ℝ := condition121
  have _h292 : Nonempty ℝ := condition121
  propLogic52 _ _ fact161 («conditional_rule.product-scattered» (X := (ℝ)) (Y := (ℝ)))
theorem fact163 : SecondCountableTopology ℝ :=
  propLogic2 _ _ fact130 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact164 : SecondCountableTopology (ℝ × ℝ) :=
  propLogic88 _ _ fact163 fact163 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact165 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic2 _ _ fact163 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (ℝ)))
theorem fact166 : TopologicalSpace.SeparableSpace (ℝ × ℝ) :=
  propLogic88 _ _ fact165 fact165 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℝ)) (Y := (ℝ)))
theorem fact167 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact168 : SigmaCompactSpace ℝ :=
  propLogic0 _ _ fact167 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact169 : SigmaCompactSpace (ℝ × ℝ) :=
  propLogic88 _ _ fact168 fact168 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact170 : ¬(TotallyDisconnectedSpace ℝ) :=
  propLogic3 _ _ fact156 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℝ)))
theorem fact171 : ¬(TotallyDisconnectedSpace (ℝ × ℝ)) :=
  have _h309 : Nonempty ℝ := condition121
  have _h310 : Nonempty ℝ := condition121
  propLogic52 _ _ fact170 («conditional_rule.product-totally-disconnected» (X := (ℝ)) (Y := (ℝ)))
theorem fact172 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ) :=
  propLogic19 _ _ _ fact134 fact137 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (ℝ)))
theorem fact173 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × ℝ)) :=
  have _h315 : Nonempty ℝ := condition121
  have _h316 : Nonempty ℝ := condition121
  propLogic52 _ _ fact172 («conditional_rule.product-totally-path-disconnected» (X := (ℝ)) (Y := (ℝ)))
theorem fact174 : ¬(TotallySeparatedSpace ℝ) :=
  propLogic3 _ _ fact170 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℝ)))
theorem fact175 : ¬(TotallySeparatedSpace (ℝ × ℝ)) :=
  have _h321 : Nonempty ℝ := condition121
  have _h322 : Nonempty ℝ := condition121
  propLogic52 _ _ fact174 («conditional_rule.product-totally-separated» (X := (ℝ)) (Y := (ℝ)))
theorem fact176 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ × ℝ) :=
  propLogic16 _ _ _ _ fact164 fact128 fact132 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℝ × ℝ)))
theorem fact177 : ¬(IndiscreteTopology ℝ) :=
  propLogic3 _ _ fact120 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact178 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic11 _ _ _ fact135 fact177 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact179 : ¬(ZeroDimensionalSpace (ℝ × ℝ)) :=
  have _h331 : Nonempty ℝ := condition121
  have _h332 : Nonempty ℝ := condition121
  propLogic52 _ _ fact178 («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (ℝ)))
theorem fact180 : CompactSpace (ℕ → Bool) :=
  propLogic22 _ _ fact48 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact181 : CompactSpace TopologyByExample.CombSpace := TopologyByExample.CombSpace.instCompactSpace
theorem fact182 : CompactSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic23 _ _ _ fact180 fact181 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact183 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic22 _ _ fact50 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
theorem fact184 : TopologicalSpace.MetrizableSpace TopologyByExample.CombSpace := TopologyByExample.CombSpace.metrizableSpace
theorem fact185 : WeaklyLocallyCompactSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact181 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CombSpace)))
theorem fact186 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CombSpace :=
  propLogic17 _ _ _ fact184 fact185 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.CombSpace)))
theorem fact187 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic23 _ _ _ fact183 fact186 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact188 : T2Space (ℕ → Bool) :=
  propLogic22 _ _ fact81 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact189 : TopologicalSpace.MetrizableSpace (ℕ → Bool) :=
  propLogic22 _ _ fact71 («conditional_rule.countable-power-metrizable» (X := (Bool)))
theorem fact190 : PerfectlyNormalSpace (ℕ → Bool) :=
  propLogic2 _ _ fact189 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → Bool)))
theorem fact191 : T2Space TopologyByExample.CombSpace :=
  propLogic2 _ _ fact184 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CombSpace)))
theorem fact192 : PerfectlyNormalSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact184 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CombSpace)))
theorem fact193 : SecondCountableTopology (ℕ → Bool) :=
  propLogic22 _ _ fact77 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact194 : PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic103 _ _ _ _ _ _ _ _ fact180 fact188 fact190 fact181 fact191 fact192 fact193 («conditional_rule.product-compact-perfectly-normal-second-countable-first» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact195 : CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic0 _ _ fact194 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))))
theorem fact196 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic22 _ _ fact73 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
theorem fact197 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic22 _ _ fact78 («conditional_rule.countable-power-separable» (X := (Bool)))
theorem fact198 : TopologyByExample.FixedPointProperty TopologyByExample.CombSpace := TopologyByExample.PolishSpaces.combSpace_fixedPointProperty
theorem fact199 : PreconnectedSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact198 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.CombSpace)))
theorem fact200 : CountablyCompactSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact181 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CombSpace)))
theorem fact201 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.CombSpace :=
  propLogic2 _ _ fact184 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.CombSpace)))
theorem fact202 : SecondCountableTopology TopologyByExample.CombSpace :=
  propLogic45 _ _ _ fact200 fact201 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.CombSpace)))
theorem fact203 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.CombSpace) := TopologyByExample.PolishSpaces.combSpace_not_homogeneous
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition204 : Nonempty (ℕ → Bool) := by
  have h375 : Nonempty (ℕ → Bool) := inferInstance
  exact h375
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition205 : Nonempty TopologyByExample.CombSpace := by
  have h377 : Nonempty TopologyByExample.CombSpace := inferInstance
  exact h377
theorem fact206 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h376 : Nonempty (ℕ → Bool) := condition204
  have _h378 : Nonempty TopologyByExample.CombSpace := condition205
  propLogic104 _ _ _ _ _ _ _ _ _ _ _ _ fact196 fact197 fact199 fact202 fact203 («conditional_rule.product-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact207 : TopologyByExample.EmbeddableInRealLine (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_embeddableInRealLine
theorem fact208 : TopologyByExample.CountableDimensionalSpace (ℕ → Bool) :=
  propLogic0 _ _ fact207 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ → Bool)))
theorem fact209 : SigmaCompactSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact181 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CombSpace)))
theorem fact210 : RegularSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact184 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CombSpace)))
theorem fact211 : T1Space TopologyByExample.CombSpace :=
  propLogic0 _ _ fact191 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CombSpace)))
theorem fact212 : TopologyByExample.HasCountableDispersionSet TopologyByExample.CombSpace := TopologyByExample.PolishSpaces.combSpace_hasCountableDispersionSet
theorem fact213 : TopologyByExample.DimAtMostOneSpace TopologyByExample.CombSpace :=
  propLogic54 _ _ _ _ _ fact209 fact210 fact211 fact212 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.CombSpace)))
theorem fact214 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact213 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.CombSpace)))
theorem fact215 : TopologyByExample.CountableDimensionalSpace TopologyByExample.CombSpace :=
  propLogic7 _ _ _ _ fact214 fact202 fact210 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.CombSpace)))
theorem fact216 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic23 _ _ _ fact208 fact215 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact217 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic22 _ _ fact86 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact218 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic105 _ _ _ _ _ _ _ _ fact180 fact217 fact181 fact213 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact219 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic29 _ _ fact53 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact220 : ¬(DiscreteTopology ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h403 : Nonempty TopologyByExample.CombSpace := condition205
  propLogic30 _ _ fact219 («conditional_rule.product-discrete-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact221 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CombSpace) := TopologyByExample.PolishSpaces.combSpace_not_embeddableInRealLine
theorem fact222 : ¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h406 : Nonempty (ℕ → Bool) := condition204
  have _h407 : Nonempty TopologyByExample.CombSpace := condition205
  propLogic25 _ _ _ fact221 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact223 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic106 _ _ _ _ _ _ _ _ fact180 fact217 fact181 fact214 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact224 : BaireSpace (ℕ → Bool) :=
  propLogic0 _ _ fact183 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → Bool)))
theorem fact225 : T1Space (ℕ → Bool) :=
  propLogic22 _ _ fact82 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact226 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic2 _ _ fact68 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
theorem fact227 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic31 _ _ _ fact226 fact219 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
theorem fact228 : ¬(LocallyConnectedSpace TopologyByExample.CombSpace) := TopologyByExample.CombSpace.not_locallyConnectedSpace
theorem fact229 : ¬(DiscreteTopology TopologyByExample.CombSpace) :=
  propLogic1 _ _ fact228 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.CombSpace)))
theorem fact230 : ¬(TotallyDisconnectedSpace TopologyByExample.CombSpace) :=
  propLogic11 _ _ _ fact199 fact229 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CombSpace)))
theorem fact231 : ¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h424 : Nonempty (ℕ → Bool) := condition204
  have _h425 : Nonempty TopologyByExample.CombSpace := condition205
  propLogic107 _ _ _ _ _ _ _ _ _ _ _ _ _ fact224 fact225 fact227 fact230 («conditional_rule.product-cds-polish-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact232 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  propLogic32 _ _ _ fact227 («conditional_rule.product-has-isolated-point» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact233 : ¬(∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) := by
  have h431 : (∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) → (PreconnectedSpace TopologyByExample.CombSpace) → (LocallyConnectedSpace TopologyByExample.CombSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.CombSpace
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.CombSpace := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.CombSpace)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.CombSpace)
  have h430 : ¬(∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) := propLogic47 (PreconnectedSpace TopologyByExample.CombSpace) (∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.CombSpace) fact199 fact228 h431
  exact h430
theorem fact234 : ¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.CombSpace)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.CombSpace)) _ o.toPreorder) :=
  have _h432 : Nonempty (ℕ → Bool) := condition204
  have _h433 : Nonempty TopologyByExample.CombSpace := condition205
  propLogic108 _ _ _ _ _ fact181 fact233 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact235 : RegularSpace (ℕ → Bool) :=
  propLogic22 _ _ fact75 («conditional_rule.countable-power-regular» (X := (Bool)))
theorem fact236 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic24 _ _ fact48 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
theorem fact237 : LocallyCompactSpace (ℕ → Bool) :=
  propLogic17 _ _ _ fact235 fact236 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (ℕ → Bool)))
theorem fact238 : LocallyCompactSpace TopologyByExample.CombSpace :=
  propLogic17 _ _ _ fact210 fact185 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.CombSpace)))
theorem fact239 : LocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic23 _ _ _ fact237 fact238 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact240 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic33 _ _ _ fact54 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
theorem fact241 : ¬(LocallyConnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h448 : Nonempty (ℕ → Bool) := condition204
  have _h449 : Nonempty TopologyByExample.CombSpace := condition205
  propLogic32 _ _ _ fact240 («conditional_rule.product-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact242 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.CombSpace) :=
  propLogic20 _ _ _ fact181 fact230 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (TopologyByExample.CombSpace)))
theorem fact243 : ¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h454 : Nonempty (ℕ → Bool) := condition204
  have _h455 : Nonempty TopologyByExample.CombSpace := condition205
  propLogic25 _ _ _ fact242 («conditional_rule.product-punctiform-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact244 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic29 _ _ fact53 («conditional_rule.countable-power-scattered» (X := (Bool)))
theorem fact245 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h460 : Nonempty (ℕ → Bool) := condition204
  have _h461 : Nonempty TopologyByExample.CombSpace := condition205
  propLogic32 _ _ _ fact244 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact246 : SecondCountableTopology ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic23 _ _ _ fact193 fact202 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact247 : TopologicalSpace.SeparableSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact202 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CombSpace)))
theorem fact248 : TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic23 _ _ _ fact197 fact247 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact249 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic24 _ _ fact48 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
theorem fact250 : SigmaCompactSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic23 _ _ _ fact249 fact209 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact251 : ¬(TotallyDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h474 : Nonempty (ℕ → Bool) := condition204
  have _h475 : Nonempty TopologyByExample.CombSpace := condition205
  propLogic21 _ _ _ fact230 («conditional_rule.product-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact252 : TopologyByExample.ArcConnectedSpace TopologyByExample.CombSpace := TopologyByExample.CombSpace.arcConnectedSpace
theorem fact253 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact252 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.CombSpace)))
theorem fact254 : ¬(Subsingleton TopologyByExample.CombSpace) :=
  propLogic3 _ _ fact229 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.CombSpace)))
theorem fact255 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CombSpace) :=
  propLogic19 _ _ _ fact253 fact254 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.CombSpace)))
theorem fact256 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h484 : Nonempty (ℕ → Bool) := condition204
  have _h485 : Nonempty TopologyByExample.CombSpace := condition205
  propLogic21 _ _ _ fact255 («conditional_rule.product-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact257 : ¬(TotallySeparatedSpace TopologyByExample.CombSpace) :=
  propLogic3 _ _ fact230 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CombSpace)))
theorem fact258 : ¬(TotallySeparatedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h490 : Nonempty (ℕ → Bool) := condition204
  have _h491 : Nonempty TopologyByExample.CombSpace := condition205
  propLogic21 _ _ _ fact257 («conditional_rule.product-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact259 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic16 _ _ _ _ fact246 fact195 fact216 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))))
theorem fact260 : ¬(LocallyPathConnectedSpace TopologyByExample.CombSpace) :=
  propLogic3 _ _ fact228 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CombSpace)))
theorem fact261 : ¬(IndiscreteTopology TopologyByExample.CombSpace) :=
  propLogic1 _ _ fact260 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.CombSpace)))
theorem fact262 : ¬(ZeroDimensionalSpace TopologyByExample.CombSpace) :=
  propLogic11 _ _ _ fact199 fact261 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CombSpace)))
theorem fact263 : ¬(ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h502 : Nonempty (ℕ → Bool) := condition204
  have _h503 : Nonempty TopologyByExample.CombSpace := condition205
  propLogic21 _ _ _ fact262 («conditional_rule.product-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition264 : Nonempty ℕ := by
  have h508 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h508
  have h507 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h508
    exact (inferInstance))
  exact h507
theorem fact265 : ¬(CompactSpace ((ℕ → Bool) × (ℕ))) :=
  have _h506 : Nonempty (ℕ → Bool) := condition204
  have _h509 : Nonempty ℕ := condition264
  propLogic21 _ _ _ fact5 («conditional_rule.product-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact266 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic23 _ _ _ fact183 fact6 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact267 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact268 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h515 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * -
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h514 : CompletelyNormalSpace (ℕ → Bool) := propLogic0 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact267 h515
    exact h514
theorem fact269 : CompletelyNormalSpace ((ℕ → Bool) × (ℕ)) :=
  have _h516 : Nonempty ℕ := condition264
  propLogic109 _ _ _ fact0 fact268 («conditional_rule.product-with-discrete-second-factor-completely-normal» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact270 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) :=
  have _h520 : Nonempty (ℕ → Bool) := condition204
  propLogic83 _ _ _ _ _ _ fact180 fact217 fact193 fact225 fact227 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (ℕ → Bool)) (h5 := h5))
theorem fact271 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic110 _ _ _ _ _ fact270 fact0 («conditional_rule.product-discrete-cdh» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact272 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic23 _ _ _ fact208 fact16 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact273 : LindelofSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic28 _ _ _ _ _ fact180 fact24 («conditional_rule.product-lindelof-compact-factor» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact274 : ZeroDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic23 _ _ _ fact217 fact29 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact275 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic17 _ _ _ fact273 fact274 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := ((ℕ → Bool) × (ℕ))))
theorem fact276 : ¬(DiscreteTopology ((ℕ → Bool) × (ℕ))) :=
  have _h532 : Nonempty ℕ := condition264
  propLogic30 _ _ fact219 («conditional_rule.product-discrete-first-factor» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact277 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic2 _ _ fact275 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := ((ℕ → Bool) × (ℕ))))
theorem fact278 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (ℕ))) :=
  propLogic32 _ _ _ fact227 («conditional_rule.product-has-isolated-point» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact279 : LocallyCompactSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic23 _ _ _ fact237 fact26 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact280 : ¬(LocallyConnectedSpace ((ℕ → Bool) × (ℕ))) :=
  have _h541 : Nonempty (ℕ → Bool) := condition204
  have _h542 : Nonempty ℕ := condition264
  propLogic32 _ _ _ fact240 («conditional_rule.product-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact281 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
theorem fact282 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → Bool)) :=
  propLogic34 _ _ _ _ _ fact188 fact224 fact249 fact281 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-groupable» (X := (ℕ → Bool)))
theorem fact283 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (ℕ))) :=
  propLogic35 _ _ _ fact282 fact28 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact284 : ¬(TopologyByExample.RigidSpace (ℕ → Bool)) :=
  propLogic36 _ _ _ _ _ fact217 fact183 fact193 fact219 (fun _ _ _ _ ↦ «conditional_rule.zero-dim-polish-rigid-implies-discrete» (X := (ℕ → Bool)))
theorem fact285 : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (ℕ))) :=
  have _h551 : Nonempty (ℕ → Bool) := condition204
  have _h552 : Nonempty ℕ := condition264
  propLogic37 _ _ _ fact284 («conditional_rule.product-rigid-reflects» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact286 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (ℕ))) :=
  have _h555 : Nonempty (ℕ → Bool) := condition204
  have _h556 : Nonempty ℕ := condition264
  propLogic32 _ _ _ fact244 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact287 : SecondCountableTopology ((ℕ → Bool) × (ℕ)) :=
  propLogic23 _ _ _ fact193 fact36 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact288 : TopologicalSpace.SeparableSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic23 _ _ _ fact197 fact37 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact289 : SigmaCompactSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic23 _ _ _ fact249 fact38 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact290 : TotallyDisconnectedSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic23 _ _ _ fact196 fact32 (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact291 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool) :=
  propLogic22 _ _ fact83 («conditional_rule.countable-power-totally-path-disconnected» (X := (Bool)))
theorem fact292 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic23 _ _ _ fact291 fact41 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact293 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic16 _ _ _ _ fact287 fact269 fact272 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (ℕ))))
theorem fact294 : ¬(SigmaCompactSpace TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_sigmaCompactSpace
theorem fact295 : ¬(CompactSpace TopologyByExample.RigidRealPower) :=
  propLogic1 _ _ fact294 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact296 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.isCompletelyMetrizableSpace
theorem fact297 : TopologicalSpace.MetrizableSpace TopologyByExample.RigidRealPower :=
  propLogic2 _ _ fact296 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RigidRealPower)))
theorem fact298 : PerfectlyNormalSpace TopologyByExample.RigidRealPower :=
  propLogic2 _ _ fact297 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RigidRealPower)))
theorem fact299 : CompletelyNormalSpace TopologyByExample.RigidRealPower :=
  propLogic0 _ _ fact298 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RigidRealPower)))
theorem fact300 : ContractibleSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.contractibleSpace
theorem fact301 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidRealPower :=
  propLogic2 _ _ fact300 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.RigidRealPower)))
theorem fact302 : PreconnectedSpace TopologyByExample.RigidRealPower :=
  propLogic0 _ _ fact301 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RigidRealPower)))
theorem fact303 : ¬(Countable TopologyByExample.RigidRealPower) :=
  propLogic1 _ _ fact294 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact304 : TopologicalSpace.SeparableSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.separableSpace
theorem fact305 : ∀ S : Set (Set TopologyByExample.RigidRealPower), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact304 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.RigidRealPower)))
theorem fact306 : TopologyByExample.RigidSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.rigidSpace
theorem fact307 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition308 : Nonempty TopologyByExample.RigidRealPower := by
  have h590 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  exact h590
theorem fact309 : ¬(Subsingleton TopologyByExample.RigidRealPower) :=
  have _h591 : Nonempty TopologyByExample.RigidRealPower := condition308
  propLogic3 _ _ fact307 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.RigidRealPower)))
theorem fact310 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidRealPower) :=
  propLogic111 _ _ _ _ fact306 fact304 fact309 (fun _ _ _ ↦ «conditional_rule.cdh-rigid-separable-implies-subsingleton» (X := (TopologyByExample.RigidRealPower)))
theorem fact311 : SecondCountableTopology TopologyByExample.RigidRealPower :=
  propLogic45 _ _ _ fact297 fact304 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RigidRealPower)))
theorem fact312 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_weaklyInfiniteDimensionalSpace
theorem fact313 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidRealPower) :=
  propLogic39 _ _ _ _ fact311 fact299 fact312 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RigidRealPower)))
theorem fact314 : RegularSpace TopologyByExample.RigidRealPower :=
  propLogic2 _ _ fact297 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RigidRealPower)))
theorem fact315 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidRealPower) :=
  propLogic40 _ _ _ _ fact311 fact314 fact313 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.RigidRealPower)))
theorem fact316 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidRealPower) :=
  propLogic1 _ _ fact315 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.RigidRealPower)))
theorem fact317 : ¬(DiscreteTopology TopologyByExample.RigidRealPower) :=
  propLogic76 _ _ _ fact305 fact303 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.RigidRealPower)) (h1 := h1))
theorem fact318 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_hasCountableDispersionSet
theorem fact319 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidRealPower) :=
  propLogic1 _ _ fact318 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.RigidRealPower)))
theorem fact320 : LindelofSpace TopologyByExample.RigidRealPower :=
  propLogic0 _ _ fact311 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.RigidRealPower)))
theorem fact321 : ¬(LocallyCompactSpace TopologyByExample.RigidRealPower) :=
  propLogic112 _ _ _ _ fact302 fact297 fact294 (fun _ _ _ ↦ «conditional_rule.connected-locally-compact-metrizable-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact322 : LocallyConnectedSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.locallyConnectedSpace
theorem fact323 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_nowhereLocallyCompactSpace
theorem fact324 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidRealPower) :=
  propLogic19 _ _ _ fact301 fact309 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.RigidRealPower)))
theorem fact325 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidRealPower) :=
  propLogic1 _ _ fact324 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.RigidRealPower)))
theorem fact326 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidRealPower) :=
  propLogic8 _ _ _ fact311 fact294 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact327 : T0Space TopologyByExample.RigidRealPower :=
  propLogic2 _ _ fact306 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (TopologyByExample.RigidRealPower)))
theorem fact328 : ¬(TotallyDisconnectedSpace TopologyByExample.RigidRealPower) :=
  propLogic3 _ _ fact318 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RigidRealPower)))
theorem fact329 : ¬(TotallySeparatedSpace TopologyByExample.RigidRealPower) :=
  propLogic3 _ _ fact328 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RigidRealPower)))
theorem fact330 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RigidRealPower) :=
  propLogic11 _ _ _ fact320 fact294 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact331 : ¬(ZeroDimensionalSpace TopologyByExample.RigidRealPower) :=
  propLogic19 _ _ _ fact327 fact329 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.RigidRealPower)))
theorem fact332 : CompactSpace TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.compactSpace
theorem fact333 : TopologicalSpace.MetrizableSpace TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.metrizableSpace
theorem fact334 : WeaklyLocallyCompactSpace TopologyByExample.RigidSquare :=
  propLogic2 _ _ fact332 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RigidSquare)))
theorem fact335 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidSquare :=
  propLogic17 _ _ _ fact333 fact334 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.RigidSquare)))
theorem fact336 : PerfectlyNormalSpace TopologyByExample.RigidSquare :=
  propLogic2 _ _ fact333 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RigidSquare)))
theorem fact337 : CompletelyNormalSpace TopologyByExample.RigidSquare :=
  propLogic0 _ _ fact336 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RigidSquare)))
theorem fact338 : TopologyByExample.FixedPointProperty TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.fixedPointProperty
theorem fact339 : PreconnectedSpace TopologyByExample.RigidSquare :=
  propLogic0 _ _ fact338 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.RigidSquare)))
theorem fact340 : ContractibleSpace TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.contractibleSpace
theorem fact341 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidSquare) := TopologyByExample.RigidSquare.not_hasCountableDispersionSet
theorem fact342 : ¬(Countable TopologyByExample.RigidSquare) :=
  propLogic1 _ _ fact341 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.RigidSquare)))
theorem fact343 : CountablyCompactSpace TopologyByExample.RigidSquare :=
  propLogic2 _ _ fact332 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.RigidSquare)))
theorem fact344 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.RigidSquare :=
  propLogic2 _ _ fact333 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.RigidSquare)))
theorem fact345 : SecondCountableTopology TopologyByExample.RigidSquare :=
  propLogic45 _ _ _ fact343 fact344 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.RigidSquare)))
theorem fact346 : TopologyByExample.RigidSpace TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.rigidSpace
theorem fact347 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidSquare) :=
  propLogic3 _ _ fact341 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.RigidSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition348 : Nonempty TopologyByExample.RigidSquare := by
  have h651 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  exact h651
theorem fact349 : ¬(Subsingleton TopologyByExample.RigidSquare) :=
  have _h652 : Nonempty TopologyByExample.RigidSquare := condition348
  propLogic3 _ _ fact347 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-dispersion-point» (X := (TopologyByExample.RigidSquare)))
theorem fact350 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.RigidSquare) :=
  propLogic48 _ _ _ fact346 fact349 (fun _ _ ↦ «conditional_rule.open-orbits-rigid-implies-subsingleton» (X := (TopologyByExample.RigidSquare)))
theorem fact351 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidSquare) :=
  propLogic90 _ _ _ fact345 fact350 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (TopologyByExample.RigidSquare)))
theorem fact352 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.finiteDimensionalSpace
theorem fact353 : RegularSpace TopologyByExample.RigidSquare :=
  propLogic2 _ _ fact333 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RigidSquare)))
theorem fact354 : TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidSquare :=
  propLogic7 _ _ _ _ fact352 fact345 fact353 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.RigidSquare)))
theorem fact355 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidSquare) := TopologyByExample.RigidSquare.not_dimAtMostOneSpace
theorem fact356 : T2Space TopologyByExample.RigidSquare :=
  propLogic2 _ _ fact333 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RigidSquare)))
theorem fact357 : FirstCountableTopology TopologyByExample.RigidSquare :=
  propLogic0 _ _ fact333 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.RigidSquare)))
theorem fact358 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidSquare) :=
  propLogic113 _ _ _ _ _ fact332 fact356 fact357 fact342 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.RigidSquare)))
theorem fact359 : ¬(DiscreteTopology TopologyByExample.RigidSquare) :=
  propLogic1 _ _ fact358 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.RigidSquare)))
theorem fact360 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidSquare) :=
  propLogic1 _ _ fact341 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.RigidSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact361 : ¬(∃ o : LinearOrder TopologyByExample.RigidSquare, @OrderTopology TopologyByExample.RigidSquare _ o.toPreorder) := by
  have h671 : (SecondCountableTopology TopologyByExample.RigidSquare) → (∃ o : LinearOrder TopologyByExample.RigidSquare, @OrderTopology TopologyByExample.RigidSquare _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidSquare) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidSquare
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.RigidSquare := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidSquare)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidSquare)
  have h670 : ¬(∃ o : LinearOrder TopologyByExample.RigidSquare, @OrderTopology TopologyByExample.RigidSquare _ o.toPreorder) := propLogic31 (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidSquare) (∃ o : LinearOrder TopologyByExample.RigidSquare, @OrderTopology TopologyByExample.RigidSquare _ o.toPreorder) (SecondCountableTopology TopologyByExample.RigidSquare) fact345 fact360 h671
  exact h670
theorem fact362 : LocallyCompactSpace TopologyByExample.RigidSquare :=
  propLogic17 _ _ _ fact353 fact334 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.RigidSquare)))
theorem fact363 : LocallyConnectedSpace TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.locallyConnectedSpace
theorem fact364 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidSquare :=
  propLogic2 _ _ fact340 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.RigidSquare)))
theorem fact365 : ¬(TotallyDisconnectedSpace TopologyByExample.RigidSquare) :=
  propLogic3 _ _ fact341 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RigidSquare)))
theorem fact366 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidSquare) :=
  propLogic20 _ _ _ fact332 fact365 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (TopologyByExample.RigidSquare)))
theorem fact367 : TopologicalSpace.SeparableSpace TopologyByExample.RigidSquare :=
  propLogic2 _ _ fact345 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.RigidSquare)))
theorem fact368 : SigmaCompactSpace TopologyByExample.RigidSquare :=
  propLogic2 _ _ fact332 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RigidSquare)))
theorem fact369 : T0Space TopologyByExample.RigidSquare :=
  propLogic2 _ _ fact346 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (TopologyByExample.RigidSquare)))
theorem fact370 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidSquare) :=
  propLogic19 _ _ _ fact364 fact349 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.RigidSquare)))
theorem fact371 : ¬(TotallySeparatedSpace TopologyByExample.RigidSquare) :=
  propLogic3 _ _ fact365 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RigidSquare)))
theorem fact372 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidSquare :=
  propLogic16 _ _ _ _ fact345 fact337 fact354 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RigidSquare)))
theorem fact373 : ¬(ZeroDimensionalSpace TopologyByExample.RigidSquare) :=
  propLogic19 _ _ _ fact369 fact371 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.RigidSquare)))
theorem fact374 : TopologicalSpace.MetrizableSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact375 : CompactSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact376 : WeaklyLocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2 _ _ fact375 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact377 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic17 _ _ _ fact374 fact376 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact378 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic56 _ _ _ fact183 fact377 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact379 : TopologyByExample.HomogeneousSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PolishSpaces.pseudoArc_homogeneous
theorem fact380 : ¬(LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PseudoArcConstruction.not_locallyConnectedSpace
theorem fact381 : ¬(DiscreteTopology TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic1 _ _ fact380 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact382 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic31 _ _ _ fact379 fact381 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact383 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic35 _ _ _ fact227 fact382 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact384 : RegularSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2 _ _ fact374 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact385 : LocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic17 _ _ _ fact384 fact376 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact386 : LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic56 _ _ _ fact237 fact385 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact387 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic32 _ _ _ fact282 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact388 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PolishSpaces.pseudoArc_not_hasCountableDispersionSet
theorem fact389 : ¬(TotallyDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic3 _ _ fact388 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact390 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic20 _ _ _ fact375 fact389 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact391 : ¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic21 _ _ _ fact390 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact392 : SecondCountableTopology TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact393 : TopologicalSpace.SeparableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2 _ _ fact392 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact394 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic56 _ _ _ fact197 fact393 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact395 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PseudoArcConstruction.totallyPathDisconnectedSpace
theorem fact396 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic56 _ _ _ fact291 fact395 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact397 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
theorem fact398 : CompactSpace (unitInterval ⊕ unitInterval) :=
  propLogic50 _ _ fact397 fact397 («conditional_rule.sum-compact» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact399 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
theorem fact400 : WeaklyLocallyCompactSpace unitInterval :=
  propLogic2 _ _ fact397 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (unitInterval)))
theorem fact401 : TopologicalSpace.IsCompletelyMetrizableSpace unitInterval :=
  propLogic17 _ _ _ fact399 fact400 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (unitInterval)))
theorem fact402 : TopologicalSpace.IsCompletelyMetrizableSpace (unitInterval ⊕ unitInterval) :=
  propLogic50 _ _ fact401 fact401 («conditional_rule.sum-completely-metrizable» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact403 : TopologyByExample.EmbeddableInRealLine unitInterval := TopologyByExample.PolishSpaces.unitInterval_embeddableInRealLine
theorem fact404 : TopologyByExample.CountableDimensionalSpace unitInterval :=
  propLogic0 _ _ fact403 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (unitInterval)))
theorem fact405 : TopologyByExample.CountableDimensionalSpace (unitInterval ⊕ unitInterval) :=
  propLogic50 _ _ fact404 fact404 («conditional_rule.sum-countable-dimensional» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact406 : TopologyByExample.DimAtMostOneSpace unitInterval := TopologyByExample.PolishSpaces.unitInterval_dimAtMostOne
theorem fact407 : TopologyByExample.DimAtMostOneSpace (unitInterval ⊕ unitInterval) :=
  propLogic50 _ _ fact406 fact406 («conditional_rule.sum-dim-at-most-one» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact408 : TopologyByExample.EmbeddableInRealLine (unitInterval ⊕ unitInterval) :=
  propLogic50 _ _ fact403 fact403 («conditional_rule.sum-embeddable-in-real-line» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact409 : TopologyByExample.FiniteDimensionalSpace unitInterval :=
  propLogic2 _ _ fact406 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (unitInterval)))
theorem fact410 : TopologyByExample.FiniteDimensionalSpace (unitInterval ⊕ unitInterval) :=
  propLogic50 _ _ fact409 fact409 («conditional_rule.sum-finite-dimensional» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact411 : TopologyByExample.HasCountableDispersionSet unitInterval :=
  propLogic2 _ _ fact403 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (unitInterval)))
theorem fact412 : TopologyByExample.HasCountableDispersionSet (unitInterval ⊕ unitInterval) :=
  propLogic50 _ _ fact411 fact411 («conditional_rule.sum-has-countable-dispersion-set» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact413 : TopologyByExample.FixedPointProperty unitInterval := TopologyByExample.PolishSpaces.unitInterval_fixedPointProperty
theorem fact414 : PreconnectedSpace unitInterval :=
  propLogic0 _ _ fact413 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (unitInterval)))
theorem fact415 : T2Space unitInterval :=
  propLogic2 _ _ fact399 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
theorem fact416 : T1Space unitInterval :=
  propLogic0 _ _ fact415 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (unitInterval)))
theorem fact417 : ¬(TopologyByExample.AbelianHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_abelian
theorem fact418 : ¬(Subsingleton unitInterval) :=
  propLogic3 _ _ fact417 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (unitInterval)))
theorem fact419 : ¬(TopologyByExample.HasIsolatedPoint unitInterval) :=
  propLogic9 _ _ _ _ fact414 fact416 fact418 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (unitInterval)))
theorem fact420 : ¬(TopologyByExample.HasIsolatedPoint (unitInterval ⊕ unitInterval)) :=
  propLogic51 _ _ fact419 fact419 («conditional_rule.sum-has-isolated-point-clauses» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact421 : ∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder := TopologyByExample.CompactHausdorff.unitInterval_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact422 : ∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h763 : (((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder))) := by
      clear * -
      let X : Type _ := unitInterval
      let Y : Type _ := unitInterval
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)))
    have h762 : ∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder := propLogic114 (CompactSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) fact397 fact397 fact421 fact421 h763
    exact h762
theorem fact423 : TopologyByExample.CWComplexSpace unitInterval := TopologyByExample.CWManifolds.unitInterval_cwComplexSpace
theorem fact424 : LocallyCompactSpace unitInterval :=
  propLogic27 _ _ _ fact423 fact397 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (unitInterval)))
theorem fact425 : LocallyCompactSpace (unitInterval ⊕ unitInterval) :=
  propLogic50 _ _ fact424 fact424 («conditional_rule.sum-locally-compact» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact426 : LocallyConnectedSpace unitInterval :=
  propLogic2 _ _ fact423 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (unitInterval)))
theorem fact427 : LocallyConnectedSpace (unitInterval ⊕ unitInterval) :=
  propLogic50 _ _ fact426 fact426 («conditional_rule.sum-locally-connected» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact428 : ¬(TopologyByExample.HomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_homogeneous
theorem fact429 : ¬(TopologyByExample.OpenOrbitsSpace unitInterval) :=
  propLogic19 _ _ _ fact414 fact428 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (unitInterval)))
theorem fact430 : ¬(TopologyByExample.OpenOrbitsSpace (unitInterval ⊕ unitInterval)) :=
  propLogic52 _ _ fact429 («conditional_rule.sum-open-orbits» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact431 : ¬(TopologyByExample.PunctiformSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_punctiform
theorem fact432 : ¬(TopologyByExample.PunctiformSpace (unitInterval ⊕ unitInterval)) :=
  propLogic52 _ _ fact431 («conditional_rule.sum-punctiform» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact433 : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous
theorem fact434 : TopologicalSpace.SeparableSpace unitInterval :=
  propLogic44 _ _ fact433 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (unitInterval)) (h1 := h1))
theorem fact435 : TopologicalSpace.SeparableSpace (unitInterval ⊕ unitInterval) :=
  propLogic50 _ _ fact434 fact434 («conditional_rule.sum-separable» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact436 : SigmaCompactSpace unitInterval :=
  propLogic2 _ _ fact397 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (unitInterval)))
theorem fact437 : SigmaCompactSpace (unitInterval ⊕ unitInterval) :=
  propLogic50 _ _ fact436 fact436 («conditional_rule.sum-sigma-compact» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact438 : T1Space (unitInterval ⊕ unitInterval) :=
  propLogic50 _ _ fact416 fact416 («conditional_rule.sum-t1» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact439 : ¬(TotallyDisconnectedSpace unitInterval) :=
  propLogic3 _ _ fact431 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (unitInterval)))
theorem fact440 : ¬(TotallyDisconnectedSpace (unitInterval ⊕ unitInterval)) :=
  propLogic52 _ _ fact439 («conditional_rule.sum-totally-disconnected» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact441 : TopologyByExample.LocallyArcConnectedSpace unitInterval := TopologyByExample.locallyArcConnectedSpace_unitInterval
theorem fact442 : LocallyPathConnectedSpace unitInterval :=
  propLogic2 _ _ fact441 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (unitInterval)))
theorem fact443 : ¬(DiscreteTopology unitInterval) :=
  propLogic3 _ _ fact433 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (unitInterval)))
theorem fact444 : ¬(TopologyByExample.TotallyPathDisconnectedSpace unitInterval) :=
  propLogic5 _ _ _ fact442 fact443 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (unitInterval)))
theorem fact445 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (unitInterval ⊕ unitInterval)) :=
  propLogic52 _ _ fact444 («conditional_rule.sum-totally-path-disconnected» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact446 : ¬(TotallySeparatedSpace unitInterval) :=
  propLogic3 _ _ fact439 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (unitInterval)))
theorem fact447 : ¬(TotallySeparatedSpace (unitInterval ⊕ unitInterval)) :=
  propLogic52 _ _ fact446 («conditional_rule.sum-totally-separated» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact448 : SecondCountableTopology unitInterval :=
  propLogic2 _ _ fact403 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact449 : CompletelyNormalSpace unitInterval := by
  first
  | infer_instance
  |
    have h809 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (CompletelyNormalSpace unitInterval) := by
      clear * -
      let X : Type _ := unitInterval
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace unitInterval)
    have h808 : CompletelyNormalSpace unitInterval := propLogic0 (CompletelyNormalSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) fact421 h809
    exact h808
theorem fact450 : TopologyByExample.WeaklyInfiniteDimensionalSpace unitInterval :=
  propLogic16 _ _ _ _ fact448 fact449 fact404 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (unitInterval)))
theorem fact451 : TopologyByExample.WeaklyInfiniteDimensionalSpace (unitInterval ⊕ unitInterval) :=
  propLogic50 _ _ fact450 fact450 («conditional_rule.sum-weakly-infinite-dimensional» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact452 : T0Space unitInterval :=
  propLogic0 _ _ fact416 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (unitInterval)))
theorem fact453 : ¬(ZeroDimensionalSpace unitInterval) :=
  propLogic19 _ _ _ fact452 fact446 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (unitInterval)))
theorem fact454 : ¬(ZeroDimensionalSpace (unitInterval ⊕ unitInterval)) :=
  propLogic52 _ _ fact453 («conditional_rule.sum-zero-dimensional» (X := (unitInterval)) (Y := (unitInterval)))
end TopologyByExample.Slices.PolishSpaces.Witnesses.Shared03
