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
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.RigidDendrite
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.Connectedness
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
public import TopologyByExample.Theorems.PolishSpacesCore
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
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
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
namespace TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Shared03
open TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Core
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
  propLogic7 _ _ _ fact0 fact1 (fun _ _ ↦ «conditional_rule.discrete-abelian-homeo-implies-finite» (X := (ℕ)))
theorem fact3 : TopologyByExample.AdmitsTopologicalGroupStructure ℕ := TopologyByExample.PolishSpaces.nat_admitsTopologicalGroupStructure
theorem fact4 : TopologyByExample.BihomogeneousSpace ℕ :=
  propLogic1 _ _ fact3 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ)))
theorem fact5 : ¬(CompactSpace ℕ) :=
  propLogic7 _ _ _ fact0 fact1 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact6 : TopologyByExample.CompactOpenHomeoGroup ℕ :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (ℕ)))
theorem fact7 : ¬(Subsingleton ℕ) :=
  propLogic2 _ _ fact1 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem fact8 : ¬(PreconnectedSpace ℕ) :=
  propLogic7 _ _ _ fact0 fact7 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
theorem fact9 : Countable ℕ :=
  have h17 : Countable ℕ := inferInstance
  let : Countable ℕ := h17
  (by
    let X := ℕ
    let h_countable := h17
    exact (inferInstance))
theorem fact10 : TopologyByExample.CountableDenseHomogeneousSpace ℕ :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (ℕ)))
theorem fact11 : ¬(TopologyByExample.CountableHomeomorphismGroup ℕ) :=
  propLogic7 _ _ _ fact0 fact1 (fun _ _ ↦ «conditional_rule.discrete-countable-homeo-implies-finite» (X := (ℕ)))
theorem fact12 : ¬(TopologyByExample.FiniteHomeomorphismGroup ℕ) :=
  propLogic2 _ _ fact11 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (ℕ)))
theorem fact13 : TopologyByExample.HomogeneousSpace ℕ :=
  propLogic1 _ _ fact4 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ)))
theorem fact14 : TopologyByExample.FinitelyManyOrbitsSpace ℕ :=
  propLogic0 _ _ fact13 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (ℕ)))
theorem fact15 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ℕ) :=
  propLogic9 _ _ _ fact0 fact7 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (ℕ)))
theorem fact16 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact17 : TopologyByExample.StronglyLocallyHomogeneousSpace ℕ :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-slh» (X := (ℕ)))
theorem fact18 : TopologyByExample.OpenOrbitsSpace ℕ :=
  propLogic0 _ _ fact17 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℕ)))
theorem fact19 : ¬(TopologyByExample.RigidSpace ℕ) :=
  propLogic2 _ _ fact2 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (ℕ)))
theorem fact20 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact21 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic1 _ _ fact9 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact22 : T0Space ℕ :=
  propLogic1 _ _ fact20 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact23 : T2Space ℕ :=
  propLogic1 _ _ fact16 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact24 : T1Space ℕ :=
  propLogic0 _ _ fact23 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact25 : ¬(TopologyByExample.TorsionHomeomorphismGroup ℕ) :=
  propLogic27 _ _ _ fact0 fact1 (fun _ _ ↦ «conditional_rule.discrete-torsion-homeo-implies-finite» (X := (ℕ)))
theorem fact26 : ZeroDimensionalSpace ℕ :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact27 : TotallySeparatedSpace ℕ :=
  propLogic28 _ _ _ fact26 fact22 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem fact28 : TotallyDisconnectedSpace ℕ :=
  propLogic0 _ _ fact27 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem fact29 : TopologyByExample.RigidSpace Unit := TopologyByExample.PolishSpaces.rigid_of_subsingleton
theorem fact30 : TopologyByExample.AbelianHomeomorphismGroup Unit :=
  propLogic0 _ _ fact29 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Unit)))
