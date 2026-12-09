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
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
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
theorem fact0 : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem fact1 : TopologyByExample.BihomogeneousSpace ℝ :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ)))
theorem fact2 : ¬(TopologyByExample.TorsionHomeomorphismGroup ℝ) := TopologyByExample.HomeoGroups.real_not_torsion
theorem fact3 : ¬(TopologyByExample.AbelianHomeomorphismGroup ℝ) :=
  propLogic1 _ _ _ fact1 fact2 (fun _ _ ↦ «conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := (ℝ)))
theorem fact4 : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem fact5 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact6 : TopologyByExample.CompactOpenHomeoGroup ℝ := TopologyByExample.HomeoGroups.real_compactOpenHomeoGroup
theorem fact7 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact8 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact9 : PreconnectedSpace ℝ :=
  propLogic2 _ _ fact8 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact10 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition11 : Nonempty ℝ := by
  have h9 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h9
theorem fact12 : ¬(Subsingleton ℝ) :=
  have _h10 : Nonempty ℝ := condition11
  propLogic3 _ _ fact10 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact13 : ¬(Countable ℝ) :=
  propLogic4 _ _ _ fact4 fact12 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (ℝ)))
theorem fact14 : TopologyByExample.HomogeneousSpace ℝ :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ)))
theorem fact15 : ¬(TopologyByExample.CountableHomeomorphismGroup ℝ) :=
  propLogic5 _ _ _ fact14 fact13 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (ℝ)))
theorem fact16 : ¬(DiscreteTopology ℝ) :=
  propLogic4 _ _ _ fact9 fact12 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact17 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact18 : ¬(Finite ℝ) :=
  propLogic3 _ _ fact5 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (ℝ)))
theorem fact19 : ¬(TopologyByExample.FiniteHomeomorphismGroup ℝ) :=
  propLogic6 _ _ fact2 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (ℝ)))
theorem fact20 : TopologyByExample.FinitelyManyOrbitsSpace ℝ :=
  propLogic2 _ _ fact14 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (ℝ)))
theorem fact21 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ℝ) :=
  propLogic7 _ _ _ fact0 fact12 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (ℝ)))
theorem fact22 : ∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder := TopologyByExample.PolishSpaces.realLine_linearlyOrderable
theorem fact23 : LocallyCompactSpace ℝ :=
  propLogic8 _ _ _ fact9 fact17 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (ℝ)))
theorem fact24 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact25 : LocallyConnectedSpace ℝ :=
  propLogic2 _ _ fact24 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact26 : TopologicalSpace.MetrizableSpace ℝ :=
  propLogic0 _ _ fact7 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (ℝ)))
theorem fact27 : TopologyByExample.StronglyLocallyHomogeneousSpace ℝ := TopologyByExample.HomeoGroups.real_slh
theorem fact28 : TopologyByExample.OpenOrbitsSpace ℝ :=
  propLogic2 _ _ fact27 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℝ)))
theorem fact29 : ¬(TopologyByExample.PunctiformSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_punctiform
theorem fact30 : ¬(TopologyByExample.RigidSpace ℝ) :=
  propLogic9 _ _ _ fact17 fact29 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (ℝ)) (h2 := h2))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact31 : T2Space ℝ := by
  first
  | infer_instance
  |
    have h40 : (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (T2Space ℝ) := by
      clear * -
      let X : Type _ := ℝ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space ℝ)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space ℝ)
    have h39 : T2Space ℝ := propLogic0 (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) (T2Space ℝ) fact22 h40
    exact h39
theorem fact32 : T1Space ℝ :=
  propLogic2 _ _ fact31 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact33 : T0Space ℝ :=
  propLogic2 _ _ fact32 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℝ)))
theorem fact34 : ¬(TotallyDisconnectedSpace ℝ) :=
  propLogic3 _ _ fact29 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℝ)))
theorem fact35 : ¬(TotallySeparatedSpace ℝ) :=
  propLogic3 _ _ fact34 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℝ)))
theorem fact36 : ¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) := TopologyByExample.HomeoGroups.threeRigidDendrites_not_abelian
theorem fact37 : TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) := TopologyByExample.HomeoGroups.threeRigidDendrites_finiteHomeo
theorem fact38 : TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) :=
  propLogic2 _ _ fact37 (fun _ ↦ «conditional_rule.finite-homeomorphism-group-implies-compact-open-homeo-group» (X := (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))
theorem fact39 : TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) :=
  propLogic2 _ _ fact37 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))
theorem fact40 : T2Space TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.t2Space
theorem fact41 : T1Space TopologyByExample.RigidDendrite :=
  propLogic2 _ _ fact40 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RigidDendrite)))
theorem fact42 : SecondCountableTopology TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.secondCountableTopology
theorem fact43 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite) := TopologyByExample.RigidDendrite.not_embeddableInRealLine
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact44 : ¬(∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) := by
  have h56 : (SecondCountableTopology TopologyByExample.RigidDendrite) → (∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidDendrite
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.RigidDendrite := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite)
  have h55 : ¬(∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) := propLogic5 (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite) (∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) (SecondCountableTopology TopologyByExample.RigidDendrite) fact42 fact43 h56
  exact h55
theorem fact45 : ¬(Finite TopologyByExample.RigidDendrite) :=
  propLogic10 _ _ _ fact41 fact44 (fun _ _ ↦ «conditional_rule.finite-t1-implies-linearly-orderable» (X := (TopologyByExample.RigidDendrite)))
