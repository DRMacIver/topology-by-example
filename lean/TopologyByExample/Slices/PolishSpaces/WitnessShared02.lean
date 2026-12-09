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
public import TopologyByExample.Spaces.CombSpace
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HilbertCube
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Spaces.SineCurves
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.UnitInterval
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
public import TopologyByExample.Theorems.PolishSpacesAtlasV3
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesCDHAndTail
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesClassic2
public import TopologyByExample.Theorems.PolishSpacesClassic3
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesKeller
public import TopologyByExample.Theorems.PolishSpacesProperties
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
public import TopologyByExample.Theorems.SineCurveArcs
import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SmallClasses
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
  propLogic3 _ _ _ fact0 fact1 (fun _ _ ↦ «conditional_rule.discrete-abelian-homeo-implies-finite» (X := (ℕ)))
theorem fact3 : TopologyByExample.AdmitsTopologicalGroupStructure ℕ := TopologyByExample.PolishSpaces.nat_admitsTopologicalGroupStructure
theorem fact4 : TopologyByExample.BihomogeneousSpace ℕ :=
  propLogic2 _ _ fact3 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ)))
theorem fact5 : ¬(CompactSpace ℕ) :=
  propLogic3 _ _ _ fact0 fact1 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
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
  propLogic5 _ _ fact1 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem fact10 : ¬(PreconnectedSpace ℕ) :=
  propLogic3 _ _ _ fact0 fact9 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
theorem fact11 : ¬(TopologyByExample.PathPreconnectedSpace ℕ) :=
  propLogic5 _ _ fact10 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℕ)))
theorem fact12 : ¬(ContractibleSpace ℕ) :=
  propLogic6 _ _ fact11 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℕ)))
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
  propLogic24 _ _ _ fact15 fact5 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (ℕ)))
theorem fact20 : TopologyByExample.HasCountableDispersionSet ℕ :=
  propLogic2 _ _ fact13 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (ℕ)))
theorem fact21 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact22 : TopologyByExample.HasIsolatedPoint ℕ :=
  propLogic66 _ _ _ fact21 fact3 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (ℕ)) (h2 := h2))
theorem fact23 : TopologyByExample.HomogeneousSpace ℕ :=
  propLogic2 _ _ fact4 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ)))
theorem fact24 : LindelofSpace ℕ :=
  propLogic2 _ _ fact13 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (ℕ)))
theorem fact25 : LocallyConnectedSpace ℕ :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact26 : LocallyCompactSpace ℕ :=
  propLogic32 _ _ _ fact25 fact15 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (ℕ)))
theorem fact27 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact28 : ¬(TopologyByExample.NowhereLocallyCompactSpace ℕ) :=
  propLogic38 _ _ fact22 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ)))
theorem fact29 : ZeroDimensionalSpace ℕ :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact30 : T0Space ℕ :=
  propLogic2 _ _ fact21 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact31 : TotallySeparatedSpace ℕ :=
  propLogic32 _ _ _ fact29 fact30 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem fact32 : TotallyDisconnectedSpace ℕ :=
  propLogic0 _ _ fact31 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem fact33 : TopologyByExample.PunctiformSpace ℕ :=
  propLogic0 _ _ fact32 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℕ)))
theorem fact34 : RegularSpace ℕ :=
  propLogic2 _ _ fact27 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (ℕ)))
theorem fact35 : ¬(TopologyByExample.RigidSpace ℕ) :=
  propLogic5 _ _ fact2 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (ℕ)))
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
  propLogic34 _ _ _ fact13 fact40 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (ℕ)))
theorem fact42 : TopologyByExample.WeaklyInfiniteDimensionalSpace ℕ :=
  propLogic19 _ _ _ _ fact36 fact8 fact16 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ)))
theorem fact43 : WeaklyLocallyCompactSpace ℕ :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
theorem fact44 : TopologyByExample.ArcConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve := TopologyByExample.ExtendedTopologistsSineCurve.arcConnectedSpace
theorem fact45 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ExtendedTopologistsSineCurve := TopologyByExample.ExtendedTopologistsSineCurve.isCompletelyMetrizableSpace
theorem fact46 : BaireSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic0 _ _ fact45 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact47 : CompactSpace TopologyByExample.ExtendedTopologistsSineCurve := TopologyByExample.ExtendedTopologistsSineCurve.instCompactSpace
theorem fact48 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic2 _ _ fact44 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact49 : PreconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic0 _ _ fact48 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact50 : ¬(ContractibleSpace TopologyByExample.ExtendedTopologistsSineCurve) := TopologyByExample.PolishSpaces.extendedSineCurve_not_contractible
theorem fact51 : CountablyCompactSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic2 _ _ fact47 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact52 : ¬(LocallyConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) := TopologyByExample.ExtendedTopologistsSineCurve.not_locallyConnectedSpace
theorem fact53 : ¬(DiscreteTopology TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic6 _ _ fact52 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact54 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.ExtendedTopologistsSineCurve) := TopologyByExample.PolishSpaces.extendedSineCurve_not_fixedPointProperty
theorem fact55 : TopologicalSpace.MetrizableSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic2 _ _ fact45 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact56 : T2Space TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic2 _ _ fact55 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact57 : T1Space TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic0 _ _ fact56 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact58 : ¬(Subsingleton TopologyByExample.ExtendedTopologistsSineCurve) :=
  have _h102 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := inferInstance
  propLogic5 _ _ fact50 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact59 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic28 _ _ _ _ fact49 fact57 fact58 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact60 : ¬(LocallyPathConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic5 _ _ fact52 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact61 : ¬(IndiscreteTopology TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic6 _ _ fact60 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact62 : SigmaCompactSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic2 _ _ fact47 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact63 : LindelofSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic0 _ _ fact62 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact64 : ¬(∃ o : LinearOrder TopologyByExample.ExtendedTopologistsSineCurve, @OrderTopology TopologyByExample.ExtendedTopologistsSineCurve _ o.toPreorder) := by
  have h114 : (∃ o : LinearOrder TopologyByExample.ExtendedTopologistsSineCurve, @OrderTopology TopologyByExample.ExtendedTopologistsSineCurve _ o.toPreorder) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) → (LocallyPathConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) := by
    clear * -
    let X : Type _ := TopologyByExample.ExtendedTopologistsSineCurve
    intro h1 h2
    let : TopologyByExample.PathPreconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve := h2
    first
    | exact («conditional_rule.linearly-orderable-path-connected-implies-locally-path-connected» (X := X) (h1 := h1) : LocallyPathConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve)
    | exact («conditional_rule.linearly-orderable-path-connected-implies-locally-path-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyPathConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve)
  have h113 : ¬(∃ o : LinearOrder TopologyByExample.ExtendedTopologistsSineCurve, @OrderTopology TopologyByExample.ExtendedTopologistsSineCurve _ o.toPreorder) := propLogic26 (∃ o : LinearOrder TopologyByExample.ExtendedTopologistsSineCurve, @OrderTopology TopologyByExample.ExtendedTopologistsSineCurve _ o.toPreorder) (LocallyPathConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) (TopologyByExample.PathPreconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) fact48 fact60 h114
  exact h113
theorem fact65 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic35 _ _ _ _ _ fact56 fact46 fact62 fact58 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact66 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic52 _ _ _ fact48 fact58 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact67 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic6 _ _ fact66 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact68 : ¬(TopologyByExample.RigidSpace TopologyByExample.ExtendedTopologistsSineCurve) := TopologyByExample.PolishSpaces.extendedSineCurve_not_rigid
theorem fact69 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic10 _ _ _ fact44 fact58 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact70 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic2 _ _ fact55 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact71 : SecondCountableTopology TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic21 _ _ _ fact51 fact70 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact72 : TopologicalSpace.SeparableSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic40 _ _ _ fact55 fact63 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact73 : ¬(TotallyDisconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic6 _ _ fact66 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact74 : ¬(TotallySeparatedSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic5 _ _ fact73 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact75 : ¬(ZeroDimensionalSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic30 _ _ _ fact49 fact61 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact76 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
theorem fact77 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
theorem fact78 : WeaklyLocallyCompactSpace unitInterval :=
  propLogic2 _ _ fact77 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (unitInterval)))
theorem fact79 : TopologicalSpace.IsCompletelyMetrizableSpace unitInterval :=
  propLogic13 _ _ _ fact76 fact78 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (unitInterval)))