theorem fact31 : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
theorem fact32 : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
theorem fact33 : CompactSpace Unit :=
  propLogic29 _ _ _ fact31 fact32 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (Unit)))
theorem fact34 : TopologyByExample.CompactOpenHomeoGroup Unit :=
  propLogic0 _ _ fact29 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (Unit)))
theorem fact35 : Subsingleton Unit := inferInstance
theorem fact36 : DiscreteTopology Unit :=
  propLogic0 _ _ fact35 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Unit)))
theorem fact37 : TopologyByExample.CountableDenseHomogeneousSpace Unit :=
  propLogic0 _ _ fact36 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Unit)))
theorem fact38 : TopologyByExample.CountableHomeomorphismGroup Unit :=
  propLogic0 _ _ fact35 (fun _ ↦ «conditional_rule.subsingleton-implies-countable-homeomorphism-group» (X := (Unit)))
theorem fact39 : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
theorem fact40 : TopologyByExample.FiniteHomeomorphismGroup Unit :=
  propLogic0 _ _ fact29 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (Unit)))
theorem fact41 : TopologyByExample.FinitelyManyOrbitsSpace Unit :=
  propLogic0 _ _ fact35 (fun _ ↦ «conditional_rule.subsingleton-implies-finitely-many-orbits» (X := (Unit)))
theorem fact42 : TopologyByExample.HomeomorphismFixedPointProperty Unit :=
  propLogic1 _ _ fact31 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (Unit)))
theorem fact43 : TopologicalSpace.MetrizableSpace Unit :=
  propLogic1 _ _ fact36 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Unit)))
theorem fact44 : TopologyByExample.OpenOrbitsSpace Unit :=
  propLogic0 _ _ fact35 (fun _ ↦ «conditional_rule.subsingleton-implies-open-orbits» (X := (Unit)))
theorem fact45 : TopologyByExample.PunctiformSpace Unit :=
  propLogic30 _ _ _ fact32 fact29 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (Unit)) (h2 := h2))
theorem fact46 : TopologicalSpace.SeparableSpace Unit :=
  propLogic21 _ _ _ fact39 fact33 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (Unit)))
theorem fact47 : TopologyByExample.StronglyLocallyHomogeneousSpace Unit :=
  propLogic0 _ _ fact35 (fun _ ↦ «conditional_rule.subsingleton-implies-strongly-locally-homogeneous» (X := (Unit)))
theorem fact48 : T2Space Unit :=
  propLogic1 _ _ fact39 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (Unit)))
theorem fact49 : T1Space Unit :=
  propLogic0 _ _ fact48 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Unit)))
theorem fact50 : T0Space Unit :=
  propLogic0 _ _ fact49 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (Unit)))
theorem fact51 : TopologyByExample.TorsionHomeomorphismGroup Unit :=
  propLogic1 _ _ fact35 (fun _ ↦ «conditional_rule.subsingleton-implies-torsion-homeomorphism-group» (X := (Unit)))
theorem fact52 : TotallyDisconnectedSpace Unit :=
  propLogic25 _ _ _ _ fact33 fact48 fact45 (fun _ _ _ ↦ «conditional_rule.compact-t2-punctiform-implies-totally-disconnected» (X := (Unit)))
theorem fact53 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RightOrderIntegers := TopologyByExample.RightOrderIntegers.abelian
theorem fact54 : ¬(CompactSpace TopologyByExample.RightOrderIntegers) := TopologyByExample.RightOrderIntegers.not_compact
theorem fact55 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RightOrderIntegers) := TopologyByExample.RightOrderIntegers.not_compactOpenHomeoGroup
theorem fact56 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RightOrderIntegers := TopologyByExample.RightOrderIntegers.countableHomeo
theorem fact57 : ¬(Finite TopologyByExample.RightOrderIntegers) :=
  propLogic2 _ _ fact54 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact58 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RightOrderIntegers) := TopologyByExample.RightOrderIntegers.not_torsion
