/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.HomeomorphismGroups.WitnessCore
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShared01
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShared02
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShared03
import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Spaces.RigidDendrite
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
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
import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.HomeomorphismGroupExamples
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
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.RightOrderTopologies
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
Generated witness proof shard 10 for explicit study spaces.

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
namespace TopologyByExample.Slices.HomeomorphismGroups.Witnesses
open TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Core
private noncomputable abbrev sp0 := (Unit) ⊕ (TopologyByExample.RigidDendrite)
private noncomputable abbrev sp1 := (TopologyByExample.RigidDendrite) ⊕ (ℕ)
private theorem fact0 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic46 _ _ _ Shared02.fact19 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact1 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) :=
  propLogic46 _ _ _ Shared02.fact12 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact2 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) :=
  propLogic46 _ _ _ Shared02.fact11 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact3 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) :=
  propLogic46 _ _ _ Shared02.fact2 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact4 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) :=
  propLogic46 _ _ _ Shared02.fact25 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact5 : TopologyByExample.CompactOpenHomeoGroup (sp1) :=
  have _h12 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  have h14 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h14
  have _h13 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h14
    exact (inferInstance))
  propLogic79 _ _ _ _ _ Shared03.fact47 Shared02.fact28 Shared03.fact44 Shared02.fact6 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact6 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h17 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  have h19 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h19
  have _h18 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h19
    exact (inferInstance))
  propLogic108 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact47 Shared02.fact28 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact7 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact6 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact8 : ¬(PreconnectedSpace (sp1)) :=
  have _h25 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h27 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h27
  have _h26 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h27
    exact (inferInstance))
  propLogic49 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact9 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic60 _ _ _ Shared03.fact68 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact10 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic51 _ _ _ fact8 fact9 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp1)) (h2 := h2))
private theorem fact11 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic3 _ _ fact6 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact12 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp1)) :=
  have _h35 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  have h37 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h37
  have _h36 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h37
    exact (inferInstance))
  propLogic81 _ _ _ _ Shared03.fact47 Shared02.fact28 Shared03.fact60 («conditional_rule.sum-ctd-finitely-many-orbits-left» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact13 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  have _h40 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  have h42 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h42
  have _h41 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h42
    exact (inferInstance))
  propLogic81 _ _ _ _ Shared03.fact47 Shared02.fact28 Shared03.fact65 («conditional_rule.sum-ctd-open-orbits-left» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact14 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) :=
  have _h45 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  have h47 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h47
  have _h46 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h47
    exact (inferInstance))
  propLogic109 _ _ _ _ Shared03.fact47 Shared02.fact28 Shared03.fact63 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact15 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) :=
  propLogic3 _ _ fact13 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp1)))
private theorem fact16 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have _h52 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  have h54 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h54
  have _h53 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h54
    exact (inferInstance))
  propLogic110 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact52 Shared02.fact21 Shared03.fact47 Shared02.fact28 Shared03.fact57 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact17 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic6 _ _ fact7 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact18 : T1Space (sp1) :=
  propLogic53 _ _ _ Shared03.fact53 Shared02.fact24 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact19 : T2Space (sp1) :=
  propLogic53 _ _ _ Shared03.fact43 Shared02.fact23 («conditional_rule.sum-t2» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact20 : ¬(CompactSpace (sp1)) :=
  propLogic50 _ _ _ Shared02.fact5 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact21 : TopologicalSpace.MetrizableSpace (sp1) :=
  propLogic53 _ _ _ Shared03.fact64 Shared02.fact16 («conditional_rule.sum-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact22 : ¬(DiscreteTopology (sp1)) :=
  propLogic60 _ _ _ Shared03.fact56 («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact23 : ¬(Finite (sp1)) :=
  propLogic50 _ _ _ Shared02.fact1 («conditional_rule.sum-finite» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact24 : T0Space (sp1) :=
  propLogic53 _ _ _ Shared03.fact66 Shared02.fact22 («conditional_rule.sum-t0» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact25 : TopologyByExample.RigidSpace (Topology.WithUpper ℕᵒᵈ) := TopologyByExample.HomeoGroups.rightOrderRevNat_rigid
private theorem fact26 : TopologyByExample.FiniteHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ) :=
  propLogic2 _ _ fact25 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact27 : TopologyByExample.CountableHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ) :=
  propLogic2 _ _ fact26 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact28 : TopologyByExample.AbelianHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ) :=
  propLogic2 _ _ fact25 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact29 : TopologyByExample.TorsionHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ) :=
  propLogic0 _ _ fact26 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact30 : TopologyByExample.CompactOpenHomeoGroup (Topology.WithUpper ℕᵒᵈ) :=
  propLogic2 _ _ fact25 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact31 : ¬(Subsingleton (Topology.WithUpper ℕᵒᵈ)) :=
  have h84 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h84
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h84
    exact (TopologyByExample.RightOrderTopologies.not_subsingleton))