theorem fact80 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → unitInterval) :=
  propLogic1 _ _ fact79 («conditional_rule.countable-power-completely-metrizable» (X := (unitInterval)))
theorem fact81 : BaireSpace (ℕ → unitInterval) :=
  propLogic0 _ _ fact80 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → unitInterval)))
theorem fact82 : TopologyByExample.BihomogeneousSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_bihomogeneous
theorem fact83 : CompactSpace (ℕ → unitInterval) :=
  propLogic1 _ _ fact77 («conditional_rule.countable-power-compact» (X := (unitInterval)))
theorem fact84 : TopologicalSpace.MetrizableSpace (ℕ → unitInterval) :=
  propLogic1 _ _ fact76 («conditional_rule.countable-power-metrizable» (X := (unitInterval)))
theorem fact85 : PerfectlyNormalSpace (ℕ → unitInterval) :=
  propLogic2 _ _ fact84 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → unitInterval)))
theorem fact86 : CompletelyNormalSpace (ℕ → unitInterval) :=
  propLogic0 _ _ fact85 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → unitInterval)))
theorem fact87 : TopologyByExample.FixedPointProperty unitInterval := TopologyByExample.PolishSpaces.unitInterval_fixedPointProperty
theorem fact88 : PreconnectedSpace unitInterval :=
  propLogic0 _ _ fact87 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (unitInterval)))
theorem fact89 : PreconnectedSpace (ℕ → unitInterval) :=
  propLogic1 _ _ fact88 («conditional_rule.countable-power-connected» (X := (unitInterval)))
theorem fact90 : ContractibleSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_contractible
theorem fact91 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_countableDenseHomogeneous
theorem fact92 : TopologyByExample.EmbeddableInRealLine unitInterval := TopologyByExample.PolishSpaces.unitInterval_embeddableInRealLine
theorem fact93 : SecondCountableTopology unitInterval :=
  propLogic2 _ _ fact92 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (unitInterval)))
theorem fact94 : SecondCountableTopology (ℕ → unitInterval) :=
  propLogic1 _ _ fact93 («conditional_rule.countable-power-second-countable» (X := (unitInterval)))
theorem fact95 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.not_weaklyInfiniteDimensionalSpace_hilbertCube
theorem fact96 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → unitInterval)) :=
  propLogic42 _ _ _ _ fact94 fact86 fact95 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → unitInterval)))
theorem fact97 : RegularSpace unitInterval :=
  propLogic2 _ _ fact76 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (unitInterval)))
theorem fact98 : RegularSpace (ℕ → unitInterval) :=
  propLogic1 _ _ fact97 («conditional_rule.countable-power-regular» (X := (unitInterval)))
theorem fact99 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → unitInterval)) :=
  propLogic44 _ _ _ _ fact94 fact98 fact96 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (ℕ → unitInterval)))
theorem fact100 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → unitInterval)) :=
  propLogic6 _ _ fact99 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → unitInterval)))
theorem fact101 : ¬(TopologyByExample.AbelianHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_abelian
theorem fact102 : ¬(Subsingleton unitInterval) :=
  propLogic5 _ _ fact101 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (unitInterval)))
theorem fact103 : ¬(DiscreteTopology (ℕ → unitInterval)) :=
  propLogic7 _ _ fact102 («conditional_rule.countable-power-discrete» (X := (unitInterval)))
theorem fact104 : ¬(TopologyByExample.EmbeddableInRealLine (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_embeddableInRealLine
theorem fact105 : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_hasCountableDispersionSet
theorem fact106 : TopologyByExample.HomogeneousSpace (ℕ → unitInterval) :=
  propLogic2 _ _ fact82 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ → unitInterval)))
theorem fact107 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → unitInterval)) :=
  propLogic8 _ _ _ fact106 fact103 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → unitInterval)))
theorem fact108 : ¬(∃ o : LinearOrder (ℕ → unitInterval), @OrderTopology (ℕ → unitInterval) _ o.toPreorder) := TopologyByExample.CompactHausdorff.hilbertCube_not_linearlyOrderable
theorem fact109 : WeaklyLocallyCompactSpace (ℕ → unitInterval) :=
  propLogic12 _ _ fact77 («conditional_rule.countable-power-weakly-locally-compact» (X := (unitInterval)))
theorem fact110 : LocallyCompactSpace (ℕ → unitInterval) :=
  propLogic13 _ _ _ fact98 fact109 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (ℕ → unitInterval)))
theorem fact111 : TopologyByExample.LocallyArcConnectedSpace unitInterval := TopologyByExample.locallyArcConnectedSpace_unitInterval
theorem fact112 : LocallyPathConnectedSpace unitInterval :=
  propLogic2 _ _ fact111 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (unitInterval)))
theorem fact113 : LocallyConnectedSpace unitInterval :=
  propLogic0 _ _ fact112 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (unitInterval)))
theorem fact114 : LocallyConnectedSpace (ℕ → unitInterval) :=
  propLogic48 _ _ _ fact113 fact88 («conditional_rule.countable-power-locally-connected» (X := (unitInterval)))