theorem fact59 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RightOrderIntegers) :=
  propLogic6 _ _ fact58 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact60 : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.RightOrderIntegers := TopologyByExample.RightOrderIntegers.uniquelyHomogeneous
theorem fact61 : TopologyByExample.HomogeneousSpace TopologyByExample.RightOrderIntegers :=
  propLogic0 _ _ fact60 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact62 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RightOrderIntegers :=
  propLogic0 _ _ fact61 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact63 : ¬(TopologyByExample.RigidSpace TopologyByExample.RightOrderIntegers) :=
  propLogic2 _ _ fact55 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact64 : T0Space TopologyByExample.RightOrderIntegers := inferInstance
theorem fact65 : ¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) := TopologyByExample.HomeoGroups.threeRigidDendrites_not_abelian
theorem fact66 : CompactSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.compactSpace
theorem fact67 : CompactSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic19 _ _ fact66 fact66 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact68 : CompactSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) :=
  propLogic31 _ _ _ fact66 fact67 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
theorem fact69 : T2Space TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.t2Space
theorem fact70 : T2Space (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic19 _ _ fact69 fact69 («conditional_rule.sum-t2» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact71 : T2Space (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) :=
  propLogic31 _ _ _ fact69 fact70 («conditional_rule.sum-t2» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
theorem fact72 : TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) :=
  propLogic12 _ _ _ fact68 fact71 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))
theorem fact73 : TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) := TopologyByExample.HomeoGroups.threeRigidDendrites_finiteHomeo
theorem fact74 : TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) :=
  propLogic0 _ _ fact73 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))
theorem fact75 : T1Space TopologyByExample.RigidDendrite :=
  propLogic0 _ _ fact69 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RigidDendrite)))
theorem fact76 : SecondCountableTopology TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.secondCountableTopology
theorem fact77 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite) := TopologyByExample.RigidDendrite.not_embeddableInRealLine
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact78 : ¬(∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) := by
  have h121 : (SecondCountableTopology TopologyByExample.RigidDendrite) → (∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidDendrite
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.RigidDendrite := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite)
  have h120 : ¬(∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite) (∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) (SecondCountableTopology TopologyByExample.RigidDendrite) fact76 fact77 h121
  exact h120
theorem fact79 : ¬(Finite TopologyByExample.RigidDendrite) :=
  propLogic16 _ _ _ fact75 fact78 (fun _ _ ↦ «conditional_rule.finite-t1-implies-linearly-orderable» (X := (TopologyByExample.RigidDendrite)))
theorem fact80 : ¬(Finite (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) :=
  propLogic32 _ _ _ fact79 («conditional_rule.sum-finite» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
theorem fact81 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) :=
  propLogic17 _ _ _ fact73 fact80 (fun _ _ ↦ «conditional_rule.finite-homeo-finitely-many-orbits-implies-finite» (X := (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))
theorem fact82 : ¬(TopologyByExample.RigidSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) :=
  propLogic2 _ _ fact65 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))
theorem fact83 : TopologicalSpace.SeparableSpace TopologyByExample.RigidDendrite :=
  propLogic1 _ _ fact76 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.RigidDendrite)))
theorem fact84 : TopologicalSpace.SeparableSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic19 _ _ fact83 fact83 («conditional_rule.sum-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact85 : TopologicalSpace.SeparableSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) :=
  propLogic31 _ _ _ fact83 fact84 («conditional_rule.sum-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
theorem fact86 : T0Space TopologyByExample.RigidDendrite :=
  propLogic0 _ _ fact75 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RigidDendrite)))
theorem fact87 : T0Space (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic19 _ _ fact86 fact86 («conditional_rule.sum-t0» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact88 : T0Space (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) :=
  propLogic31 _ _ _ fact86 fact87 («conditional_rule.sum-t0» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
theorem fact89 : TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) :=
  propLogic1 _ _ fact73 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Shared03
