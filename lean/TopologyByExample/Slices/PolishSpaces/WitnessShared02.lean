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
public import TopologyByExample.Spaces.Brooms
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
import TopologyByExample.Theorems.AlexandrovSpaces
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
public import TopologyByExample.Theorems.CompactHausdorffProperties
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
public import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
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
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic2
public import TopologyByExample.Theorems.PolishSpacesCore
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
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated shared base-space witness facts (shard 02).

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
theorem fact0 : TopologyByExample.ArcConnectedSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.ClosedInfiniteBroom.arcConnectedSpace
theorem fact1 : CompactSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.ClosedInfiniteBroom.instCompactSpace
theorem fact2 : CountablyCompactSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact3 : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.ClosedInfiniteBroom.metrizableSpace
theorem fact4 : RegularSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic0 _ _ fact3 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact5 : BaireSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic1 _ _ _ fact2 fact4 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact6 : WeaklyLocallyCompactSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact7 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic1 _ _ _ fact3 fact6 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact8 : TopologyByExample.FixedPointProperty TopologyByExample.ClosedInfiniteBroom := TopologyByExample.PolishSpaces.closedInfiniteBroom_fixedPointProperty
theorem fact9 : PreconnectedSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic2 _ _ fact8 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact10 : ContractibleSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.PolishSpaces.closedInfiniteBroom_contractible
theorem fact11 : ¬(LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom) := TopologyByExample.ClosedInfiniteBroom.not_locallyConnectedSpace
theorem fact12 : ¬(DiscreteTopology TopologyByExample.ClosedInfiniteBroom) :=
  propLogic7 _ _ fact11 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact13 : T2Space TopologyByExample.ClosedInfiniteBroom :=
  propLogic0 _ _ fact3 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact14 : T1Space TopologyByExample.ClosedInfiniteBroom :=
  propLogic2 _ _ fact13 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact15 : ¬(Subsingleton TopologyByExample.ClosedInfiniteBroom) :=
  propLogic8 _ _ fact12 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact16 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ClosedInfiniteBroom) :=
  propLogic27 _ _ _ _ fact9 fact14 fact15 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact17 : ¬(LocallyPathConnectedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic8 _ _ fact11 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact18 : ¬(IndiscreteTopology TopologyByExample.ClosedInfiniteBroom) :=
  propLogic7 _ _ fact17 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact19 : ¬(∃ o : LinearOrder TopologyByExample.ClosedInfiniteBroom, @OrderTopology TopologyByExample.ClosedInfiniteBroom _ o.toPreorder) := by
  have h28 : (∃ o : LinearOrder TopologyByExample.ClosedInfiniteBroom, @OrderTopology TopologyByExample.ClosedInfiniteBroom _ o.toPreorder) → (PreconnectedSpace TopologyByExample.ClosedInfiniteBroom) → (LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom) := by
    clear * - 
    let X : Type _ := TopologyByExample.ClosedInfiniteBroom
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.ClosedInfiniteBroom := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom)
  have h27 : ¬(∃ o : LinearOrder TopologyByExample.ClosedInfiniteBroom, @OrderTopology TopologyByExample.ClosedInfiniteBroom _ o.toPreorder) := propLogic6 (PreconnectedSpace TopologyByExample.ClosedInfiniteBroom) (∃ o : LinearOrder TopologyByExample.ClosedInfiniteBroom, @OrderTopology TopologyByExample.ClosedInfiniteBroom _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom) fact9 fact11 h28
  exact h27