theorem fact115 : T2Space unitInterval :=
  propLogic2 _ _ fact76 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
theorem fact116 : T2Space (ℕ → unitInterval) :=
  propLogic1 _ _ fact115 («conditional_rule.countable-power-t2» (X := (unitInterval)))
theorem fact117 : SigmaCompactSpace (ℕ → unitInterval) :=
  propLogic12 _ _ fact77 («conditional_rule.countable-power-sigma-compact» (X := (unitInterval)))
theorem fact118 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → unitInterval)) :=
  propLogic49 _ _ _ _ _ fact116 fact81 fact117 fact90 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (ℕ → unitInterval)))
theorem fact119 : TopologyByExample.ArcConnectedSpace unitInterval := TopologyByExample.arcConnectedSpace_unitInterval
theorem fact120 : TopologyByExample.PathPreconnectedSpace unitInterval :=
  propLogic2 _ _ fact119 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (unitInterval)))
theorem fact121 : TopologyByExample.PathPreconnectedSpace (ℕ → unitInterval) :=
  propLogic1 _ _ fact120 («conditional_rule.countable-power-path-connected» (X := (unitInterval)))
theorem fact122 : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous
theorem fact123 : ¬(DiscreteTopology unitInterval) :=
  propLogic5 _ _ fact122 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (unitInterval)))
theorem fact124 : ¬(TopologyByExample.TotallyPathDisconnectedSpace unitInterval) :=
  propLogic24 _ _ _ fact112 fact123 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (unitInterval)))
theorem fact125 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic4 _ _ fact124 («conditional_rule.countable-power-totally-path-disconnected» (X := (unitInterval)))
theorem fact126 : ¬(TopologyByExample.PunctiformSpace (ℕ → unitInterval)) :=
  propLogic6 _ _ fact125 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (ℕ → unitInterval)))
theorem fact127 : ¬(TopologyByExample.RigidSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_rigid
theorem fact128 : ¬(TopologyByExample.ScatteredSpace (ℕ → unitInterval)) :=
  propLogic7 _ _ fact102 («conditional_rule.countable-power-scattered» (X := (unitInterval)))
theorem fact129 : TopologicalSpace.SeparableSpace unitInterval :=
  propLogic51 _ _ fact122 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (unitInterval)) (h1 := h1))
theorem fact130 : TopologicalSpace.SeparableSpace (ℕ → unitInterval) :=
  propLogic1 _ _ fact129 («conditional_rule.countable-power-separable» (X := (unitInterval)))
theorem fact131 : ¬(Subsingleton (ℕ → unitInterval)) :=
  propLogic5 _ _ fact103 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (ℕ → unitInterval)))
theorem fact132 : T1Space unitInterval :=
  propLogic0 _ _ fact115 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (unitInterval)))
theorem fact133 : T1Space (ℕ → unitInterval) :=
  propLogic1 _ _ fact132 («conditional_rule.countable-power-t1» (X := (unitInterval)))
theorem fact134 : ¬(TopologyByExample.PunctiformSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_punctiform
theorem fact135 : ¬(TotallyDisconnectedSpace unitInterval) :=
  propLogic5 _ _ fact134 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (unitInterval)))
theorem fact136 : ¬(TotallyDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic4 _ _ fact135 («conditional_rule.countable-power-totally-disconnected» (X := (unitInterval)))
theorem fact137 : ¬(TotallySeparatedSpace unitInterval) :=
  propLogic5 _ _ fact135 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (unitInterval)))
theorem fact138 : ¬(TotallySeparatedSpace (ℕ → unitInterval)) :=
  propLogic4 _ _ fact137 («conditional_rule.countable-power-totally-separated» (X := (unitInterval)))
theorem fact139 : T0Space unitInterval :=
  propLogic0 _ _ fact132 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (unitInterval)))
theorem fact140 : ¬(ZeroDimensionalSpace unitInterval) :=
  propLogic52 _ _ _ fact139 fact137 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (unitInterval)))
theorem fact141 : ¬(ZeroDimensionalSpace (ℕ → unitInterval)) :=
  propLogic4 _ _ fact140 («conditional_rule.countable-power-zero-dimensional» (X := (unitInterval)))
theorem fact142 : ¬(LocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_locallyCompact
theorem fact143 : ¬(AlexandrovDiscrete TopologyByExample.MetricFan) :=
  propLogic6 _ _ fact142 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.MetricFan)))
theorem fact144 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.MetricFan := TopologyByExample.MetricFan.instAlmostDiscreteSpace
theorem fact145 : ¬(WeaklyLocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.MetricFan.not_weaklyLocallyCompactSpace
theorem fact146 : ¬(CompactSpace TopologyByExample.MetricFan) :=
  propLogic6 _ _ fact145 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.MetricFan)))
theorem fact147 : TopologyByExample.ScatteredSpace TopologyByExample.MetricFan :=
  propLogic2 _ _ fact144 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.MetricFan)))
theorem fact148 : TopologicalSpace.MetrizableSpace TopologyByExample.MetricFan := inferInstance
theorem fact149 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.MetricFan :=
  propLogic37 _ _ _ fact147 fact148 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-completely-metrizable» (X := (TopologyByExample.MetricFan)))
theorem fact150 : CompletelyNormalSpace TopologyByExample.MetricFan :=
  propLogic2 _ _ fact144 (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (TopologyByExample.MetricFan)))
theorem fact151 : Countable TopologyByExample.MetricFan := inferInstance
theorem fact152 : ZeroDimensionalSpace TopologyByExample.MetricFan :=
  propLogic40 _ _ _ fact147 fact148 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.MetricFan)))
theorem fact153 : TopologyByExample.CountableDimensionalSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact152 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (TopologyByExample.MetricFan)))
theorem fact154 : LindelofSpace TopologyByExample.MetricFan :=
  propLogic2 _ _ fact151 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.MetricFan)))
theorem fact155 : TopologyByExample.DimAtMostOneSpace TopologyByExample.MetricFan :=
  propLogic13 _ _ _ fact154 fact152 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.MetricFan)))
theorem fact156 : ¬(DiscreteTopology TopologyByExample.MetricFan) :=
  propLogic6 _ _ fact145 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.MetricFan)))
theorem fact157 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.MetricFan :=
  propLogic2 _ _ fact155 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.MetricFan)))
theorem fact158 : FirstCountableTopology TopologyByExample.MetricFan :=
  propLogic0 _ _ fact148 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.MetricFan)))
theorem fact159 : TopologyByExample.HasCountableDispersionSet TopologyByExample.MetricFan :=
  propLogic2 _ _ fact151 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.MetricFan)))
