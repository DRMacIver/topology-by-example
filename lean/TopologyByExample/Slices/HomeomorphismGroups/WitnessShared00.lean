/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.HomeomorphismGroups.WitnessCore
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
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Spaces.Sierpinski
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
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CountableDispersionSet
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
public import TopologyByExample.Theorems.HomeomorphismGroupBoost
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
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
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
import TopologyByExample.Theorems.SigmaLocallyFiniteBase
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
namespace TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Shared00
open TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Core
theorem fact0 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact1 : TopologyByExample.BihomogeneousSpace Bool :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Bool)))
theorem fact2 : Finite Bool :=
  have h5 : Finite Bool := inferInstance
  let : Finite Bool := h5
  (by
    let X := Bool
    let h_finite := h5
    exact (inferInstance))
theorem fact3 : CompactSpace Bool :=
  propLogic1 _ _ fact2 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact4 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact5 : TopologyByExample.CompactOpenHomeoGroup Bool :=
  propLogic1 _ _ fact4 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (Bool)))
theorem fact6 : ¬(Subsingleton Bool) :=
  have h12 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h12
  (by
    let X := Bool
    let h_nontrivial := h12
    exact (not_subsingleton X))
theorem fact7 : ¬(PreconnectedSpace Bool) :=
  propLogic2 _ _ _ fact4 fact6 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact8 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic1 _ _ fact4 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact9 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact10 : TopologyByExample.FinitelyManyOrbitsSpace Bool :=
  propLogic0 _ _ fact2 (fun _ ↦ «conditional_rule.finite-implies-finitely-many-orbits» (X := (Bool)))
theorem fact11 : ¬(TopologyByExample.HomeomorphismFixedPointProperty Bool) :=
  propLogic3 _ _ _ fact4 fact6 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Bool)))
theorem fact12 : TopologyByExample.HomogeneousSpace Bool :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Bool)))
theorem fact13 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic0 _ _ fact4 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact14 : TopologyByExample.StronglyLocallyHomogeneousSpace Bool :=
  propLogic0 _ _ fact4 (fun _ ↦ «conditional_rule.discrete-implies-slh» (X := (Bool)))
theorem fact15 : TopologyByExample.OpenOrbitsSpace Bool :=
  propLogic1 _ _ fact14 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Bool)))
theorem fact16 : TopologyByExample.ScatteredSpace Bool :=
  propLogic0 _ _ fact4 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact17 : SecondCountableTopology Bool :=
  propLogic0 _ _ fact2 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Bool)))
theorem fact18 : T0Space Bool :=
  propLogic0 _ _ fact16 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
theorem fact19 : T2Space Bool :=
  propLogic0 _ _ fact13 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact20 : T1Space Bool :=
  propLogic1 _ _ fact19 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact21 : TotallyDisconnectedSpace Bool :=
  propLogic4 _ _ _ _ fact3 fact9 fact8 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact22 : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem fact23 : TopologyByExample.BihomogeneousSpace ℝ :=
  propLogic0 _ _ fact22 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ)))
theorem fact24 : ¬(TopologyByExample.TorsionHomeomorphismGroup ℝ) := TopologyByExample.HomeoGroups.real_not_torsion
theorem fact25 : ¬(TopologyByExample.AbelianHomeomorphismGroup ℝ) :=
  propLogic2 _ _ _ fact23 fact24 (fun _ _ ↦ «conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := (ℝ)))
theorem fact26 : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem fact27 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact28 : TopologyByExample.CompactOpenHomeoGroup ℝ := TopologyByExample.HomeoGroups.real_compactOpenHomeoGroup
theorem fact29 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact30 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact31 : PreconnectedSpace ℝ :=
  propLogic1 _ _ fact30 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact32 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition33 : Nonempty ℝ := by
  have h48 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h48
theorem fact34 : ¬(Subsingleton ℝ) :=
  have _h49 : Nonempty ℝ := condition33
  propLogic5 _ _ fact32 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact35 : ¬(Countable ℝ) :=
  propLogic6 _ _ _ fact26 fact34 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (ℝ)))
theorem fact36 : TopologyByExample.HomogeneousSpace ℝ :=
  propLogic0 _ _ fact23 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ)))
theorem fact37 : ¬(TopologyByExample.CountableHomeomorphismGroup ℝ) :=
  propLogic7 _ _ _ fact36 fact35 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (ℝ)))
theorem fact38 : ¬(DiscreteTopology ℝ) :=
  propLogic6 _ _ _ fact31 fact34 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact39 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact40 : ¬(Finite ℝ) :=
  propLogic5 _ _ fact27 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (ℝ)))
theorem fact41 : ¬(TopologyByExample.FiniteHomeomorphismGroup ℝ) :=
  propLogic8 _ _ fact24 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (ℝ)))
theorem fact42 : TopologyByExample.FinitelyManyOrbitsSpace ℝ :=
  propLogic1 _ _ fact36 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (ℝ)))
theorem fact43 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ℝ) :=
  propLogic3 _ _ _ fact22 fact34 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (ℝ)))
theorem fact44 : ∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder := TopologyByExample.PolishSpaces.realLine_linearlyOrderable
theorem fact45 : LocallyCompactSpace ℝ :=
  propLogic9 _ _ _ fact31 fact39 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (ℝ)))
theorem fact46 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact47 : LocallyConnectedSpace ℝ :=
  propLogic1 _ _ fact46 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact48 : TopologicalSpace.MetrizableSpace ℝ :=
  propLogic0 _ _ fact29 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (ℝ)))
theorem fact49 : TopologyByExample.StronglyLocallyHomogeneousSpace ℝ := TopologyByExample.HomeoGroups.real_slh
theorem fact50 : TopologyByExample.OpenOrbitsSpace ℝ :=
  propLogic1 _ _ fact49 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℝ)))