theorem fact20 : SigmaCompactSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact21 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic21 _ _ _ _ _ fact13 fact5 fact20 fact10 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact22 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact23 : ¬(TotallyDisconnectedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic25 _ _ _ fact9 fact12 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact24 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic22 _ _ _ _ fact1 fact13 fact23 (fun _ _ _ ↦ «conditional_rule.compact-t2-punctiform-implies-totally-disconnected» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact25 : ¬(TopologyByExample.RigidSpace TopologyByExample.ClosedInfiniteBroom) := TopologyByExample.PolishSpaces.closedInfiniteBroom_not_rigid
theorem fact26 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic17 _ _ _ fact14 fact23 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact27 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.ClosedInfiniteBroom :=
  propLogic0 _ _ fact3 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact28 : SecondCountableTopology TopologyByExample.ClosedInfiniteBroom :=
  propLogic4 _ _ _ fact2 fact27 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact29 : TopologicalSpace.SeparableSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic0 _ _ fact28 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact30 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic26 _ _ _ fact22 fact15 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact31 : ¬(TotallySeparatedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic8 _ _ fact23 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact32 : ¬(ZeroDimensionalSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic25 _ _ _ fact9 fact18 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact33 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact34 : ¬(Finite ℕ) :=
  have h56 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h56
  (by
    let X := ℕ
    let h_infinite := h56
    exact (Infinite.not_finite))
theorem fact35 : ¬(TopologyByExample.AbelianHomeomorphismGroup ℕ) :=
  propLogic20 _ _ _ fact33 fact34 (fun _ _ ↦ «conditional_rule.discrete-abelian-homeo-implies-finite» (X := (ℕ)))
theorem fact36 : TopologyByExample.AdmitsTopologicalGroupStructure ℕ := TopologyByExample.PolishSpaces.nat_admitsTopologicalGroupStructure
theorem fact37 : TopologyByExample.BihomogeneousSpace ℕ :=
  propLogic0 _ _ fact36 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ)))
theorem fact38 : ¬(CompactSpace ℕ) :=
  propLogic20 _ _ _ fact33 fact34 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact39 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogic2 _ _ fact33 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
theorem fact40 : Countable ℕ :=
  have h67 : Countable ℕ := inferInstance
  let : Countable ℕ := h67
  (by
    let X := ℕ
    let h_countable := h67
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact41 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h68 : (DiscreteTopology ℕ) → (Countable ℕ) → (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) := by
      clear * - 
      let X : Type _ := ℕ
      intro h1 h2
      let : DiscreteTopology ℕ := h1
      let : Countable ℕ := h2
      exact («conditional_rule.discrete-countable-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder)
    have h65 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := propLogic28 (Countable ℕ) (DiscreteTopology ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) fact33 fact40 h68
    exact h65
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact42 : CompletelyNormalSpace ℕ := by
  first
  | infer_instance
  |
    have h69 : (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) → (CompletelyNormalSpace ℕ) := by
      clear * - 
      let X : Type _ := ℕ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℕ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℕ)
    have h64 : CompletelyNormalSpace ℕ := propLogic2 (CompletelyNormalSpace ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) fact41 h69
    exact h64
theorem fact43 : ¬(Subsingleton ℕ) :=
  propLogic8 _ _ fact34 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem fact44 : ¬(PreconnectedSpace ℕ) :=
  propLogic20 _ _ _ fact33 fact43 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
theorem fact45 : ¬(TopologyByExample.PathPreconnectedSpace ℕ) :=
  propLogic8 _ _ fact44 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℕ)))
theorem fact46 : ¬(ContractibleSpace ℕ) :=
  propLogic7 _ _ fact45 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℕ)))
theorem fact47 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic0 _ _ fact40 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact48 : ∀ S : Set (Set ℕ), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic2 _ _ fact47 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (ℕ)))
theorem fact49 : TopologyByExample.CountableDenseHomogeneousSpace ℕ :=
  propLogic2 _ _ fact33 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (ℕ)))
theorem fact50 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact51 : TopologyByExample.CountableDimensionalSpace ℕ :=
  propLogic2 _ _ fact50 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ)))
theorem fact52 : TopologyByExample.DimAtMostOneSpace ℕ :=
  propLogic2 _ _ fact50 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ)))
theorem fact53 : TopologyByExample.FiniteDimensionalSpace ℕ :=
  propLogic0 _ _ fact52 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ)))
theorem fact54 : ¬(TopologyByExample.FixedPointProperty ℕ) :=
  propLogic12 _ _ _ fact50 fact38 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (ℕ)))
theorem fact55 : TopologyByExample.HasCountableDispersionSet ℕ :=
  propLogic0 _ _ fact40 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (ℕ)))
theorem fact56 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic0 _ _ fact33 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact57 : TopologyByExample.HasIsolatedPoint ℕ :=
  propLogic35 _ _ _ fact56 fact36 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (ℕ)) (h2 := h2))