theorem fact160 : TopologyByExample.HasIsolatedPoint TopologyByExample.MetricFan := TopologyByExample.PolishSpaces.metricFan_hasIsolatedPoint
theorem fact161 : ¬(LocallyConnectedSpace TopologyByExample.MetricFan) :=
  propLogic69 _ _ _ fact152 fact143 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (TopologyByExample.MetricFan)))
theorem fact162 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_nowhereLocallyCompact
theorem fact163 : RegularSpace TopologyByExample.MetricFan :=
  propLogic2 _ _ fact148 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.MetricFan)))
theorem fact164 : ¬(TopologyByExample.RigidSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_rigid
theorem fact165 : SecondCountableTopology TopologyByExample.MetricFan :=
  propLogic34 _ _ _ fact151 fact158 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.MetricFan)))
theorem fact166 : TopologicalSpace.SeparableSpace TopologyByExample.MetricFan :=
  propLogic2 _ _ fact151 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.MetricFan)))
theorem fact167 : SigmaCompactSpace TopologyByExample.MetricFan :=
  propLogic2 _ _ fact151 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.MetricFan)))
theorem fact168 : ¬(Subsingleton TopologyByExample.MetricFan) :=
  propLogic5 _ _ fact156 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.MetricFan)))
theorem fact169 : T2Space TopologyByExample.MetricFan :=
  propLogic2 _ _ fact148 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.MetricFan)))
theorem fact170 : T1Space TopologyByExample.MetricFan :=
  propLogic0 _ _ fact169 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MetricFan)))
theorem fact171 : TotallyDisconnectedSpace TopologyByExample.MetricFan :=
  propLogic34 _ _ _ fact147 fact170 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.MetricFan)))
theorem fact172 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MetricFan :=
  propLogic34 _ _ _ fact151 fact170 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.MetricFan)))
theorem fact173 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.MetricFan :=
  propLogic19 _ _ _ _ fact165 fact150 fact153 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.MetricFan)))
theorem fact174 : Finite Bool :=
  have h285 : Finite Bool := inferInstance
  let : Finite Bool := h285
  (by
    let X := Bool
    let h_finite := h285
    exact (inferInstance))
theorem fact175 : CompactSpace Bool :=
  propLogic0 _ _ fact174 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact176 : CompactSpace (ℕ → Bool) :=
  propLogic1 _ _ fact175 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact177 : CompactSpace TopologyByExample.CombSpace := TopologyByExample.CombSpace.instCompactSpace
theorem fact178 : CompactSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic37 _ _ _ fact176 fact177 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact179 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact180 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic0 _ _ fact179 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem fact181 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic1 _ _ fact180 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
theorem fact182 : TopologicalSpace.MetrizableSpace TopologyByExample.CombSpace := TopologyByExample.CombSpace.metrizableSpace
theorem fact183 : WeaklyLocallyCompactSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact177 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CombSpace)))
theorem fact184 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CombSpace :=
  propLogic13 _ _ _ fact182 fact183 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.CombSpace)))
theorem fact185 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic37 _ _ _ fact181 fact184 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact186 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic2 _ _ fact179 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact187 : T2Space Bool :=
  propLogic2 _ _ fact186 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact188 : T2Space (ℕ → Bool) :=
  propLogic1 _ _ fact187 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact189 : TopologicalSpace.MetrizableSpace (ℕ → Bool) :=
  propLogic1 _ _ fact186 («conditional_rule.countable-power-metrizable» (X := (Bool)))
theorem fact190 : PerfectlyNormalSpace (ℕ → Bool) :=
  propLogic2 _ _ fact189 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → Bool)))
theorem fact191 : T2Space TopologyByExample.CombSpace :=
  propLogic2 _ _ fact182 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CombSpace)))
theorem fact192 : PerfectlyNormalSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact182 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CombSpace)))
theorem fact193 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact194 : SecondCountableTopology Bool :=
  propLogic2 _ _ fact193 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact195 : SecondCountableTopology (ℕ → Bool) :=
  propLogic1 _ _ fact194 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact196 : PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic89 _ _ _ _ _ _ _ _ fact176 fact188 fact190 fact177 fact191 fact192 fact195 («conditional_rule.product-compact-perfectly-normal-second-countable-first» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact197 : CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic0 _ _ fact196 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))))
theorem fact198 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic0 _ _ fact179 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact199 : TotallyDisconnectedSpace Bool :=
  propLogic16 _ _ _ _ fact175 fact193 fact198 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact200 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic1 _ _ fact199 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
theorem fact201 : TopologicalSpace.SeparableSpace Bool :=
  propLogic2 _ _ fact194 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact202 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic1 _ _ fact201 («conditional_rule.countable-power-separable» (X := (Bool)))
theorem fact203 : TopologyByExample.FixedPointProperty TopologyByExample.CombSpace := TopologyByExample.PolishSpaces.combSpace_fixedPointProperty
theorem fact204 : PreconnectedSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact203 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.CombSpace)))
theorem fact205 : CountablyCompactSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact177 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CombSpace)))
theorem fact206 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.CombSpace :=
  propLogic2 _ _ fact182 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.CombSpace)))
theorem fact207 : SecondCountableTopology TopologyByExample.CombSpace :=
  propLogic21 _ _ _ fact205 fact206 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.CombSpace)))
theorem fact208 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.CombSpace) := TopologyByExample.PolishSpaces.combSpace_not_homogeneous
theorem fact209 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h341 : Nonempty (ℕ → Bool) := inferInstance
  have _h342 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic90 _ _ _ _ _ _ _ _ _ _ _ _ fact200 fact202 fact204 fact207 fact208 («conditional_rule.product-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact210 : TopologyByExample.EmbeddableInRealLine (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_embeddableInRealLine
theorem fact211 : TopologyByExample.CountableDimensionalSpace (ℕ → Bool) :=
  propLogic0 _ _ fact210 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ → Bool)))
theorem fact212 : SigmaCompactSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact177 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CombSpace)))
theorem fact213 : RegularSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact182 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CombSpace)))
theorem fact214 : T1Space TopologyByExample.CombSpace :=
  propLogic0 _ _ fact191 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CombSpace)))
theorem fact215 : TopologyByExample.HasCountableDispersionSet TopologyByExample.CombSpace := TopologyByExample.PolishSpaces.combSpace_hasCountableDispersionSet
theorem fact216 : TopologyByExample.DimAtMostOneSpace TopologyByExample.CombSpace :=
  propLogic20 _ _ _ _ _ fact212 fact213 fact214 fact215 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.CombSpace)))
theorem fact217 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact216 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.CombSpace)))
theorem fact218 : TopologyByExample.CountableDimensionalSpace TopologyByExample.CombSpace :=
  propLogic22 _ _ _ _ fact217 fact207 fact213 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.CombSpace)))