private theorem fact32 : ¬(TopologyByExample.HomogeneousSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic29 _ _ _ fact25 fact31 (fun _ _ ↦ «conditional_rule.homogeneous-rigid-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact33 : ¬(TopologyByExample.BihomogeneousSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic6 _ _ fact32 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact34 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic3 _ _ fact33 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact35 : ¬(TopologyByExample.UniquelyHomogeneousSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic3 _ _ fact32 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact36 : ¬(CountablyCompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  have h96 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h96
  have h97 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h96
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h97
  have h98 : NoMinOrder ℕᵒᵈ := inferInstance
  let : NoMinOrder ℕᵒᵈ := h98
  have h99 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h99
  have h100 : ∃ s : Set ℕᵒᵈ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h96
    let h_nonempty := h97
    let h_no_bot := h98
    let h_countable := h99
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h96
    let h_nonempty := h97
    let h_no_bot := h98
    let h_countable := h99
    let h_countable_coinitial := h100
    exact (TopologyByExample.RightOrderTopologies.not_countablyCompactSpace h_countable_coinitial))
private theorem fact37 : ¬(CompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic6 _ _ fact36 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact38 : ¬(Finite (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic3 _ _ fact37 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact39 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic25 _ _ _ fact26 fact38 (fun _ _ ↦ «conditional_rule.finite-homeo-finitely-many-orbits-implies-finite» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact40 : ¬(TopologyByExample.OpenOrbitsSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic29 _ _ _ fact25 fact31 (fun _ _ ↦ «conditional_rule.open-orbits-rigid-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact41 : TopologyByExample.HomeomorphismFixedPointProperty (Topology.WithUpper ℕᵒᵈ) :=
  propLogic107 _ _ _ fact25 fact31 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)) (h2 := h2))
private theorem fact42 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic3 _ _ fact40 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact43 : Countable (Topology.WithUpper ℕᵒᵈ) :=
  have h112 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h112
  (by
    let X := ℕᵒᵈ
    let h_countable := h112
    exact (TopologyByExample.RightOrderTopologies.countable))
private theorem fact44 : ¬(DiscreteTopology (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic29 _ _ _ fact41 fact31 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact45 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic78 _ _ _ fact43 fact44 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (Topology.WithUpper ℕᵒᵈ)) (h2 := h2))
private theorem fact46 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic29 _ _ _ fact41 fact31 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact47 : TopologyByExample.ScatteredSpace (Topology.WithUpper ℕᵒᵈ) :=
  have h120 : WellFoundedGT ℕᵒᵈ := inferInstance
  let : WellFoundedGT ℕᵒᵈ := h120
  (by
    let X := ℕᵒᵈ
    let h_reverse_well_ordered := h120
    exact (TopologyByExample.RightOrderTopologies.scatteredSpace))
private theorem fact48 : ¬(T1Space (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic111 _ _ _ _ fact47 fact25 fact31 (fun _ _ _ ↦ «conditional_rule.scattered-t1-rigid-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact49 : ¬(T2Space (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic3 _ _ fact48 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact50 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
private theorem fact51 : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic0 _ _ fact50 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact52 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic2 _ _ fact51 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact53 : PreconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic2 _ _ fact52 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact54 : ¬(TopologicalSpace.MetrizableSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic6 _ _ fact49 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact55 : T0Space (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (inferInstance))
private theorem fact56 : TopologyByExample.RigidSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.rigidSpace
private theorem fact57 : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidRealPower :=
  propLogic2 _ _ fact56 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (TopologyByExample.RigidRealPower)))
private theorem fact58 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RigidRealPower :=
  propLogic2 _ _ fact57 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.RigidRealPower)))
private theorem fact59 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RigidRealPower :=
  propLogic2 _ _ fact56 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.RigidRealPower)))
private theorem fact60 : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RigidRealPower :=
  propLogic0 _ _ fact57 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.RigidRealPower)))
private theorem fact61 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RigidRealPower :=
  propLogic2 _ _ fact56 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (TopologyByExample.RigidRealPower)))