theorem fact58 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic0 _ _ fact33 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact59 : TopologyByExample.HereditarilyParacompactSpace ℕ :=
  propLogic2 _ _ fact58 (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (ℕ)))
theorem fact60 : TopologyByExample.HomogeneousSpace ℕ :=
  propLogic0 _ _ fact37 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ)))
theorem fact61 : LindelofSpace ℕ :=
  propLogic0 _ _ fact40 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (ℕ)))
theorem fact62 : LocallyConnectedSpace ℕ :=
  propLogic0 _ _ fact33 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact63 : LocallyCompactSpace ℕ :=
  propLogic36 _ _ _ fact62 fact50 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (ℕ)))
theorem fact64 : ¬(TopologyByExample.NowhereLocallyCompactSpace ℕ) :=
  propLogic37 _ _ fact57 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ)))
theorem fact65 : ZeroDimensionalSpace ℕ :=
  propLogic0 _ _ fact33 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact66 : T0Space ℕ :=
  propLogic0 _ _ fact56 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact67 : TotallySeparatedSpace ℕ :=
  propLogic36 _ _ _ fact65 fact66 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem fact68 : TotallyDisconnectedSpace ℕ :=
  propLogic2 _ _ fact67 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem fact69 : TopologyByExample.PunctiformSpace ℕ :=
  propLogic2 _ _ fact68 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℕ)))
theorem fact70 : RegularSpace ℕ :=
  propLogic0 _ _ fact58 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (ℕ)))
theorem fact71 : ¬(TopologyByExample.RigidSpace ℕ) :=
  propLogic8 _ _ fact35 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (ℕ)))
theorem fact72 : SecondCountableTopology ℕ :=
  propLogic4 _ _ _ fact58 fact47 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (ℕ)))
theorem fact73 : SigmaCompactSpace ℕ :=
  propLogic0 _ _ fact40 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ)))
theorem fact74 : T2Space ℕ :=
  propLogic0 _ _ fact58 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact75 : T1Space ℕ :=
  propLogic2 _ _ fact74 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact76 : TopologyByExample.TotallyPathDisconnectedSpace ℕ :=
  propLogic15 _ _ _ fact40 fact75 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (ℕ)))
theorem fact77 : TopologyByExample.WeaklyInfiniteDimensionalSpace ℕ :=
  propLogic13 _ _ _ _ fact72 fact42 fact51 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ)))
theorem fact78 : WeaklyLocallyCompactSpace ℕ :=
  propLogic0 _ _ fact33 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
theorem fact79 : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
theorem fact80 : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
theorem fact81 : CompactSpace Unit :=
  propLogic29 _ _ _ fact79 fact80 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (Unit)))
theorem fact82 : Subsingleton Unit := inferInstance
theorem fact83 : DiscreteTopology Unit :=
  propLogic2 _ _ fact82 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Unit)))
theorem fact84 : TopologicalSpace.IsCompletelyMetrizableSpace Unit :=
  propLogic2 _ _ fact83 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Unit)))
theorem fact85 : IndiscreteTopology Unit :=
  propLogic2 _ _ fact82 (fun _ ↦ «conditional_rule.subsingleton-implies-indiscrete» (X := (Unit)))
theorem fact86 : PerfectlyNormalSpace Unit :=
  propLogic0 _ _ fact85 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (Unit)))
theorem fact87 : CompletelyNormalSpace Unit :=
  propLogic2 _ _ fact86 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Unit)))
theorem fact88 : PreconnectedSpace Unit :=
  propLogic2 _ _ fact79 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (Unit)))
theorem fact89 : TopologyByExample.CountableDenseHomogeneousSpace Unit :=
  propLogic2 _ _ fact83 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Unit)))
theorem fact90 : TopologyByExample.CountableDimensionalSpace Unit :=
  propLogic2 _ _ fact80 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (Unit)))
theorem fact91 : TopologyByExample.DimAtMostOneSpace Unit :=
  propLogic2 _ _ fact80 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (Unit)))
theorem fact92 : Finite Unit :=
  propLogic2 _ _ fact82 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (Unit)))
theorem fact93 : TopologyByExample.FiniteDimensionalSpace Unit :=
  propLogic0 _ _ fact91 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Unit)))
theorem fact94 : TopologyByExample.HasCountableDispersionSet Unit :=
  propLogic0 _ _ fact80 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (Unit)))