theorem fact219 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic37 _ _ _ fact211 fact218 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact220 : ZeroDimensionalSpace Bool :=
  propLogic2 _ _ fact179 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact221 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic1 _ _ fact220 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact222 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic91 _ _ _ _ _ _ _ _ fact176 fact221 fact177 fact216 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact223 : ¬(Subsingleton Bool) :=
  have h369 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h369
  (by
    let X := Bool
    let h_nontrivial := h369
    exact (not_subsingleton X))
theorem fact224 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic7 _ _ fact223 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact225 : ¬(DiscreteTopology ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h371 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic45 _ _ fact224 («conditional_rule.product-discrete-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact226 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CombSpace) := TopologyByExample.PolishSpaces.combSpace_not_embeddableInRealLine
theorem fact227 : ¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h374 : Nonempty (ℕ → Bool) := inferInstance
  have _h375 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic46 _ _ _ fact226 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact228 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic92 _ _ _ _ _ _ _ _ fact176 fact221 fact177 fact217 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact229 : BaireSpace (ℕ → Bool) :=
  propLogic0 _ _ fact181 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → Bool)))
theorem fact230 : T1Space Bool :=
  propLogic0 _ _ fact187 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact231 : T1Space (ℕ → Bool) :=
  propLogic1 _ _ fact230 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact232 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact233 : TopologyByExample.BihomogeneousSpace Bool :=
  propLogic2 _ _ fact232 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Bool)))
theorem fact234 : TopologyByExample.HomogeneousSpace Bool :=
  propLogic2 _ _ fact233 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Bool)))
theorem fact235 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic2 _ _ fact234 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
theorem fact236 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic8 _ _ _ fact235 fact224 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
theorem fact237 : ¬(LocallyConnectedSpace TopologyByExample.CombSpace) := TopologyByExample.CombSpace.not_locallyConnectedSpace
theorem fact238 : ¬(DiscreteTopology TopologyByExample.CombSpace) :=
  propLogic6 _ _ fact237 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.CombSpace)))
theorem fact239 : ¬(TotallyDisconnectedSpace TopologyByExample.CombSpace) :=
  propLogic30 _ _ _ fact204 fact238 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CombSpace)))
theorem fact240 : ¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h398 : Nonempty (ℕ → Bool) := inferInstance
  have _h399 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic93 _ _ _ _ _ _ _ _ _ _ _ _ _ fact229 fact231 fact236 fact239 («conditional_rule.product-cds-polish-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact241 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  propLogic47 _ _ _ fact236 («conditional_rule.product-has-isolated-point» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact242 : ¬(∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) := by
  have h405 : (∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) → (PreconnectedSpace TopologyByExample.CombSpace) → (LocallyConnectedSpace TopologyByExample.CombSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.CombSpace
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.CombSpace := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.CombSpace)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.CombSpace)
  have h404 : ¬(∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) := propLogic77 (PreconnectedSpace TopologyByExample.CombSpace) (∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.CombSpace) fact204 fact237 h405
  exact h404
theorem fact243 : ¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.CombSpace)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.CombSpace)) _ o.toPreorder) :=
  have _h406 : Nonempty (ℕ → Bool) := inferInstance
  have _h407 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic94 _ _ _ _ _ fact177 fact242 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact244 : RegularSpace Bool :=
  propLogic2 _ _ fact186 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Bool)))
theorem fact245 : RegularSpace (ℕ → Bool) :=
  propLogic1 _ _ fact244 («conditional_rule.countable-power-regular» (X := (Bool)))
theorem fact246 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic12 _ _ fact175 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
theorem fact247 : LocallyCompactSpace (ℕ → Bool) :=
  propLogic13 _ _ _ fact245 fact246 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (ℕ → Bool)))
theorem fact248 : LocallyCompactSpace TopologyByExample.CombSpace :=
  propLogic13 _ _ _ fact213 fact183 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.CombSpace)))
theorem fact249 : LocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic37 _ _ _ fact247 fact248 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact250 : ¬(PreconnectedSpace Bool) :=
  propLogic3 _ _ _ fact179 fact223 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact251 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic14 _ _ _ fact250 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
theorem fact252 : ¬(LocallyConnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h426 : Nonempty (ℕ → Bool) := inferInstance
  have _h427 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic47 _ _ _ fact251 («conditional_rule.product-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact253 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.CombSpace) :=
  propLogic10 _ _ _ fact177 fact239 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (TopologyByExample.CombSpace)))
theorem fact254 : ¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h432 : Nonempty (ℕ → Bool) := inferInstance
  have _h433 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic46 _ _ _ fact253 («conditional_rule.product-punctiform-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact255 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic7 _ _ fact223 («conditional_rule.countable-power-scattered» (X := (Bool)))
theorem fact256 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h438 : Nonempty (ℕ → Bool) := inferInstance
  have _h439 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic47 _ _ _ fact255 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact257 : SecondCountableTopology ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic37 _ _ _ fact195 fact207 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact258 : TopologicalSpace.SeparableSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact207 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CombSpace)))
theorem fact259 : TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic37 _ _ _ fact202 fact258 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact260 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic12 _ _ fact175 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
theorem fact261 : SigmaCompactSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic37 _ _ _ fact260 fact212 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact262 : ¬(TotallyDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h452 : Nonempty (ℕ → Bool) := inferInstance
  have _h453 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic41 _ _ _ fact239 («conditional_rule.product-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact263 : TopologyByExample.ArcConnectedSpace TopologyByExample.CombSpace := TopologyByExample.CombSpace.arcConnectedSpace
theorem fact264 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact263 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.CombSpace)))
theorem fact265 : ¬(Subsingleton TopologyByExample.CombSpace) :=
  propLogic5 _ _ fact238 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.CombSpace)))
theorem fact266 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CombSpace) :=
  propLogic52 _ _ _ fact264 fact265 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.CombSpace)))
theorem fact267 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h462 : Nonempty (ℕ → Bool) := inferInstance
  have _h463 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic41 _ _ _ fact266 («conditional_rule.product-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact268 : ¬(TotallySeparatedSpace TopologyByExample.CombSpace) :=
  propLogic5 _ _ fact239 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CombSpace)))
theorem fact269 : ¬(TotallySeparatedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h468 : Nonempty (ℕ → Bool) := inferInstance
  have _h469 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic41 _ _ _ fact268 («conditional_rule.product-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact270 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic19 _ _ _ _ fact257 fact197 fact219 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))))
theorem fact271 : ¬(LocallyPathConnectedSpace TopologyByExample.CombSpace) :=
  propLogic5 _ _ fact237 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CombSpace)))
theorem fact272 : ¬(IndiscreteTopology TopologyByExample.CombSpace) :=
  propLogic6 _ _ fact271 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.CombSpace)))