theorem fact46 : ¬(Finite (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) :=
  propLogic11 _ _ _ fact45 («conditional_rule.sum-finite» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
theorem fact47 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) :=
  propLogic12 _ _ _ fact37 fact46 (fun _ _ ↦ «conditional_rule.finite-homeo-finitely-many-orbits-implies-finite» (X := (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))
theorem fact48 : ¬(TopologyByExample.RigidSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) :=
  propLogic3 _ _ fact36 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))
theorem fact49 : TopologicalSpace.SeparableSpace TopologyByExample.RigidDendrite :=
  propLogic0 _ _ fact42 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.RigidDendrite)))
theorem fact50 : TopologicalSpace.SeparableSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic13 _ _ fact49 fact49 («conditional_rule.sum-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact51 : TopologicalSpace.SeparableSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) :=
  propLogic14 _ _ _ fact49 fact50 («conditional_rule.sum-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
theorem fact52 : TopologyByExample.RigidSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.rigidSpace
theorem fact53 : T0Space TopologyByExample.RigidDendrite :=
  propLogic0 _ _ fact52 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (TopologyByExample.RigidDendrite)))
theorem fact54 : T0Space (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic13 _ _ fact53 fact53 («conditional_rule.sum-t0» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact55 : T0Space (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) :=
  propLogic14 _ _ _ fact53 fact54 («conditional_rule.sum-t0» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
theorem fact56 : TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) :=
  propLogic0 _ _ fact37 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))
theorem fact57 : TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) := TopologyByExample.HomeoGroups.twoRigidDendrites_abelian
theorem fact58 : CompactSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.compactSpace
theorem fact59 : CompactSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic13 _ _ fact58 fact58 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact60 : TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) := TopologyByExample.HomeoGroups.twoRigidDendrites_finiteHomeo
theorem fact61 : TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic2 _ _ fact60 (fun _ ↦ «conditional_rule.finite-homeomorphism-group-implies-compact-open-homeo-group» (X := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
theorem fact62 : TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic2 _ _ fact60 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
theorem fact63 : ¬(Finite (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) :=
  propLogic15 _ _ fact45 («conditional_rule.sum-finite» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact64 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) :=
  propLogic12 _ _ _ fact60 fact63 (fun _ _ ↦ «conditional_rule.finite-homeo-finitely-many-orbits-implies-finite» (X := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
theorem fact65 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.isCompletelyMetrizableSpace
theorem fact66 : TopologicalSpace.MetrizableSpace TopologyByExample.RigidDendrite :=
  propLogic0 _ _ fact65 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RigidDendrite)))
theorem fact67 : TopologicalSpace.MetrizableSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic13 _ _ fact66 fact66 («conditional_rule.sum-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact68 : ¬(TopologyByExample.RigidSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) := TopologyByExample.HomeoGroups.twoRigidDendrites_not_rigid
theorem fact69 : T1Space (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic13 _ _ fact41 fact41 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact70 : T2Space (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic13 _ _ fact40 fact40 («conditional_rule.sum-t2» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact71 : TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic0 _ _ fact60 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
theorem fact72 : ¬(TopologyByExample.AbelianHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_abelian
theorem fact73 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
theorem fact74 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
theorem fact75 : T2Space unitInterval :=
  propLogic0 _ _ fact74 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
theorem fact76 : TopologyByExample.CompactOpenHomeoGroup unitInterval :=
  propLogic16 _ _ _ fact73 fact75 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (unitInterval)))
theorem fact77 : TopologyByExample.FixedPointProperty unitInterval := TopologyByExample.PolishSpaces.unitInterval_fixedPointProperty
theorem fact78 : PreconnectedSpace unitInterval :=
  propLogic2 _ _ fact77 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (unitInterval)))
theorem fact79 : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous
theorem fact80 : ¬(DiscreteTopology unitInterval) :=
  propLogic3 _ _ fact79 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (unitInterval)))
theorem fact81 : TopologyByExample.FinitelyManyOrbitsSpace unitInterval := TopologyByExample.HomeoGroups.unitInterval_finitelyManyOrbits
theorem fact82 : T1Space unitInterval :=
  propLogic2 _ _ fact75 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (unitInterval)))
theorem fact83 : ¬(Subsingleton unitInterval) :=
  propLogic3 _ _ fact72 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (unitInterval)))
theorem fact84 : ¬(TopologyByExample.HasIsolatedPoint unitInterval) :=
  propLogic17 _ _ _ _ fact78 fact82 fact83 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (unitInterval)))
theorem fact85 : TopologyByExample.HomeomorphismFixedPointProperty unitInterval :=
  propLogic0 _ _ fact77 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (unitInterval)))
theorem fact86 : ¬(TopologyByExample.HomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_homogeneous
theorem fact87 : ¬(TopologyByExample.OpenOrbitsSpace unitInterval) :=
  propLogic18 _ _ _ fact78 fact86 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (unitInterval)))
theorem fact88 : ¬(TopologyByExample.PunctiformSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_punctiform
theorem fact89 : TopologicalSpace.SeparableSpace unitInterval :=
  propLogic19 _ _ fact79 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (unitInterval)) (h1 := h1))
theorem fact90 : T0Space unitInterval :=
  propLogic2 _ _ fact82 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (unitInterval)))
theorem fact91 : ¬(TotallyDisconnectedSpace unitInterval) :=
  propLogic3 _ _ fact88 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (unitInterval)))
theorem fact92 : ¬(TotallySeparatedSpace unitInterval) :=
  propLogic3 _ _ fact91 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (unitInterval)))
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Shared00