theorem fact95 : TopologyByExample.HasIsolatedPoint Unit :=
  have _h167 : Nonempty Unit := inferInstance
  propLogic2 _ _ fact82 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (Unit)))
theorem fact96 : LocallyCompactSpace Unit :=
  propLogic15 _ _ _ fact88 fact80 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (Unit)))
theorem fact97 : LocallyConnectedSpace Unit :=
  propLogic0 _ _ fact83 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (Unit)))
theorem fact98 : ¬(TopologyByExample.NowhereLocallyCompactSpace Unit) :=
  propLogic37 _ _ fact95 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (Unit)))
theorem fact99 : TopologyByExample.RigidSpace Unit := TopologyByExample.PolishSpaces.rigid_of_subsingleton
theorem fact100 : TopologyByExample.PunctiformSpace Unit :=
  propLogic38 _ _ _ fact80 fact99 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (Unit)) (h2 := h2))
theorem fact101 : SecondCountableTopology Unit :=
  propLogic0 _ _ fact92 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Unit)))
theorem fact102 : TopologicalSpace.SeparableSpace Unit :=
  propLogic0 _ _ fact101 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Unit)))
theorem fact103 : SigmaCompactSpace Unit :=
  propLogic0 _ _ fact81 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Unit)))
theorem fact104 : TopologyByExample.TotallyPathDisconnectedSpace Unit :=
  propLogic0 _ _ fact100 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (Unit)))
theorem fact105 : T1Space Unit :=
  propLogic2 _ _ fact104 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (Unit)))
theorem fact106 : TotallyDisconnectedSpace Unit :=
  propLogic4 _ _ _ fact80 fact104 (fun _ _ ↦ «conditional_rule.embeddable-in-real-line-tpd-implies-td» (X := (Unit)))
theorem fact107 : TopologyByExample.WeaklyInfiniteDimensionalSpace Unit :=
  propLogic13 _ _ _ _ fact101 fact87 fact90 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (Unit)))
theorem fact108 : CompactSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact109 : CountablyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact108 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact110 : TopologicalSpace.MetrizableSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact111 : RegularSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact110 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact112 : BaireSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic1 _ _ _ fact109 fact111 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact113 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PseudoArcConstruction.not_biconnected
theorem fact114 : WeaklyLocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact108 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact115 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic1 _ _ _ fact110 fact114 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact116 : PerfectlyNormalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact110 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact117 : CompletelyNormalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2 _ _ fact116 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact118 : PreconnectedSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact119 : SecondCountableTopology TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact120 : TopologicalSpace.SeparableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact119 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact121 : LocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic1 _ _ _ fact111 fact114 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact122 : ¬(LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PseudoArcConstruction.not_locallyConnectedSpace
theorem fact123 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic39 _ _ _ _ _ _ fact115 fact120 fact118 fact121 fact122 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact124 : TopologyByExample.DimAtMostOneSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PolishSpaces.pseudoArc_dimAtMostOne
theorem fact125 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact124 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact126 : TopologyByExample.CountableDimensionalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic5 _ _ _ _ fact125 fact119 fact111 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact127 : ¬(DiscreteTopology TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic7 _ _ fact122 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact128 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PolishSpaces.pseudoArc_not_embeddableInRealLine
theorem fact129 : TopologyByExample.FixedPointProperty TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PolishSpaces.pseudoArc_fixedPointProperty
theorem fact130 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PolishSpaces.pseudoArc_not_hasCountableDispersionSet
theorem fact131 : TopologyByExample.HomogeneousSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PolishSpaces.pseudoArc_homogeneous
theorem fact132 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic10 _ _ _ fact131 fact127 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact133 : ¬(∃ o : LinearOrder TopologyByExample.PseudoArcConstruction.Space, @OrderTopology TopologyByExample.PseudoArcConstruction.Space _ o.toPreorder) := by
  have h220 : (∃ o : LinearOrder TopologyByExample.PseudoArcConstruction.Space, @OrderTopology TopologyByExample.PseudoArcConstruction.Space _ o.toPreorder) → (PreconnectedSpace TopologyByExample.PseudoArcConstruction.Space) → (LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.PseudoArcConstruction.Space
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.PseudoArcConstruction.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space)
  have h219 : ¬(∃ o : LinearOrder TopologyByExample.PseudoArcConstruction.Space, @OrderTopology TopologyByExample.PseudoArcConstruction.Space _ o.toPreorder) := propLogic6 (PreconnectedSpace TopologyByExample.PseudoArcConstruction.Space) (∃ o : LinearOrder TopologyByExample.PseudoArcConstruction.Space, @OrderTopology TopologyByExample.PseudoArcConstruction.Space _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) fact118 fact122 h220
  exact h219
theorem fact134 : T2Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact110 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact135 : SigmaCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact108 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact136 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic21 _ _ _ _ _ fact134 fact112 fact135 fact129 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-fixed-point-property» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact137 : ¬(TotallyDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic8 _ _ fact130 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact138 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic22 _ _ _ _ fact108 fact134 fact137 (fun _ _ _ ↦ «conditional_rule.compact-t2-punctiform-implies-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact139 : ¬(Subsingleton TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic8 _ _ fact113 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact140 : ¬(TopologyByExample.RigidSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic9 _ _ _ fact131 fact139 (fun _ _ ↦ «conditional_rule.homogeneous-rigid-implies-subsingleton» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact141 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PseudoArcConstruction.totallyPathDisconnectedSpace
theorem fact142 : T1Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2 _ _ fact141 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact143 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic17 _ _ _ fact142 fact137 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact144 : ¬(TotallySeparatedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic8 _ _ fact137 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact145 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic13 _ _ _ _ fact119 fact117 fact126 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact146 : ¬(ZeroDimensionalSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic31 _ _ _ _ fact119 fact142 fact128 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact147 : CompactSpace TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.compactSpace
theorem fact148 : TopologicalSpace.MetrizableSpace TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.metrizableSpace
theorem fact149 : WeaklyLocallyCompactSpace TopologyByExample.RigidSquare :=
  propLogic0 _ _ fact147 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RigidSquare)))
theorem fact150 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidSquare :=
  propLogic1 _ _ _ fact148 fact149 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.RigidSquare)))
theorem fact151 : PerfectlyNormalSpace TopologyByExample.RigidSquare :=
  propLogic0 _ _ fact148 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RigidSquare)))