theorem fact273 : ¬(ZeroDimensionalSpace TopologyByExample.CombSpace) :=
  propLogic30 _ _ _ fact204 fact272 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CombSpace)))
theorem fact274 : ¬(ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h480 : Nonempty (ℕ → Bool) := inferInstance
  have _h481 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic41 _ _ _ fact273 («conditional_rule.product-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact275 : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem fact276 : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem fact277 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact278 : BaireSpace ℝ :=
  propLogic0 _ _ fact277 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℝ)))
theorem fact279 : TopologyByExample.BihomogeneousSpace ℝ :=
  propLogic2 _ _ fact275 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ)))
theorem fact280 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact281 : ∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder := TopologyByExample.PolishSpaces.realLine_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact282 : CompletelyNormalSpace ℝ := by
  first
  | infer_instance
  |
    have h488 : (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (CompletelyNormalSpace ℝ) := by
      clear * -
      let X : Type _ := ℝ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℝ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℝ)
    have h487 : CompletelyNormalSpace ℝ := propLogic0 (CompletelyNormalSpace ℝ) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) fact281 h488
    exact h487
theorem fact283 : TopologyByExample.RealcompactSpace ℝ := inferInstance
theorem fact284 : CompletelyRegularSpace ℝ :=
  propLogic0 _ _ fact283 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (ℝ)))
theorem fact285 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact286 : PreconnectedSpace ℝ :=
  propLogic0 _ _ fact285 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact287 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact288 : TopologyByExample.CountableDimensionalSpace ℝ :=
  propLogic0 _ _ fact287 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℝ)))
theorem fact289 : TopologyByExample.DimAtMostOneSpace ℝ :=
  propLogic0 _ _ fact287 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℝ)))
theorem fact290 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
theorem fact291 : ¬(Subsingleton ℝ) :=
  have _h499 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic5 _ _ fact290 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact292 : ¬(DiscreteTopology ℝ) :=
  propLogic77 _ _ _ fact286 fact291 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact293 : TopologyByExample.FiniteDimensionalSpace ℝ :=
  propLogic2 _ _ fact289 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℝ)))
theorem fact294 : TopologyByExample.HasCountableDispersionSet ℝ :=
  propLogic2 _ _ fact287 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℝ)))
theorem fact295 : TopologyByExample.HomogeneousSpace ℝ :=
  propLogic2 _ _ fact279 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ)))
theorem fact296 : ¬(TopologyByExample.HasIsolatedPoint ℝ) :=
  propLogic8 _ _ _ fact295 fact292 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℝ)))
theorem fact297 : ¬(IndiscreteTopology ℝ) :=
  propLogic5 _ _ fact280 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact298 : LocallyCompactSpace ℝ :=
  propLogic34 _ _ _ fact286 fact287 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (ℝ)))
theorem fact299 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact300 : LocallyConnectedSpace ℝ :=
  propLogic0 _ _ fact299 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact301 : TopologicalSpace.MetrizableSpace ℝ :=
  propLogic2 _ _ fact277 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (ℝ)))
theorem fact302 : ¬(TopologyByExample.NowhereLocallyCompactSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_nowhereLocallyCompact
theorem fact303 : ¬(TopologyByExample.PunctiformSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_punctiform
theorem fact304 : RegularSpace ℝ :=
  propLogic2 _ _ fact284 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℝ)))
theorem fact305 : ¬(TopologyByExample.RigidSpace ℝ) :=
  propLogic82 _ _ _ fact287 fact303 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (ℝ)) (h2 := h2))
theorem fact306 : ¬(TopologyByExample.ScatteredSpace ℝ) :=
  propLogic10 _ _ _ fact276 fact291 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (ℝ)))
theorem fact307 : SecondCountableTopology ℝ :=
  propLogic2 _ _ fact287 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact308 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic2 _ _ fact307 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (ℝ)))
theorem fact309 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact310 : SigmaCompactSpace ℝ :=
  propLogic0 _ _ fact309 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact311 : T2Space ℝ := by
  first
  | infer_instance
  |
    have h532 : (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (T2Space ℝ) := by
      clear * -
      let X : Type _ := ℝ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space ℝ)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space ℝ)
    have h531 : T2Space ℝ := propLogic2 (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) (T2Space ℝ) fact281 h532
    exact h531
theorem fact312 : T1Space ℝ :=
  propLogic0 _ _ fact311 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact313 : ¬(TotallyDisconnectedSpace ℝ) :=
  propLogic5 _ _ fact303 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℝ)))
theorem fact314 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ) :=
  propLogic52 _ _ _ fact285 fact291 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (ℝ)))
theorem fact315 : ¬(TotallySeparatedSpace ℝ) :=
  propLogic5 _ _ fact313 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℝ)))
theorem fact316 : TopologyByExample.WeaklyInfiniteDimensionalSpace ℝ :=
  propLogic19 _ _ _ _ fact307 fact282 fact288 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℝ)))
theorem fact317 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic30 _ _ _ fact286 fact297 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact318 : ¬(SigmaCompactSpace TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_sigmaCompactSpace
theorem fact319 : ¬(CompactSpace TopologyByExample.RigidRealPower) :=
  propLogic6 _ _ fact318 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact320 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.isCompletelyMetrizableSpace
theorem fact321 : TopologicalSpace.MetrizableSpace TopologyByExample.RigidRealPower :=
  propLogic2 _ _ fact320 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RigidRealPower)))
theorem fact322 : PerfectlyNormalSpace TopologyByExample.RigidRealPower :=
  propLogic2 _ _ fact321 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RigidRealPower)))
theorem fact323 : CompletelyNormalSpace TopologyByExample.RigidRealPower :=
  propLogic0 _ _ fact322 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RigidRealPower)))
theorem fact324 : ContractibleSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.contractibleSpace
theorem fact325 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidRealPower :=
  propLogic2 _ _ fact324 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.RigidRealPower)))
theorem fact326 : PreconnectedSpace TopologyByExample.RigidRealPower :=
  propLogic0 _ _ fact325 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RigidRealPower)))
theorem fact327 : ¬(Countable TopologyByExample.RigidRealPower) :=
  propLogic6 _ _ fact318 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact328 : TopologicalSpace.SeparableSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.separableSpace
theorem fact329 : ∀ S : Set (Set TopologyByExample.RigidRealPower), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact328 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.RigidRealPower)))
theorem fact330 : TopologyByExample.RigidSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.rigidSpace
theorem fact331 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_fixedPointProperty
theorem fact332 : ¬(Subsingleton TopologyByExample.RigidRealPower) :=
  have _h562 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic5 _ _ fact331 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.RigidRealPower)))
theorem fact333 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidRealPower) :=
  propLogic95 _ _ _ _ fact330 fact328 fact332 (fun _ _ _ ↦ «conditional_rule.cdh-rigid-separable-implies-subsingleton» (X := (TopologyByExample.RigidRealPower)))