private theorem fact62 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_fixedPointProperty
private theorem fact63 : ¬(Subsingleton TopologyByExample.RigidRealPower) :=
  have _h146 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic3 _ _ fact62 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.RigidRealPower)))
private theorem fact64 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidRealPower) :=
  propLogic29 _ _ _ fact56 fact63 (fun _ _ ↦ «conditional_rule.homogeneous-rigid-implies-subsingleton» (X := (TopologyByExample.RigidRealPower)))
private theorem fact65 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidRealPower) :=
  propLogic6 _ _ fact64 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RigidRealPower)))
private theorem fact66 : T0Space TopologyByExample.RigidRealPower :=
  propLogic0 _ _ fact56 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (TopologyByExample.RigidRealPower)))
private theorem fact67 : TopologicalSpace.SeparableSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.separableSpace
private theorem fact68 : ∀ S : Set (Set TopologyByExample.RigidRealPower), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic2 _ _ fact67 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.RigidRealPower)))
private theorem fact69 : ¬(SigmaCompactSpace TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_sigmaCompactSpace
private theorem fact70 : ¬(Countable TopologyByExample.RigidRealPower) :=
  propLogic6 _ _ fact69 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
private theorem fact71 : ¬(DiscreteTopology TopologyByExample.RigidRealPower) :=
  propLogic25 _ _ _ fact68 fact70 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.RigidRealPower)) (h1 := h1))
private theorem fact72 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.RigidRealPower) :=
  propLogic77 _ _ _ _ fact59 fact66 fact71 (fun _ _ _ ↦ «conditional_rule.strongly-2-homogeneous-abelian-t0-implies-discrete» (X := (TopologyByExample.RigidRealPower)))
private theorem fact73 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.RigidRealPower) :=
  propLogic3 _ _ fact64 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (TopologyByExample.RigidRealPower)))
private theorem fact74 : ¬(CompactSpace TopologyByExample.RigidRealPower) :=
  propLogic6 _ _ fact69 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
private theorem fact75 : ¬(Finite TopologyByExample.RigidRealPower) :=
  propLogic3 _ _ fact74 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.RigidRealPower)))
private theorem fact76 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RigidRealPower) :=
  propLogic25 _ _ _ fact57 fact75 (fun _ _ ↦ «conditional_rule.finite-homeo-finitely-many-orbits-implies-finite» (X := (TopologyByExample.RigidRealPower)))
private theorem fact77 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.RigidRealPower) :=
  propLogic29 _ _ _ fact56 fact63 (fun _ _ ↦ «conditional_rule.open-orbits-rigid-implies-subsingleton» (X := (TopologyByExample.RigidRealPower)))
private theorem fact78 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RigidRealPower :=
  propLogic107 _ _ _ fact56 fact63 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-subsingleton» (X := (TopologyByExample.RigidRealPower)) (h2 := h2))