theorem fact152 : CompletelyNormalSpace TopologyByExample.RigidSquare :=
  propLogic2 _ _ fact151 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RigidSquare)))
theorem fact153 : TopologyByExample.FixedPointProperty TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.fixedPointProperty
theorem fact154 : PreconnectedSpace TopologyByExample.RigidSquare :=
  propLogic2 _ _ fact153 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.RigidSquare)))
theorem fact155 : ContractibleSpace TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.contractibleSpace
theorem fact156 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidSquare) := TopologyByExample.RigidSquare.not_hasCountableDispersionSet
theorem fact157 : ¬(Countable TopologyByExample.RigidSquare) :=
  propLogic7 _ _ fact156 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.RigidSquare)))
theorem fact158 : CountablyCompactSpace TopologyByExample.RigidSquare :=
  propLogic0 _ _ fact147 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.RigidSquare)))
theorem fact159 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.RigidSquare :=
  propLogic0 _ _ fact148 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.RigidSquare)))
theorem fact160 : SecondCountableTopology TopologyByExample.RigidSquare :=
  propLogic4 _ _ _ fact158 fact159 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.RigidSquare)))
theorem fact161 : TopologicalSpace.SeparableSpace TopologyByExample.RigidSquare :=
  propLogic0 _ _ fact160 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.RigidSquare)))
theorem fact162 : T2Space TopologyByExample.RigidSquare :=
  propLogic0 _ _ fact148 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RigidSquare)))
theorem fact163 : T1Space TopologyByExample.RigidSquare :=
  propLogic2 _ _ fact162 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RigidSquare)))
theorem fact164 : TopologyByExample.RigidSpace TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.rigidSpace
theorem fact165 : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidSquare :=
  propLogic2 _ _ fact164 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (TopologyByExample.RigidSquare)))
theorem fact166 : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RigidSquare :=
  propLogic0 _ _ fact165 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.RigidSquare)))
theorem fact167 : FirstCountableTopology TopologyByExample.RigidSquare :=
  propLogic2 _ _ fact148 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.RigidSquare)))