theorem fact334 : SecondCountableTopology TopologyByExample.RigidRealPower :=
  propLogic21 _ _ _ fact321 fact328 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RigidRealPower)))
theorem fact335 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_weaklyInfiniteDimensionalSpace
theorem fact336 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidRealPower) :=
  propLogic42 _ _ _ _ fact334 fact323 fact335 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RigidRealPower)))
theorem fact337 : RegularSpace TopologyByExample.RigidRealPower :=
  propLogic2 _ _ fact321 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RigidRealPower)))
theorem fact338 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidRealPower) :=
  propLogic44 _ _ _ _ fact334 fact337 fact336 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.RigidRealPower)))
theorem fact339 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidRealPower) :=
  propLogic6 _ _ fact338 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.RigidRealPower)))
theorem fact340 : ¬(DiscreteTopology TopologyByExample.RigidRealPower) :=
  propLogic23 _ _ _ fact329 fact327 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.RigidRealPower)) (h1 := h1))
theorem fact341 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_hasCountableDispersionSet
theorem fact342 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidRealPower) :=
  propLogic6 _ _ fact341 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.RigidRealPower)))
theorem fact343 : LindelofSpace TopologyByExample.RigidRealPower :=
  propLogic0 _ _ fact334 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.RigidRealPower)))
theorem fact344 : ¬(LocallyCompactSpace TopologyByExample.RigidRealPower) :=
  propLogic96 _ _ _ _ fact326 fact321 fact318 (fun _ _ _ ↦ «conditional_rule.connected-locally-compact-metrizable-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact345 : LocallyConnectedSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.locallyConnectedSpace
theorem fact346 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_nowhereLocallyCompactSpace
theorem fact347 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidRealPower) :=
  propLogic52 _ _ _ fact325 fact332 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.RigidRealPower)))
theorem fact348 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidRealPower) :=
  propLogic6 _ _ fact347 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.RigidRealPower)))
theorem fact349 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidRealPower) :=
  propLogic3 _ _ _ fact334 fact318 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact350 : T0Space TopologyByExample.RigidRealPower :=
  propLogic2 _ _ fact330 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (TopologyByExample.RigidRealPower)))
theorem fact351 : ¬(TotallyDisconnectedSpace TopologyByExample.RigidRealPower) :=
  propLogic5 _ _ fact341 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RigidRealPower)))
theorem fact352 : ¬(TotallySeparatedSpace TopologyByExample.RigidRealPower) :=
  propLogic5 _ _ fact351 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RigidRealPower)))
theorem fact353 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RigidRealPower) :=
  propLogic30 _ _ _ fact343 fact318 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact354 : ¬(ZeroDimensionalSpace TopologyByExample.RigidRealPower) :=
  propLogic52 _ _ _ fact350 fact352 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.RigidRealPower)))
theorem fact355 : ¬(CompactSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic41 _ _ _ fact5 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact356 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic53 _ _ _ fact181 fact6 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact357 : ¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  have _h604 : Nonempty (ℕ → Bool) := inferInstance
  have h606 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h606
  have _h605 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h606
    exact (inferInstance))
  propLogic97 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact358 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  have _h610 : Nonempty (ℕ → Bool) := inferInstance
  have h612 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h612
  have _h611 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h612
    exact (inferInstance))
  propLogic97 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact359 : ¬(ContractibleSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic6 _ _ fact358 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → Bool) ⊕ (ℕ))))
theorem fact360 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) :=
  have _h617 : Nonempty (ℕ → Bool) := inferInstance
  propLogic9 _ _ _ _ _ _ fact176 fact221 fact195 fact231 fact236 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (ℕ → Bool)) (h5 := h5))
theorem fact361 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic37 _ _ _ fact360 fact14 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact362 : ¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic47 _ _ _ fact224 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact363 : ¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic5 _ _ fact357 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → Bool) ⊕ (ℕ))))
theorem fact364 : TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic87 _ _ _ fact22 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact365 : LocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic53 _ _ _ fact247 fact26 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact366 : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic47 _ _ _ fact251 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact367 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
theorem fact368 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → Bool)) :=
  propLogic15 _ _ _ _ _ fact188 fact229 fact260 fact367 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-groupable» (X := (ℕ → Bool)))
theorem fact369 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic47 _ _ _ fact368 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact370 : SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic53 _ _ _ fact195 fact36 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact371 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic53 _ _ _ fact202 fact37 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact372 : SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic53 _ _ _ fact260 fact38 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact373 : T1Space ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic53 _ _ _ fact231 fact40 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact374 : TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic53 _ _ _ fact200 fact32 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact375 : ¬(CompactSpace (ℕ → ℕ)) :=
  propLogic4 _ _ fact5 («conditional_rule.countable-power-compact» (X := (ℕ)))
theorem fact376 : ¬(CompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic41 _ _ _ fact375 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact377 : TopologicalSpace.IsCompletelyMetrizableSpace (ℝ × ℝ) :=
  propLogic79 _ _ fact277 fact277 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact378 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℕ) :=
  propLogic1 _ _ fact6 («conditional_rule.countable-power-completely-metrizable» (X := (ℕ)))
theorem fact379 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic53 _ _ _ fact377 fact378 («conditional_rule.sum-completely-metrizable» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact380 : TopologyByExample.CountableDenseHomogeneousSpace (ℝ × ℝ) := TopologyByExample.PolishSpaces.plane_countableDenseHomogeneous
theorem fact381 : TopologicalSpace.SeparableSpace (ℕ → ℕ) :=
  propLogic1 _ _ fact37 («conditional_rule.countable-power-separable» (X := (ℕ)))
theorem fact382 : ZeroDimensionalSpace (ℕ → ℕ) :=
  propLogic1 _ _ fact29 («conditional_rule.countable-power-zero-dimensional» (X := (ℕ)))
theorem fact383 : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℕ) :=
  propLogic71 _ _ _ _ fact5 («conditional_rule.countable-power-polish-clauses» (X := (ℕ)))
theorem fact384 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℕ) :=
  have _h662 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic72 _ _ _ _ _ fact378 fact381 fact382 fact383 (fun _ _ _ _ ↦ «conditional_rule.nlc-zero-dim-polish-nonempty-implies-cdh» (X := (ℕ → ℕ)))
theorem fact385 : TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic37 _ _ _ fact380 fact384 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact386 : TopologyByExample.CountableDimensionalSpace (ℝ × ℝ) :=
  propLogic79 _ _ fact288 fact288 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℝ)) (Y := (ℝ)))