private theorem fact79 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RigidRealPower) :=
  propLogic3 _ _ fact77 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.RigidRealPower)))
private theorem fact80 : ContractibleSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.contractibleSpace
private theorem fact81 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidRealPower :=
  propLogic0 _ _ fact80 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.RigidRealPower)))
private theorem fact82 : PreconnectedSpace TopologyByExample.RigidRealPower :=
  propLogic2 _ _ fact81 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RigidRealPower)))
private theorem fact83 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.isCompletelyMetrizableSpace
private theorem fact84 : TopologicalSpace.MetrizableSpace TopologyByExample.RigidRealPower :=
  propLogic0 _ _ fact83 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RigidRealPower)))
private theorem fact85 : SecondCountableTopology TopologyByExample.RigidRealPower :=
  propLogic10 _ _ _ fact84 fact67 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RigidRealPower)))
private theorem fact86 : BaireSpace TopologyByExample.RigidRealPower :=
  propLogic2 _ _ fact83 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.RigidRealPower)))
private theorem fact87 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidRealPower) :=
  propLogic112 _ _ _ _ _ fact82 fact85 fact86 fact64 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (TopologyByExample.RigidRealPower)))
private theorem fact88 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidRealPower) :=
  propLogic29 _ _ _ fact78 fact63 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.RigidRealPower)))
private theorem fact89 : T2Space TopologyByExample.RigidRealPower :=
  propLogic0 _ _ fact84 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RigidRealPower)))
private theorem fact90 : T1Space TopologyByExample.RigidRealPower :=
  propLogic2 _ _ fact89 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RigidRealPower)))