theorem fact51 : ¬(TopologyByExample.PunctiformSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_punctiform
theorem fact52 : ¬(TopologyByExample.RigidSpace ℝ) :=
  propLogic10 _ _ _ fact39 fact51 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (ℝ)) (h2 := h2))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact53 : T2Space ℝ := by
  first
  | infer_instance
  |
    have h79 : (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (T2Space ℝ) := by
      clear * -
      let X : Type _ := ℝ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space ℝ)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space ℝ)
    have h78 : T2Space ℝ := propLogic0 (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) (T2Space ℝ) fact44 h79
    exact h78
theorem fact54 : T1Space ℝ :=
  propLogic1 _ _ fact53 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact55 : T0Space ℝ :=
  propLogic1 _ _ fact54 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℝ)))
theorem fact56 : ¬(TotallyDisconnectedSpace ℝ) :=
  propLogic5 _ _ fact51 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℝ)))
theorem fact57 : ¬(TotallySeparatedSpace ℝ) :=
  propLogic5 _ _ fact56 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℝ)))
theorem fact58 : Finite Prop := inferInstance
theorem fact59 : CompactSpace Prop :=
  propLogic1 _ _ fact58 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Prop)))
theorem fact60 : TopologyByExample.PathPreconnectedSpace Prop := TopologyByExample.Sierpinski.pathPreconnectedSpace
theorem fact61 : PreconnectedSpace Prop :=
  propLogic1 _ _ fact60 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Prop)))
theorem fact62 : Countable Prop :=
  propLogic1 _ _ fact58 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Prop)))
theorem fact63 : ¬(T1Space Prop) := TopologyByExample.Sierpinski.not_t1Space
theorem fact64 : ¬(T2Space Prop) :=
  propLogic5 _ _ fact63 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Prop)))
theorem fact65 : ¬(TopologicalSpace.MetrizableSpace Prop) :=
  propLogic8 _ _ fact64 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Prop)))
theorem fact66 : ¬(DiscreteTopology Prop) :=
  propLogic8 _ _ fact65 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Prop)))
theorem fact67 : TopologyByExample.FinitelyManyOrbitsSpace Prop :=
  propLogic0 _ _ fact58 (fun _ ↦ «conditional_rule.finite-implies-finitely-many-orbits» (X := (Prop)))
theorem fact68 : T0Space Prop := inferInstance
theorem fact69 : TopologyByExample.ScatteredSpace Prop :=
  propLogic11 _ _ _ fact58 fact68 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (Prop)))
theorem fact70 : ¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) := TopologyByExample.HomeoGroups.threeRigidDendrites_not_abelian
theorem fact71 : CompactSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.compactSpace
theorem fact72 : CompactSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic12 _ _ fact71 fact71 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact73 : CompactSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) :=
  propLogic13 _ _ _ fact71 fact72 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
theorem fact74 : T2Space TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.t2Space
theorem fact75 : T2Space (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic12 _ _ fact74 fact74 («conditional_rule.sum-t2» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact76 : T2Space (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) :=
  propLogic13 _ _ _ fact74 fact75 («conditional_rule.sum-t2» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
theorem fact77 : TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) :=
  propLogic11 _ _ _ fact73 fact76 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))
theorem fact78 : TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) := TopologyByExample.HomeoGroups.threeRigidDendrites_finiteHomeo
theorem fact79 : TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) :=
  propLogic1 _ _ fact78 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))
theorem fact80 : T1Space TopologyByExample.RigidDendrite :=
  propLogic1 _ _ fact74 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RigidDendrite)))
theorem fact81 : SecondCountableTopology TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.secondCountableTopology
theorem fact82 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite) := TopologyByExample.RigidDendrite.not_embeddableInRealLine
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact83 : ¬(∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) := by
  have h119 : (SecondCountableTopology TopologyByExample.RigidDendrite) → (∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidDendrite
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.RigidDendrite := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite)
  have h118 : ¬(∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) := propLogic7 (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite) (∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) (SecondCountableTopology TopologyByExample.RigidDendrite) fact81 fact82 h119
  exact h118
theorem fact84 : ¬(Finite TopologyByExample.RigidDendrite) :=
  propLogic14 _ _ _ fact80 fact83 (fun _ _ ↦ «conditional_rule.finite-t1-implies-linearly-orderable» (X := (TopologyByExample.RigidDendrite)))
theorem fact85 : ¬(Finite (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) :=
  propLogic15 _ _ _ fact84 («conditional_rule.sum-finite» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
theorem fact86 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) :=
  propLogic16 _ _ _ fact78 fact85 (fun _ _ ↦ «conditional_rule.finite-homeo-finitely-many-orbits-implies-finite» (X := (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))
theorem fact87 : ¬(TopologyByExample.RigidSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) :=
  propLogic5 _ _ fact70 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))
theorem fact88 : TopologicalSpace.SeparableSpace TopologyByExample.RigidDendrite :=
  propLogic0 _ _ fact81 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.RigidDendrite)))
theorem fact89 : TopologicalSpace.SeparableSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic12 _ _ fact88 fact88 («conditional_rule.sum-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact90 : TopologicalSpace.SeparableSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) :=
  propLogic13 _ _ _ fact88 fact89 («conditional_rule.sum-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
theorem fact91 : T0Space TopologyByExample.RigidDendrite :=
  propLogic1 _ _ fact80 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RigidDendrite)))
theorem fact92 : T0Space (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic12 _ _ fact91 fact91 («conditional_rule.sum-t0» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact93 : T0Space (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) :=
  propLogic13 _ _ _ fact91 fact92 («conditional_rule.sum-t0» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
theorem fact94 : TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) :=
  propLogic0 _ _ fact78 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Shared00