theorem fact387 : TopologyByExample.CountableDimensionalSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact382 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (ℕ → ℕ)))
theorem fact388 : TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic53 _ _ _ fact386 fact387 («conditional_rule.sum-countable-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact389 : ¬(TopologyByExample.DimAtMostOneSpace (ℝ × ℝ)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_plane
theorem fact390 : ¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic47 _ _ _ fact389 («conditional_rule.sum-dim-at-most-one» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact391 : ¬(DiscreteTopology (ℕ → ℕ)) :=
  propLogic7 _ _ fact9 («conditional_rule.countable-power-discrete» (X := (ℕ)))
theorem fact392 : ¬(DiscreteTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic41 _ _ _ fact391 («conditional_rule.sum-discrete» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact393 : ¬(TopologyByExample.EmbeddableInRealLine (ℝ × ℝ)) := TopologyByExample.PolishSpaces.plane_not_embeddableInRealLine
theorem fact394 : ¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic47 _ _ _ fact393 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact395 : TopologyByExample.FiniteDimensionalSpace (ℝ × ℝ) := TopologyByExample.PolishSpaces.plane_finiteDimensional
theorem fact396 : SecondCountableTopology (ℕ → ℕ) :=
  propLogic1 _ _ fact36 («conditional_rule.countable-power-second-countable» (X := (ℕ)))
theorem fact397 : LindelofSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact396 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℕ → ℕ)))
theorem fact398 : TopologyByExample.DimAtMostOneSpace (ℕ → ℕ) :=
  propLogic13 _ _ _ fact397 fact382 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (ℕ → ℕ)))
theorem fact399 : TopologyByExample.FiniteDimensionalSpace (ℕ → ℕ) :=
  propLogic2 _ _ fact398 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → ℕ)))
theorem fact400 : TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic53 _ _ _ fact395 fact399 («conditional_rule.sum-finite-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact401 : ¬(TopologyByExample.HasCountableDispersionSet (ℝ × ℝ)) := TopologyByExample.PolishSpaces.plane_not_hasCountableDispersionSet
theorem fact402 : ¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic47 _ _ _ fact401 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact403 : ¬(WeaklyLocallyCompactSpace (ℕ → ℕ)) :=
  propLogic75 _ _ fact5 («conditional_rule.countable-power-weakly-locally-compact» (X := (ℕ)))
theorem fact404 : ¬(LocallyCompactSpace (ℕ → ℕ)) :=
  propLogic6 _ _ fact403 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℕ → ℕ)))
theorem fact405 : ¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic41 _ _ _ fact404 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact406 : ¬(LocallyConnectedSpace (ℕ → ℕ)) :=
  propLogic14 _ _ _ fact10 («conditional_rule.countable-power-locally-connected» (X := (ℕ)))
theorem fact407 : ¬(LocallyConnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic41 _ _ _ fact406 («conditional_rule.sum-locally-connected» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact408 : ¬(TopologyByExample.PunctiformSpace (ℝ × ℝ)) :=
  have _h703 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h704 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic81 _ _ fact303 («conditional_rule.product-punctiform-reflects» (X := (ℝ)) (Y := (ℝ)))
theorem fact409 : ¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic47 _ _ _ fact408 («conditional_rule.sum-punctiform» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact410 : ¬(TopologyByExample.ScatteredSpace (ℕ → ℕ)) :=
  propLogic7 _ _ fact9 («conditional_rule.countable-power-scattered» (X := (ℕ)))
theorem fact411 : ¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic41 _ _ _ fact410 («conditional_rule.sum-scattered» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact412 : SecondCountableTopology (ℝ × ℝ) :=
  propLogic79 _ _ fact307 fact307 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact413 : SecondCountableTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic53 _ _ _ fact412 fact396 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact414 : TopologicalSpace.SeparableSpace (ℝ × ℝ) :=
  propLogic79 _ _ fact308 fact308 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℝ)) (Y := (ℝ)))
theorem fact415 : TopologicalSpace.SeparableSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic53 _ _ _ fact414 fact381 («conditional_rule.sum-separable» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact416 : ¬(SigmaCompactSpace (ℕ → ℕ)) :=
  propLogic75 _ _ fact5 («conditional_rule.countable-power-sigma-compact» (X := (ℕ)))
theorem fact417 : ¬(SigmaCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic41 _ _ _ fact416 («conditional_rule.sum-sigma-compact» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact418 : ¬(TotallyDisconnectedSpace (ℝ × ℝ)) :=
  have _h725 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h726 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic78 _ _ fact313 («conditional_rule.product-totally-disconnected» (X := (ℝ)) (Y := (ℝ)))
theorem fact419 : ¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic47 _ _ _ fact418 («conditional_rule.sum-totally-disconnected» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact420 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × ℝ)) :=
  have _h731 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h732 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic78 _ _ fact314 («conditional_rule.product-totally-path-disconnected» (X := (ℝ)) (Y := (ℝ)))
theorem fact421 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic47 _ _ _ fact420 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact422 : ¬(TotallySeparatedSpace (ℝ × ℝ)) :=
  have _h737 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h738 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic78 _ _ fact315 («conditional_rule.product-totally-separated» (X := (ℝ)) (Y := (ℝ)))
theorem fact423 : ¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic47 _ _ _ fact422 («conditional_rule.sum-totally-separated» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact424 : TopologicalSpace.MetrizableSpace (ℝ × ℝ) :=
  propLogic79 _ _ fact301 fact301 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact425 : PerfectlyNormalSpace (ℝ × ℝ) :=
  propLogic2 _ _ fact424 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℝ × ℝ)))
theorem fact426 : CompletelyNormalSpace (ℝ × ℝ) :=
  propLogic0 _ _ fact425 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℝ × ℝ)))
theorem fact427 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ × ℝ) :=
  propLogic19 _ _ _ _ fact412 fact426 fact386 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℝ × ℝ)))
theorem fact428 : TopologicalSpace.MetrizableSpace (ℕ → ℕ) :=
  propLogic1 _ _ fact27 («conditional_rule.countable-power-metrizable» (X := (ℕ)))
theorem fact429 : PerfectlyNormalSpace (ℕ → ℕ) :=
  propLogic2 _ _ fact428 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → ℕ)))
theorem fact430 : CompletelyNormalSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact429 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → ℕ)))
theorem fact431 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℕ) :=
  propLogic19 _ _ _ _ fact396 fact430 fact387 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → ℕ)))
theorem fact432 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic53 _ _ _ fact427 fact431 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact433 : ¬(ZeroDimensionalSpace (ℝ × ℝ)) :=
  have _h761 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h762 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic78 _ _ fact317 («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (ℝ)))
theorem fact434 : ¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic47 _ _ _ fact433 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
end TopologyByExample.Slices.PolishSpaces.Witnesses.Shared02