private theorem fact91 : TopologyByExample.RigidSpace (sp0) :=
  have _h194 : Nonempty Unit := inferInstance
  have _h195 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  propLogic88 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact55 Shared03.fact47 Shared01.fact29 Shared03.fact40 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact92 : TopologyByExample.FiniteHomeomorphismGroup (sp0) :=
  have _h198 : Nonempty Unit := inferInstance
  have _h199 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  propLogic89 _ _ _ _ _ Shared01.fact37 Shared01.fact41 Shared03.fact54 Shared03.fact62 («conditional_rule.sum-dn-finite-homeo» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact93 : TopologyByExample.CountableHomeomorphismGroup (sp0) :=
  have _h202 : Nonempty Unit := inferInstance
  have _h203 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  propLogic55 _ _ _ _ _ Shared01.fact37 Shared01.fact39 Shared03.fact58 Shared03.fact62 («conditional_rule.sum-dn-countable-homeo» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact94 : TopologyByExample.AbelianHomeomorphismGroup (sp0) :=
  have _h206 : Nonempty Unit := inferInstance
  have _h207 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  propLogic55 _ _ _ _ _ Shared01.fact37 Shared01.fact30 Shared03.fact41 Shared03.fact62 («conditional_rule.sum-dn-abelian-homeo» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact95 : TopologyByExample.TorsionHomeomorphismGroup (sp0) :=
  have _h210 : Nonempty Unit := inferInstance
  have _h211 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  propLogic90 _ _ _ _ _ Shared01.fact37 Shared01.fact53 Shared03.fact55 Shared03.fact62 («conditional_rule.sum-dn-torsion-homeo» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact96 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  have _h214 : Nonempty Unit := inferInstance
  have _h215 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  propLogic55 _ _ _ _ _ Shared01.fact37 Shared01.fact35 Shared03.fact44 Shared03.fact62 («conditional_rule.sum-dn-compact-open» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact97 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h218 : Nonempty Unit := inferInstance
  have _h219 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  propLogic56 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact55 Shared03.fact47 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact98 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact97 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact99 : ¬(PreconnectedSpace (sp0)) :=
  have _h225 : Nonempty Unit := inferInstance
  have _h226 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  propLogic49 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact100 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic57 _ _ _ Shared03.fact68 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact101 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic51 _ _ _ fact99 fact100 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp0)) (h2 := h2))
private theorem fact102 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic3 _ _ fact97 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact103 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp0)) :=
  have _h234 : Nonempty Unit := inferInstance
  have _h235 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  propLogic71 _ _ _ _ Shared01.fact37 Shared03.fact62 Shared03.fact60 («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact104 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  have _h238 : Nonempty Unit := inferInstance
  have _h239 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  propLogic72 _ _ _ _ Shared01.fact37 Shared03.fact62 Shared03.fact65 («conditional_rule.sum-dn-open-orbits-right» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact105 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  have _h242 : Nonempty Unit := inferInstance
  have _h243 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  propLogic58 _ _ _ _ Shared01.fact37 Shared01.fact43 Shared03.fact62 («conditional_rule.sum-dn-hfpp-left» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact106 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic3 _ _ fact104 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact107 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have _h248 : Nonempty Unit := inferInstance
  have _h249 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  propLogic92 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact48 Shared03.fact52 Shared01.fact55 Shared03.fact47 Shared03.fact57 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact108 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic6 _ _ fact98 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact109 : T1Space (sp0) :=
  propLogic59 _ _ _ Shared01.fact52 Shared03.fact53 («conditional_rule.sum-t1» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact110 : T2Space (sp0) :=
  propLogic59 _ _ _ Shared01.fact51 Shared03.fact43 («conditional_rule.sum-t2» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact111 : CompactSpace (sp0) :=
  propLogic59 _ _ _ Shared01.fact34 Shared03.fact42 («conditional_rule.sum-compact» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact112 : TopologicalSpace.MetrizableSpace (sp0) :=
  propLogic59 _ _ _ Shared01.fact44 Shared03.fact64 («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact113 : ¬(DiscreteTopology (sp0)) :=
  propLogic57 _ _ _ Shared03.fact56 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact114 : ¬(Finite (sp0)) :=
  propLogic57 _ _ _ Shared03.fact59 («conditional_rule.sum-finite» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact115 : T0Space (sp0) :=
  propLogic59 _ _ _ Shared01.fact50 Shared03.fact66 («conditional_rule.sum-t0» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
-- 00000100000010001100100: sum(rigid-dendrite, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness9 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (T1Space ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (T2Space ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (TopologicalSpace.MetrizableSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(Finite ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact10, fact11, fact12, fact13, fact14, fact15, fact16, fact17, fact18, fact19, fact20, fact8, fact21, fact22, fact23⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises9 : Core.studyRow ((TopologyByExample.RigidDendrite) ⊕ (ℕ)) = (fun i ↦ (1249312 : Nat).testBit i.val) :=
  Core.mk_realises 1249312 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_true fact5) (dec_false fact6) (dec_false fact7) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_true fact14) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_true fact18) (dec_true fact19) (dec_false fact20) (dec_false fact8) (dec_true fact21) (dec_false fact22) (dec_false fact23)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow9 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1249312 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite) ⊕ (ℕ)), inferInstance, fact24, realises9⟩
-- 11111100000010000001000: right-order-reverse-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness48 : (TopologyByExample.RigidSpace (Topology.WithUpper ℕᵒᵈ)) ∧ (TopologyByExample.FiniteHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ)) ∧ (TopologyByExample.CountableHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ)) ∧ (TopologyByExample.AbelianHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ)) ∧ (TopologyByExample.TorsionHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ)) ∧ (TopologyByExample.CompactOpenHomeoGroup (Topology.WithUpper ℕᵒᵈ)) ∧ (¬(TopologyByExample.HomogeneousSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(TopologyByExample.BihomogeneousSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (Topology.WithUpper ℕᵒᵈ)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(T1Space (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(T2Space (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(CompactSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (PreconnectedSpace (Topology.WithUpper ℕᵒᵈ)) ∧ (¬(TopologicalSpace.MetrizableSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(DiscreteTopology (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(Finite (Topology.WithUpper ℕᵒᵈ))) := ⟨fact25, fact26, fact27, fact28, fact29, fact30, fact32, fact33, fact34, fact35, fact39, fact40, fact41, fact42, fact45, fact46, fact48, fact49, fact37, fact53, fact54, fact44, fact38⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises48 : Core.studyRow (Topology.WithUpper ℕᵒᵈ) = (fun i ↦ (528447 : Nat).testBit i.val) :=
  Core.mk_realises 528447 (dec_true fact25) (dec_true fact26) (dec_true fact27) (dec_true fact28) (dec_true fact29) (dec_true fact30) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_false fact39) (dec_false fact40) (dec_true fact41) (dec_false fact42) (dec_false fact45) (dec_false fact46) (dec_false fact48) (dec_false fact49) (dec_false fact37) (dec_true fact53) (dec_false fact54) (dec_false fact44) (dec_false fact38)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow48 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528447 : Nat).testBit i.val) :=
  ⟨(Topology.WithUpper ℕᵒᵈ), inferInstance, fact55, realises48⟩
-- 11111100000010001101100: rigid-real-power
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness51 : (TopologyByExample.RigidSpace TopologyByExample.RigidRealPower) ∧ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidRealPower) ∧ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RigidRealPower) ∧ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RigidRealPower) ∧ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RigidRealPower) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RigidRealPower) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.RigidRealPower)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RigidRealPower) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidRealPower)) ∧ (T1Space TopologyByExample.RigidRealPower) ∧ (T2Space TopologyByExample.RigidRealPower) ∧ (¬(CompactSpace TopologyByExample.RigidRealPower)) ∧ (PreconnectedSpace TopologyByExample.RigidRealPower) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.RigidRealPower) ∧ (¬(DiscreteTopology TopologyByExample.RigidRealPower)) ∧ (¬(Finite TopologyByExample.RigidRealPower)) := ⟨fact56, fact57, fact58, fact59, fact60, fact61, fact64, fact65, fact72, fact73, fact76, fact77, fact78, fact79, fact87, fact88, fact90, fact89, fact74, fact82, fact84, fact71, fact75⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises51 : Core.studyRow (TopologyByExample.RigidRealPower) = (fun i ↦ (1773631 : Nat).testBit i.val) :=
  Core.mk_realises 1773631 (dec_true fact56) (dec_true fact57) (dec_true fact58) (dec_true fact59) (dec_true fact60) (dec_true fact61) (dec_false fact64) (dec_false fact65) (dec_false fact72) (dec_false fact73) (dec_false fact76) (dec_false fact77) (dec_true fact78) (dec_false fact79) (dec_false fact87) (dec_false fact88) (dec_true fact90) (dec_true fact89) (dec_false fact74) (dec_true fact82) (dec_true fact84) (dec_false fact71) (dec_false fact75)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow51 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1773631 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RigidRealPower), inferInstance, fact66, realises51⟩
-- 11111100000010001110100: sum(one-point-space, rigid-dendrite)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness52 : (TopologyByExample.RigidSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (T1Space ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (T2Space ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (CompactSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(PreconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologicalSpace.MetrizableSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(Finite ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) := ⟨fact91, fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact99, fact112, fact113, fact114⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises52 : Core.studyRow ((Unit) ⊕ (TopologyByExample.RigidDendrite)) = (fun i ↦ (1511487 : Nat).testBit i.val) :=
  Core.mk_realises 1511487 (dec_true fact91) (dec_true fact92) (dec_true fact93) (dec_true fact94) (dec_true fact95) (dec_true fact96) (dec_false fact97) (dec_false fact98) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_true fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_true fact109) (dec_true fact110) (dec_true fact111) (dec_false fact99) (dec_true fact112) (dec_false fact113) (dec_false fact114)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow52 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1511487 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (TopologyByExample.RigidDendrite)), inferInstance, fact115, realises52⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