theorem fact168 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidSquare) :=
  propLogic40 _ _ _ _ _ fact147 fact162 fact167 fact157 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.RigidSquare)))
theorem fact169 : ¬(DiscreteTopology TopologyByExample.RigidSquare) :=
  propLogic7 _ _ fact168 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.RigidSquare)))
theorem fact170 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidSquare) :=
  propLogic32 _ _ _ _ _ fact161 fact163 fact166 fact169 (fun _ _ _ _ ↦ «conditional_rule.separable-t1-cdh-torsion-implies-discrete» (X := (TopologyByExample.RigidSquare)))
theorem fact171 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.finiteDimensionalSpace
theorem fact172 : RegularSpace TopologyByExample.RigidSquare :=
  propLogic0 _ _ fact148 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RigidSquare)))
theorem fact173 : TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidSquare :=
  propLogic5 _ _ _ _ fact171 fact160 fact172 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.RigidSquare)))
theorem fact174 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidSquare) := TopologyByExample.RigidSquare.not_dimAtMostOneSpace
theorem fact175 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidSquare) :=
  propLogic7 _ _ fact156 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.RigidSquare)))
theorem fact176 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidSquare) :=
  propLogic8 _ _ fact156 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.RigidSquare)))
theorem fact177 : SigmaCompactSpace TopologyByExample.RigidSquare :=
  propLogic0 _ _ fact147 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RigidSquare)))
theorem fact178 : LindelofSpace TopologyByExample.RigidSquare :=
  propLogic2 _ _ fact177 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.RigidSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact179 : ¬(∃ o : LinearOrder TopologyByExample.RigidSquare, @OrderTopology TopologyByExample.RigidSquare _ o.toPreorder) := by
  have h294 : (SecondCountableTopology TopologyByExample.RigidSquare) → (∃ o : LinearOrder TopologyByExample.RigidSquare, @OrderTopology TopologyByExample.RigidSquare _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidSquare) := by
    clear * - 
    let X : Type _ := TopologyByExample.RigidSquare
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.RigidSquare := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidSquare)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidSquare)
  have h293 : ¬(∃ o : LinearOrder TopologyByExample.RigidSquare, @OrderTopology TopologyByExample.RigidSquare _ o.toPreorder) := propLogic10 (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidSquare) (∃ o : LinearOrder TopologyByExample.RigidSquare, @OrderTopology TopologyByExample.RigidSquare _ o.toPreorder) (SecondCountableTopology TopologyByExample.RigidSquare) fact160 fact175 h294
  exact h293
theorem fact180 : LocallyCompactSpace TopologyByExample.RigidSquare :=
  propLogic1 _ _ _ fact172 fact149 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.RigidSquare)))
theorem fact181 : LocallyConnectedSpace TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.locallyConnectedSpace
theorem fact182 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidSquare :=
  propLogic0 _ _ fact155 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.RigidSquare)))
theorem fact183 : ¬(TotallyDisconnectedSpace TopologyByExample.RigidSquare) :=
  propLogic8 _ _ fact156 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RigidSquare)))
theorem fact184 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidSquare) :=
  propLogic22 _ _ _ _ fact147 fact162 fact183 (fun _ _ _ ↦ «conditional_rule.compact-t2-punctiform-implies-totally-disconnected» (X := (TopologyByExample.RigidSquare)))
theorem fact185 : ¬(Subsingleton TopologyByExample.RigidSquare) :=
  have _h304 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic8 _ _ fact176 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-dispersion-point» (X := (TopologyByExample.RigidSquare)))
theorem fact186 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidSquare) :=
  propLogic26 _ _ _ fact182 fact185 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.RigidSquare)))
theorem fact187 : ¬(TotallySeparatedSpace TopologyByExample.RigidSquare) :=
  propLogic8 _ _ fact183 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RigidSquare)))
theorem fact188 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidSquare :=
  propLogic13 _ _ _ _ fact160 fact152 fact173 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RigidSquare)))
theorem fact189 : ¬(ZeroDimensionalSpace TopologyByExample.RigidSquare) :=
  propLogic11 _ _ _ fact178 fact174 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.RigidSquare)))
end TopologyByExample.Slices.PolishSpaces.Witnesses.Shared02
